#!/bin/bash
# Author: Navya

echo "=========================================="
echo "Name: Navya | Roll No: 2601201013 | Date: $(date)"
echo "=========================================="
echo "CPU Model: $(lscpu | grep 'Model name' | sed 's/Model name:[ ]*//')"
echo "CPU Cores: $(lscpu | grep '^CPU(s):' | awk '{print $2}')"
echo "------------------------------------------"
echo "Memory:"
free -h | awk '/^Mem:/ {print "Total: " $2 "  Used: " $3}'
echo "------------------------------------------"
echo "Top 3 processes by CPU:"
ps aux --sort=-%cpu | head -4
echo "=========================================="
echo "Report generated successfully"
