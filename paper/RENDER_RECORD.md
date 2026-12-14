# Draft reading edition — observed typesetting record

Date: 14 December 2026. Scope: model-assisted local typesetting and visual inspection only; no native Lean execution or independent human review.

The two Markdown inputs were read from the private publication branch at ddaddf49bfec6a1fb336f2dfcd6b8a301e9d84f8 and matched byte-for-byte to the Git blob identities below before rendering. The final renderer and linebreak filter are included with the source. Its output PDFs were delivered separately, not uploaded to GitHub by this preparation.

| Artifact | Bytes | SHA-256 |
| --- | ---: | --- |
| MANUSCRIPT.md | 14,391 | 20bcccbf9876c36566bc4e4f71279ce749a9e737ab37f2055331fee3c05971fe |
| SUPPLEMENT.md | 4,177 | 2957f7e63e4aa48a05bc1924061885ba81d539ee3f46d56143beae3d924e339a |
| render.py | 3,441 | 24ce1509ace240e3761bc04fb04b29d0ef85dc2b5df14d3ab904c76ea13db26a |
| linebreaks.lua | 860 | 187daae601e5faff6b9661ce1a931e8d23d2a71fcfd7fd3f2d612a6a623dedc3 |
| E943.pdf | 63,780 | 6d354e03196bf7690718d76973412ea46235e865fc5ffd2d27893d1d353ce0d3 |
| E943-supplement.pdf | 38,902 | 2d5ac384593ac6974c54ed7c48df26c55d52e8d490f93a6e074d63a742dd72c4 |

The two source Git blob identifiers are 6f7124dda903c609295acff69645f4eca3733d71 and 6b1d2dc253e13aa2b87dbb9dcc166cf15678ab44 respectively. Renderer and filter blob identifiers are 48e5dd9adfab00eb588baf7a830d272d0d260fa2 and a58bb15aa6a3b0ccce69aa977a9699c16d59fc6c.

## Actual checks

- Pandoc 3.1.11.1; XeTeX 3.141592653-2.6-0.999996 (TeX Live 2025/dev/Debian); DejaVu Serif and DejaVu Math TeX Gyre.
- First font configuration was unavailable. A subsequent render showed clipped long identifiers; the corrected renderer adds discretionary line breaks in those identifiers without changing the source. The failed configurations are not release evidence.
- Two successful XeLaTeX passes per document; no overfull or missing-character diagnostic in either final pass. Main is five A4 pages; supplement two A4 pages.
- Rendered all seven pages at 120 dpi, inspected the corrected contact sheet, checked text span boxes against a 15-point physical page boundary. A fresh render using the committed renderer implementation was pixel-identical page by page to the visually inspected render; all seven margin checks passed.
- Re-ran the existing exact Python finite replay; output matched its frozen JSON. This confirms finite controls only.
- No native odManuscript inspection, external specialist review, Lean build or formal proof status change.

The typeset draft expressly labels verification pending. It must not be used as evidence of the final proof status. Use [BUILD.md](BUILD.md) and the [release contract](../publication/RELEASE.md) to regenerate and qualify the author-approved final edition. A new render has a new byte identity even when its visual content is unchanged.
