#!/bin/bash

DIR="/tmp/testdir"

if [ -d "$DIR" ]
then
    echo "Directory already exists."
else
    mkdir -p "$DIR"
    echo "Directory created."
fi
