#!/bin/bash

rm ./PlaywrightTests.md

for file in $(find ./models -type f -name '*.spec.ts');
do
  grep -n -E '(test|describe)\(' "$file" | sed -n -e "s/.*test('\([^']*\)'.*/* \1/p" -e "s/.*describe('\([^']*\)'.*/### \1/p" >> ./PlaywrightTests.md
done
