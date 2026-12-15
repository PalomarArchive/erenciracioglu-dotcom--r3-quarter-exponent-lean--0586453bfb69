# Three-term progression-free sets: an upper bound with exponent 1/4 (Lean 4)

A complete Lean 4 / Mathlib proof that every subset `A ⊆ {1, …, n}` (`n ≥ 100`) with
no nontrivial three-term arithmetic progression satisfies

    |A| ≤ n · exp(1 − (log n / log log n)^(1/4) / 10^1038),

i.e. `r₃(n) ≤ n · exp(−c (log n / log log n)^(1/4))`.

- **Statement to audit:** [`Challenge.lean`](Challenge.lean) (Mathlib imports only).
- **Proof:** [`Solution.lean`](Solution.lean) and the `RothQuarter/` development
  (151 modules, no `sorry`, no custom axioms, no `native_decide`).
- **Metadata:** [`formalization.yaml`](formalization.yaml).

## Provenance

The mathematics, the written proof and the Lean development were produced by an AI
system (GPT-6.3 Astra, OpenAI) running unattended. The development was rebuilt from
source and its statement audited by a second AI system (Claude, Anthropic), which also
ported it to Lean's module system for this repository. No human expert has reviewed the
mathematics. No priority claim is made.

This repository repackages the clean exponent-1/4 theorem from
[progression-free-sets-lean](https://github.com/erenciracioglu-dotcom/progression-free-sets-lean)
(Zenodo DOI [10.5281/zenodo.25229180](https://doi.org/10.5281/zenodo.25229180)) for the
[Palomar](https://palomar-registry.org/) registry; submissions go through
https://submit.palomar-registry.org/. The proofs are unchanged apart from module headers.

## Build

    lake exe cache get
    lake build

Lean `v4.36.0`, Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`.

## Licence

MIT.
