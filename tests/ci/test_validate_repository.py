import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts" / "ci"))

from validate_repository import (
    MAX_TEXT_FILE_SIZE,
    markdown_targets,
    validate_markdown_links,
    validate_tracked_secrets,
    validate_workflow_security,
)


class MarkdownTargetTests(unittest.TestCase):
    def test_extracts_inline_markdown_destinations(self):
        self.assertEqual(
            markdown_targets("[Roadmap](docs/ROADMAP.md) and ![logo](logo.png)"),
            ["docs/ROADMAP.md"],
        )

    def test_extracts_nested_parentheses(self):
        self.assertEqual(
            markdown_targets("[Guide](docs/guide_(advanced).md)"),
            ["docs/guide_(advanced).md"],
        )

    def test_extracts_angle_bracket_destination(self):
        self.assertEqual(
            markdown_targets("[Guide](<docs/my guide.md>)"),
            ["docs/my guide.md"],
        )

    def test_ignores_image_destinations(self):
        self.assertEqual(
            markdown_targets("![Logo](assets/logo.png)"),
            [],
        )

    def test_extracts_reference_style_links(self):
        content = "[Roadmap][plan]\n[plan]: docs/ROADMAP.md\n"
        self.assertEqual(markdown_targets(content), ["docs/ROADMAP.md"])

    def test_extracts_collapsed_reference_links(self):
        content = "[Roadmap][]\n[Roadmap]: docs/ROADMAP.md\n"
        self.assertEqual(markdown_targets(content), ["docs/ROADMAP.md"])

    def test_extracts_shortcut_reference_links(self):
        content = "[Roadmap]\n[Roadmap]: docs/ROADMAP.md\n"
        self.assertEqual(markdown_targets(content), ["docs/ROADMAP.md"])

    def test_ignores_links_inside_fenced_code_blocks(self):
        content = (
            "A real [link](docs/real.md)\n"
            "```markdown\n"
            "[example](docs/not-real.md)\n"
            "```\n"
            "~~~\n"
            "[another](docs/not-real-2.md)\n"
            "~~~\n"
        )
        self.assertEqual(
            markdown_targets(content),
            ["docs/real.md"],
        )

    def test_ignores_escaped_link_openers(self):
        self.assertEqual(
            markdown_targets(r"\[not a link](missing.md)"),
            [],
        )

    def test_detects_missing_local_link(self):
        with tempfile.TemporaryDirectory() as temporary_directory:
            root = Path(temporary_directory)
            document = root / "index.md"
            document.write_text("[Missing](not-here.md)", encoding="utf-8")
            errors = validate_markdown_links(root, [Path("index.md")])

        self.assertTrue(any("broken local link" in error for error in errors))

    def test_rejects_link_escaping_repository(self):
        with tempfile.TemporaryDirectory() as temporary_directory:
            root = Path(temporary_directory) / "repository"
            root.mkdir()
            outside = root.parent / "outside.md"
            outside.write_text("outside", encoding="utf-8")

            document = root / "index.md"
            document.write_text("[Outside](../outside.md)", encoding="utf-8")
            errors = validate_markdown_links(root, [Path("index.md")])

        self.assertTrue(any("link escapes repository" in error for error in errors))


class WorkflowSecurityTests(unittest.TestCase):
    def test_accepts_read_only_workflow_with_sha_pinned_action(self):
        workflow = """permissions:
  contents: read
jobs:
  check:
    permissions:
      contents: read
steps:
  - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683
"""
        self.assertEqual(validate_workflow_security(workflow, "test.yml"), [])

    def test_rejects_write_permission_even_when_contents_is_read_only(self):
        workflow = """permissions:
  contents: read
  id-token: write
"""
        errors = validate_workflow_security(workflow, "unsafe.yml")
        self.assertTrue(any("id-token: write" in error for error in errors))

    def test_rejects_job_level_write_permission(self):
        workflow = """permissions:
  contents: read
jobs:
  deploy:
    permissions:
      contents: write
"""
        errors = validate_workflow_security(workflow, "unsafe.yml")
        self.assertTrue(any("contents: write" in error for error in errors))

    def test_rejects_missing_top_level_permissions(self):
        workflow = """jobs:
  check:
    permissions:
      contents: read
"""
        errors = validate_workflow_security(workflow, "missing.yml")
        self.assertTrue(
            any("top-level permissions block is required" in error for error in errors)
        )

    def test_rejects_missing_contents_read(self):
        workflow = """permissions:
  issues: read
"""
        errors = validate_workflow_security(workflow, "missing.yml")
        self.assertTrue(any("contents: read" in error for error in errors))

    def test_rejects_malformed_permission_entry(self):
        workflow = """permissions:
  contents: read
  packages: admin
"""
        errors = validate_workflow_security(workflow, "malformed.yml")
        self.assertTrue(any("malformed" in error for error in errors))

    def test_rejects_inline_permissions_mapping(self):
        workflow = """permissions: read-all
"""
        errors = validate_workflow_security(workflow, "inline.yml")
        self.assertTrue(
            any("explicit mapping block" in error for error in errors)
        )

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

    def test_rejects_dot_notation_secret_expression(self):
        workflow = """permissions:
  contents: read
steps:
  - run: echo ${{ secrets.DEPLOY_TOKEN }}
"""
        errors = validate_workflow_security(workflow, "unsafe.yml")
        self.assertTrue(any("secrets must not be exposed" in error for error in errors))

    def test_rejects_bracket_notation_secret_expression(self):
        workflow = """permissions:
  contents: read
steps:
  - run: echo ${{ secrets['DEPLOY_TOKEN'] }}
"""
        errors = validate_workflow_security(workflow, "unsafe.yml")
        self.assertTrue(any("secrets must not be exposed" in error for error in errors))

    def test_rejects_serialized_secrets_context(self):
        workflow = """permissions:
  contents: read
steps:
  - run: echo ${{ toJSON(secrets) }}
"""
        errors = validate_workflow_security(workflow, "unsafe.yml")
        self.assertTrue(any("secrets must not be exposed" in error for error in errors))

    def test_rejects_write_all_permissions(self):
        workflow = """permissions: write-all
"""
        errors = validate_workflow_security(workflow, "unsafe.yml")
        self.assertTrue(any("write-all" in error for error in errors))


class SecretDetectionTests(unittest.TestCase):
    def test_detects_fine_grained_github_token_pattern(self):
        with tempfile.TemporaryDirectory() as temporary_directory:
            root = Path(temporary_directory)
            candidate = root / "sample.txt"
            token = "github" + "_pat_" + ("A" * 30)
            candidate.write_text(token, encoding="utf-8")

            errors = validate_tracked_secrets(root, [Path("sample.txt")])

        self.assertTrue(any("credential/private-key" in error for error in errors))

    def test_accepts_file_without_known_secret_patterns(self):
        with tempfile.TemporaryDirectory() as temporary_directory:
            root = Path(temporary_directory)
            candidate = root / "sample.txt"
            candidate.write_text("ordinary documentation", encoding="utf-8")

            errors = validate_tracked_secrets(root, [Path("sample.txt")])

        self.assertEqual(errors, [])

    def test_skips_binary_file(self):
        with tempfile.TemporaryDirectory() as temporary_directory:
            root = Path(temporary_directory)
            candidate = root / "image.bin"
            candidate.write_bytes(b"\x89PNG\r\n\x1a\n\x00\x00binary-data")

            errors = validate_tracked_secrets(root, [Path("image.bin")])

        self.assertEqual(errors, [])
    def test_reports_oversized_text_file(self):
        with tempfile.TemporaryDirectory() as temporary_directory:
            root = Path(temporary_directory)
            candidate = root / "large.txt"
            candidate.write_text("A" * (MAX_TEXT_FILE_SIZE + 1), encoding="utf-8")

            errors = validate_tracked_secrets(root, [Path("large.txt")])

        self.assertTrue(any("skipped secret scan" in error for error in errors))
        self.assertTrue(any(str(MAX_TEXT_FILE_SIZE) in error for error in errors))


if __name__ == "__main__":
    unittest.main()
