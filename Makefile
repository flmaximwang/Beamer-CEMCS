TEXINPUTS := ./sty/:$(TEXINPUTS)
export TEXINPUTS

.PHONY: all clean

all: demo_16-9.pdf demo_4-3.pdf

demo_16-9.pdf: sty/beamerthemeCEMCS.sty demo_16-9.tex demo.bib
	xelatex -interaction=nonstopmode demo_16-9.tex
	bibtex demo_16-9
	xelatex -interaction=nonstopmode demo_16-9.tex
	xelatex -interaction=nonstopmode demo_16-9.tex

demo_4-3.pdf: sty/beamerthemeCEMCS.sty demo_4-3.tex demo.bib
	xelatex -interaction=nonstopmode demo_4-3.tex
	bibtex demo_4-3
	xelatex -interaction=nonstopmode demo_4-3.tex
	xelatex -interaction=nonstopmode demo_4-3.tex

clean:
	rm -f *.aux *.log *.nav *.out *.snm *.toc *.vrb *.pdf *.bbl *.blg
