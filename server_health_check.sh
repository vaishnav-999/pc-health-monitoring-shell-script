#!/bin/bash

echo "Ubuntu WSL - PC Health Check"
echo "------------------------------------"
echo "Date: $(date)"
echo

echo "Operating System:"
lsb_release -d
echo

echo "Kernel Version:"
uname -r
echo

echo "Uptime:"
uptime -p
echo

echo "Memory Usage:"
free -h
echo

echo "Top 5 Memory Consuming Processes:"
ps aux --sort=-%mem | head -n 6
echo

echo "CPU Usage:"
top -bn1 | grep "Cpu(s)"
echo

echo "Top 5 CPU Consuming Processes:"
ps aux --sort=-%cpu | head -n 6
echo

disk_usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
echo "Disk Health Status:"
if [ "$disk_usage" -gt 80 ]; then
    echo "Warning: Disk usage is high - ${disk_usage}% used"
else
    echo "Healthy: Disk usage is normal - ${disk_usage}% used"
fi

echo "Disk Usage:"
df -h /
echo

echo "Health check completed successfully."
