# wazuh-suricata-soc-rpi5
Manual deployment, rule tuning, and pipeline engineering of a Wazuh SIEM and Suricata NIDS stack on a Raspberry Pi 5.


# 🛡️ Autonomous Edge SOC: Wazuh & Suricata on Raspberry Pi 5

![Build Status](https://img.shields.io/badge/Status-Operational-brightgreen)
![Platform](https://img.shields.io/badge/Hardware-Raspberry_Pi_5-C51A4A)
![Stack](https://img.shields.io/badge/SIEM-Wazuh-blue)
![Stack](https://img.shields.io/badge/NIDS-Suricata-red)

## 📖 Project Overview
This project demonstrates the manual engineering, deployment, and tuning of a complete Security Operations Center (SOC) stack on an edge computing device. By integrating Suricata (NIDS) with a distributed Wazuh architecture, I built a pipeline that detects network anomalies, normalizes the data, and visualizes threats in real-time.

Unlike automated script installations, this project was built component-by-component to deeply understand Linux data flows, SIEM rule logic, and secure API communications.



---

## 🏗️ Architecture & Core Components
* **Hardware:** Raspberry Pi 5 (8GB RAM) acting as a single-node security cluster.
* **Sensor (NIDS):** Suricata, configured for Deep Packet Inspection (DPI) on the network interface.
* **Analysis Engine (SIEM):** Wazuh (Indexer, Manager, and Dashboard).
* **Security:** Manually generated SSL/TLS CA certificates to ensure encrypted node-to-node communication.

---

## 🛠️ Engineering Challenges & Technical Solutions

Building this stack required solving several critical bottlenecks at the OS, Network, and Application layers.

### 1. The Linux Permission Bottleneck (Bridging the Gap)
* **The Problem:** Suricata runs as `root` and writes logs to `/var/log/suricata/eve.json`. The Wazuh log collector service (running as the `wazuh` user) was throwing `Permission denied (13)` errors, resulting in a silent SIEM.
* **The Solution:** Engineered a secure bridge by modifying Linux ACLs and file ownership, granting the SIEM read-only access without compromising the root structure.
  ```bash
  sudo chown root:wazuh /var/log/suricata/eve.json
  sudo chmod 640 /var/log/suricata/eve.json
