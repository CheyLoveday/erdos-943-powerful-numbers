# Verification record

## Selected source

The project pins Lean and Mathlib at 4.36.0. Mathlib’s Git commit is `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. The [Lake manifest](../lake-manifest.json) pins its eight transitive Git packages from the [upstream Mathlib manifest](https://github.com/leanprover-community/mathlib4/blob/fc4f59e577feb1a4956671bc04ac18aaaf8cd842/lake-manifest.json), whose SHA-256 is `11887e45895bc6c521059db7957e78e9fd7aec1884e8c931db4a42be6c1af9b5`. The standalone lock was assembled from those package entries using Lake’s inherited-dependency convention. [Lean 4.36.0 notes](https://lean-lang.org/doc/reference/latest/releases/v4.36.0/) · [Lake 4.36.0 reference](https://lean-lang.org/doc/reference/4.36.0/Build-Tools-and-Distribution/Lake/)

The final declarations are `Erdos943.ordered_powerful_pairs` and `Erdos943.erdos_943`. The supporting declaration `Erdos943.weighted` states the result uniformly for positive integer weights. See the [proof crosswalk](proof.md#lean-crosswalk).

## Checks on 14 December 2026

| Check | Status |
| --- | --- |
| Source pins, 883 vendored module hashes and import inventory | Static check passed. Compared 876 module blobs with the pinned GitHub trees and the other seven modules and licence with the pinned raw files. |
| Availability of 473 direct Mathlib import paths and three Lean import paths | Checked against the pinned source trees |
| Catalogue theorem signature | Text matches the pinned Formal Conjectures declaration |
| Sharp higher abc and `E943.fromOpenAI` in the 4.36.0 environment | Pending source build and axiom check |
| Full proof, exact catalogue bridge, and final axioms | Prepared. Lean check pending. |
| Boundary examples | The expected counts match direct enumeration. Lean check pending. |

The branch is a private, uncompiled source draft. Historical verification of OpenAI’s theorem concerns its original project and exported terms. See the [source notes](sources.md#sharp-higher-abc).

## Reproduce the source checks

From the repository root, use Python 3.11 or later.

```sh
python3 -I scripts/check_sources.py
```

## Lean verification after authorisation

Start from a fresh checkout of one commit and keep the committed toolchain and manifest. Save the commit, tool versions, pins, commands, exit codes and complete logs in the verification record for that run.

First check the dependency and rational specialisation on their own. `lake exe cache get` can fetch the Mathlib cache at the manifest pin.

```sh
git rev-parse HEAD
git status --porcelain=v1
lean --version
lake --version
lake exe cache get
lake build +E943.SharpDependency:elabArts
lake env lean check/DependencyAxioms.lean
```

If a substantial port is required, retain the 4.36.0 pin and record the first failing file, declaration and error, the dependency commits and the estimated repair scope. The next commands require a successful dependency check.

```sh
lake build
lake env lean check/Boundaries.lean
lake env lean check/FinalAxioms.lean
git status --porcelain=v1
```

Accept verification when the dependency and full builds succeed, the six boundary examples check, the source pins match, and each audited declaration depends only on a subset of `propext`, `Classical.choice` and `Quot.sound`. Record the actual list for each declaration. [Lean proof validation reference](https://lean-lang.org/doc/reference/4.36.0/ValidatingProofs/)

| \(n\) | Positive ordered pairs | Catalogue ordered pairs |
| ---: | ---: | ---: |
| 0 | 0 | 1 |
| 1 | 0 | 2 |
| 2 | 1 | 1 |
| 5 | 2 | 2 |
| 8 | 1 | 3 |
| 9 | 2 | 4 |

The six examples exercise the membership conditions used by the count. The proof of the general bound is in the theorem modules. The 4.36.0 verification target is the standalone proof and its ported catalogue statement.
