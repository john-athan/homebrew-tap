#!/usr/bin/env python3
"""The README's list of formulae, written from the formulae themselves.

    tools/readme.py            write it
    tools/readme.py --check    fail when it is not what the formulae say
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
START, END = "<!-- formulae: written by tools/readme.py -->", "<!-- /formulae -->"


def field(text: str, name: str) -> str:
    return re.search(rf'^  {name} "(.+)"$', text, re.M)[1]


def table() -> str:
    formulae = {f.stem: f.read_text(encoding="utf-8") for f in sorted(ROOT.glob("Formula/*.rb"))}
    rows = [f"| [`{n}`]({field(t, 'homepage')}) | {field(t, 'desc')} |" for n, t in formulae.items()]
    installs = [f"brew install john-athan/tap/{n}" for n in formulae]
    return "\n".join([START, "", "| Formula | What it is |", "|---|---|", *rows, "", "```bash", *installs, "```", "", END])


def main() -> int:
    readme = ROOT / "README.md"
    text = readme.read_text(encoding="utf-8")
    new, n = re.subn(re.escape(START) + ".*?" + re.escape(END), lambda _: table(), text, flags=re.S)
    if n != 1:
        print(f"README.md needs one block from {START} to {END}")
        return 1
    if "--check" in sys.argv[1:]:
        if new != text:
            print("README.md does not list what Formula/ holds: run tools/readme.py")
        return int(new != text)
    readme.write_text(new, encoding="utf-8")
    return 0


if __name__ == "__main__":
    sys.exit(main())
