#!/bin/bash
# Author: Aarush Sharma, 2601730129
echo "System Information Report"
echo "Name: Aarush Sharma"
echo "Roll Number: 2601730129"
echo "Date: $(date)"
echo ""
echo "CPU:"
lscpu | grep -E "Model name|CPU\(s\):"
echo ""
echo "Memory:"
free -h | awk 'NR==1 || NR==2 {print $1, $2, $3}'
echo ""
echo "Top 3 Processes by CPU:"
ps aux --sort=-%cpu | head -4
echo ""
echo "Report generated successfully"
