# Builds every template into <folder>/build/.
# By default latexmk runs inside a container (podman, or docker if podman is
# missing). Use `make <target> CONTAINER=` to run a local latexmk instead.

IMAGE     ?= localhost/latex-abnt-sbc-builder:latest
ENGINE    ?= $(shell command -v podman 2>/dev/null || command -v docker 2>/dev/null)
CONTAINER ?= 1
LATEXMK_FLAGS ?= -pdf -interaction=nonstopmode -halt-on-error

ifeq ($(CONTAINER),1)
# $(1) = folder, mounted at /w
LATEXMK = $(ENGINE) run --rm -v "$(CURDIR)/$(1):/w:Z" -w /w --entrypoint latexmk $(IMAGE)
else
LATEXMK = cd $(1) && latexmk
endif

.PHONY: all image lock artigo trabalho-academico projeto-pesquisa sbc report clean help

all: artigo trabalho-academico projeto-pesquisa sbc  ## Build every template

image:  ## Build the container image from Containerfile
	$(ENGINE) build $(if $(TL_REPOSITORY),--build-arg TL_REPOSITORY=$(TL_REPOSITORY)) -t $(IMAGE) -f Containerfile .

lock:  ## Record the image's TeX Live package revisions in texlive-packages.lock
	$(ENGINE) run --rm --entrypoint sh $(IMAGE) -c \
	  'tlmgr version | head -2; tlmgr info --only-installed --data name,localrev,cat-version' > texlive-packages.lock

artigo:  ## ABNT article
	$(call LATEXMK,abntex2/artigo) $(LATEXMK_FLAGS) abntex2-modelo-artigo.tex

trabalho-academico:  ## ABNT thesis
	$(call LATEXMK,abntex2/trabalho-academico) $(LATEXMK_FLAGS) abntex2-modelo-trabalho-academico.tex

projeto-pesquisa:  ## ABNT research proposal
	$(call LATEXMK,abntex2/projeto-pesquisa) $(LATEXMK_FLAGS) abntex2-modelo-projeto-pesquisa.tex

sbc:  ## SBC article
	$(call LATEXMK,sbc) $(LATEXMK_FLAGS) sbc-template.tex

REPORT_MAIN ?= main.tex
report:  ## The capstone report (report/$(REPORT_MAIN))
	$(call LATEXMK,report) $(LATEXMK_FLAGS) $(REPORT_MAIN)

clean:  ## Remove every build/ folder
	rm -rf abntex2/*/build sbc/build report/build

help:
	@grep -E '^[a-z-]+:.*##' Makefile | sed 's/:.*## /\t/'
