#!/bin/bash 

for f  in `find /home/pradeep/personal/longlog/www-notebooks -type f -name "*.html"`
do
  java -jar /home/pradeep/personal/longlog/bin/htmlcompressor-1.4.3.jar --compress-js --compress-css --nomunge ${f} -o ${f} ;
  gzip -c ${f} > ${f}.gz;
done
rsync -r -a -e "ssh -l pradeep" --delete /home/pradeep/personal/longlog//www-notebooks/ pradeep@pradeepgowda.com:/home/pradeep/web/pradeepgowda.com/www-notebooks
