#!/bin/bash
########################
#Author : Aniket Kailas Gopale
#Date : 15 Feb 2026
#output to be displayed by this script - Node Health 
#Version : 1.0
#exits the script if any error

set -e
#for pipeline to check all 

set -o pipefail

#threshold 
Disk_Threshold=80
Mem_Threshold=70
CPU_Threshold=70

LOG_FILE=monitor.log

echo " Sysytem monitoring report "
echo " Date=$(date)"
echo " -------------------------- "

# To monitor disk usage and display warnings beyond a defined threshold

Disk_Usage=$(df -h / | awk 'NR==2{print $5}' | tr -d '%')
echo "Disk_Usage=${Disk_Usage}%"
 
if [ "$Disk_Usage" -gt "$Disk_Threshold" ]; then
        echo "ALERT: Disk usage exceeded threshold!" | tee -a $LOG_FILE
fi

#To Monitor memory usage and alert when usage is high
Mem_Usage=$(free | awk '/Mem:/ {printf("%.0f\n", ($3)/$2 * 100)}')

echo "Memory Usage: ${Mem_Usage}%"

if [ "$Mem_Usage" -gt "$Mem_Threidifshold" ]; then
        echo "ALERT: Memory usage exceeded threshold!" | tee -a $LOG_FILE
fi

#To check CPU Utilization of server
CPU_USAGE=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}' | cut -d. -f1)

echo "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -gt "$CPU_Threshold" ]; then
        echo "ALERT: CPU usage exceeded threshold!" | tee -a $LOG_FILE
fi

### TOP PROCESSES ###
echo "-------------------------------------"
echo "Top 5 CPU Consuming Processes:"
ps aux --sort=-%cpu | head -6

echo "-------------------------------------"
echo "Top 5 Memory Consuming Processes:"
ps aux --sort=-%mem | head -6

echo "===== Monitoring Completed *****"
