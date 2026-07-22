TEXINPUTS := ./sty/:$(TEXINPUTS)
export TEXINPUTS

.PHONY: all clean

all: demo/demo.pdf

demo/demo.pdf: sty/beamerthemeCEMCS.sty demo/demo.tex
	xelatex -output-directory=demo -interaction=nonstopmode demo/demo.tex
	xelatex -output-directory=demo -interaction=nonstopmode demo/demo.tex

clean:
	rm -f demo/*.aux demo/*.log demo/*.nav demo/*.out demo/*.snm demo/*.toc demo/*.vrb demo/*.pdf
