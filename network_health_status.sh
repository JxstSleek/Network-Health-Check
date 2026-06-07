#!/bin/bash

# ==========================================
# Network Health Check Script
# File: network_health_check.sh
# ==========================================

REPORT_FILE="network_report.txt"

# Clear old report
echo "===================================" > $REPORT_FILE
echo "     NETWORK HEALTH REPORT         " >> $REPORT_FILE
echo "===================================" >> $REPORT_FILE
echo "" >> $REPORT_FILE

# 1. Display Server Information
echo "1. SERVER INFORMATION" | tee -a $REPORT_FILE
echo "Hostname      : $(hostname)" | tee -a $REPORT_FILE
echo "Current User  : $(whoami)" | tee -a $REPORT_FILE
echo "Date & Time   : $(date)" | tee -a $REPORT_FILE
echo "" | tee -a $REPORT_FILE

# 2. Display Network Information
echo "2. NETWORK INFORMATION" | tee -a $REPORT_FILE

IP_ADDRESS=$(hostname -I | awk '{print $1}')
GATEWAY=$(ip route | grep default | awk '{print $3}')
DNS_SERVER=$(grep "nameserver" /etc/resolv.conf | awk '{print $2}' | head -n 1)

echo "IP Address     : $IP_ADDRESS" | tee -a $REPORT_FILE
echo "Default Gateway: $GATEWAY" | tee -a $REPORT_FILE
echo "DNS Server     : $DNS_SERVER" | tee -a $REPORT_FILE
echo "" | tee -a $REPORT_FILE

# 3. Check Internet Connectivity
echo "3. INTERNET CONNECTIVITY CHECK" | tee -a $REPORT_FILE

ping -c 2 8.8.8.8 > /dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "Internet Connectivity: UP" | tee -a $REPORT_FILE
else
    echo "Internet Connectivity: DOWN" | tee -a $REPORT_FILE
fi

echo "" | tee -a $REPORT_FILE

# 4. Check DNS Resolution
echo "4. DNS RESOLUTION CHECK" | tee -a $REPORT_FILE

nslookup google.com > /dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "DNS Resolution: WORKING" | tee -a $REPORT_FILE
else
    echo "DNS Resolution: FAILED" | tee -a $REPORT_FILE
fi

echo "" | tee -a $REPORT_FILE

# 5. Check Website Availability
echo "5. WEBSITE AVAILABILITY CHECK" | tee -a $REPORT_FILE

WEBSITES=("google.com" "github.com" "amazon.com")

for site in "${WEBSITES[@]}"
do
    ping -c 2 $site > /dev/null 2>&1

    if [ $? -eq 0 ]; then
        echo "$site : UP" | tee -a $REPORT_FILE
    else
        echo "$site : DOWN" | tee -a $REPORT_FILE
    fi
done

echo "" | tee -a $REPORT_FILE
echo "Report saved to $REPORT_FILE"