import json


class JSONReporter:

    def __init__(self, output_file="ais_scan_report.json"):
        self.output_file = output_file

    def save(self, report_data):
        with open(self.output_file, "w") as f:
            json.dump(report_data, f, indent=4)