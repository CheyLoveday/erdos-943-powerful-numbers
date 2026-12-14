"""Offline failures that a preview or the #943 source checks should catch."""

from pathlib import Path
import json
import shutil
import subprocess
import sys
import tempfile
from types import SimpleNamespace
import unittest

from scripts.prepare_odproof import preview_commands


ROOT = Path(__file__).resolve().parents[1]


class OdProofInputTests(unittest.TestCase):
    def setUp(self):
        temporary = tempfile.TemporaryDirectory()
        self.addCleanup(temporary.cleanup)
        self.out = Path(temporary.name).resolve()
        self.project = self.out / "candidate"
        shutil.copytree(
            ROOT, self.project, ignore=shutil.ignore_patterns(
                ".git", ".lake", "__pycache__", ".DS_Store",
            ),
        )

    def assert_source_rejection(self, message):
        run = subprocess.run(
            [sys.executable, "-IB", self.project / "scripts/check_sources.py"],
            capture_output=True, text=True, check=False,
        )
        self.assertNotEqual(run.returncode, 0)
        self.assertIn(message, run.stderr)

    def assert_rc1_rejection(self, message):
        args = SimpleNamespace(
            output=self.out, modal_app="preview-app",
            modal_image="im-PreviewOnly", modal_volume="preview-volume",
        )
        _, command = next(preview_commands(
            args, Path(sys.executable).absolute().with_name("odproof"),
            self.project, self.out / "reference", self.project / "verification/campaign.json",
        ))
        run = subprocess.run(command, capture_output=True, text=True, check=False)
        self.assertEqual(run.returncode, 2, run.stderr)
        self.assertIn(message, run.stderr)

    def test_altered_transitive_git_pin(self):
        path = self.project / "lake-manifest.json"
        lock = json.loads(path.read_bytes())
        lock["packages"][0]["rev"] = "0" * 40
        path.write_text(json.dumps(lock), encoding="utf-8")
        self.assert_source_rejection("The pinned Lake manifest changed")

    def test_modified_reviewed_vendor_source(self):
        manifest = self.project / "vendor/openai/lean435-port.json"
        port = json.loads(manifest.read_bytes())
        name = next(iter(port["files"]))
        path = manifest.parent / name
        path.write_bytes(path.read_bytes() + b"\n")
        self.assert_source_rejection(f"Wrong reviewed port bytes in {name}")

    def test_require_disagrees_with_manifest(self):
        lakefile = self.project / "lakefile.toml"
        lakefile.write_text(
            lakefile.read_text(encoding="utf-8").replace('rev = "v4.35.0"', 'rev = "v4.34.0"'),
            encoding="utf-8",
        )
        self.assert_rc1_rejection("Manifest disagrees with declared dependency")

    def test_omitted_module(self):
        (self.project / "E943/Grid.lean").unlink()
        self.assert_source_rejection("E943 module inventory differs")

    def test_modified_statement_witness(self):
        witness = self.project / "check/DependencyWitnesses.lean"
        witness.write_text(
            witness.read_text(encoding="utf-8").replace(
                "axiom fromOpenAI : E943.RationalSharp", "axiom fromOpenAI : True",
            ),
            encoding="utf-8",
        )
        self.assert_source_rejection("Focused witness hash differs")
        self.assert_rc1_rejection("Focused scratch differs from the reviewed hash")

    def test_conditional_theorem_substitution(self):
        file = self.project / "E943/Theorems.lean"
        file.write_text(
            file.read_text(encoding="utf-8").replace(
                "theorem ordered_powerful_pairs :",
                "theorem ordered_powerful_pairs : E943.RationalSharp →",
            ),
            encoding="utf-8",
        )
        self.assert_source_rejection("Unconditional interface differs for ordered_powerful_pairs")


if __name__ == "__main__":
    unittest.main()
