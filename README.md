# The spectral edge of sparse directed Erdős–Rényi graphs

Simon Coste and Yizhe Zhu

[Read the paper (PDF)](manuscript/spectral-edge.pdf)

This repository contains the manuscript and a Lean 4 proof of **Theorem 1
and Corollary 2 (spectral edge)**. The paper studies matrices with independent Bernoulli
entries of parameter $d/n$ for fixed $d>1$. Its main theorem identifies
the support of the limiting empirical spectral measure with the closed
disk of radius $\sqrt d$.

## Reading the proof

- [LaTeX source](manuscript/main3.tex), [bibliography](manuscript/refs.bib)
  and [figures](manuscript/figures).
- [Paper-facing Lean statements](lean/Article.lean), [proof map](lean/ProofMap.md)
  and [equation index](lean/Equations.md).
- [Lean build instructions](lean/README.md) and
  [verification record for the paper](checks/Verification.txt).

## Formal result

Start at [Verified.lean](lean/Verified.lean). For fixed real $d>1$,
`SpectralEdge.Verified.results` proves existence of the deterministic
limiting law, its exact support and maximum radius, convergence of every
fixed nonleading eigenvalue modulus to $\sqrt d$, and positive limiting
lower bounds on the fraction of eigenvalues outside each smaller disk.
`Verified.unique_limit` proves uniqueness and `Verified.spectral_edge`
uses the paper's one-based indexing.

The manuscript and the [finite-matrix proof](lean/FiniteProof.md)
use regularized log determinants, finite tree neighborhoods, and the
two-radius comparison in Section 7. The text cites known inputs that
Lean proves, including the [small singular value estimate](lean/WindowGuide.md).
The audit covers the formal results, not every sentence in the paper.
See [scope](lean/ProofMap.md#conventions-and-scope) and the
[statement and axiom audit](checks/ArticleAudit.log).

## Build

With a TeX distribution that includes latexmk and BibTeX, from the
repository root:

```sh
cd manuscript
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=build main3.tex
```

The output is `manuscript/build/main3.pdf`. For Lean, start at the
repository root with `elan` installed (the toolchain is Lean `v4.36.0`,
specified in [lean-toolchain](lean/lean-toolchain), with Mathlib tag `v4.36.0`
in [lakefile.toml](lean/lakefile.toml) and exact revision
`fc4f59e577feb1a4956671bc04ac18aaaf8cd842` pinned in
[lake-manifest.json](lean/lake-manifest.json)):

```sh
cd lean
lake exe cache get
lake build
lake env lean ArticleAudit.lean
lake env lean ../checks/Dependencies.lean
lake env lean ../checks/SectionFive.lean
lake env leanchecker --fresh --verbose Article
```

The [verification record](checks/Verification.txt) distinguishes the original
Lean audit from the later notation and exposition revision. The revised
paper uses fractional matchings in Section 7 to explain the same comparison
of weights. The Lean sources are unchanged.
The paper audit covers the 241 proof and audit modules in the record;
the Palomar challenge template is separate.

**Historical note (earlier Lean 4.19.0 environment):** The saved log
transcripts in `lean/` (`kernel-replay.log`, `verified-audit.log`,
`progress-verification.log`, `manuscript-verification.log`, `verification.log`,
and `pattern-verification.log`) are historical records from the earlier
Lean 4.19.0 / Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b` build (which
used `lake update` before the current `lake-manifest.json` was committed); they
are retained for reference and are not a claim of continuous-integration
coverage.
