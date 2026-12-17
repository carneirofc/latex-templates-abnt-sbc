# Build environment for the templates: TeX Live (pdfLaTeX + BibTeX) with abnTeX2 and Portuguese support.
FROM docker.io/pandoc/extra:3.9
RUN tlmgr update --self \
 && tlmgr install latexmk abntex2 babel-portuges hyphen-portuguese \
    textcase memoir lastpage microtype lipsum \
    chngcntr enumitem etoolbox xcolor tools url hyperref \
    bookmark caption float multirow booktabs amsmath amsfonts \
    lm cm-super times courier helvetic psnfss nomencl glossaries \
    datatool mfirstuc xfor substr tracklang
