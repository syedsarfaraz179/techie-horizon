#!/bin/bash

FILE="/tmp/sample.txt"

head -n -3 "$FILE" > temp.txt
mv temp.txt "$FILE"

echo "Last 3 lines deleted."
