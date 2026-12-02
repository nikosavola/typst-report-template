# Fonts

Vendored so documents compile the same everywhere, without depending on what's installed on the machine or CI image.
Roboto and Roboto Mono come from [Google Fonts](https://github.com/google/fonts) as variable fonts, Libertinus Serif and
Libertinus Math from [libertinus](https://github.com/alerque/libertinus) v7.051, and Fira Math from
[firamath](https://github.com/firamath/firamath) v0.3.4. Montserrat comes from
[Montserrat](https://github.com/JulietaUla/Montserrat) v7.222 as static fonts, because Typst draws text in SVG images,
like Mermaid diagrams, with a variable font's thinnest weight. All are licensed under the SIL Open Font License 1.1,
which allows bundling and redistribution. The license text for each is included here.

| Family           | File                                                    | Used for                 |
| ---------------- | ------------------------------------------------------- | ------------------------ |
| Libertinus Serif | `LibertinusSerif-*.otf`                                 | Body text (serif)        |
| Libertinus Math  | `LibertinusMath-Regular.otf`                            | Math with the serif body |
| Montserrat       | `Montserrat-*.ttf`                                      | Headings, header, labels |
| Roboto           | `Roboto[wdth,wght].ttf`, `Roboto-Italic[wdth,wght].ttf` | Body text (sans)         |
| Roboto Mono      | `RobotoMono[wght].ttf`                                  | Code                     |
| Fira Math        | `FiraMath-Regular.otf`                                  | Math with the sans body  |

Pass `--font-path fonts` when compiling; `just build` does this for you.
