#!/bin/bash

DISK=$(df -h / | awk 'NR==2 {gsub("%",""); print $5}')

if [ "$DISK" -gt 80 ]
then
    echo "Disk Usage is $DISK%" | mail -s "Disk Alert" syedsarfarzcloud@gmail.com
fi
