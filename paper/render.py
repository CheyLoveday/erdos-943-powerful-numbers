"""Render the article and supplement without altering Lean or source.

Use a new output directory. This is a local typesetting operation; it does
not verify mathematical claims, native Lean proofs or human visual review.
"""
from argparse import ArgumentParser
from hashlib import sha256
import json
from pathlib import Path
import shutil
import subprocess

HERE = Path(__file__).resolve().parent


def identity(path):
    data = path.read_bytes()
    return {"bytes": len(data), "sha256": sha256(data).hexdigest()}


def run(command, cwd, log=None):
    if log is None:
        subprocess.run(command, cwd=cwd, check=True)
    else:
        with log.open("wb") as handle:
            subprocess.run(command, cwd=cwd, stdout=handle,
                           stderr=subprocess.STDOUT, check=True)


def version(command):
    return subprocess.check_output(command, text=True).splitlines()[0]


def render(out, engine):
    out.mkdir(parents=True, exist_ok=False)
    build = out / "build"
    build.mkdir()
    sources = ("MANUSCRIPT.md", "SUPPLEMENT.md", "linebreaks.lua", "render.py")
    receipt = {"scope": "typesetting",
               "tools": {"pandoc": version(["pandoc", "--version"]),
                         engine: version([engine, "--version"])},
               "inputs": {name: identity(HERE / name) for name in sources},
               "documents": {}, "commands": []}
    fonts = ("STIX Two Text", "STIX Two Math") if engine == "tectonic" else (
        "DejaVu Serif", "DejaVu Math TeX Gyre")
    receipt["fonts"] = list(fonts)
    for source, stem in (("MANUSCRIPT.md", "E943"),
                         ("SUPPLEMENT.md", "E943-supplement")):
        command = ["pandoc", "--from=markdown+tex_math_dollars", "--standalone",
                   "-t", "latex", "--lua-filter=" + str(HERE / "linebreaks.lua"),
                   "-V", "geometry:margin=26mm", "-V", "fontsize=11pt",
                   "-V", "papersize=a4", "-V", f"mainfont={fonts[0]}",
                   "-V", f"mathfont={fonts[1]}", "-V", "colorlinks=true",
                   "-V", "linkcolor=blue", "-V", "urlcolor=blue",
                   str(HERE / source), "-o", str(build / (stem + ".tex"))]
        receipt["commands"].append(command)
        run(command, HERE, build / (stem + ".pandoc.log"))
        if engine == "tectonic":
            command = ["tectonic", "--only-cached", "--untrusted", "--keep-logs", stem + ".tex"]
            receipt["commands"].append(command)
            run(command, build, build / (stem + ".engine.log"))
            log = build / (stem + ".log")
        else:
            command = ["xelatex", "-interaction=nonstopmode", "-halt-on-error", stem + ".tex"]
            for i in (1, 2):
                receipt["commands"].append(command)
                run(command, build, build / (stem + f".pass{i}.log"))
            log = build / (stem + ".pass2.log")
        diagnostics = log.read_text(encoding="utf-8", errors="replace")
        if "Overfull" in diagnostics or "Missing character" in diagnostics:
            raise RuntimeError(f"Review typesetting diagnostics in {log}")
        pdf = out / (stem + ".pdf")
        shutil.copyfile(build / pdf.name, pdf)
        receipt["documents"][stem] = {"source": source, "pdf": identity(pdf),
                                     "final_log": identity(log),
                                     "overfull_or_missing_character": False}
    (out / "render-receipt.json").write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")
    print("Rendered the manuscript and supplement.")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("output", type=Path, help="New output directory")
    parser.add_argument("--engine", choices=("xelatex", "tectonic"), default="xelatex")
    args = parser.parse_args()
    render(args.output.resolve(), args.engine)


if __name__ == "__main__":
    main()
