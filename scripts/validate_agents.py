#!/usr/bin/env python3
"""Validate the Dream Dev Team agent and command files.

Checks:
  - every agents/*.md file has YAML frontmatter with name, description and model
  - name matches the file name and is unique
  - model is one Claude Code accepts
  - every skill under `skills:` and every skill/command listed in the body exists
    (when --skills-root is given, e.g. a checkout of the skills repo)
  - TEAM.md mentions every agent id
  - no private notes files are present

Usage:
  python scripts/validate_agents.py [--skills-root PATH]
"""
import argparse
import pathlib
import re
import sys

try:
    import yaml
except ImportError:
    sys.exit("PyYAML is required: pip install pyyaml")

ROOT = pathlib.Path(__file__).resolve().parent.parent
MODELS = {"opus", "sonnet", "haiku", "inherit"}
FM = re.compile(r"^---\n(.*?)\n---\n", re.S)


def frontmatter(path):
    text = path.read_text(encoding="utf-8")
    m = FM.match(text)
    if not m:
        return None, text
    return yaml.safe_load(m.group(1)) or {}, text[m.end():]


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--skills-root", help="checkout that holds skills/<name>/SKILL.md and commands/<name>.md")
    args = ap.parse_args()

    errors = []
    skills_known = cmds_known = None
    if args.skills_root:
        sr = pathlib.Path(args.skills_root)
        skills_known = {p.parent.name for p in sr.glob("skills/*/SKILL.md")}
        cmds_known = {p.stem for p in sr.glob("commands/*.md")}
        if not skills_known:
            errors.append(f"no skills found under {sr}/skills")
    local_cmds = {p.stem for p in (ROOT / "commands").glob("*.md")}

    names = {}
    for path in sorted((ROOT / "agents").glob("*.md")):
        fm, body = frontmatter(path)
        where = path.relative_to(ROOT)
        if fm is None:
            errors.append(f"{where}: missing YAML frontmatter")
            continue
        for key in ("name", "description", "model"):
            if not fm.get(key):
                errors.append(f"{where}: missing '{key}'")
        name = fm.get("name")
        if name and name != path.stem:
            errors.append(f"{where}: name '{name}' does not match file name")
        if name in names:
            errors.append(f"{where}: duplicate name '{name}' (also {names[name]})")
        names[name] = where
        if "## When called with no task" not in body:
            errors.append(f"{where}: missing '## When called with no task' section")
        if fm.get("model") and fm["model"] not in MODELS:
            errors.append(f"{where}: unknown model '{fm['model']}'")
        preload = fm.get("skills") or []
        if not isinstance(preload, list):
            errors.append(f"{where}: 'skills' must be a list")
            preload = []
        if skills_known is not None:
            ondemand = re.findall(r"^- `([a-z0-9-]+)`$", body.split("## Commands")[0].split("## Skills")[-1], re.M)
            for s in preload + ondemand:
                if s not in skills_known:
                    errors.append(f"{where}: skill '{s}' not found")
            for c in re.findall(r"^- `/([a-z0-9-]+)`$", body, re.M):
                if c not in cmds_known and c not in local_cmds:
                    errors.append(f"{where}: command '/{c}' not found")

    team = (ROOT / "TEAM.md").read_text(encoding="utf-8") if (ROOT / "TEAM.md").exists() else ""
    for name in names:
        if name and f"`{name}`" not in team:
            errors.append(f"TEAM.md: agent '{name}' missing from roster")

    for path in (ROOT / "commands").glob("*.md"):
        fm, _ = frontmatter(path)
        if fm is None or not fm.get("description"):
            errors.append(f"{path.relative_to(ROOT)}: missing frontmatter description")

    for path in ROOT.rglob("*"):
        if ".git" in path.parts:
            continue
        low = path.name.lower()
        if "persona notes" in low or "(private)" in low:
            errors.append(f"{path.relative_to(ROOT)}: private notes must not be committed")

    if errors:
        print("Validation failed:")
        for e in errors:
            print("  -", e)
        sys.exit(1)
    print(f"OK: {len(names)} agents, {len(local_cmds)} commands"
          + (f", checked against {len(skills_known)} skills / {len(cmds_known)} commands" if skills_known else ""))


if __name__ == "__main__":
    main()
