# Reproducibility

The counterexample and both bounds have an analytic proof. The exact-arithmetic replay corroborates finite calculations. [Proof](PROOF.md)

From the root of a fresh release checkout run

```sh
python3 scripts/verify_repository.py
python3 scripts/check_presentation.py
python3 verification/check.py
```

The first command checks the tracked inventory, SHA-256 digests and text privacy markers. The second checks the manuscript build receipt, local links and the archived interactive guide. The third replays exact model calculations using the Python standard library. The proof explains why the upper bound applies to every policy and how the limits in the lower bound are ordered.

With a working TeX distribution and BibTeX installed, the paper can be rebuilt by running

```sh
cd paper
latexmk -g -pdf -interaction=nonstopmode -halt-on-error -file-line-error manuscript.tex
```

The PDF workflow rebuilds the paper from its LaTeX and bibliography in a fresh checkout. [PDF](paper/manuscript.pdf) · [Workflow](.github/workflows/pdf.yml) · [File inventory](MANIFEST.md)
