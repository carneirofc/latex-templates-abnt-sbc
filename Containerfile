# Build environment for the templates: TeX Live (pdfLaTeX + BibTeX) with abnTeX2 and Portuguese support.
#
# Reproducibility:
# - The base image is pinned by digest (multi-arch index of pandoc/extra:3.9, TeX Live 2026).
# - TL_REPOSITORY must serve the same TeX Live year as the base image. The live
#   mirror works until TeX Live 2027 is released; after that, build with
#   --build-arg TL_REPOSITORY=https://ftp.math.utah.edu/pub/tex/historic/systems/texlive/2026/tlnet-final
# - texlive-packages.lock records the package revisions of the last image used
#   for the templates (regenerate it with `make lock`).
FROM docker.io/pandoc/extra:3.9@sha256:dfae5cf73a0e0ad40acf23d2d2c4adf5715e560aeea3324aa87e68faaa2e70c9
ARG TL_REPOSITORY=https://mirror.ctan.org/systems/texlive/tlnet
RUN tlmgr option repository "$TL_REPOSITORY" \
 && tlmgr update --self \
 && tlmgr install latexmk abntex2 babel-portuges hyphen-portuguese \
    textcase memoir lastpage microtype lipsum \
    chngcntr enumitem etoolbox xcolor tools url hyperref \
    bookmark caption float multirow booktabs amsmath amsfonts \
    lm cm-super times courier helvetic psnfss nomencl glossaries \
    datatool mfirstuc xfor substr tracklang titlesec
