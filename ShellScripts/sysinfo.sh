#!/bin/bash
# Author: Navya

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Navya | Roll No: 2601201013 | Date: $(date)"
echo "------------------------------------------"

CPU_MODEL=$(system_profiler SPHardwareDataType | awk -F': ' '/Chip:/ {print $2; exit}')
CPU_CORES=$(sysctl -n hw.ncpu)

echo "CPU Model: $CPU_MODEL"
echo "CPU Cores: $CPU_CORES"

echo "------------------------------------------"

TOTAL_MEMORY=$(sysctl -n hw.memsize | awk '{printf "%.1f GB", $1/1024/1024/1024}')
USED_MEMORY=$(top -l 1 -n 0 | awk '/PhysMem:/ {sub(/^PhysMem:[[:space:]]*/, ""); print; exit}')

echo "Total Memory: $TOTAL_MEMORY"
echo "Memory Usage: $USED_MEMORY"

echo "------------------------------------------"
echo "Top 3 Processes by CPU Usage:"
ps -A -o %cpu=,pid=,comm= | sort -nr | head -3

echo "------------------------------------------"
echo "Report generated successfully."
echo "=========================================="
