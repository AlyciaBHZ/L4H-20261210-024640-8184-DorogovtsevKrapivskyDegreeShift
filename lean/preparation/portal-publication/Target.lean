import Mathlib

open Finset

def DorogovtsevKrapivskyDegreeShift.dsc {V : Type} [DecidableEq V]
    (v₀ : V) (v : ℕ → Finset V → V) : ℕ → Finset (Finset V)
  | 0 => {{v₀}}
  | s + 1 => DorogovtsevKrapivskyDegreeShift.dsc v₀ v s ∪
      (DorogovtsevKrapivskyDegreeShift.dsc v₀ v s).biUnion
        (fun σ => σ.powerset.image (fun β => insert (v (s + 1) σ) β))

def DorogovtsevKrapivskyDegreeShift.upperDegree {V : Type} [DecidableEq V]
    (C : Finset (Finset V)) (τ : Finset V) : ℕ :=
  (C.filter (fun ρ => τ ⊆ ρ ∧ ρ.card = τ.card + 1)).card

def DorogovtsevKrapivskyDegreeShift.degreeSet {V : Type} [DecidableEq V]
    (C : Finset (Finset V)) (d : ℕ) : Set ℕ :=
  {k | ∃ τ ∈ C, τ.card = d + 1 ∧ DorogovtsevKrapivskyDegreeShift.upperDegree C τ = k}

def wishpool_target_prop : Prop :=
  ∀ (V : Type) [DecidableEq V] (v₀ : V) (v : ℕ → Finset V → V),
    Function.Injective (Function.uncurry v) → (∀ s σ, v s σ ≠ v₀) →
    ∀ d n : ℕ, 1 ≤ d → d + 1 ≤ n →
      DorogovtsevKrapivskyDegreeShift.degreeSet
          (DorogovtsevKrapivskyDegreeShift.dsc v₀ v n) d =
        insert 0 (DorogovtsevKrapivskyDegreeShift.degreeSet
          (DorogovtsevKrapivskyDegreeShift.dsc v₀ v (n - d)) 0)
