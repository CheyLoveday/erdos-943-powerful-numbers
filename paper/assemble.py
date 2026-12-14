"""Assemble the article from one canonical mathematical source."""
from argparse import ArgumentParser
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent


def assemble():
    text = (ROOT / "docs/proof.md").read_text(encoding="utf-8")
    heading, body = text.split("\n", 1)
    if heading != "# The subpower bound for sums of powerful numbers":
        raise ValueError("Unexpected canonical proof heading")
    marker = "\n## Lean crosswalk\n"
    if body.count(marker) != 1:
        raise ValueError("Canonical proof/crosswalk boundary changed")
    front = (HERE / "frontmatter.md").read_text(encoding="utf-8")
    back = (HERE / "backmatter.md").read_text(encoding="utf-8")
    return "\n\n".join(s.strip() for s in (front, body.split(marker)[0], back)) + "\n"


def main():
    parser = ArgumentParser()
    parser.add_argument("--write", action="store_true", help="Regenerate the tracked reader")
    parser.add_argument("--check", action="store_true", help="Fail if the reader is stale (default)")
    args = parser.parse_args()
    if args.write and args.check:
        parser.error("Choose either --write or --check")
    out = HERE / "MANUSCRIPT.md"
    expected = assemble().encode("utf-8")
    if args.write:
        out.write_bytes(expected)
    elif not out.exists() or out.read_bytes() != expected:
        raise SystemExit("Stale manuscript: review the canonical sources, then use --write")
    else:
        print("Manuscript assembly matches canonical sources")


if __name__ == "__main__":
    main()
