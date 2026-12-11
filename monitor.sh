
#!/bin/bash

while true
do
    clear

    echo "=================================================================="
    echo "          SYSTEM MONITOR"
    echo "=================================================================="

    # CPU Usage
    echo ""
    echo "CPU USAGE:"
    read cpu user nice system idle rest < /proc/stat
    total1=$((user + nice + system + idle))
    sleep 1
    read cpu user nice system idle rest < /proc/stat
    total2=$((user + nice + system + idle))

    usage=$((100 * (total2 - total1 - (idle - idle)) / (total2 - total1)))
    echo "CPU Usage: $usage%"

    # RAM Usage
    echo ""
    echo "RAM USAGE:"
    free -h

    # Disk Usage
    echo ""
    echo "DISK USAGE:"
    df -h /

    # Top 5 Memory Consuming Processes
    echo ""
    echo "TOP 5 MEMORY CONSUMING PROCESSES:"
    ps aux --sort=-%mem | head -n 6

    echo ""
    echo "Refreshing in 5 seconds..."

    sleep 5
done
