import Mathlib

open Filter

noncomputable def erdos1183UnionClosedGuarantee (n : ℕ) : ℕ :=
  sSup {m : ℕ | ∀ χ : Finset (Fin n) → Bool,
    ∃ family : Finset (Finset (Fin n)),
      m ≤ family.card ∧
      (∃ b : Bool, ∀ A ∈ family, χ A = b) ∧
      SupClosed (family : Set (Finset (Fin n)))}

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
    (erdos1183UnionClosedGuarantee n : ℝ) < (1 + ε) ^ n
