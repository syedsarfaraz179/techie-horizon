#!/bin/bash

MEM=$(free | awk '/Mem/ {printf("%.0f"), $3/$2 * 100}')

if [ "$MEM" -gt 80 ]
then
    echo "Memory Usage is $MEM%" | mail -s "Memory Alert" your_email@example.com
fi
