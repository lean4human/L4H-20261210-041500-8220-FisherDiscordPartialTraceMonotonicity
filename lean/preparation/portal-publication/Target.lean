import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder Matrix.Norms.L2Operator

/-- A density matrix is positive semidefinite and has trace one. -/
def FisherDiscord.IsDensity {n : Type*} [Fintype n] (ρ : Matrix n n ℂ) : Prop :=
  ρ.PosSemidef ∧ Matrix.trace ρ = 1

/-- Partial trace over the second factor in the product basis. -/
noncomputable def FisherDiscord.partialTrace₂ {d₁ d₂ : ℕ}
    (ρ : Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ) :
    Matrix (Fin d₁) (Fin d₁) ℂ :=
  fun a c => ∑ b, ρ (a, b) (c, b)

/-- The observable on the first factor tensored with the identity. -/
def FisherDiscord.liftLeft {d₁ d₂ : ℕ} (H : Matrix (Fin d₁) (Fin d₁) ℂ) :
    Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ :=
  Matrix.kroneckerMap (· * ·) H (1 : Matrix (Fin d₂) (Fin d₂) ℂ)

/-- The Hermitian symmetric logarithmic derivative equation for unitary evolution. -/
def FisherDiscord.IsSLD {n : Type*} [Fintype n] [DecidableEq n]
    (ρ H L : Matrix n n ℂ) : Prop :=
  L.IsHermitian ∧ Complex.I • (ρ * H - H * ρ) = (1 / 2 : ℂ) • (L * ρ + ρ * L)

/-- The SLD Fisher information in the normalization of Eq. (6). -/
noncomputable def FisherDiscord.fisherSLD {n : Type*} [Fintype n] [DecidableEq n]
    (ρ L : Matrix n n ℂ) : ℝ :=
  (1 / 4) * (Matrix.trace (ρ * L * L)).re

/-- The Wigner–Yanase skew information from Eq. (7). -/
noncomputable def FisherDiscord.skewWY {n : Type*} [Fintype n] [DecidableEq n]
    (ρ H : Matrix n n ℂ) : ℝ :=
  -(1 / 2) * (Matrix.trace ((CFC.sqrt ρ * H - H * CFC.sqrt ρ) ^ 2)).re

/-- The partial-trace monotonicity proposition from Li, Luo and Zhang, § VI. -/
def wishpool_target_prop : Prop :=
  ∀ (d₁ d₂ : ℕ)
    (ρ : Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ)
    (H : Matrix (Fin d₁) (Fin d₁) ℂ)
    (L₁₂ : Matrix (Fin d₁ × Fin d₂) (Fin d₁ × Fin d₂) ℂ)
    (L₁ : Matrix (Fin d₁) (Fin d₁) ℂ),
    FisherDiscord.IsDensity ρ → H.IsHermitian →
    FisherDiscord.IsSLD ρ (FisherDiscord.liftLeft (d₂ := d₂) H) L₁₂ →
    FisherDiscord.IsSLD (FisherDiscord.partialTrace₂ ρ) H L₁ →
    FisherDiscord.fisherSLD (FisherDiscord.partialTrace₂ ρ) L₁ -
        FisherDiscord.skewWY (FisherDiscord.partialTrace₂ ρ) H ≤
      FisherDiscord.fisherSLD ρ L₁₂ -
        FisherDiscord.skewWY ρ (FisherDiscord.liftLeft (d₂ := d₂) H)
