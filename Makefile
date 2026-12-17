# Builds every template into <folder>/build/
LATEXMK ?= latexmk

.PHONY: all artigo trabalho-academico projeto-pesquisa sbc clean

all: artigo trabalho-academico projeto-pesquisa sbc

artigo:
	cd abntex2/artigo && $(LATEXMK) -pdf abntex2-modelo-artigo.tex
trabalho-academico:
	cd abntex2/trabalho-academico && $(LATEXMK) -pdf abntex2-modelo-trabalho-academico.tex
projeto-pesquisa:
	cd abntex2/projeto-pesquisa && $(LATEXMK) -pdf abntex2-modelo-projeto-pesquisa.tex
sbc:
	cd sbc && $(LATEXMK) -pdf sbc-template.tex

clean:
	rm -rf abntex2/*/build sbc/build
