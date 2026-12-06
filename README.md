# Azure FinOps, BCDR & Observability Automation

[![PowerShell](https://img.shields.io/badge/PowerShell-Automation-5391FE?style=for-the-badge&logo=powershell&logoColor=white)](#)
[![Grafana](https://img.shields.io/badge/Observability-Prometheus_%2B_Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)](#)
[![FinOps](https://img.shields.io/badge/FinOps-Cost_Optimization-00D2FF?style=for-the-badge)](#)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

Production-ready **FinOps**, **Backup & Disaster Recovery (BCDR)**, and **Observability** automation scripts and governance policies for Azure workloads.

## Architecture Overview

```mermaid
flowchart LR
  Workloads[Azure VMs / AKS / DBs / Storage] --> Monitor[Azure Monitor & Log Analytics]
  Monitor --> AppInsights[Application Insights]
  Monitor --> Prom[Prometheus & Grafana]
  Workloads --> Backup[VM / DB / Storage Backup]
  Backup --> DR[DR Failover Testing - RTO / RPO]
  Workloads --> FinOps[FinOps Automation: Right-Sizing, Shutdown, Hot/Cool Tiering]
```

## Repository Structure

```text
azure-finops-bcdr-observability/
├── finops/
│   ├── Invoke-VmRightSizing.ps1     # Identify oversized VMs & recommend SKU
│   └── Set-StorageLifecycle.json    # Hot-to-Cool storage tiering policy
├── bcdr/
│   └── Test-DrFailover.ps1          # RTO/RPO failover validation runbook
├── observability/
│   └── prometheus-scrape.yml        # AKS Prometheus & Grafana config
├── .gitignore
├── LICENSE
└── README.md
```
