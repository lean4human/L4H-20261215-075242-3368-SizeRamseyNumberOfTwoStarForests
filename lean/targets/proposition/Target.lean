import Mathlib

open scoped BigOperators

private def starForest {s : ℕ} (leaves : Fin s → ℕ) :
    SimpleGraph (Σ i : Fin s, Fin (leaves i + 1)) :=
  SimpleGraph.fromRel (fun u v ↦
    u.1 = v.1 ∧ (u.2.val = 0 ∨ v.2.val = 0))

private noncomputable def starForestSizeRamsey {s t : ℕ}
    (n : Fin s → ℕ) (m : Fin t → ℕ) : ℕ :=
  sInf {e : ℕ | ∃ (N : ℕ) (H : SimpleGraph (Fin N)),
    H.edgeSet.ncard = e ∧
      ∀ R : SimpleGraph (Fin N), R ≤ H →
        (starForest n).IsContained R ∨ (starForest m).IsContained (H \ R)}

def wishpool_target_prop : Prop :=
  ∀ (s t : ℕ), 1 ≤ s → 1 ≤ t →
    ∀ (n : Fin s → ℕ) (m : Fin t → ℕ),
      Antitone n → Antitone m → (∀ i, 1 ≤ n i) → (∀ j, 1 ≤ m j) →
        starForestSizeRamsey n m =
          ∑ k ∈ Finset.Icc 2 (s + t),
            ((Finset.univ : Finset (Fin s × Fin t)).filter
              (fun p ↦ (p.1.val + 1) + (p.2.val + 1) = k)).sup
                (fun p ↦ n p.1 + m p.2 - 1)
