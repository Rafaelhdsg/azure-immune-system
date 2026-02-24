import os
from src.reporters.json_reporter import JSONReporter


def test_json_reporter_creates_file(tmp_path):
    report_data = {
        "subscription": "TestSub",
        "scan_date": "2026-02-24T00:00:00Z",
        "risk_score": 30,
        "findings_count": 1,
        "findings": []
    }

    output_file = tmp_path / "test_report.json"

    reporter = JSONReporter(output_file=str(output_file))
    reporter.save(report_data)

    assert os.path.exists(output_file)