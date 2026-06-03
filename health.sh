#!/bin/bash

DATE=$(date)

echo "================================="
echo "Server Health Report - $DATE"
echo "================================="

echo ""
echo "CPU Usage:"
top -bn1 | grep "Cpu"

echo ""
echo "Memory Usage:"
free -h

echo ""
echo "Disk Usage:"
df -h

echo ""
echo "Top 5 Memory Consuming Processes:"
ps aux --sort=-%mem | head -6

echo ""
echo "================================="
