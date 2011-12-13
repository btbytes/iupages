html:	
	mkdir -p www
	cd src; make all
	cp -r src/* www/
	find www -type f | grep -e "Makefile" -e "markdown$$" -e "~" -e "less$$" -e "dummy.html" -e "targets.mk" | xargs -I {} rm {}

compress: 
	cd www; find . -type f -name "*.html" | xargs -I {} java -jar ../bin/htmlcompressor-1.4.3.jar --compress-js --compress-css --nomunge {} -o {}
	./compress.sh

publish: all compress 
	rsync -r -a --delete -e "ssh -l pradeep" --delete ./www/ pgowda@pegasus.cs.iupui.edu:~/public_html

all: html

sync:
	hg pull -u
	hg commit -m "work in progress"
	hg push

clean:
	rm -rf ./www
	rm *~
	rm ./src/*~
	

.PHONY: sync
