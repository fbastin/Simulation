LATEXMK ?= latexmk
PDFLATEX ?= pdflatex

SLIDE_SOURCES := $(wildcard slides/semaine*_slides.tex)
SLIDE_PDFS := $(SLIDE_SOURCES:.tex=.pdf)

.PHONY: all syllabus notes slides clean

all: syllabus notes slides

syllabus:
	cd plan_de_cours && $(PDFLATEX) -interaction=nonstopmode syllabus.tex && $(PDFLATEX) -interaction=nonstopmode syllabus.tex

notes:
	cd notes && $(PDFLATEX) -interaction=nonstopmode main.tex && $(PDFLATEX) -interaction=nonstopmode main.tex

slides: $(SLIDE_PDFS)

slides/%.pdf: slides/%.tex slides/preamble_beamer.tex
	cd slides && $(PDFLATEX) -interaction=nonstopmode $(notdir $<) && $(PDFLATEX) -interaction=nonstopmode $(notdir $<)

clean:
	rm -f plan_de_cours/*.aux plan_de_cours/*.log plan_de_cours/*.out
	rm -f notes/*.aux notes/*.log notes/*.out notes/*.toc
	rm -f slides/*.aux slides/*.log slides/*.nav slides/*.out slides/*.snm slides/*.toc slides/*.vrb
