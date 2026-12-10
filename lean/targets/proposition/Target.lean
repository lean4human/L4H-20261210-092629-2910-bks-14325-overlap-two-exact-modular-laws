import Mathlib

open scoped Classical

/-- The ranks of 14325, numbered from zero. -/
def BKS14325WholeEvent.pattern : Fin 5 → Fin 5 := ![0, 3, 2, 1, 4]

/-- Position of offset a in prescribed window t. -/
def BKS14325WholeEvent.windowIndex (j : ℕ) (t : Fin j) (a : Fin 5) :
    Fin (5 + (j - 1) * 3) :=
  ⟨t.val * 3 + a.val, by omega⟩

/-- The rank comparisons in every prescribed window. Extra occurrences are allowed. -/
def BKS14325WholeEvent.packs (j : ℕ)
    (w : Fin (5 + (j - 1) * 3) → Fin (5 + (j - 1) * 3)) : Prop :=
  ∀ (t : Fin j) (a b : Fin 5),
    (w (BKS14325WholeEvent.windowIndex j t a) <
      w (BKS14325WholeEvent.windowIndex j t b) ↔
      BKS14325WholeEvent.pattern a < BKS14325WholeEvent.pattern b)

/-- The number of permutations satisfying the prescribed windows. -/
noncomputable def BKS14325WholeEvent.count (j : ℕ) : ℕ :=
  Nat.card {w : Equiv.Perm (Fin (5 + (j - 1) * 3)) // BKS14325WholeEvent.packs j w}

/-- The modular observations on p. 49, with the preregistered exact exception criterion. -/
def wishpool_target_prop : Prop :=
  ∀ j : ℕ, 1 ≤ j →
    (BKS14325WholeEvent.count j % 10 =
      if (∃ k : ℕ, 1 ≤ k ∧ j + 1 = 2 ^ k) then 1 else 6) ∧
    ((¬ 4 ∣ BKS14325WholeEvent.count j) ↔
      ∃ i p : ℕ, p ≤ i ∧ j + 1 = 2 ^ i + 2 ^ p)
