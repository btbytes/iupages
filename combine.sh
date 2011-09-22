#!/bin/bash 

mkdir -p pdf
echo "" > ./pdf/all.markdown
grep -v "^%" ./src/introduction.markdown >> ./pdf/all.markdown
grep -v "^%" ./src/installation.markdown >> ./pdf/all.markdown
grep -v "^%" ./src/editors.markdown  >> ./pdf/all.markdown
pandoc -f markdown -t context ./pdf/all.markdown --standalone --chapters  -o ./pdf/all.tex 
texexec --purge --pdf ./pdf/all.tex
