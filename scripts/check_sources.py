"""Inspect the committed source pins and catalogue signature without running Lean."""

from hashlib import sha1, sha256
import json
from pathlib import Path
import re
import tomllib

ROOT = Path(__file__).resolve().parents[1]
MATHLIB = "fc4f59e577feb1a4956671bc04ac18aaaf8cd842"
OPENAI = "0a7d702ba75db81ba09de7600adeefcd637588c1"


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def check_pins():
    config = tomllib.loads((ROOT / "lakefile.toml").read_text(encoding="utf-8"))
    manifest = read_json(ROOT / "lake-manifest.json")
    toolchain = (ROOT / "lean-toolchain").read_text().strip()
    require(toolchain == "leanprover/lean4:v4.36.0", "Unexpected Lean pin")
    require(config.get("defaultTargets") == ["E943"], "Unexpected default target")
    require(config["name"] == manifest["name"], "Package names disagree")
    (direct,) = config["require"]
    require(direct["name"] == "mathlib" and direct["rev"] == MATHLIB,
            "Unexpected Mathlib requirement")
    entries = manifest["packages"]
    require(len(entries) == len({row["name"] for row in entries}), "Duplicate Lake pins")
    for row in entries:
        require(row["type"] == "git" and re.fullmatch(r"[a-f0-9]{40}", row["rev"]),
                f"Unpinned package {row['name']}")
        require(row["inherited"] == (row["name"] != "mathlib"),
                f"Wrong inheritance for {row['name']}")
    exact = next(row for row in entries if row["name"] == "mathlib")
    require(exact["rev"] == MATHLIB and exact["inputRev"] == MATHLIB
            and exact["url"] == direct["git"], "Mathlib configuration and manifest disagree")
    print(f"Lean {toolchain} and {len(entries)} pinned Lake packages")


def check_vendor():
    base = ROOT / "vendor/openai"
    record = read_json(base / "source-manifest.json")
    require(record["commit"] == OPENAI, "Unexpected OpenAI pin")
    indexed = record["files"]
    paths = {base / row["path"] for row in indexed}
    actual = set((base / "OAI").rglob("*.lean")) | {base / "LICENSE"}
    require(len(paths) == len(indexed) and paths == actual, "Vendor inventory disagrees")
    for row in indexed:
        data = (base / row["path"]).read_bytes()
        blob_header = f"blob {len(data)}\0".encode()
        require(len(data) == row["bytes"] and sha256(data).hexdigest() == row["sha256"]
                and sha1(blob_header + data).hexdigest() == row["git_blob"],
                f"Changed upstream bytes in {row['path']}")

    imports = record["modules"]
    require(set(imports) == {".".join(p.relative_to(base).with_suffix("").parts)
                              for p in paths if p.suffix == ".lean"},
            "Modules and source paths disagree")
    seen = set()
    external = set()
    stack = [record["target"]]
    while stack:
        mod = stack.pop()
        if mod in seen:
            continue
        if mod not in imports:
            external.add(mod)
            continue
        seen.add(mod)
        stack.extend(imports[mod])
    require(seen == set(imports), "Vendor modules are absent from the traced imports")
    require(external == set(record["unbundled_direct_imports"])
            and all(name.split(".")[0] in {"Lean", "Mathlib"} for name in external),
            "An import falls outside the pinned Lean and Mathlib sources")
    print(f"OpenAI source hashes and import inventory match for {len(seen)} modules")


def check_catalogue():
    expected = (ROOT / "docs/catalogue-target.txt").read_text(encoding="utf-8").strip()
    candidate = (ROOT / "E943/Catalogue.lean").read_text(encoding="utf-8")
    match = re.search(r"^theorem erdos_943 :\n.*?(?= := by)", candidate, re.M | re.S)
    require(match and match.group() == expected, "The catalogue signature changed")
    print("Ported catalogue signature matches the pinned text")


if __name__ == "__main__":
    check_pins()
    check_vendor()
    check_catalogue()
    print("Source checks passed")
