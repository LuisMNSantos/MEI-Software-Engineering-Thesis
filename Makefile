.PHONY: tese_luis_santos.pdf all clean

all: tese_luis_santos.pdf

tese_luis_santos.pdf: tese_luis_santos.tex
	latexmk -r latexmk.rc -outdir=build -auxdir=build  -pdf -pdflatex="pdflatex -interaction=nonstopmode" -use-make tese_luis_santos.tex
	@-mv ./build/tese_luis_santos.pdf ./ 2>/dev/null  

clean:
	latexmk -r latexmk.rc -outdir=build -auxdir=build -C

clean-all:
	@-rm -Rf `biber --cache` # might return error if files do not exist; this will not work in windows...
	@-rm -rf ./build 2>/dev/null # might return error if files do not exist; this will not work in windows...
