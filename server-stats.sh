#!/bin/bash

CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
FREE_MEMORY=$(top -bn1 | grep "MiB Mem" | awk '{print ($6 / $4) * 100}')
USED_MEMORY=$(top -bn1 | grep "MiB Mem" | awk '{print ($8 / $4) * 100}')
DISK_USED=$(df -h / | awk 'NR==2 {print $5}')
DISK_FREE=$(df -h / | awk 'NR==2 {print ($4 / $2) * 100}')

echo "CPU Usage: ${CPU_USAGE}%  Free Memory: ${FREE_MEMORY}%  Memory Used: ${USED_MEMORY}% Disk Used: $DISK_USED   Disk Free: $DISK_FREE%"


echo "Top 5 CPU-consuming processes:"
ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6

echo ""
echo "Top 5 Memory-consuming processes:"
ps -eo pid,ppid,cmd,%mem --sort=-%mem | head -n 6

