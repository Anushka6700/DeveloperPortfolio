#!/bin/bash

# Author: Anushka Khatana

echo "=================================="
echo "       SYSTEM INFORMATION"
echo "=================================="
echo "Name: Anushka Khatana"
echo "Roll Number: 2601730432"
echo "Date: $(date)"
echo

echo "CPU Information:"
lscpu | grep "Model name" | head -1
echo "CPU Cores: $(nproc)"
echo

echo "Memory Information:"
free -h | awk '/Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'
echo

echo "Top 3 Processes by CPU Usage:"
ps aux --sort=-%cpu | head -4
echo

echo "Report generated successfully."
