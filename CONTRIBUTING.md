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

1. Bump `version` in `typst.toml` and the `@preview/cycler-report:x.y.z` import in `template/main.typ`. `just package`
   checks that they match.
1. Tag the commit `vX.Y.Z`. Copier uses the tags to find template versions.

The style isn't on Typst Universe yet. `just package-check` still builds and tests the bundle, so it's ready if we
submit it later.
