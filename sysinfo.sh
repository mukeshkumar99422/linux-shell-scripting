
#!/bin/bash

echo "===== SYSTEM INFORMATION ====="

echo "Hostname:"
hostname

echo "Current Date and Time:"
date

echo "Logged-in User:"
whoami

echo "Disk Usage:"
df -h /

echo "Memory Usage:"
free -h

echo "Top 5 Processes by Memory:"
ps aux --sort=-%mem | head -n 6
