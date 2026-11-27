
#!/bin/bash

FILE=$1

echo "===== LOG REPORT ====="

echo "Total Requests:"
wc -l < "$FILE"

echo "404 Errors:"
awk '$9 == 404 {count++} END {print count+0}' "$FILE"

echo "Top 3 IP Addresses:"
awk '{print $1}' "$FILE" | sort | uniq -c | sort -nr | head -n 3
