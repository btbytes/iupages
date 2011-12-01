#include targets.mk
SRCS = $(wildcard *.markdown)
OBJS = $(SRCS:.markdown=.html)
PDFS = $(SRCS:.markdown=.pdf)


%.html : %.markdown
	pandoc $< -f markdown -t html \
		--standalone --smart --variable=homeurl:"http://mypage.iu.edu/~pgowda/"\
		--mathjax=http://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML\
		--title-prefix="Pradeep Gowda" --offline --data-dir=$(HOME)/.pandoc\
		--base-header-level=2 --template=../templates/default.html -o ../www/$@

%.pdf : %.markdown
	markdown2pdf $< 

all: $(OBJS) #$(PDFS)

clean:
	rm ../www/*.html

.PHONY: clean
