import sys
from src.azure_client import AzureClient
from src.scanner import AISScanner
from src.reporters.json_reporter import JSONReporter


def main():
    print("====================================================")
    print("   Azure Immune System (AIS) - Core Scanner v0.2  ")
    print("====================================================")

    azure_client = AzureClient()

    if not azure_client.check_login():
        print("[ERROR] Not logged into Azure CLI. Please run 'az login'.")
        sys.exit(1)

    subscription_name = azure_client.get_subscription_name()
    print(f"[INFO] Target Subscription: {subscription_name}")
    print("----------------------------------------------------")

    scanner = AISScanner(azure_client)
    scanner.scan_nsg()

    report = scanner.generate_report(subscription_name)

    reporter = JSONReporter()
    reporter.save(report)

    print("----------------------------------------------------")
    print("[SUCCESS] Scan completed.")
    print(f"- Risk Score: {report['risk_score']}")
    print(f"- Findings: {report['findings_count']}")
    print("- Report generated: ais_scan_report.json")
    print("====================================================")


if __name__ == "__main__":
    main()