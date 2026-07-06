#!/bin/bash

CPU=$(top -bn1 | grep "Cpu(s)" | awk '{print int($2+$4)}')

if [ "$CPU" -gt 80 ]
then
    echo "CPU Usage is $CPU%" | mail -s "CPU Alert" syedsarfarazcloud@gmail.com
fi
