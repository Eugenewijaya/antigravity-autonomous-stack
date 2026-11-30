#!/usr/bin/env python3
"""Validate catalog integrity, SKILL.md frontmatter, and MCP JSON configs."""

from __future__ import annotations

import csv
import json
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent


def validate_catalog() -> int:
    json_path = ROOT / "catalog" / "repos-85.json"
    csv_path = ROOT / "catalog" / "repos-85.csv"

    data = json.loads(json_path.read_text(encoding="utf-8"))
    repos = data.get("repositories", [])
    assert len(repos) == 85, f"Expected exactly 85 repositories, found {len(repos)}"
    assert data["total_repositories"] == 85

    seen = set()
    for idx, repo in enumerate(repos, 1):
        assert repo["id"] == idx, f"Non-sequential id at index {idx}"
        slug = repo["full_name"].lower()
        assert slug not in seen, f"Duplicate repository: {repo['full_name']}"
        seen.add(slug)
        assert repo["url"].startswith("https://github.com/"), f"Bad URL: {repo['url']}"
        assert repo["stars"] >= 0
        assert repo["summary"].strip(), f"Empty summary for {slug}"
        assert repo["install_command"].strip(), f"Empty install_command for {slug}"

    with csv_path.open(encoding="utf-8", newline="") as f:
        rows = list(csv.DictReader(f))
    assert len(rows) == 85, f"Expected 85 CSV rows, found {len(rows)}"

    return len(repos)


def validate_mcp_configs() -> int:
    mcp_files = [ROOT / "mcp" / "mcp_config.json", *sorted((ROOT / "mcp" / "profiles").glob("*.json"))]
    for path in mcp_files:
        payload = json.loads(path.read_text(encoding="utf-8"))
        servers = payload.get("mcpServers")
        assert isinstance(servers, dict) and servers, f"Missing mcpServers in {path}"
        for name, cfg in servers.items():
            assert "command" in cfg and "args" in cfg, f"Invalid MCP server entry '{name}' in {path}"
    return len(mcp_files)


def validate_skills() -> int:
    skill_files = [ROOT / "SKILL.md", *sorted((ROOT / "skills").glob("*/SKILL.md"))]
    assert len(skill_files) >= 6, f"Expected at least 6 SKILL.md files, found {len(skill_files)}"
    for path in skill_files:
        text = path.read_text(encoding="utf-8")
        assert text.startswith("---\n"), f"Missing YAML frontmatter in {path}"
        parts = text.split("---\n", 2)
        assert len(parts) == 3, f"Unclosed YAML frontmatter in {path}"
        fm = parts[1]
        assert "name:" in fm and "description:" in fm, f"Frontmatter missing name/description in {path}"
    return len(skill_files)


def main() -> int:
    n_repos = validate_catalog()
    n_mcp = validate_mcp_configs()
    n_skills = validate_skills()
    print(f"OK: {n_repos} verified repos, {n_mcp} valid MCP configs, {n_skills} valid SKILL.md files.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
