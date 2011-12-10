#include targets.mk
SRCS = $(wildcard *.markdown)
OBJS = $(SRCS:.markdown=.html)
PDFS = $(SRCS:.markdown=.pdf)


%.html : %.markdown
	pandoc $< -f markdown -t html \
		--standalone --smart --variable=homeurl:"http://cs.iupui.edu/~pgowda/"\
		--mathjax=http://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML\
		--title-prefix="Pradeep Gowda" --offline --data-dir=$(HOME)/.pandoc\
		--template=../templates/plain.html --css=aal.css -o ../www/$@

papers.html : papers.markdown
	pandoc $< -f markdown -t html \
		--standalone --smart --variable=homeurl:"http://cs.iupui.edu/~pgowda/" --toc\
		--mathjax=http://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML\
		--title-prefix="Pradeep Gowda" --offline --data-dir=$(HOME)/.pandoc\
		--template=../templates/plain.html --css=aal.css -o ../www/$@



%.pdf : %.markdown
	markdown2pdf $< 

all: $(OBJS) papers.html

clean:
	rm ../www/*.html

.PHONY: clean
