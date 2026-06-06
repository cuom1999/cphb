TEXMFVAR ?= /tmp/texmf-var
LATEX = env TEXMFVAR=$(TEXMFVAR) lualatex -interaction=nonstopmode

.PHONY: all clean

all: book.pdf

book.pdf: book.tex preface.tex list.tex chapter*.tex
	$(LATEX) book.tex
	makeindex book.idx
	$(LATEX) book.tex
	$(LATEX) book.tex

clean:
	rm -f *.aux *.idx *.ilg *.ind *.log *.out *.toc
