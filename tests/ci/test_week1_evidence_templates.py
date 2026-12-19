import csv
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[2]
TEMPLATE_DIR = ROOT / "docs" / "engineering" / "evidence-templates" / "week1"

EXPECTED_HEADERS = {
    "owners.csv": [
        "Role", "Journey", "Name", "Accountability", "Authority",
        "Availability", "Status", "EvidenceRef", "DueDate", "Notes",
        "ConflictCheck",
    ],
    "evidence-register.csv": [
        "Id", "Stream", "Description", "Required", "Source", "SourceDate",
        "Confidence", "Reviewer", "Owner", "Status", "Decision", "DueDate",
        "Notes",
    ],
    "prioritized-backlog.csv": [
        "Id", "Priority", "Journey", "Work", "DependsOn", "OwnerRole",
        "Acceptance", "Status", "EvidenceRef",
    ],
    "risk-register.csv": [
        "Id", "Category", "Description", "Likelihood", "Impact", "Severity",
        "Owner", "Mitigation", "Dependency", "Status", "EvidenceRef",
    ],
    "provider-assessments.csv": [
        "Category", "Candidate", "Source", "SourceDate", "Region", "Security",
        "Privacy", "LegalContract", "DataOwnership", "Resilience",
        "BackupRecovery", "PortabilityExit", "Support", "TCO", "Reviewer",
        "Confidence", "Decision", "Notes",
    ],
    "market-research.csv": [
        "ResearchId", "Segment", "Country", "Category", "ParticipantType",
        "Method", "Date", "ConsentRecorded", "NeedObserved",
        "CurrentAlternative", "PurchaseFrequency", "IndicativeVolume",
        "SourceRef", "Confidence", "Researcher", "Notes",
    ],
    "budget-lines.csv": [
        "LineId", "Scenario", "Deliverable", "Month", "CostType",
        "RoleOrProvider", "Quantity", "Unit", "Rate", "Currency", "TaxFees",
        "Contingency", "FXAssumption", "CashTiming", "SourceType", "SourceRef",
        "SourceDate", "Confidence", "Owner", "Notes",
    ],
    "legal-reviews.csv": [
        "ReviewId", "Jurisdiction", "Topic", "Question", "QualifiedAdviser",
        "Qualification", "EngagementScope", "WrittenAdviceRef", "AdviceDate",
        "Applicability", "OpenIssue", "RiskRating", "Owner", "Status", "Notes",
    ],
}


class WeekOneEvidenceTemplateTests(unittest.TestCase):
    def test_all_canonical_templates_exist(self):
        actual = {path.name for path in TEMPLATE_DIR.glob("*.csv")}
        self.assertEqual(actual, set(EXPECTED_HEADERS))

    def test_headers_match_canonical_schema_and_have_no_data_rows(self):
        for filename, expected_headers in EXPECTED_HEADERS.items():
            with self.subTest(template=filename):
                path = TEMPLATE_DIR / filename
                with path.open("r", encoding="utf-8-sig", newline="") as stream:
                    rows = list(csv.reader(stream))

                self.assertEqual(len(rows), 1, f"{filename} must remain header-only")
                self.assertEqual(rows[0], expected_headers)
                self.assertEqual(len(rows[0]), len(set(rows[0])))
                self.assertTrue(all(column.strip() for column in rows[0]))

    def test_founder_authority_model_is_canonical_and_no_staff_appointments_are_seeded(self):
        runner = (ROOT / "scripts" / "week1" / "Invoke-Week1EvidenceBatch.ps1").read_text(encoding="utf-8")
        decisions = (ROOT / "docs" / "DECISIONS.md").read_text(encoding="utf-8")
        self.assertIn("Founder / sole project authority", runner)
        self.assertIn("EvidenceRef='D-077'", runner)
        self.assertIn("Status='Complete';EvidenceRef='D-077'", runner)
        self.assertIn("D-077 — Founder-held project authority", decisions)
        self.assertNotIn("Name='TBD';", runner)
        self.assertNotIn("TBD - qualified", runner)

    def test_schema_documentation_exists(self):
        readme = TEMPLATE_DIR / "README.md"
        self.assertTrue(readme.is_file())
        content = readme.read_text(encoding="utf-8")
        self.assertIn("Canonical schemas", content)
        self.assertIn("Runner schema alignment", content)
        self.assertIn("preserves existing owner evidence byte-for-byte", content)


if __name__ == "__main__":
    unittest.main()
