#!/bin/bash
#date: 02/07/2026
#purpose: To check error.txt fiel 


clear
if [ -e /sarfaraz/scripts/error.txt ]
then
echo "File exist"
else
echo "File does not exist"
fi
