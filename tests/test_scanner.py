from src.scanner import AISScanner


class MockAzureClient:

    def list_nsg_rules(self):
        return [
            {
                "name": "Allow-SSH-From-Internet",
                "destinationPortRange": "22",
                "sourceAddressPrefix": "*"
            }
        ]


def test_scan_nsg_detects_open_ports():
    azure_client = MockAzureClient()
    scanner = AISScanner(azure_client)

    scanner.scan_nsg()

    assert scanner.risk_score == 30
    assert len(scanner.findings) == 1
    assert scanner.findings[0]["severity"] == "HIGH"