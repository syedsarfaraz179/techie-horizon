#!/bin/bash

mkdir -p /tmp/files

for i in {1..5}
do
    touch /tmp/files/file$i.txt
done

echo "Files created successfully."
