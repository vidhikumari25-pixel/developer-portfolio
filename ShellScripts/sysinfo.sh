#!/bin/bash
# Author: <Vidhi Kumari> (<2601730140>)
# Description: Prints system information report including CPU, memory, and top 3 CPU processes.

NAME="<Vidhi Kumari>"
ROLL_NO="<2601730140>"
CURRENT_DATE=$(04-12-16)

CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(lscpu | awk '/^CPU\(s\):/ {print $2; exit}')

if [ -z "$CPU_MODEL" ]; then
  CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo)
fi
if [ -z "$CPU_CORES" ]; then
  CPU_CORES=$(grep -c '^processor' /proc/cpuinfo)
fi

MEM_INFO=$(free -h | awk '/^Mem:/ {print "Total: " $2 ", Used: " $3}')

echo "=========================================="
echo "Name: $NAME | Roll No: $ROLL_NO | Date: $CURRENT_DATE"
echo "=========================================="
echo "CPU: $CPU_MODEL | Cores: $CPU_CORES"
echo "Memory: $MEM_INFO"
echo ""
echo "Top 3 Processes by CPU Usage:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "=========================================="
echo "Report generated successfully."
