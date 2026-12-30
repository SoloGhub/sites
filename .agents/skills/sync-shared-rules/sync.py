#!/usr/bin/env python3
"""Replace the shared block in AGENTS.md with the latest rules from ai-hub.

Usage: sync.py [path-to-rules.md]   (no path: download from GitHub)
"""
import pathlib
import sys
import urllib.request

URL = "https://raw.githubusercontent.com/SoloGhub/ai-hub/main/shared/rules.md"
START, END = "<!-- shared:start -->", "<!-- shared:end -->"

agents = pathlib.Path("AGENTS.md")
if not agents.is_file():
    sys.exit("AGENTS.md not found: run this from the project's main folder.")
text = agents.read_text(encoding="utf-8")
if text.count(START) != 1 or text.count(END) != 1 or text.index(START) > text.index(END):
    sys.exit("AGENTS.md must contain one shared:start line followed by one shared:end line.")

if len(sys.argv) > 1:
    rules = pathlib.Path(sys.argv[1]).read_text(encoding="utf-8")
else:
    with urllib.request.urlopen(URL, timeout=30) as response:
        rules = response.read().decode("utf-8")
rules = rules.strip()
if not rules or START in rules or END in rules:
    sys.exit("The shared rules file is empty or malformed. Nothing was changed.")

before, after = text.split(START)[0], text.split(END)[1]
new = f"{before}{START}\n{rules}\n{END}{after}"
if new == text:
    print("Already up to date.")
else:
    agents.write_text(new, encoding="utf-8")
    print("Shared rules updated in AGENTS.md.")
