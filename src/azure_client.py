import subprocess
import json


class AzureClient:

    def check_login(self):
        try:
            subprocess.run(
                ["az", "account", "show"],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL
            )
            return True
        except subprocess.CalledProcessError:
            return False

    def get_subscription_name(self):
        result = subprocess.check_output(
            ["az", "account", "show", "--query", "name", "-o", "tsv"]
        )
        return result.decode().strip()

    def list_all_nsgs(self):
        result = subprocess.check_output(
            ["az", "network", "nsg", "list", "-o", "json"]
        )
        return json.loads(result)

    def list_nsg_rules(self, resource_group, nsg_name):
        result = subprocess.check_output(
            [
                "az", "network", "nsg", "rule", "list",
                "--resource-group", resource_group,
                "--nsg-name", nsg_name,
                "-o", "json"
            ]
        )
        return json.loads(result)