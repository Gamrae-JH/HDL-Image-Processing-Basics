#!/usr/bin/env python3
"""Verify the archived bytes, file inventory, and local documentation links."""

import hashlib
import json
import re
from pathlib import Path
from urllib.parse import unquote, urlsplit


def main():
    root = Path(__file__).resolve().parents[1]
    manifest = root / "provenance/SHA256SUMS"
    expected = {}
    for line in manifest.read_text().splitlines():
        checksum, name = line.split("  ", 1)
        expected[name] = checksum
    actual = set()
    for path in root.rglob("*"):
        rel = path.relative_to(root)
        if any(p in {".git", "__pycache__"} for p in rel.parts) or rel.parts[0] == "build":
            continue
        if path.is_symlink():
            raise AssertionError(f"Unexpected symbolic link: {rel}")
        if path.is_file():
            actual.add(str(rel))
    assert actual == set(expected) | {"provenance/SHA256SUMS"}, "File inventory differs from the manifest"
    for name, checksum in expected.items():
        assert hashlib.sha256((root / name).read_bytes()).hexdigest() == checksum, name
    sources = json.loads((root / "provenance/sources.json").read_text())
    for record in sources["files"]:
        path = root / record["path"]
        assert expected[record["path"]] == record["sha256"], record["path"]
        assert path.stat().st_size == record["bytes"], record["path"]
    for record in sources["identical_backup_aliases"]:
        assert expected[record["same_as"]] == record["sha256"], record["source"]
    for path in root.rglob("*.md"):
        if ".git" in path.parts:
            continue
        for target in re.findall(r"\]\(([^)]+)\)", path.read_text(errors="replace")):
            target = target.split(' "', 1)[0].strip("<>")
            parsed = urlsplit(target)
            if parsed.scheme or target.startswith("#") or not parsed.path:
                continue
            linked = (path.parent / unquote(parsed.path)).resolve()
            assert linked.is_relative_to(root), f"Link leaves the repository: {path}: {target}"
            assert linked.exists(), f"Broken local link: {path}: {target}"
    print(f"PASS: {len(expected)} file hashes; {len(sources['files'])} preserved source files; local links resolve.")


if __name__ == "__main__":
    main()
