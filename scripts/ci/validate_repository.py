#!/usr/bin/env python3
"""Validate repository Markdown links, workflow guardrails and tracked-file secrets."""
from __future__ import annotations

import re
import subprocess
import sys
from pathlib import Path
from urllib.parse import unquote, urlsplit

ROOT = Path(__file__).resolve().parents[2]
REMOTE_ACTION = re.compile(r"^\s*-\s*uses:\s*([^\s#]+)", re.MULTILINE)
SHA_PIN = re.compile(r"^[^@]+@[0-9a-fA-F]{40}$")
PERMISSIONS_HEADER = re.compile(r"^( *)permissions:\s*(.*?)\s*$")
PERMISSION_ENTRY = re.compile(
    r"^ +([A-Za-z0-9_-]+):\s*(read|write|none)\s*(?:#.*)?$"
)
SECRET_EXPRESSION = re.compile(
    r"\$\{\{.*?(?:\bsecrets\s*(?:\.|\[)|"
    r"\btoJSON\s*\(\s*secrets\s*\)).*?\}\}",
    re.IGNORECASE,
)

SECRET_PATTERNS = (
    re.compile(r"-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----"),
    re.compile(r"\bgh[pousr]_[A-Za-z0-9]{30,}\b"),
    re.compile(r"\bgithub_pat_[A-Za-z0-9_]{20,}\b"),
    re.compile(r"\bAKIA[0-9A-Z]{16}\b"),
    re.compile(r"\bxox[baprs]-[A-Za-z0-9-]{10,}\b"),
)

MAX_TEXT_FILE_SIZE = 1_000_000


def markdown_targets(content: str) -> list[str]:
    """Extract supported inline and reference Markdown destinations.

    This is deliberately bounded; it is not a complete CommonMark parser.
    """
    lines = content.splitlines()
    visible_lines: list[str] = []
    fence_char: str | None = None
    fence_length = 0

    # Remove fenced code blocks before inspecting Markdown links.
    for line in lines:
        fence = re.match(r"^ {0,3}(`{3,}|~{3,})(.*)$", line)

        if fence_char is None:
            if fence:
                marker = fence.group(1)
                fence_char = marker[0]
                fence_length = len(marker)
                visible_lines.append("")
            else:
                visible_lines.append(line)
            continue

        if fence:
            marker = fence.group(1)
            remainder = fence.group(2)
            if (
                marker[0] == fence_char
                and len(marker) >= fence_length
                and not remainder.strip()
            ):
                fence_char = None
                fence_length = 0

        visible_lines.append("")

    text = "\n".join(visible_lines)

    # Collect supported reference definitions and remove their lines.
    references: dict[str, str] = {}
    definition_pattern = re.compile(
        r"^ {0,3}\[([^\]]+)\]:[ \t]*(<[^>\n]*>|[^\s]+)"
        r"(?:[ \t]+.*)?[ \t]*$",
        re.MULTILINE,
    )

    def normalise_label(label: str) -> str:
        return " ".join(label.split()).casefold()

    for match in definition_pattern.finditer(text):
        label = normalise_label(match.group(1))
        destination = match.group(2)
        if destination.startswith("<") and destination.endswith(">"):
            destination = destination[1:-1]
        references[label] = destination

    text = definition_pattern.sub("", text)

    targets: list[str] = []
    index = 0

    def find_closing_bracket(position: int) -> int:
        escaped = False
        while position < len(text):
            char = text[position]
            if escaped:
                escaped = False
            elif char == "\\":
                escaped = True
            elif char == "]":
                return position
            position += 1
        return -1

    while index < len(text):
        opening = text.find("[", index)
        if opening < 0:
            break

        # An odd number of preceding backslashes escapes the opener.
        slash_count = 0
        check = opening - 1
        while check >= 0 and text[check] == "\\":
            slash_count += 1
            check -= 1

        if slash_count % 2:
            index = opening + 1
            continue

        # Image destinations are outside this validator's link scope.
        if opening > 0 and text[opening - 1] == "!":
            index = opening + 1
            continue

        closing = find_closing_bracket(opening + 1)
        if closing < 0:
            break

        label = text[opening + 1:closing]
        after = closing + 1

        # Inline link: [label](destination)
        if after < len(text) and text[after] == "(":
            cursor = after + 1
            depth = 0
            escaped = False
            angle = False

            while cursor < len(text):
                char = text[cursor]

                if escaped:
                    escaped = False
                elif char == "\\":
                    escaped = True
                elif char == "<" and depth == 0:
                    angle = True
                elif char == ">" and angle:
                    angle = False
                elif not angle and char == "(":
                    depth += 1
                elif not angle and char == ")":
                    if depth == 0:
                        break
                    depth -= 1

                cursor += 1

            if cursor < len(text):
                value = text[after + 1:cursor].strip()

                if value.startswith("<"):
                    end_angle = value.find(">")
                    if end_angle >= 0:
                        value = value[1:end_angle]
                else:
                    value = re.split(r"\s+['\"]", value, maxsplit=1)[0]

                if value:
                    targets.append(value)

                index = cursor + 1
                continue

        # Full or collapsed reference: [label][reference]
        if after < len(text) and text[after] == "[":
            reference_end = find_closing_bracket(after + 1)

            if reference_end >= 0:
                reference_label = text[after + 1:reference_end] or label
                destination = references.get(normalise_label(reference_label))

                if destination:
                    targets.append(destination)

                index = reference_end + 1
                continue

        # Shortcut reference: [label]
        destination = references.get(normalise_label(label))
        if destination:
            targets.append(destination)

        index = closing + 1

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

            resolved = (source.parent / unquote(parsed.path)).resolve()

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
    """Conservatively validate explicit permissions and workflow expressions."""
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
        malformed = False

        for following_line in lines[index + 1:]:
            if not following_line.strip() or following_line.lstrip().startswith("#"):
                continue

            child_indent = len(following_line) - len(
                following_line.lstrip(" ")
            )

            if child_indent <= indentation:
                break

            entry = PERMISSION_ENTRY.fullmatch(following_line)
            if entry is None:
                errors.append(
                    f"{workflow_name}: unsupported or malformed permission entry: "
                    f"{following_line.strip()}"
                )
                malformed = True
                continue

            scope, access = entry.groups()
            entries[scope] = access

            if access == "write":
                errors.append(
                    f"{workflow_name}: write permission is prohibited "
                    f"({scope}: write)"
                )

        if not entries or malformed:
            errors.append(
                f"{workflow_name}: permissions block is empty or malformed"
            )
            continue

        permission_blocks.append((indentation, entries))

    top_level = [
        entries for indentation, entries in permission_blocks
        if indentation == 0
    ]

    if not top_level:
        errors.append(
            f"{workflow_name}: explicit top-level permissions block is required"
        )
    elif not any(entries.get("contents") == "read" for entries in top_level):
        errors.append(
            f"{workflow_name}: top-level contents: read permission is required"
        )

    if re.search(r"(?m)^\s*pull_request_target\s*:", content):
        errors.append(
            f"{workflow_name}: pull_request_target is not allowed in repository CI"
        )

    if SECRET_EXPRESSION.search(content):
        errors.append(
            f"{workflow_name}: repository secrets must not be exposed to this workflow"
        )

    if re.search(r"(?m)^\s*permissions:\s*write-all\s*(?:#.*)?$", content):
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
    """Scan reasonably sized text files for common exposed credential patterns."""
    errors: list[str] = []

    for relative in files:
        candidate = root / relative

        try:
            if not candidate.is_file():
                continue

            size = candidate.stat().st_size

            with candidate.open("rb") as stream:
                prefix = stream.read(8192)

            # Binary assets are outside the scope of this text-pattern scanner.
            if b"\0" in prefix:
                continue

            if size > 1_000_000:
                errors.append(
                    f"{relative}: skipped secret scan because text file "
                    "exceeds 1000000 bytes"
                )
                continue

            raw_content = candidate.read_bytes()

            if b"\0" in raw_content:
                continue

            content = raw_content.decode("utf-8")
        except (OSError, UnicodeError) as exc:
            errors.append(f"{relative}: unable to inspect file for secrets: {exc}")
            continue

        for pattern in SECRET_PATTERNS:
            if pattern.search(content):
                errors.append(
                    f"{relative}: possible credential/private-key material detected"
                )
                break

    return errors
def main() -> int:
    try:
        files = tracked_files(ROOT)
    except (OSError, subprocess.CalledProcessError) as exc:
        print(f"Could not enumerate tracked files: {exc}")
        return 1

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