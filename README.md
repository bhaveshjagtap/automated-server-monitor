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
git clone [https://github.com/yourusername/automated-server-monitor.git](https://github.com/yourusername/automated-server-monitor.git)
cd automated-server-monitor

**2. Make the script executable**
chmod +x monitor.sh

