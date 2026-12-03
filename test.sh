#!/bin/sh 
set -eu 
test -s index.html 
grep -q 'FAMM CI Lab' index.html 
echo 'Validation passed' 
