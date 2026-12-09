import Mathlib

open Matrix
open scoped BigOperators CStarAlgebra ComplexOrder MatrixOrder

/-- A positive semidefinite local density matrix of trace one. -/
def QuintaEtAlConjecture1.DensityState (n : Type*) [Fintype n] [DecidableEq n] :=
  {ρ : CStarMatrix n n ℂ // 0 ≤ ρ ∧ Matrix.trace ρ = 1}

/-- The matrix of the pure state given by the amplitude function. -/
noncomputable def QuintaEtAlConjecture1.rankOneDensity {n : Type*} [Fintype n]
    (v : n → ℂ) : Matrix n n ℂ :=
  vecMulVec v (star v)

/-- Sum the diagonal blocks indexed by the first factor. -/
noncomputable def QuintaEtAlConjecture1.partialTraceFirst {A B : Type*} [Fintype A]
    (joint : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun i j => ∑ a, joint (a, i) (a, j)

/-- Combine basis labels on lost and retained sites. -/
def QuintaEtAlConjecture1.joinLocal {V L : Type} [DecidableEq V] (J : Finset V)
    (z : J → L) (x : {v : V // v ∉ J} → L) (v : V) : L :=
  if h : v ∈ J then z ⟨v, h⟩ else x ⟨v, h⟩

/-- Trace out exactly the sites in the loss set. -/
noncomputable def QuintaEtAlConjecture1.partialTraceLocal {V L : Type} [Fintype V] [DecidableEq V]
    [Fintype L] [DecidableEq L]
    (ρ : Matrix (V → L) (V → L) ℂ) (J : Finset V) :
    Matrix ({v : V // v ∉ J} → L) ({v : V // v ∉ J} → L) ℂ :=
  QuintaEtAlConjecture1.partialTraceFirst
    (ρ.submatrix (fun q => QuintaEtAlConjecture1.joinLocal J q.1 q.2)
      (fun q => QuintaEtAlConjecture1.joinLocal J q.1 q.2))

/-- The matrix is a finite convex combination of products of local density states. -/
def QuintaEtAlConjecture1.IsFullySeparableLocal {V L : Type} [Fintype V] [DecidableEq V]
    [Fintype L] [DecidableEq L]
    (ρ : Matrix (V → L) (V → L) ℂ) : Prop :=
  ∃ (k : ℕ) (p : Fin k → ℝ) (σ : Fin k → V → QuintaEtAlConjecture1.DensityState L),
    (∀ j, 0 ≤ p j) ∧ (∑ j, p j) = 1 ∧
      ∀ x y, ρ x y = ∑ j, (p j : ℂ) * ∏ v, (σ j v).val (x v) (y v)

/-- Initial entanglement and the two loss thresholds in § III. -/
def QuintaEtAlConjecture1.IsMResistant {V L : Type} [Fintype V] [DecidableEq V]
    [Fintype L] [DecidableEq L] (m : ℕ) (ψ : (V → L) → ℂ) : Prop :=
  (¬ QuintaEtAlConjecture1.IsFullySeparableLocal (QuintaEtAlConjecture1.rankOneDensity ψ)) ∧
  (∀ J : Finset V, J.card = m →
    ¬ QuintaEtAlConjecture1.IsFullySeparableLocal
      (QuintaEtAlConjecture1.partialTraceLocal (QuintaEtAlConjecture1.rankOneDensity ψ) J)) ∧
  (∀ J : Finset V, J.card = m + 1 →
    QuintaEtAlConjecture1.IsFullySeparableLocal
      (QuintaEtAlConjecture1.partialTraceLocal (QuintaEtAlConjecture1.rankOneDensity ψ) J))

/-- Quinta–André–Burchardt–Życzkowski, arXiv:1908.10390v1, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ N m : ℕ, 3 ≤ N → m + 2 ≤ N →
    ∃ (d : ℕ) (ψ : (Fin N → Fin d) → ℂ),
      (∑ x, Complex.normSq (ψ x)) = 1 ∧ QuintaEtAlConjecture1.IsMResistant m ψ
