# Re-export the README page images in example/images/ as vector SVGs (needs pdftocairo from poppler)
[group('build')]
readme-images: build
    #!/usr/bin/env sh
    set -eu
    # name:page in the showcase; update when pages move
    for spec in title:1 figures:5 physics:8; do
        out="example/images/${spec%%:*}.svg"
        pdftocairo -svg -f "${spec#*:}" -l "${spec#*:}" {{ BUILD_DIR }}/{{ DOC_NAME }}.pdf "$out"
        # Pages have no fill, which turns transparent and unreadable on GitHub's dark theme
        sed -i 's|</defs>|</defs><rect width="100%" height="100%" fill="#fff"/>|' "$out"
    done

# Build the Finnish showcase to build/showcase-fi.pdf
[group('build')]
showcase-fi:
    mkdir -p {{ BUILD_DIR }}
    typst compile --root . --font-path fonts --pdf-standard {{ PDF_STANDARD }} --input lang=fi example/showcase.typ {{ BUILD_DIR }}/showcase-fi.pdf

# Assemble the Typst Universe bundle in build/packages/ and check that it works (needs typst; uses fonts/ for the thumbnail)
[group('package')]
package:
    #!/usr/bin/env sh
    set -eu
    name=$(sed -n 's/^name = "\(.*\)"/\1/p' typst.toml)
    version=$(sed -n 's/^version = "\(.*\)"/\1/p' typst.toml)
    root="{{ BUILD_DIR }}/packages"
    out="$root/preview/$name/$version"
    for f in .github/README.md template/main.typ; do
        grep -q "@preview/$name:$version" "$f" || { echo "$f: no @preview/$name:$version import" >&2; exit 1; }
    done
    grep -q "/blob/v$version/" .github/README.md || { echo ".github/README.md: links are not pinned to v$version" >&2; exit 1; }
    cmp refs.bib template/refs.bib
    rm -rf "$root"
    mkdir -p "$out/theme" "$out/example/images"
    cp typst.toml "$out/"
    cp theme/cycler.typ "$out/theme/"
    cp -r template "$out/template"
    # The README sits in .github/ here but at the package root there.
    sed 's|\.\./example/|example/|g' .github/README.md > "$out/README.md"
    for img in $(grep -o 'example/images/[a-z-]*\.svg' "$out/README.md" | sort -u); do
        cp "$img" "$out/$img"
    done
    {
        printf 'The files in template/ are licensed under MIT-0 (second text), everything else under MIT (first text).\n\n'
        cat LICENSE
        printf '\n---\n\n'
        cat .github/LICENSE-MIT-0
    } > "$out/LICENSE"
    typst compile --root "$out/template" --package-path "$root" --font-path fonts --pages 1 --ppi 150 \
        "$out/template/main.typ" "$out/thumbnail.png"
    echo "Bundle in $out"

# Run typst init from the assembled bundle, compile the result, and lint the bundle with typst-package-check if installed
[group('package')]
package-check: package
    #!/usr/bin/env sh
    set -eu
    name=$(sed -n 's/^name = "\(.*\)"/\1/p' typst.toml)
    version=$(sed -n 's/^version = "\(.*\)"/\1/p' typst.toml)
    root="{{ BUILD_DIR }}/packages"
    tmp=$(mktemp -d)
    trap 'rm -rf "$tmp"' EXIT
    typst init --package-path "$root" "@preview/$name:$version" "$tmp/report"
    typst compile --package-path "$root" --font-path fonts "$tmp/report/main.typ" "$tmp/report.pdf"
    if command -v typst-package-check >/dev/null; then
        # Run from a directory named packages, which is what the tool expects.
        (cd "$root" && typst-package-check check --offline "@preview/$name:$version")
    fi
