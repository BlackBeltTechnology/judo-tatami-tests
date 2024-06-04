#!/bin/bash

echo "We are working on it..."

rm ./PlaywrightTests.md

for file in $(find ./models -type f -name '*.spec.ts');
do
  grep -n -E '(test|describe|skip)\(' "$file" | sed -n -e "s/.*test('\([^']*\)'.*/* \1/p" -e "s/.*describe('\([^']*\)'.*/### \1/p" -e "s/.*skip('\([^']*\)'.*/* \1 (skipped)/p"  >> ./PlaywrightTests.md
done

echo "Done is done (PlaywrightTests.md is created)"
