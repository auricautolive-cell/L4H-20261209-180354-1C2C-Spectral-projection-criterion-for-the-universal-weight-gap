import Mathlib

-- note.tex §1: orthonormal eigenbasis H v_j = λ_j v_j; the columns of `v` are the v_j.
def IsOrthEigenbasis {n : ℕ} (H : Matrix (Fin n) (Fin n) ℝ)
    (v : Matrix (Fin n) (Fin n) ℝ) (lam : Fin n → ℝ) : Prop :=
  v.transpose * v = 1 ∧ H * v = v * Matrix.diagonal lam

-- note.tex §4 (before prop:projectors): weights relative to a fixed unit vector u,
-- w_j = <v_j, u>^2.
noncomputable def weightU {n : ℕ} (v : Matrix (Fin n) (Fin n) ℝ)
    (u : EuclideanSpace ℝ (Fin n)) (j : Fin n) : ℝ :=
  (∑ k : Fin n, v k j * u k) ^ 2

-- note.tex §1 / Definition VI.1 of SHG with weights relative to u: the universal
-- weight gap: for every orthonormal eigenbasis and every index of a maximal
-- eigenvalue, another index has a strictly larger weight.
def UnivGap {n : ℕ} (H : Matrix (Fin n) (Fin n) ℝ) (u : EuclideanSpace ℝ (Fin n)) : Prop :=
  ∀ (v : Matrix (Fin n) (Fin n) ℝ) (lam : Fin n → ℝ), IsOrthEigenbasis H v lam →
    ∀ i : Fin n, (∀ j, lam j ≤ lam i) → ∃ j : Fin n, j ≠ i ∧ weightU v u i < weightU v u j

-- eigenspace E_μ of H acting on Euclidean space
noncomputable def eigSp {n : ℕ} (H : Matrix (Fin n) (Fin n) ℝ) (μ : ℝ) :
    Submodule ℝ (EuclideanSpace ℝ (Fin n)) :=
  Module.End.eigenspace (Matrix.toEuclideanLin H) μ

-- q_μ = ‖P_{E_μ} u‖^2
noncomputable def projMass {n : ℕ} (H : Matrix (Fin n) (Fin n) ℝ) (μ : ℝ)
    (u : EuclideanSpace ℝ (Fin n)) : ℝ :=
  ‖(eigSp H μ).starProjection u‖ ^ 2

-- Proposition (prop:projectors). With μ0 the top eigenvalue, the condition
-- q_0 < max_{j ≥ 1} q_j / m_j (max of empty family = 0) is encoded as the existence
-- of a smaller eigenvalue μ with q_0 < q_μ / dim E_μ (equivalent since q_0 ≥ 0).
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 1 ≤ n → ∀ (H : Matrix (Fin n) (Fin n) ℝ), H.IsHermitian →
    ∀ (u : EuclideanSpace ℝ (Fin n)), ‖u‖ = 1 →
    ∀ μ0 : ℝ, eigSp H μ0 ≠ ⊥ → (∀ μ : ℝ, eigSp H μ ≠ ⊥ → μ ≤ μ0) →
      (UnivGap H u ↔
        ∃ μ : ℝ, eigSp H μ ≠ ⊥ ∧ μ < μ0 ∧
          projMass H μ0 u < projMass H μ u / (Module.finrank ℝ (eigSp H μ) : ℝ))
