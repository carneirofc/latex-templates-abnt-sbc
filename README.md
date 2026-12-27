# latex-templates-abnt-sbc

![LaTeX](https://img.shields.io/badge/LaTeX-008080?logo=latex&logoColor=white)
![ABNT](https://img.shields.io/badge/ABNT-informational)
![SBC](https://img.shields.io/badge/SBC-informational)
[![license: MIT](https://img.shields.io/badge/license-MIT-blue)](https://github.com/carneirofc/latex-templates-abnt-sbc/blob/main/LICENSE)

LaTeX templates for Brazilian academic papers and theses: ABNT (abnTeX2) and the
Brazilian Computer Society (SBC) article format.

![A page of each template: ABNT article, ABNT thesis cover, ABNT research proposal with figures, and SBC article](docs/templates.webp)

From left to right: ABNT article, ABNT thesis, ABNT research proposal and SBC article, built from the files in this
repository with `make`.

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

The build runs `latexmk` inside a container, so no local TeX installation is
needed. It uses podman (or docker if podman is missing) and the image defined in
`Containerfile` (`pandoc/extra` TeX Live plus abnTeX2, Portuguese hyphenation
and the fonts the templates use).

```bash
make image               # build the container image once (about 1.2 GB)
make lock                # record its TeX Live package revisions
make                     # build every template
make artigo              # ABNT article only
make trabalho-academico  # ABNT thesis only
make projeto-pesquisa    # ABNT research proposal only
make sbc                 # SBC article only
make clean               # remove the build/ folders
make help                # list the targets
```

The base image is pinned by digest, and `texlive-packages.lock` records the TeX
Live package revisions used for the templates (`make lock` regenerates it after
`make image`). The image installs packages from the live CTAN mirror, which serves
TeX Live 2026 only until TeX Live 2027 is released; after that, rebuild from the
frozen archive:

```bash
make image TL_REPOSITORY=https://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2026/tlnet-final
```

Each PDF lands in `<folder>/build/`, which is not versioned.

To use a local TeX Live instead of the container, pass `CONTAINER=`:

```bash
make artigo CONTAINER=
```

Local requirements: `latexmk`, `pdflatex`, `bibtex` and the `abntex2` package
(Arch: `texlive-basic texlive-latexextra texlive-publishers
texlive-langportuguese texlive-binextra`; Debian/Ubuntu: `texlive-publishers
texlive-lang-portuguese latexmk`).

## Using a template

Copy the chosen template's folder into the document's own repository and edit the
copy there; the template folders here keep only the pristine upstream files. The
capstone report, for example, lives in its own private repository,
`epics-base-vulnerability-detection-report`.

## License and credits

The templates belong to their authors; see `NOTICE`. The abnTeX2 examples are
under the LPPL 1.3c (`abntex2/LICENSE-LPPL-1.3c.txt`). This repository's own
files (`README.md`, `Makefile`, `.latexmkrc`) are under the MIT license (`LICENSE`).
