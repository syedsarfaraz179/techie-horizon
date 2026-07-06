#!/bin/bash
#date: 2/7/26
#purpose: This script is for rename the file/directory.

echo
echo please enter the file you want to RENAME
read oldname
echo 
echo please enter the new file name
read newname
echo 
mv $oldname $newname
echo your file name was successfully changed as $newname
