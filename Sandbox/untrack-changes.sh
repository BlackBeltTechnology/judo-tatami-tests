#!/bin/bash

cd $( dirname "$0" )

if [ $1 == "off" -o -z $1 ]; then
    git update-index --no-assume-unchanged $( git ls-files )
elif [ $1 == "on" ]; then
    git update-index --assume-unchanged $( git ls-files )
fi
