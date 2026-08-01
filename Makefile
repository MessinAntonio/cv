all:
	latexmk -pdf cv_it.tex
	latexmk -pdf cv_en.tex

clean:
	latexmk -c cv_it.tex
	latexmk -c cv_en.tex

cleanall:
	latexmk -C