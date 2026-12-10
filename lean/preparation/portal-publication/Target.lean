import Mathlib

open Matrix
open scoped BigOperators Kronecker ComplexOrder MatrixOrder

/-- Finite Kraus sum, specialized to complex square matrix algebras.
    Adapted from Alex Meiburg's Physlib MatrixMap.of_kraus (Apache-2.0),
    via TrureTuring's FiniteKrausChannel. -/
noncomputable def FullwoodParzygnatSubadditivity.krausMap {n m : ℕ}
    {ι : Type} [Fintype ι] (K : ι → Matrix (Fin m) (Fin n) ℂ) :
    Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin m) (Fin m) ℂ :=
  ∑ k : ι, {
    toFun X := K k * X * (K k).conjTranspose
    map_add' X Y := by rw [Matrix.mul_add, Matrix.add_mul]
    map_smul' r X := by rw [RingHom.id_apply, Matrix.mul_smul, Matrix.smul_mul]
  }

/-- The input-first Jamiołkowski matrix of the channel. -/
noncomputable def FullwoodParzygnatSubadditivity.jamio {n m : ℕ}
    (E : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin m) (Fin m) ℂ) :
    Matrix (Fin n × Fin m) (Fin n × Fin m) ℂ :=
  ∑ i, ∑ j, single i j 1 ⊗ₖ E (single j i 1)

/-- The quantum state over time in Equation (15). -/
noncomputable def FullwoodParzygnatSubadditivity.pdm {n m : ℕ}
    (ρ : Matrix (Fin n) (Fin n) ℂ)
    (E : Matrix (Fin n) (Fin n) ℂ →ₗ[ℂ] Matrix (Fin m) (Fin m) ℂ) :
    Matrix (Fin n × Fin m) (Fin n × Fin m) ℂ :=
  (1 / 2 : ℝ) •
    ((ρ ⊗ₖ (1 : Matrix (Fin m) (Fin m) ℂ)) * FullwoodParzygnatSubadditivity.jamio E +
      FullwoodParzygnatSubadditivity.jamio E * (ρ ⊗ₖ (1 : Matrix (Fin m) (Fin m) ℂ)))

/-- The signed spectral entropy uses Real.negMulLog on every eigenvalue. -/
noncomputable def FullwoodParzygnatSubadditivity.entropy {a : Type*}
    [Fintype a] [DecidableEq a] (X : Matrix a a ℂ) : ℝ :=
  if h : X.IsHermitian then ∑ i, Real.negMulLog (h.eigenvalues i) else 0

/-- Fullwood and Parzygnat's universal subadditivity conjecture in Remark 1. -/
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ), 1 ≤ n → 1 ≤ m →
  ∀ (ρ : Matrix (Fin n) (Fin n) ℂ), ρ.PosSemidef → trace ρ = 1 →
  ∀ (ι : Type) [Fintype ι] (K : ι → Matrix (Fin m) (Fin n) ℂ),
    (∑ k, (K k)ᴴ * K k) = 1 →
    let E := FullwoodParzygnatSubadditivity.krausMap K
    FullwoodParzygnatSubadditivity.entropy (FullwoodParzygnatSubadditivity.pdm ρ E) ≤
      FullwoodParzygnatSubadditivity.entropy ρ + FullwoodParzygnatSubadditivity.entropy (E ρ)
