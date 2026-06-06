# Vietnamese Translation

This fork translates *Competitive Programmer's Handbook* into Vietnamese while
keeping the upstream LaTeX source structure intact.

## Current Scope

- `book.tex`: Vietnamese title, date label, part names, bibliography label, and
  Vietnamese LaTeX language/font setup.
- `preface.tex`: translated.
- `README.md`: translated and annotated for this fork.
- `chapter01.tex` through `chapter30.tex`: translated.
- `list.tex`: bibliography entries are preserved in their original language.

## Translation Conventions

- Use English in parentheses sparingly for terms that readers are likely to
  search, discuss, or see in contest editorials using the English name.
  Example: "cây phân đoạn (Segment Tree)".
- Do not add English parentheses mechanically to every heading or every repeated
  occurrence of a term.
- "competitive programming" -> "lập trình thi đấu"; optionally add
  "(Competitive Programming)" near the start of the book.
- "algorithm" -> "thuật toán"
- "data structure" -> "cấu trúc dữ liệu"; optionally add "(Data Structure)" in
  glossary-like contexts.
- "graph" -> "đồ thị"
- "range query" -> "truy vấn đoạn (Range Query)"
- "segment tree" -> "cây phân đoạn (Segment Tree)"
- "sweep line" -> "đường quét (Sweep Line)"
- Keep names of contests, libraries, programming languages, and standard
  algorithms in their common English form unless there is an established
  Vietnamese equivalent.
- Keep code listings and identifiers unchanged unless the surrounding prose
  explicitly explains them.

## Build

The upstream project is a plain LaTeX project. For the Vietnamese translation,
LuaLaTeX is the preferred build engine because it handles Unicode Vietnamese
text without requiring the pdfLaTeX T5 Vietnamese packages:

```sh
make
```

The `Makefile` sets `TEXMFVAR=/tmp/texmf-var` so LuaLaTeX can create its font
cache in environments where the default TeX cache directory is not writable.
The equivalent manual commands are:

```sh
env TEXMFVAR=/tmp/texmf-var lualatex -interaction=nonstopmode book.tex
makeindex book.idx
env TEXMFVAR=/tmp/texmf-var lualatex -interaction=nonstopmode book.tex
env TEXMFVAR=/tmp/texmf-var lualatex -interaction=nonstopmode book.tex
```

The preamble still supports pdfLaTeX when the TeX installation includes T5 font
encoding and Vietnamese babel language support.
