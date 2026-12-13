#!/usr/bin/env python3
"""Validate repository-local Markdown links, workflow guardrails and tracked-file secrets.

Uses only the Python standard library so the bootstrap CI has no package-install step.
"""
from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[2]
MARKDOWN_LINK = re.compile(r"(?<!!)\[[^\]]*\]\(([^)]+)\)")
REMOTE_ACTION = re.compile(r"^\s*-?\s*uses:\s*([^\s#]+)", re.MULTILINE)
SHA_PIN = re.compile(r"^[^@]+@[0-9a-fA-F]{40}$")

SECRET_PATTERNS = (
    re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----"),
    re.compile(r"\bgh[pousr]_[A-Za-z0-9]{30,}\b"),
    re.compile(r"\bgithub_pat_[A-Za-z0-9_]{20,}\b"),
    re.compile(r"\bAKIA[0-9A-Z]{16}\b"),
    re.compile(r"\bxox[baprs]-[A-Za-z0-9-]{10,}\b"),
)

PERMISSIONS_HEADER = re.compile(r"^([ ]*)permissions:\s*(.*?)\s*$")
PERMISSION_ENTRY = re.compile(
    r"^[ ]+([A-Za-z0-9_-]+):\s*(read|write|none)\s*(?:#.*)?$"
)


def markdown_targets(content: str) -> list[str]:
    """Return inline Markdown link destinations, excluding image syntax."""
    targets = []
    for match in MARKDOWN_LINK.finditer(content):
        destination = match.group(1).strip()
        if destination.startswith("<") and ">" in destination:
            destination = destination[1:destination.index(">")]
        else:
            destination = destination.split(maxsplit=1)[0]
        targets.append(destination)
    return targets


def validate_markdown_links(root: Path, markdown_files: list[Path]) -> list[str]:
    errors: list[str] = []
    repository_root = root.resolve()

    for markdown_file in markdown_files:
        source = root / markdown_file
        try:
            content = source.read_text(encoding="utf-8")
        except (OSError, UnicodeError) as exc:
            errors.append(f"{markdown_file}: cannot read Markdown file: {exc}")
            continue

        for target in markdown_targets(content):
            parsed = urlsplit(target)
            if parsed.scheme or parsed.netloc or not parsed.path:
                continue

            local_target = unquote(parsed.path)
            resolved = (source.parent / local_target).resolve()

            try:
                resolved.relative_to(repository_root)
            except ValueError:
                errors.append(
                    f"{markdown_file}: link escapes repository: {target}"
                )
                continue

            if not resolved.exists():
                errors.append(f"{markdown_file}: broken local link: {target}")

    return errors


def validate_workflow_security(content: str, workflow_name: str) -> list[str]:
    """Check workflow permissions, unsafe triggers, secrets and action pinning."""
    errors: list[str] = []
    lines = content.splitlines()
    permission_blocks: list[tuple[int, dict[str, str]]] = []

    for index, line in enumerate(lines):
        header = PERMISSIONS_HEADER.match(line)
        if header is None:
            continue

        indentation = len(header.group(1))
        inline_value = header.group(2).split("#", 1)[0].strip()

        if inline_value:
            errors.append(
                f"{workflow_name}: permissions must use an explicit mapping block"
            )
            continue

        entries: dict[str, str] = {}

        for following_line in lines[index + 1:]:
            if not following_line.strip():
                continue

            child_indentation = len(following_line) - len(
                following_line.lstrip(" ")
            )

            if child_indentation <= indentation:
                break

            entry = PERMISSION_ENTRY.match(following_line)
            if entry:
                entries[entry.group(1)] = entry.group(2)

        if not entries:
            errors.append(
                f"{workflow_name}: permissions block is empty or malformed"
            )
            continue

        permission_blocks.append((indentation, entries))

        for scope, access in entries.items():
            if access == "write":
                errors.append(
                    f"{workflow_name}: write permission is prohibited "
                    f"({scope}: write)"
                )

    top_level_blocks = [
        entries for indentation, entries in permission_blocks
        if indentation == 0
    ]

    if not top_level_blocks:
        errors.append(
            f"{workflow_name}: explicit top-level permissions block is required"
        )
    elif not any(
        entries.get("contents") == "read"
        for entries in top_level_blocks
    ):
        errors.append(
            f"{workflow_name}: top-level contents: read permission is required"
        )

    if "pull_request_target" in content:
        errors.append(
            f"{workflow_name}: pull_request_target is not allowed in repository CI"
        )

    if re.search(r"\$\{\{\s*secrets\.", content):
        errors.append(
            f"{workflow_name}: repository secrets must not be exposed to this workflow"
        )

    if re.search(r"(?m)^\s*permissions:\s*write-all\s*$", content):
        errors.append(
            f"{workflow_name}: write-all permissions are prohibited"
        )

    for action in REMOTE_ACTION.findall(content):
        if action.startswith("./"):
            continue
        if not SHA_PIN.fullmatch(action):
            errors.append(
                f"{workflow_name}: external action is not pinned "
                f"to a full 40-character SHA: {action}"
            )

    return errors


def tracked_files(root: Path) -> list[Path]:
    result = subprocess.run(
        ["git", "ls-files", "-z"],
        cwd=root,
        check=True,
        capture_output=True,
        text=True,
    )
    return [Path(item) for item in result.stdout.split("\0") if item]


def validate_tracked_secrets(root: Path, files: list[Path]) -> list[str]:
    errors: list[str] = []

    for relative in files:
        candidate = root / relative

        try:
            if not candidate.is_file() or candidate.stat().st_size > 1_000_000:
                continue
            content = candidate.read_text(encoding="utf-8")
        except (OSError, UnicodeError):
            continue

        for pattern in SECRET_PATTERNS:
            if pattern.search(content):
                errors.append(
                    f"{relative}: possible credential/private-key material detected"
                )
                break

    return errors


def main() -> int:
    files = tracked_files(ROOT)
    markdown_files = [
        path for path in files if path.suffix.lower() == ".md"
    ]
    workflow_files = [
        path for path in files
        if path.as_posix().startswith(".github/workflows/")
        and path.suffix.lower() in {".yml", ".yaml"}
    ]

    errors: list[str] = []
    errors.extend(validate_markdown_links(ROOT, markdown_files))

    for workflow in workflow_files:
        try:
            content = (ROOT / workflow).read_text(encoding="utf-8")
        except (OSError, UnicodeError) as exc:
            errors.append(f"{workflow}: cannot read workflow: {exc}")
            continue

        errors.extend(
            validate_workflow_security(content, workflow.as_posix())
        )

    errors.extend(validate_tracked_secrets(ROOT, files))

    if errors:
        print("Repository validation failed:")
        for error in errors:
            print(f" - {error}")
        return 1

    print(
        "Repository validation passed: "
        f"{len(markdown_files)} Markdown files, "
        f"{len(workflow_files)} workflow files, "
        f"{len(files)} tracked files inspected."
    )
    return 0


if __name__ == "__main__":
    sys.exit(main())