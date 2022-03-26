#!/bin/bash

if [ -z $1 ]; then
    echo "1st parameter is required: Path to Judo Designer project"
    exit -1
fi

if [ ! -d "$1" ]; then
    echo "Directory cannot be found: $1"
    exit -1
fi

CURR_DIR=$( cd $( dirname "$0" ) && pwd -P )
NEW_TEST_NAME=$( echo $1 | rev | cut -d'/' -f1 | rev )
TEST_DIR=$CURR_DIR/$NEW_TEST_NAME

if [ -d $TEST_DIR ]; then
    echo -e "Test (or directory) with name $NEW_TEST_NAME already exists:\n$TEST_DIR"
    echo -n "Do you want to override it? [Y/n]: "
    read canOverride
    if [ "$canOverride" == "n" -o "$canOverride" == "N" ]; then
        echo "Aborting import."
        exit -1
    else
        echo "Removing $TEST_DIR..."
        rm -rf $TEST_DIR
    fi
fi

echo "Importing $NEW_TEST_NAME..."
cp -r $1 $CURR_DIR/

if [ -d $TEST_DIR/application ] && [ -d $TEST_DIR/application/frontend ]; then
    echo "Moving frontend directory..."
    mv $TEST_DIR/application/frontend $TEST_DIR/frontend
    echo "Removing application directory..."
    rm -rf $TEST_DIR/application
fi

if [ -f $CURR_DIR/gitignore-template ]; then
    echo "Adding .gitignore to test..."
    cp $CURR_DIR/gitignore-template $TEST_DIR/.gitignore
fi

echo -e "\nImporting $NEW_TEST_NAME finished."
