"""Check the frozen source, signatures and odProof input policy without Lean."""

from hashlib import sha1, sha256
import json
from pathlib import Path
import re
import tomllib

ROOT = Path(__file__).resolve().parents[1]
TOOLCHAIN = "leanprover/lean4:v4.35.0"
MATHLIB = "56a005855ea17e0b0958f73ec801ae140b0a1679"
LOCK_SHA256 = "2a4ac13bb98b4fc2e7eb14b3f55420a1f13aa3b16c05acc7cefd69f0684b756b"
OPENAI = "0a7d702ba75db81ba09de7600adeefcd637588c1"
SHARP = "OAI.NumberTheory.Vojta.Unbounded.sharp_higher_abc"
SOURCE_MODULES = {
    "Arithmetic", "Asymptotics", "Catalogue", "Counting", "Divisors", "Grid", "Places",
    "Pool", "Quadratic", "SharpDependency", "SharpInput", "Statement", "Telescope", "Theorems",
}
TARGETS = {
    "weighted": "E943/Theorems.lean",
    "ordered_powerful_pairs": "E943/Theorems.lean",
    "erdos_943": "E943/Catalogue.lean",
}
PROTECTED = [
    "Nat.Full", "Nat.Powerful", "E943.pairs", "E943.orderedPairs", "E943.cataloguePairs",
    "Set.indicatorOne", "AdditiveCombinatorics.sumConv", "AdditiveCombinatorics.sumRep",
    "E943.rationalRadical", "E943.RationalSharp",
]
AXIOMS = ["propext", "Classical.choice", "Quot.sound"]


def require(ok, message):
    if not ok:
        raise SystemExit(message)


def read_json(path):
    return json.loads(path.read_text(encoding="utf-8"))


def check_pins():
    config = tomllib.loads((ROOT / "lakefile.toml").read_text(encoding="utf-8"))
    lock = (ROOT / "lake-manifest.json").read_bytes()
    require(sha256(lock).hexdigest() == LOCK_SHA256, "The pinned Lake manifest changed")
    manifest = json.loads(lock)
    toolchain = (ROOT / "lean-toolchain").read_text().strip()
    require(toolchain == TOOLCHAIN, "Unexpected Lean pin")
    require(config.get("defaultTargets") == ["E943"], "Unexpected default target")
    require(config["name"] == manifest["name"], "Package names disagree")
    require(config.get("leanOptions") == {"autoImplicit": False}, "Unexpected Lean options")
    require(config.get("lean_lib") == [{"name": "OAI", "srcDir": "vendor/openai"}, {"name": "E943"}],
            "Unexpected library layout")
    require(config.get("require") == [
        {"name": "mathlib", "scope": "leanprover-community", "rev": "v4.35.0"}
    ], "Unexpected Mathlib requirement")
    entries = manifest["packages"]
    require(len(entries) == len({row["name"] for row in entries}) == 9, "Wrong Lake pin inventory")
    for row in entries:
        require(row["type"] == "git" and re.fullmatch(r"[a-f0-9]{40}", row["rev"]),
                f"Unpinned package {row['name']}")
        require(row["inherited"] == (row["name"] != "mathlib"),
                f"Wrong inheritance for {row['name']}")
    exact = next(row for row in entries if row["name"] == "mathlib")
    require(exact["rev"] == MATHLIB and exact["inputRev"] == "v4.35.0"
            and exact["scope"] == "leanprover-community"
            and exact["url"] == "https://github.com/leanprover-community/mathlib4",
            "Mathlib configuration and manifest disagree")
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
    require(seen == set(imports) and len(seen) == 883, "Wrong OpenAI module inventory")
    require(external == set(record["unbundled_direct_imports"])
            and all(name.split(".")[0] in {"Lean", "Mathlib"} for name in external),
            "An import falls outside the pinned Lean and Mathlib sources")
    print(f"OpenAI source hashes and import inventory match for {len(seen)} modules")


def signature(path, kind, name):
    """Read the leading type of one of this project's fixed-format declarations."""
    content = path.read_text(encoding="utf-8")
    match = re.search(
        rf"^(?:public )?{kind} +{re.escape(name)}[ \t]*:(.*?)(?=[ \t]+:=|\n\n|\Z)",
        content, re.M | re.S,
    )
    require(match is not None, f"Missing or changed declaration {name} in {path}")
    return " ".join(match.group(1).split())


def check_interfaces():
    expected = (ROOT / "docs/catalogue-target.txt").read_text(encoding="utf-8").strip()
    candidate = (ROOT / "E943/Catalogue.lean").read_text(encoding="utf-8")
    match = re.search(r"^theorem erdos_943 :\n.*?(?= := by)", candidate, re.M | re.S)
    require(match and match.group() == expected, "The catalogue signature changed")

    ref = ROOT / "verification/reference"
    require({path.relative_to(ref).as_posix() for path in ref.rglob("*.lean")} ==
            {"E943.lean", "E943/Reference.lean", "E943/SharpInput.lean", "E943/Statement.lean"},
            "Reference module inventory changed")
    scopes = {
        name: signature(ROOT / relative, "theorem", name)
        for name, relative in TARGETS.items()
    }
    for name, target in scopes.items():
        witness = signature(ROOT / "check/Boundaries.lean", "axiom", name)
        reference = signature(ref / "E943/Reference.lean", "theorem", name)
        require(target == witness == reference, f"Unconditional interface differs for {name}")

    dependency_witness = ROOT / "check/DependencyWitnesses.lean"
    upstream = ROOT / "vendor/openai/OAI/NumberTheory/Vojta/Unbounded/SharpHigherAbc.lean"
    require(signature(upstream, "theorem", "sharp_higher_abc") ==
            signature(dependency_witness, "axiom", "sharp_higher_abc"), "Sharp higher abc type differs")
    require(signature(ROOT / "E943/SharpDependency.lean", "theorem", "fromOpenAI") == "RationalSharp"
            and signature(dependency_witness, "axiom", "fromOpenAI") == "E943.RationalSharp",
            "The rational specialisation type differs")
    print("Dependency, three unconditional theorem signatures and ported catalogue text match")


def check_selections():
    paths = {path.relative_to(ROOT).as_posix() for path in (ROOT / "E943").rglob("*.lean")}
    require(paths == {f"E943/{module}.lean" for module in SOURCE_MODULES}
            and (ROOT / "E943.lean").is_file(), "E943 module inventory differs")

    directory = ROOT / "verification"
    selection = read_json(directory / "selection.json")
    require(selection["targets"] == [f"Erdos943.{name}" for name in TARGETS]
            and selection["protected_definitions"] == PROTECTED, "Strict selection differs")
    for phase, module, file, roots in (
        ("dependency", "E943.SharpDependency", "check/DependencyWitnesses.lean",
         (SHARP, "E943.fromOpenAI")),
        ("deduction", "E943", "check/Boundaries.lean", selection["targets"]),
    ):
        build, scratch = read_json(directory / f"{phase}.json")["checks"]
        require(build["module"] == module and build["requires"] == []
                and scratch["requires"] == [build["id"]], f"{phase} build selection differs")
        require(scratch["scratch"] == file and
                scratch["sha256"] == sha256((ROOT / file).read_bytes()).hexdigest(),
                f"Focused witness hash differs for {phase}")
        require(scratch["axioms"] == {root: AXIOMS for root in roots}
                and scratch["type_witnesses"] == {
                    root: f"E943Witness.{root.rsplit('.', 1)[1]}" for root in roots
                }, f"Focused statement or axiom selection differs for {phase}")
    print("898 project modules, two focused witness hashes and strict target selection match")


if __name__ == "__main__":
    check_pins()
    check_vendor()
    check_selections()
    check_interfaces()
    print("Source checks passed")
