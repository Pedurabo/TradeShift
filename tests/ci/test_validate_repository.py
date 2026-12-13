import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts" / "ci"))

from validate_repository import (  # noqa: E402
    markdown_targets,
    validate_markdown_links,
    validate_workflow_security,
)


class MarkdownTargetTests(unittest.TestCase):
    def test_extracts_inline_markdown_destinations(self):
        self.assertEqual(
            markdown_targets("[Roadmap](docs/ROADMAP.md) and ![logo](logo.png)"),
            ["docs/ROADMAP.md"],
        )

    def test_detects_missing_local_link(self):
        with tempfile.TemporaryDirectory() as temporary_directory:
            root = Path(temporary_directory)
            document = root / "index.md"
            document.write_text("[Missing](not-here.md)", encoding="utf-8")
            errors = validate_markdown_links(root, [Path("index.md")])
        self.assertTrue(any("broken local link" in error for error in errors))


class WorkflowSecurityTests(unittest.TestCase):
    def test_accepts_read_only_workflow_with_sha_pinned_action(self):
        workflow = """permissions:
  contents: read
steps:
  - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683
"""
        self.assertEqual(validate_workflow_security(workflow, "test.yml"), [])

    def test_rejects_unpinned_action_and_privileged_trigger(self):
        workflow = """permissions:
  contents: read
on:
  pull_request_target:
steps:
  - uses: actions/checkout@v4
"""
        errors = validate_workflow_security(workflow, "unsafe.yml")
        self.assertTrue(any("pull_request_target" in error for error in errors))
        self.assertTrue(any("not pinned" in error for error in errors))


if __name__ == "__main__":
    unittest.main()
