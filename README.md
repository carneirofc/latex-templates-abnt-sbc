# latex-templates-abnt-sbc

LaTeX templates for Brazilian academic papers and theses: ABNT (abnTeX2) and the
Brazilian Computer Society (SBC) article format.

## Templates

| Folder | Main file | Use it for |
|---|---|---|
| `abntex2/artigo/` | `abntex2-modelo-artigo.tex` | Journal/conference article following ABNT (NBR 6022) |
| `abntex2/trabalho-academico/` | `abntex2-modelo-trabalho-academico.tex` | Thesis / monograph following ABNT (NBR 14724) |
| `abntex2/projeto-pesquisa/` | `abntex2-modelo-projeto-pesquisa.tex` | Research proposal following ABNT (NBR 15287) |
| `sbc/` | `sbc-template.tex` | Article in the SBC format (Brazilian computing conferences and journals) |

Each folder is self-contained: the `.tex` file, a sample bibliography (`.bib`) and
the support files it needs. `sbc/sbc_template-instrucoes.pdf` holds SBC's official
formatting instructions. The template contents are kept as published upstream
(in Portuguese).

## Building

Requirements: a TeX distribution with `latexmk`, `pdflatex`, `bibtex` and the
`abntex2` package (Arch: `texlive-basic texlive-latexextra texlive-publishers
texlive-langportuguese texlive-binextra`; Debian/Ubuntu: `texlive-publishers
texlive-lang-portuguese latexmk`).

```bash
make                     # build every template
make artigo              # ABNT article only
make trabalho-academico  # ABNT thesis only
make projeto-pesquisa    # ABNT research proposal only
make sbc                 # SBC article only
make clean               # remove the build/ folders
```

Or, inside a template folder:

```bash
latexmk -pdf abntex2-modelo-artigo.tex
```

Each folder's `.latexmkrc` sends the PDF and auxiliary files to `build/`, which
is not versioned.

## Using a template

Copy the chosen template folder into the project that will hold the document
(for example `paper/` in
[epics-base-vulnerability-detection-study](https://github.com/carneirofc/epics-base-vulnerability-detection-study))
and edit the copy. This repository keeps only the pristine templates.

## License and credits

The templates belong to their authors; see `NOTICE`. The abnTeX2 examples are
under the LPPL 1.3c (`abntex2/LICENSE-LPPL-1.3c.txt`). This repository's own
files (`README.md`, `Makefile`, `.latexmkrc`) are under the MIT license (`LICENSE`).
