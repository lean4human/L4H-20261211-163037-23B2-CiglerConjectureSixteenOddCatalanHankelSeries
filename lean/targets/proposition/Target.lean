import Mathlib

/-- The full assertion in Cigler's Conjecture 16, arXiv version two. -/
def wishpool_target_prop : Prop :=
  let catalanSeries : PowerSeries ℂ :=
    PowerSeries.catalanSeries.map (Nat.castRingHom ℂ)
  let catalanPowerCoeff (r : ℕ) (t : ℤ) : ℂ :=
    if 0 ≤ t then PowerSeries.coeff t.toNat (catalanSeries ^ r) else 0
  let hankel (r : ℕ) (m : ℤ) (N : ℕ) : ℂ :=
    (Matrix.of fun i j : Fin N => catalanPowerCoeff r ((i : ℤ) + j + m)).det
  let hankelSeries (r : ℕ) (m : ℤ) : PowerSeries ℂ :=
    PowerSeries.mk (hankel r m)
  let polygonalNumber (j t : ℤ) : ℚ :=
    (t : ℚ) * (((j : ℚ) - 2) * (t : ℚ) + ((j : ℚ) - 4)) / 2
  let numeratorSeries (k m : ℤ) : PowerSeries ℂ :=
    (1 + (-1 : PowerSeries ℂ) ^ k.toNat * PowerSeries.X ^ (2 * k - 1).toNat) ^
      ((k + m).toNat.choose 2 + 1) * hankelSeries (2 * k - 1).toNat m
  let palindromic (Q : Polynomial ℂ) : Prop :=
    ∀ x : ℂ, x ≠ 0 → x ^ Q.natDegree * Q.eval x⁻¹ = Q.eval x
  let skewPalindromic (Q : Polynomial ℂ) : Prop :=
    ∀ x : ℂ, x ≠ 0 → x ^ Q.natDegree * Q.eval x⁻¹ = -Q.eval x
  ∀ k m : ℤ, 1 ≤ k → 1 - k ≤ m → ∃ Q : Polynomial ℂ,
    numeratorSeries k m = (Q : PowerSeries ℂ) ∧
    (∃ d : ℕ, Q.degree = (d : WithBot ℕ) ∧
      (d : ℚ) = polygonalNumber (2 * k + 1) (m + k - 1) + (k : ℚ)) ∧
    (palindromic Q ∨ skewPalindromic Q) ∧
    (k % 4 = 1 → Even m → palindromic Q) ∧
    (k % 4 = 3 → Odd m → palindromic Q) ∧
    (k % 4 = 0 ∨ k % 4 = 2 → m % 4 = 0 ∨ m % 4 = 1 → palindromic Q)
