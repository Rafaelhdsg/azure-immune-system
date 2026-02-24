from datetime import datetime


class AISScanner:

    def __init__(self, azure_client):
        self.azure_client = azure_client
        self.risk_score = 0
        self.findings = []

    def add_finding(self, severity, description, details, remediation, score_impact):
        self.findings.append({
            "severity": severity,
            "description": description,
            "details": details,
            "remediation": remediation
        })
        self.risk_score += score_impact

    def scan_nsg(self):
        nsgs = self.azure_client.list_all_nsgs()

        for nsg in nsgs:
            rg = nsg["resourceGroup"]
            nsg_name = nsg["name"]

            rules = self.azure_client.list_nsg_rules(rg, nsg_name)

            for rule in rules:
                if (
                    rule.get("access") == "Allow" and
                    rule.get("direction") == "Inbound" and
                    rule.get("destinationPortRange") in ["22", "3389"] and
                    rule.get("sourceAddressPrefix") == "*"
                ):
                    remediation = (
                        f"Restrict sourceAddressPrefix in NSG '{nsg_name}' "
                        f"(Resource Group: {rg}) to a specific IP or CIDR range."
                    )

                    self.add_finding(
                        severity="HIGH",
                        description="Open RDP/SSH ports detected",
                        details=rule,
                        remediation=remediation,
                        score_impact=30
                    )

    def generate_report(self, subscription_name):
        return {
            "subscription": subscription_name,
            "scan_date": datetime.utcnow().isoformat() + "Z",
            "risk_score": self.risk_score,
            "findings_count": len(self.findings),
            "findings": self.findings
        }