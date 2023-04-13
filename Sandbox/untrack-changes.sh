#!/bin/bash

cd $( dirname "$0" )

if [ "$1" == "off" ]; then
    git update-index --no-assume-unchanged $( git ls-files )
else
    git update-index --assume-unchanged $( git ls-files )
fi
