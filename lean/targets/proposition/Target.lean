import Mathlib

def wishpool_target_prop : Prop :=
  let minimum : ℕ → ℕ := fun k =>
    sInf {n : ℕ | 2 * k ≤ n ∧
      ∃ j < k, ¬ (n - j) ∣ n.choose k ∧
        ∀ i < k, i ≠ j → (n - i) ∣ n.choose k}
  let rate : ℕ → ℝ := fun k => Real.log (minimum k : ℝ) / (k : ℝ)
  ∃ a : ℝ, 0 < a ∧ Filter.Tendsto rate Filter.atTop (nhds a)
