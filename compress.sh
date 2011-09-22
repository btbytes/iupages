#!/bin/bash

for f  in `find www -type f -name "*.html"`; do gzip -c ${f} > ${f}.gz; done
for f  in `find www -type f -name "*.css"`; do gzip -c ${f} > ${f}.gz; done
