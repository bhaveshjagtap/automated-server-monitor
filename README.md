# Automated Server Health Monitor 🚀

![Shell Script](https://img.shields.io/badge/Language-Bash-4EAA25?style=for-the-badge&logo=gnu-bash&logoColor=white)
![Linux](https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Slack Integration](https://img.shields.io/badge/Integration-Slack_API-4A154B?style=for-the-badge&logo=slack&logoColor=white)

A lightweight, automated system administration tool designed to monitor critical Linux server metrics (CPU, Memory, and Disk usage) and deliver real-time threshold alerts directly to a Slack channel. 

This project demonstrates core Cloud/DevOps practices, including proactive infrastructure monitoring, API integration, and task automation.

## ✨ Features

* **Resource Monitoring:** Continuously tracks CPU utilization, RAM consumption, and Disk space availability.
* **Automated Alerting:** Integrates with Slack Webhooks to instantly notify administrators when resources cross critical thresholds.
* **Zero-Dependency:** Written entirely in Bash, requiring no heavy external agents or third-party monitoring software.
* **Set-and-Forget Automation:** Fully automated via `cron` for continuous background execution.

## 🛠️ Prerequisites

* A Linux-based operating system (Ubuntu, CentOS, Debian, etc.)
* Basic command-line utilities (`awk`, `grep`, `df`, `free`, `top`)
* A Slack Workspace with an Incoming Webhook URL. [Learn how to create one here](https://api.slack.com/messaging/webhooks).

## 🚀 Installation & Setup

**1. Clone the repository**
```bash
git clone https://github.com/bhaveshjagtap/automated-server-monitor.git
cd automated-server-monitor
```

**2. Make the script executable**
```bash
chmod +x monitor.sh
```

**3. Configure the script**
Open `monitor.sh` in your preferred text editor (e.g., `nano` or `vim`) and update the configuration variables:
```bash
# Slack Webhook URL
SLACK_WEBHOOK_URL="https://hooks.slack.com/services/YOUR/WEBHOOK/URL"

# Alert Thresholds (Percentages)
CPU_THRESHOLD=85
MEM_THRESHOLD=90
DISK_THRESHOLD=90
```

## ⚙️ Automation (Cron Setup)

To run the script automatically at regular intervals, add it to your server's crontab.

1. Open the crontab editor:
```bash
crontab -e
```

2. Add the following line to run the monitor every 5 minutes:
```bash
*/5 * * * * /path/to/automated-server-monitor/monitor.sh >> /var/log/server-monitor.log 2>&1
```

## 🧪 Testing

To trigger a manual test and ensure your Slack integration is working properly, simply execute the script from the terminal:

```bash
./monitor.sh
```
Check your designated Slack channel for the system health report.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome! Feel free to check the [issues page](https://github.com/bhaveshjagtap/automated-server-monitor/issues).
