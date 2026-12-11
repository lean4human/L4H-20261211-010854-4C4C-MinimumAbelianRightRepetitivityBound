import Mathlib

def wishpool_target_prop : Prop :=
  let periodic := fun (r : ℕ) (w : ℤ → Fin r) =>
    ∃ p : ℕ, 0 < p ∧ ∀ i : ℤ, w (i + (p : ℤ)) = w i
  let rightRepetitive := fun (r k bound : ℕ) (w : ℤ → Fin r) =>
    ∀ i : ℤ, ∃ d : ℕ, 0 < d ∧ d ≤ bound ∧
      ∀ (j : Fin k) (a : Fin r),
        let block := fun (s : ℤ) =>
          List.ofFn (fun t : Fin d => w (s + (t.val : ℤ)))
        (block (i + 1 + (j.val : ℤ) * (d : ℤ))).count a =
          (block (i + 1)).count a
  ∃ threshold : ℕ → ℕ, Computable threshold ∧
    ∀ k : ℕ, 0 < k →
      let bound := threshold k
      0 < bound ∧
        (∃ r : ℕ, 0 < r ∧ ∃ w : ℤ → Fin r,
          rightRepetitive r k bound w ∧ ¬ periodic r w) ∧
        (∀ (r : ℕ) (w : ℤ → Fin r),
          0 < r → rightRepetitive r k (bound - 1) w → periodic r w)
