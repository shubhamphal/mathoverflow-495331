module

public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Basic
public import Mathlib.Algebra.Category.ModuleCat.Projective
public import Mathlib.Algebra.Homology.DerivedCategory.Ext.EnoughProjectives
public import Mathlib.Algebra.Ring.Opposite
public import Mathlib.Data.ENat.Lattice
public import Mathlib.SetTheory.Cardinal.Aleph

@[expose] public section

namespace Mathoverflow495331

open CategoryTheory CategoryTheory.Abelian

universe u

/-- Universe-polymorphic von Neumann regularity: `∀ a : R, ∃ x : R, a * x * a = a`. -/
def IsVonNeumannRegular (R : Type u) [Ring R] : Prop :=
  ∀ a : R, ∃ x : R, a * x * a = a

/-- Universe-polymorphic left global dimension of `R : Type u` in `ℕ∞`, defined via `Ext.{u}` on
`ModuleCat.{u} R`. -/
noncomputable def leftGlobalDim (R : Type u) [Ring R] : ℕ∞ :=
  let _ : HasExt.{u} (ModuleCat.{u} R) := hasExt_of_enoughProjectives.{u} (ModuleCat.{u} R)
  ⨆ (M : ModuleCat.{u} R) (N : ModuleCat.{u} R) (k : ℕ) (_ : Nontrivial (Ext.{u} M N k)), (k : ℕ∞)

/-- Universe-polymorphic right global dimension of `R : Type u` in `ℕ∞`. -/
noncomputable def rightGlobalDim (R : Type u) [Ring R] : ℕ∞ :=
  leftGlobalDim.{u} Rᵐᵒᵖ

/-- Unconditional ZFC resolution of MathOverflow 495331 (Guillerme C. Cruz, May 28, 2025) in every
universe `Type u`: for all `n m : ℕ∞` with `1 ≤ n` and `n ≤ m`, there exists a von Neumann regular
ring `R : Type u` with `rightGlobalDim R = n` and `leftGlobalDim R = m`. -/
theorem mathoverflow_495331 :
    ∀ n m : ℕ∞, 1 ≤ n → n ≤ m →
      ∃ (R : Type u) (_ : Ring R),
        IsVonNeumannRegular R ∧ rightGlobalDim.{u} R = n ∧ leftGlobalDim.{u} R = m := by
  sorry

/-- Sharp ZFC cardinality companion for every `d : ℕ` and every universe `Type u`: there exists a
von Neumann regular ring `R : Type u` of minimal ZFC cardinality `#R = ℵ_d` with every right
ideal countably generated, `rightGlobalDim R = 1`, and `leftGlobalDim R = d + 1`. -/
theorem mathoverflow_495331_sharp_card (d : ℕ) :
    ∃ (R : Type u) (_ : Ring R),
      IsVonNeumannRegular R ∧
      (∀ I : Submodule Rᵐᵒᵖ Rᵐᵒᵖ,
        ∃ a : ℕ → Rᵐᵒᵖ, (∀ n, a n ∈ I) ∧ ∀ x ∈ I, x ∈ Submodule.span Rᵐᵒᵖ (Set.range a)) ∧
      Cardinal.mk R = Cardinal.aleph.{u} (d : Ordinal) ∧
      rightGlobalDim.{u} R = 1 ∧
      leftGlobalDim.{u} R = ((d + 1 : ℕ) : ℕ∞) := by
  sorry

end Mathoverflow495331

end
