#include targets.mk
SRCS = $(wildcard *.markdown)
OBJS = $(SRCS:.markdown=.html)
PDFS = $(SRCS:.markdown=.pdf)


%.html : %.markdown
	pandoc $< -f markdown -t html \
		--standalone --smart --variable=homeurl:"http://cs.iupui.edu/~pgowda/"\
		--mathjax=http://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML\
		--self-contained --data-dir=$(HOME)/.pandoc\
		--template=../templates/plain.html --css=aal.css -o ../www/$@

notes.html : notes.markdown
	pandoc $< -f markdown -t html \
		--standalone --smart --variable=homeurl:"http://cs.iupui.edu/~pgowda/" --toc\
		--mathjax=http://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML\
		--offline --data-dir=$(HOME)/.pandoc\
		--template=../templates/plain.html --css=aal.css -o ../www/$@



%.pdf : %.markdown
	markdown2pdf $< 

all: $(OBJS) notes.html

clean:
	rm ../www/*.html

.PHONY: clean
