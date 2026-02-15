# Azure Immune System (AIS)

## Autonomous Governance & Controlled Self-Healing for Azure

### 🛡️ Proactive Security & Compliance Detection for Azure Environments

The Azure Immune System (AIS) is an open-source governance framework designed to detect security misconfigurations and compliance drifts in Azure environments. Release 0.1 focuses on building a structured Detection Core capable of identifying high-risk exposures and generating structured outputs for future remediation automation.

---

## 🎯 Vision

AIS aims to evolve into a controlled self-healing governance framework for Azure, combining:

- Risk-aware remediation
- Infrastructure-as-Code alignment
- Git-based rollback
- Full auditability

This repository represents the foundational Detection Core of that vision.

---

## ✨ Current Capabilities (Release 0.1)

- Detection of selected high-risk misconfigurations
- Risk classification (Low / Medium / High)
- Structured output (JSON-ready)
- Modular scanning engine

No automatic remediation is performed in this release.

---

## 🚀 Getting Started

### Prerequisites

- Azure CLI installed and authenticated (`az login`)
- Reader access to Azure subscription

### Run the Scanner

```bash
git clone https://github.com/rafaelguedes/azure-immune-system.git
cd azure-immune-system
chmod +x ./core/ais-scan.sh
./core/ais-scan.sh
```

## 🏗️ Architecture (Release 0.1)

AIS currently operates as a modular scanning engine:

- Scan Azure environment
- Detect security and compliance deviations
- Classify risk
- Generate structured output for remediation planning

Future releases will introduce drift analysis, remediation suggestion, and controlled automation.

---

## 🗺️ Roadmap

- **0.1 – Detection Core (Current)**
- **0.2 – Drift Analyzer**
- **0.3 – Remediation Suggestion Engine**
- **0.4 – Controlled Self-Healing Agent**

---

## ⚖️ Disclaimer

AIS is a governance support tool. It does not replace Azure native security services and does not automatically modify resources in Release 0.1.

---

## 🤝 Contributing

We love your input! We want to make contributing to AIS as easy and transparent as possible, whether it's:

- Reporting a bug
- Discussing the current state of the code
- Submitting a fix
- Proposing new features
- Becoming a maintainer

## Our Development Process

We use GitHub to host code, to track issues and feature requests, as well as accept pull requests.

1. Fork the repo and create your branch from `main`.
2. If you've added code that should be tested, add tests.
3. If you've changed APIs, update the documentation.
4. Ensure the test suite passes.
5. Make sure your code lints.
6. Issue that pull request!

## Any questions?

Feel free to open an issue or contact the maintainers.
