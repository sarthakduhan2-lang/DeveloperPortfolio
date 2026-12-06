#!/usr/bin/env bash
# Author: Sarthak Duhan (Roll No: 2601630024)

echo "=========================================="
echo "System Report | Sarthak Duhan | Roll: 2601630024 | Date: $(date)"
echo "=========================================="
echo "CPU: $(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}') ($(nproc) cores)"
echo "$(free -h | awk '/^Mem:/ {print "Memory: Total=" $2 ", Used=" $3}')"
echo "Top 3 Processes by CPU:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4
echo "Report generated successfully."
