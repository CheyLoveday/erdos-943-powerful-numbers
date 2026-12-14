# Publication edition build

The maintained mathematical source is [docs/proof.md](../docs/proof.md). [frontmatter.md](frontmatter.md) and [backmatter.md](backmatter.md) contain the paper-specific introduction, abstract, status and references. [MANUSCRIPT.md](MANUSCRIPT.md) is their generated reader. [SUPPLEMENT.md](SUPPLEMENT.md) is the independent supplement source. Do not edit the assembled manuscript separately.

From the repository root, with Python 3:

~~~sh
python3 paper/assemble.py --check
~~~

After authorised source changes, run the same command with --write instead. For a draft PDF build, choose an empty output directory and install a recorded Pandoc and XeLaTeX environment separately.

~~~sh
mkdir -p "$OUT"
pandoc --version
xelatex --version
pandoc --from=markdown+tex_math_dollars --pdf-engine=xelatex \
  -V geometry:margin=26mm -V fontsize=11pt \
  paper/MANUSCRIPT.md -o "$OUT/E943.pdf"
pandoc --from=markdown+tex_math_dollars --pdf-engine=xelatex \
  -V geometry:margin=26mm -V fontsize=11pt \
  paper/SUPPLEMENT.md -o "$OUT/E943-supplement.pdf"
~~~

The two PDFs must be rendered and visually inspected before edition freeze. Verify every formula, heading, reference, diagram and proof-to-Lean correspondence, and record exact source and output hashes and tool versions. Native odManuscript inspection is a separate task: create the real main/supplement edition record from the produced bytes and use the installed version's documented inspector. No native inspection or PDF build has been performed for this aligned manuscript in this publication commit. The previously prepared draft PDFs follow a different small-fibre argument and are not represented as the current edition.

Use the [release contract](../publication/RELEASE.md) to freeze the final files.
