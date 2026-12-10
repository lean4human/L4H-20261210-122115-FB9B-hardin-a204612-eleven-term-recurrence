import Mathlib

/-- Integer determinant of a block of two consecutive rows and columns. -/
def HardinA204612Target.minor {n : ℕ}
    (A : Matrix (Fin (n + 1)) (Fin 5) (Fin 2)) (i : Fin n) (j : Fin 4) : ℤ :=
  Matrix.det !![((A i.castSucc j.castSucc).val : ℤ), ((A i.castSucc j.succ).val : ℤ);
    ((A i.succ j.castSucc).val : ℤ), ((A i.succ j.succ).val : ℤ)]

/-- The grid of block determinants is nondecreasing to the right and down. -/
def HardinA204612Target.OrderedMinors {n : ℕ}
    (A : Matrix (Fin (n + 1)) (Fin 5) (Fin 2)) : Prop :=
  (∀ i : Fin n, Monotone (HardinA204612Target.minor A i)) ∧
    (∀ j : Fin 4, Monotone (fun i : Fin n => HardinA204612Target.minor A i j))

/-- The integer-valued count of qualifying arrays. -/
noncomputable def HardinA204612Target.a (n : ℕ) : ℤ :=
  (Nat.card {A : Matrix (Fin (n + 1)) (Fin 5) (Fin 2) // HardinA204612Target.OrderedMinors A} : ℤ)

/-- The empirical recurrence in the FORMULA field of OEIS A204612. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 15 < n →
    HardinA204612Target.a n = 18 * HardinA204612Target.a (n - 1) -
      73 * HardinA204612Target.a (n - 2) - 256 * HardinA204612Target.a (n - 3) +
      2060 * HardinA204612Target.a (n - 4) - 1216 * HardinA204612Target.a (n - 5) -
      12612 * HardinA204612Target.a (n - 6) + 18224 * HardinA204612Target.a (n - 7) +
      20992 * HardinA204612Target.a (n - 8) - 40064 * HardinA204612Target.a (n - 9) -
      9984 * HardinA204612Target.a (n - 10) + 24576 * HardinA204612Target.a (n - 11)
