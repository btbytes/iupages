html:	
	mkdir -p build www
	cd src; make
	cp -r src/* www/
	find www -type f | grep -e "Makefile" -e "markdown$$" -e "~" -e "less$$" -e "dummy.html" -e "targets.mk" | xargs -I {} rm {}

compress: 
	cd www; find . -type f -name "*.html" | xargs -I {} java -jar ../bin/htmlcompressor-1.4.3.jar --compress-js --compress-css --preserve-line-breaks --nomunge {} -o {}
	./compress.sh

publish: all compress 
	rsync -r -a -e "ssh -l pradeep" --delete ./www/ pgowda@mercury.uits.indiana.edu:/fs/pgowda/www

all: html

sync:
	hg pull -u
	hg commit -m "work in progress"
	hg push

.PHONY: sync
