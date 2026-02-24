# Changelog

All notable changes to this project will be documented in this file.

The format is based on Keep a Changelog,
and this project adheres to Semantic Versioning.

---

## [0.2.0] - 2026-02-XX

### Added
- Initial Python refactor structure
- CLI entrypoint
- NSG scanning module
- JSON reporter
- Basic Azure SDK integration

### Changed
- Migrated from shell-based implementation to Python modular architecture

### Removed
- Legacy shell-based scanning scripts

---

## [0.1.0] release Detection Core and Governance Bootstrap foundation - 2026-02-14

### Added
- Add AIS core scanner (RDP/SSH, Storage public access, IAM check)
- Add Terraform governance bootstrap (RG, Log Analytics, Storage, Diagnostics, Policy assignment)
- Establish project structure for future Drift Analyzer and Remediation Engine
