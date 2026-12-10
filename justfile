# Default to listing available recipes
[private]
default:
    @just --list

# Maintainer recipes for this template repo itself; generated projects don't have this file.
import? 'dev.just'

# A generated project builds main.typ; the template repo itself builds its demo report.
DOC := env("DOC", if path_exists("main.typ") == "true" { "main.typ" } else { "example/showcase.typ" })
BUILD_DIR := "build"
DOC_NAME := file_stem(DOC)
SITE_PDF := env("SITE_PDF", DOC_NAME + ".pdf")
# PDF/A-2a is built on PDF 1.7: embedded fonts, XMP metadata, tagged and accessible.
PDF_STANDARD := env("PDF_STANDARD", "1.7,a-2a")
VERAPDF := "verapdf/cli@sha256:d5ee329657cf9bc4b2400392dd54c7d0a0ce9980ff6fa2da5590eebeec007cdb"
SITE_TITLE := env("SITE_TITLE", DOC_NAME)
FMT_PATHS := "theme " + DOC + (if path_exists("example") == "true" { " example" } else { "" }) + (if path_exists("template") == "true" { " template" } else { "" })

# Keep in sync with the typstyle hook's args in .pre-commit-config.yaml.
LINE_WIDTH := "100"

# `just` runs recipes from the justfile's directory, so `--root .` and `--font-path fonts` always resolve.

# --- Build ---

# Compile the document to build/
[group('build')]
build:
    mkdir -p {{ BUILD_DIR }}
    typst compile --root . --font-path fonts --pdf-standard {{ PDF_STANDARD }} {{ DOC }} {{ BUILD_DIR }}/{{ DOC_NAME }}.pdf

# Recompile the document on every save
[group('build')]
watch:
    mkdir -p {{ BUILD_DIR }}
    typst watch --root . --font-path fonts --pdf-standard {{ PDF_STANDARD }} {{ DOC }} {{ BUILD_DIR }}/{{ DOC_NAME }}.pdf

# Render every page to a PNG in build/ for a quick visual check
[group('build')]
preview: build
    typst compile --root . --font-path fonts {{ DOC }} {{ BUILD_DIR }}/preview-{0p}.png --format png --ppi 150

# Validate the PDF against PDF/A-2a with veraPDF (needs Docker)
[group('build')]
check-pdf: build
    docker run --rm -v "$PWD/{{ BUILD_DIR }}":/data {{ VERAPDF }} --flavour 2a --format text /data/{{ DOC_NAME }}.pdf

# Validate one PDF in build/ against PDF/A-2a (needs Docker)
[group('build')]
check-pdf-file file:
    docker run --rm -v "$PWD/{{ BUILD_DIR }}":/data {{ VERAPDF }} --flavour 2a --format text /data/{{ file }}

# Build the PDF plus an index.html that shows it, for GitHub Pages
[group('build')]
site: build
    #!/usr/bin/env sh
    set -eu
    html() { printf '%s' "$1" | sed 's/&/\&amp;/g; s/</\&lt;/g; s/>/\&gt;/g; s/"/\&quot;/g'; }
    title=$(html {{ quote(SITE_TITLE) }})
    pdf=$(html {{ quote(SITE_PDF) }})
    mkdir -p {{ BUILD_DIR }}/site
    cp {{ BUILD_DIR }}/{{ DOC_NAME }}.pdf {{ quote(BUILD_DIR / "site" / SITE_PDF) }}
    cat > {{ BUILD_DIR }}/site/index.html <<EOF
    <!doctype html>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>$title</title>
    <style>html,body{margin:0;height:100%}object{display:block;width:100%;height:100%}</style>
    <object data="$pdf" type="application/pdf">
    <p><a href="$pdf">Open the report (PDF)</a></p>
    </object>
    EOF

# Regenerate matplotlib figures by running every plots/*.py script with uv
[group('build')]
plots:
    #!/usr/bin/env sh
    set -eu
    for script in plots/*.py example/plots/*.py; do
        [ -e "$script" ] || continue
        uv run --script "$script"
    done

# Remove build artifacts
[confirm]
[group('build')]
clean:
    rm -rf {{ BUILD_DIR }}

# --- Lint & format ---

# Reformat all Typst sources in place
[group('lint')]
format:
    typstyle -i --line-width {{ LINE_WIDTH }} {{ FMT_PATHS }}

# Check formatting without modifying files
[group('lint')]
format-check:
    typstyle --check --line-width {{ LINE_WIDTH }} {{ FMT_PATHS }}

# Run pre-commit hooks against all files
[group('lint')]
pre-commit:
    prek run -a

# --- Setup ---

# Install pre-commit hooks
[group('setup')]
pre-commit-install:
    prek install

# Add (or init) the Typst agent skill as a git submodule under .agents/
[group('setup')]
agent-skills:
    #!/usr/bin/env sh
    set -eu
    sub() {
        if git ls-files --stage -- "$2" | grep -q '^160000'; then
            git submodule update --init "$2"
        else
            # GitHub's "Use this template" keeps .gitmodules but drops the gitlinks.
            rmdir "$2" 2>/dev/null || true
            git submodule add --force "$1" "$2"
        fi
    }
    sub https://github.com/apcamargo/typst-skills .agents/vendor/typst-skills
    mkdir -p .agents/skills .claude
    ln -sfn ../vendor/typst-skills/typst-author .agents/skills/typst-author
    ln -sfn ../.agents/skills .claude/skills
    # Dependabot's gitsubmodule job fails in a repo without submodules, so it's only added here.
    if [ -f .github/dependabot.yml ] && ! grep -q gitsubmodule .github/dependabot.yml; then
        printf '%s\n' '  - package-ecosystem: gitsubmodule' '    directory: /' '    schedule:' \
            '      interval: weekly' '    cooldown:' '      default-days: 7' >> .github/dependabot.yml
    fi
