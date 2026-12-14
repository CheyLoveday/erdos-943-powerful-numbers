# Publication edition build

The maintained mathematical source is [docs/proof.md](../docs/proof.md). [frontmatter.md](frontmatter.md) and [backmatter.md](backmatter.md) contain the paper-specific introduction, abstract, status and references. [MANUSCRIPT.md](MANUSCRIPT.md) is their generated reader. [SUPPLEMENT.md](SUPPLEMENT.md) is the independent supplement source. Do not edit the assembled manuscript separately.

From the repository root, check the assembly and use the local renderer with a new output directory outside the checkout:

~~~sh
python3 paper/assemble.py --check
python3 paper/render.py /path/to/new-e943-render
~~~

After authorised canonical source changes, run assemble.py with --write instead of --check. The renderer requires Python 3, Pandoc, XeLaTeX, DejaVu Serif and DejaVu Math TeX Gyre. The tested tool versions are recorded in [the draft render record](RENDER_RECORD.md). Install system dependencies separately; the renderer never fetches packages, installs a toolchain or runs Lean.

The rendering filter permits discretionary line breaks within long hexadecimal revision identifiers without modifying the Markdown or mathematical expressions. The renderer retains the two LaTeX passes, source/output hashes and actual tool versions in its new output directory. It rejects final typesetting logs reporting overfull boxes or missing characters. The resulting PDFs are draft readers, not automatically a qualified edition. PDF byte reproducibility across environments or build timestamps is not asserted.

The current five-page article and two-page supplement were built from the aligned, byte-matched source and visually inspected. Their exact files were delivered separately to the author; they have not been committed to the repository. See [RENDER_RECORD.md](RENDER_RECORD.md) for the observed identities and scope. On receipt of the actual files, compare their SHA-256 digests before adding them to the intended release branch. Alternatively regenerate the same source with the renderer and record the new output identities.

Before release, regenerate if the manuscript status or mathematical source changes; inspect every rendered page again. Bind the actual final main and supplement files in the edition record and run native odManuscript inspection under its installed contract, or document the author-approved limitation if unavailable. The earlier squarefree-kernel/norm-count PDF is not the edition corresponding to this formal proof.

Use the [release contract](../publication/RELEASE.md) and [readiness checklist](../publication/READINESS.md) to freeze the final files.
