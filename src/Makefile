#include targets.mk
SRCS = $(wildcard *.markdown)
OBJS = $(SRCS:.markdown=.html)
PDFS = $(SRCS:.markdown=.pdf)


%.html : %.markdown
	pandoc $< -f markdown -t html \
		--standalone --html5 --smart --variable=homeurl:"http://mypage.iu.edu/~pgowda/"\
		--mathjax=http://cdn.mathjax.org/mathjax/latest/MathJax.js?config=TeX-AMS-MML_HTMLorMML\
		--title-prefix="Pradeep Gowda" --offline --data-dir=$(HOME)/.pandoc\
		--template=$(HOME)/.pandoc/templates/html.template\
		--base-header-level=2  --include-in-header=style.css\
		-o ../www/$@

%.pdf : %.markdown
	markdown2pdf $< 

all: $(OBJS) #$(PDFS)

clean:
	rm ../www/*.html

.PHONY: clean
