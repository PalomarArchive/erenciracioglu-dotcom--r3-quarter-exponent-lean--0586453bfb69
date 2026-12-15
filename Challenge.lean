module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Order.Interval.Finset.Nat

public section

/-!
# An upper bound for three-term progression-free sets of integers

Let `r₃(n)` be the largest size of a subset of `{1, …, n}` containing no three-term
arithmetic progression `x, z, y` with `x + y = 2z` and `x ≠ y`.

The theorem below states that every such set `A ⊆ {1, …, n}` with `n ≥ 100` satisfies

  `|A| ≤ n · exp(1 - (log n / log log n)^(1/4) / 10^1038)`,

so `r₃(n) ≤ n · exp(-c (log n / log log n)^(1/4))` for an explicit absolute `c > 0` and
all large `n`. Here `log` is the natural logarithm.

For comparison, the published bounds of this shape are `exp(-c (log n)^(1/12))`
(Kelley–Meka, 2023) and `exp(-c (log n)^(1/9))` (Bloom–Sisask, 2023); unrefereed
preprints claim exponent `1/6`. Behrend's construction shows that the exponent cannot
exceed `1/2`.

The hypothesis `h` says that whenever `x, y, z ∈ A` satisfy `x + y = z + z`, then
`y = z` (and hence `x = z`), i.e. `A` contains only trivial progressions.
The constant `10^1038` is not optimized; it was chosen to keep the exponent simple.
-/

/-- **Three-term progression-free sets, exponent 1/4.** If `A ⊆ {1, …, n}`, `n ≥ 100`,
contains no nontrivial three-term arithmetic progression, then
`|A| ≤ n · exp(1 - (log n / log log n)^(1/4) / 10^1038)`. -/
theorem RothQuarter.interval (n : ℕ) (hn : 100 ≤ n) (A : Finset ℕ)
    (bd : A ⊆ Finset.Icc 1 n)
    (h : ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, x + y = z + z → y = z) :
    (A.card : ℝ) ≤ (n : ℝ) * Real.exp (1 - (Real.log (n : ℝ) /
      (Real.log (Real.log (n : ℝ)))) ^ ((1 : ℝ) / 4) / 10 ^ 1038) := by
  sorry
