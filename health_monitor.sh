#!/bin/bash

#######################################################################
# Script Name    : health_monitor.sh
# Description    : Monitors Disk, CPU, and RAM usage. Sends alerts to Slack.
# Author         : Bhavesh
# Version        : V1
#######################################################################

# --- Configuration ---
# Thresholds (percentage)
# I set these low (10%) for testing so you trigger an alert immediately.
# Change them back to 80 or 90 later!
DISK_THRESHOLD=10 
CPU_THRESHOLD=10
RAM_THRESHOLD=10

# YOUR Slack Webhook URL
SLACK_WEBHOOK_URL="https://hooks.slack.com/services/YOUR_WORKSPACE/YOUR_KEY"

# Server Name
SERVER_NAME=$(hostname)

# --- Functions ---

# Function to send a message to Slack
send_slack_alert() {
    local message="$1"
    # Sending a JSON payload using curl
    curl -X POST -H 'Content-type: application/json' \
        --data "{\"text\": \"🚨 *Critical Alert on $SERVER_NAME* 🚨\n$message\"}" \
        "$SLACK_WEBHOOK_URL" > /dev/null 2>&1
}

# --- Main Logic ---

# 1. Check Disk Usage
# df -h gives disk info. grep / filters for root. awk prints the 5th col (percentage). sed removes the '%' sign.
DISK_USAGE=$(df / | grep / | awk '{ print $5 }' | sed 's/%//g')

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
    send_slack_alert "High Disk Usage Detected: ${DISK_USAGE}% (Threshold: ${DISK_THRESHOLD}%)"
    echo "Alert sent for Disk Usage."
fi

# 2. Check CPU Usage
# top command is heavy. 'uptime' gives load average. 
# awk prints the 15-min load average.
CPU_LOAD=$(top -bn1 | grep "Cpu(s)" | awk '{print $2 + $4}') 
# Note: For simple percentage, we used top. ${CPU_LOAD%.*} converts float to int for comparison
CPU_INT=${CPU_LOAD%.*}

if [ "$CPU_INT" -gt "$CPU_THRESHOLD" ]; then
    send_slack_alert "High CPU Usage Detected: ${CPU_LOAD}% (Threshold: ${CPU_THRESHOLD}%)"
    echo "Alert sent for CPU Usage."
fi

# 3. Check RAM Usage
# free command gives memory info. awk calculates percentage used.
RAM_USAGE=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
RAM_INT=${RAM_USAGE%.*}

if [ "$RAM_INT" -gt "$RAM_THRESHOLD" ]; then
    send_slack_alert "High Memory Usage Detected: ${RAM_INT}% (Threshold: ${RAM_THRESHOLD}%)"
    echo "Alert sent for RAM Usage."
fi

echo "System check complete."
