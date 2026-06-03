#!/bin/bash

echo "===== SYSTEM HEALTH CHECK ====="

echo ""
echo "DATE:"
date

echo ""
echo "UPTIME:"
uptime

echo ""
echo "MEMORY USAGE:"
free -h

echo ""
echo "DISK USAGE:"
df -h

echo ""
echo "TOP RUNNING PROCESSES:"
ps aux --sort=-%mem | head
