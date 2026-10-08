// The showcase builds in English, or in Finnish with `typst compile --input lang=fi`.
#let lang = sys.inputs.at("lang", default: "en")
#let tr(en, fi) = if lang == "fi" { fi } else { en }
