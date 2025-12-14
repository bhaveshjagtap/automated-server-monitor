# Server Health Monitor & Alerting System

## Overview
This automated Shell script monitors critical system resources (Disk, CPU, RAM) on Linux servers. It integrates with the Slack API to provide real-time alerts to DevOps teams, ensuring high availability and rapid incident response.

## Features
- **Real-time Monitoring:** Checks usage metrics every 5 minutes via Cron.
- **API Integration:** Uses `curl` to send JSON payloads to Slack Webhooks.
- **Resource Efficiency:** Lightweight logic using `awk`, `sed`, and `top`.

## Usage
1. Clone the repository.
2. Update the `SLACK_WEBHOOK_URL` in `health_monitor.sh`.
3. Make executable: `chmod +x health_monitor.sh`.
4. Run manually or schedule via Crontab.
