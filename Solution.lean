module

public import RothQuarter.AIInterval

public section

/-!
# Proof of the advertised statement

The proof development lives in the `RothQuarter` directory; its final theorem is
`ShiftRoth.Pair.Optimize.Levels.interval` in `RothQuarter/AIInterval.lean`.
Comparator checks that the declaration below has exactly the statement in
`Challenge.lean` and uses only the standard axioms.
-/

theorem RothQuarter.interval (n : ℕ) (hn : 100 ≤ n) (A : Finset ℕ)
    (bd : A ⊆ Finset.Icc 1 n)
    (h : ∀ x ∈ A, ∀ y ∈ A, ∀ z ∈ A, x + y = z + z → y = z) :
    (A.card : ℝ) ≤ (n : ℝ) * Real.exp (1 - (Real.log (n : ℝ) /
      (Real.log (Real.log (n : ℝ)))) ^ ((1 : ℝ) / 4) / 10 ^ 1038) :=
  ShiftRoth.Pair.Optimize.Levels.interval n hn A bd h
