import Mathlib

def wishpool_target_prop : Prop :=
  let initial (u : ℕ → ℕ) : Prop := u 0 = 0 ∧ u 1 = 1
  let transcendentalSeries (u : ℕ → ℕ) : Prop :=
    let series : PowerSeries ℚ := PowerSeries.mk (fun n => (u n : ℚ))
    let coefficients : Polynomial ℚ →ₐ[ℚ] PowerSeries ℚ :=
      Polynomial.aeval (PowerSeries.X : PowerSeries ℚ)
    ∀ p : Polynomial (Polynomial ℚ),
      p ≠ 0 → Polynomial.eval₂ coefficients.toRingHom series p ≠ 0
  (∀ (m : ℕ), 2 ≤ m → ∀ a : ℕ → ℕ,
    initial a →
    (∀ n : ℕ, 1 ≤ n →
      a (2 * n) = a n ∧
      a (2 * n + 1) = a n + a (n + (if m ∣ a n then 0 else 1))) →
    transcendentalSeries a) ∧
  (∀ b : ℕ → ℕ,
    initial b →
    (∀ n : ℕ, 1 ≤ n →
      b (2 * n) = b n ∧
      b (2 * n + 1) = b n + b (n + (1 - b n % 2))) →
    transcendentalSeries b) ∧
  (∀ s : ℕ → ℕ,
    initial s →
    (∀ n : ℕ, 1 ≤ n →
      s (2 * n) = s n ∧
      s (2 * n + 1) = s n + 2 * s (n + s n % 2) + 1) →
    transcendentalSeries s)
