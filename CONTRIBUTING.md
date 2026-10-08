# Contributing

Issues and pull requests are welcome. For anything bigger than a small fix, open an issue first so we can agree on the
direction.

## What lives where

- `theme/cycler.typ` is the style. It is also the entrypoint of the Typst Universe package described by `typst.toml`.
- `template/` is the starter report that `typst init` copies. `main.typ.j2` and the rest of the repo root make up the
  Copier template. Keep the two starter reports in step.
- `example/showcase.typ` is the demo report. `just build` builds it here.
- `dev.just` has maintainer recipes that generated projects don't get.

## Setup

You need [Typst](https://typst.app) 0.15 or newer, [`just`](https://github.com/casey/just) and
[`prek`](https://github.com/j178/prek) for the hooks. Docker is only needed for `just check-pdf`, and `pdftocairo` from
poppler for `just readme-images`.

```sh
just pre-commit-install
just build            # builds the showcase
just package-check    # builds the Universe bundle, runs typst init on it and compiles the result
```

To try the Copier template, run `uvx copier copy . ../my-report` and then `just build` in the result.

## Before opening a PR

- `just pre-commit` passes. The hooks format Typst, Markdown, YAML and justfiles for you.
- Style changes come with an update to `example/showcase.typ`, and to the README if a public name or option changes. Run
  `just readme-images` if a screenshot changes.
- Commit messages are short and imperative, like "Add callout icons". Small commits are easier to review than one big
  one.

## Releasing

1. Bump `version` in `typst.toml`, the `@preview/cycler-report:x.y.z` imports in `.github/README.md` and
   `template/main.typ`, and the `blob/vX.Y.Z` links in the README. `just package` checks that they match.
1. Run `just package-check`. If [`typst-package-check`](https://github.com/typst/package-check) is installed, it lints
   the bundle too.
1. Tag the commit `vX.Y.Z`. Copier uses the tags to find template versions.
1. Copy `build/packages/preview/cycler-report/X.Y.Z` to `packages/preview/cycler-report/X.Y.Z` in a fork of
   [typst/packages](https://github.com/typst/packages) and open a PR, following its
   [submission guidelines](https://github.com/typst/packages/blob/main/docs/README.md).
