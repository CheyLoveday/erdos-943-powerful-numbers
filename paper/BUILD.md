# Publication edition build

[docs/proof.md](../docs/proof.md) is the editable mathematical source. [frontmatter.md](frontmatter.md) and [backmatter.md](backmatter.md) supply the article framing and bibliographic notes. [MANUSCRIPT.md](MANUSCRIPT.md) is the generated Pandoc source. [SUPPLEMENT.md](SUPPLEMENT.md) is the editable verification supplement.

From the repository root:

~~~sh
python3 paper/assemble.py --check
python3 paper/render.py /path/to/new-e943-render --engine tectonic
~~~

Use the [article PDF](E943.pdf) and [supplement PDF](E943-supplement.pdf) for reading. A regeneration of the manuscript assembly must agree byte for byte with the generated source. When the editable sources change, regenerate with the --write option and run --check again.

The Tectonic route uses Pandoc 3.9.0, Tectonic 0.16.9, STIX Two Text and STIX Two Math. It uses cached resources. The XeLaTeX route uses the original DejaVu font selection. The renderer saves the generated TeX, typesetting logs and hashes in a new directory. It rejects missing glyphs and overfull boxes. Verify resulting PDF bytes against the edition inventory. TeX builds in other environments can produce different bytes.

[Render record](RENDER_RECORD.md) · [Author-side review](REVIEW.md) · [Edition inventory](../publication/edition.json)
