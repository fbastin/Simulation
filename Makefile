# Makefile du cours IFT 3245 -- Simulation et modèles
# Les PDF compilés vont dans pdf/, comme pour les autres cours (SP_Introduction).

SLIDES_DIR = slides
NOTES_DIR = notes
SYLLABUS_DIR = plan_de_cours
PDF_DIR = pdf

PDFLATEX = pdflatex -interaction=nonstopmode -halt-on-error

SLIDE_SOURCES := $(sort $(wildcard $(SLIDES_DIR)/[0-9][0-9]_*.tex))
SLIDE_PDFS := $(patsubst $(SLIDES_DIR)/%.tex,$(PDF_DIR)/%.pdf,$(SLIDE_SOURCES))
NOTES_SOURCES := $(wildcard $(NOTES_DIR)/*.tex)

.PHONY: all slides notes syllabus clean help

all: syllabus notes slides

slides: $(SLIDE_PDFS)

notes: $(PDF_DIR)/notes_de_cours.pdf

syllabus: $(PDF_DIR)/plan_de_cours.pdf

# Deux passes : table des matières et navigation de Beamer
$(PDF_DIR)/%.pdf: $(SLIDES_DIR)/%.tex $(SLIDES_DIR)/preamble_beamer.tex
	@mkdir -p $(PDF_DIR)
	cd $(SLIDES_DIR) && $(PDFLATEX) $*.tex > /dev/null && $(PDFLATEX) $*.tex > /dev/null
	mv $(SLIDES_DIR)/$*.pdf $@

$(PDF_DIR)/notes_de_cours.pdf: $(NOTES_SOURCES)
	@mkdir -p $(PDF_DIR)
	cd $(NOTES_DIR) && $(PDFLATEX) main.tex > /dev/null && $(PDFLATEX) main.tex > /dev/null
	mv $(NOTES_DIR)/main.pdf $@

$(PDF_DIR)/plan_de_cours.pdf: $(SYLLABUS_DIR)/syllabus.tex
	@mkdir -p $(PDF_DIR)
	cd $(SYLLABUS_DIR) && $(PDFLATEX) syllabus.tex > /dev/null && $(PDFLATEX) syllabus.tex > /dev/null
	mv $(SYLLABUS_DIR)/syllabus.pdf $@

clean:
	@echo "Nettoyage des fichiers intermédiaires LaTeX..."
	@rm -f $(SLIDES_DIR)/*.aux $(SLIDES_DIR)/*.log $(SLIDES_DIR)/*.nav $(SLIDES_DIR)/*.out \
	       $(SLIDES_DIR)/*.snm $(SLIDES_DIR)/*.toc $(SLIDES_DIR)/*.vrb $(SLIDES_DIR)/*.pdf
	@rm -f $(NOTES_DIR)/*.aux $(NOTES_DIR)/*.log $(NOTES_DIR)/*.out $(NOTES_DIR)/*.toc $(NOTES_DIR)/*.pdf
	@rm -f $(SYLLABUS_DIR)/*.aux $(SYLLABUS_DIR)/*.log $(SYLLABUS_DIR)/*.out $(SYLLABUS_DIR)/*.pdf

help:
	@echo "Cours IFT 3245 -- Simulation et modèles"
	@echo "  make all       - plan de cours, notes et toutes les présentations (dans pdf/)"
	@echo "  make slides    - les 16 présentations Beamer"
	@echo "  make notes     - le livre des notes de cours"
	@echo "  make syllabus  - le plan de cours"
	@echo "  make clean     - supprime les fichiers intermédiaires"
