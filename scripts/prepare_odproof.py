"""Stage one committed #943 revision and run its three offline odProof previews."""

import argparse
from hashlib import sha256
from importlib.metadata import version
import json
from pathlib import Path
import shlex
import shutil
import subprocess
import sys
import tarfile

ROOT = Path(__file__).resolve().parents[1]
METADATA = ("lean-toolchain", "lakefile.toml", "lake-manifest.json")
STAGES = ("dependency", "deduction", "strict")


def write_json(path, value):
    path.write_text(json.dumps(value, indent=2, sort_keys=True) + "\n", encoding="utf-8")


def git(*args):
    return subprocess.check_output(["git", "-C", str(ROOT), *args], text=True).strip()


def stage_candidate(commit, candidate):
    candidate.mkdir()
    with subprocess.Popen(
        ["git", "-C", str(ROOT), "archive", "--format=tar", commit], stdout=subprocess.PIPE,
    ) as archive:
        with tarfile.open(fileobj=archive.stdout, mode="r|") as files:
            files.extractall(candidate, filter="data")
        if archive.wait() != 0:
            raise SystemExit("Could not export the selected Git commit")
    subprocess.run([sys.executable, "-IB", candidate / "scripts/check_sources.py"], check=True)


def stage_reference(candidate, reference):
    template = candidate / "verification/reference"
    shutil.copytree(template, reference)
    for name in METADATA:
        shutil.copyfile(candidate / name, reference / name)

    # Rebuild these sources in the reference role. The overlay supplies its own
    # statement modules and final theorems.
    for source in sorted((candidate / "E943").glob("*.lean")):
        dest = reference / "E943" / source.name
        if source.name not in {"Theorems.lean", "Catalogue.lean"} and not dest.exists():
            shutil.copyfile(source, dest)
    shutil.copytree(candidate / "vendor/openai", reference / "vendor/openai")


def ledger_policy(out, planned, existing):
    if existing is None:
        return Path(shutil.copyfile(planned, out / "campaign.json"))
    existing = existing.resolve(strict=True)
    if existing.read_bytes() != planned.read_bytes():
        raise SystemExit("The existing campaign policy differs from the selected commit")
    return existing


def preview_commands(args, cli, candidate, reference, campaign):
    config = candidate / "verification"
    selection = json.loads((config / "selection.json").read_bytes())
    common = [
        "--modal", "--modal-app", args.modal_app, "--modal-image", args.modal_image,
        "--modal-volume", args.modal_volume,
        "--modal-environment", selection["mathlib_environment"],
        "--campaign-budget", str(campaign),
    ]
    strict = ["--reference", str(reference), "--independent-reference-layout"]
    for flag, names in (
        ("--target", selection["targets"]),
        ("--protected-definition", selection["protected_definitions"]),
    ):
        for name in names:
            strict.extend((flag, name))
    for stage in STAGES:
        profile = config / ("allocation-strict.json" if stage == "strict" else "allocation-focused.json")
        selected = strict if stage == "strict" else [
            "--focused-checks", str(config / f"{stage}.json"), "--keep-for-repair",
        ]
        yield stage, [
            str(cli), "verify", str(candidate), str(args.output / f"{stage}-result"),
            *common, "--allocation-profile", str(profile), *selected, "--check-only",
        ]


def record_reference_sources(reference, out):
    files = sorted(
        [reference / name for name in METADATA] + list(reference.rglob("*.lean"))
    )
    manifest = "\n".join(
        f"{sha256(path.read_bytes()).hexdigest()}  {path.relative_to(reference).as_posix()}"
        for path in files
    ) + "\n"
    (out / "reference.sha256").write_text(manifest, encoding="utf-8")
    return sha256(manifest.encode()).hexdigest()


def run_preview(stage, command, out):
    (out / f"{stage}.command.txt").write_text(shlex.join(command) + "\n", encoding="utf-8")
    result = subprocess.run(command, capture_output=True, check=False)
    (out / f"{stage}.stderr").write_bytes(result.stderr)
    report = out / f"{stage}.preview.json"
    report.write_bytes(result.stdout)
    if result.returncode:
        raise SystemExit(f"odProof {stage} preview exited {result.returncode}. See {stage}.stderr.")
    preview = json.loads(result.stdout)
    counts = {role: row["lean_files"] for role, row in preview["source_inventory"].items()}
    # In a focused preview odProof includes the selected scratch in the Lean file count.
    expected = {"candidate": 898, "reference": 897} if stage == "strict" else {"candidate": 899}
    if preview["operation"] != "modal-preview" or counts != expected:
        raise SystemExit(f"{stage} preview selected unexpected sources {counts}")
    if stage != "strict" and preview.get("scope") != "FOCUSED_CHECKS":
        raise SystemExit(f"{stage} preview is missing the focused scope")
    if not preview["campaign_snapshot"]["fits_at_preview"]:
        raise SystemExit(f"{stage} preview exceeds the campaign's available reservation")
    print(f"{stage} selection {preview['selection_sha256']}", flush=True)
    return preview["selection_sha256"]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("output", type=lambda p: Path(p).resolve(), help="new directory for inputs and previews")
    parser.add_argument("--modal-app", default="preview-app")
    parser.add_argument("--modal-image", default="im-PreviewOnly")
    parser.add_argument("--modal-volume", default="preview-volume")
    parser.add_argument("--campaign", type=Path, help="existing shared campaign policy and ledger location")
    args = parser.parse_args()
    if sys.version_info[:2] != (3, 12) or version("odproof") != "0.1.0rc1" or version("modal") != "1.6.4":
        raise SystemExit("Run from the odProof 0.1.0rc1 and Modal 1.6.4 Python 3.12 environment")
    cli = Path(sys.executable).absolute().with_name("odproof")

    commit = git("rev-parse", "HEAD")
    out = args.output
    out.mkdir(mode=0o700)
    candidate, reference = out / "candidate", out / "reference"
    stage_candidate(commit, candidate)
    stage_reference(candidate, reference)
    campaign = ledger_policy(out, candidate / "verification/campaign.json", args.campaign)
    reference_digest = record_reference_sources(reference, out)
    selections = {}
    for stage, command in preview_commands(args, cli, candidate, reference, campaign):
        selections[stage] = run_preview(stage, command, out)
    write_json(out / "inputs.json", {
        "candidate_commit": commit,
        "candidate_tree": git("rev-parse", f"{commit}^{{tree}}"),
        "reference_manifest_sha256": reference_digest,
        "selection_sha256": selections,
        "odproof": "0.1.0rc1",
        "modal": "1.6.4",
        "python": sys.version.split()[0],
        "campaign_sha256": sha256(campaign.read_bytes()).hexdigest(),
    })


if __name__ == "__main__":
    main()
