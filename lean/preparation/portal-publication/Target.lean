import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Tactic
import Mathlib.Logic.Equiv.List
import Mathlib.Data.List.GetD
import Mathlib.Data.List.OfFn

/- Definitions follow TrureTuring's MorseHedlund.lean and PSSValuationRefutation.lean
   at b253d330cf4d798996da941c53ba792e34f46e40. -/

/-- The length-n factor starting at position i. -/
def PSSValuation.wordFactor {A : Type*} (x : Nat → A) (n i : Nat) : Fin n → A :=
  fun k => x (i + k)

/-- All contiguous length-n factors of the infinite word. -/
noncomputable def PSSValuation.wordFactorSet {A : Type*} [Fintype A]
    (x : Nat → A) (n : Nat) : Finset (Fin n → A) := by
  classical
  exact Finset.univ.filter fun w => exists i, w = PSSValuation.wordFactor x n i

/-- Counts of letters in a finite word. -/
noncomputable def PSSValuation.parikh {A : Type*} (u : List A) : A → ℕ := by
  classical
  exact fun a => u.count a

/-- Parikh vectors of contiguous length-n factors. -/
noncomputable def PSSValuation.parikhSet {A : Type*} [Fintype A] (w : ℕ → A) (n : ℕ) :
    Finset (A → ℕ) := by
  classical
  exact (PSSValuation.wordFactorSet w n).image (fun u => PSSValuation.parikh (List.ofFn u))

/-- Abelian complexity on the original alphabet. -/
noncomputable def PSSValuation.abelianComplexity {A : Type*} [Fintype A]
    (w : ℕ → A) (n : ℕ) : ℕ :=
  (PSSValuation.parikhSet w n).card

/-- Natural sums of contiguous length-n factors under v. -/
noncomputable def PSSValuation.sumSet {A : Type*} [Fintype A]
    (w : ℕ → A) (v : A → ℕ) (n : ℕ) : Finset ℕ := by
  classical
  exact (PSSValuation.wordFactorSet w n).image (fun u => ((List.ofFn u).map v).sum)

/-- Additive complexity with natural letter weights. -/
noncomputable def PSSValuation.additiveComplexity {A : Type*} [Fintype A]
    (w : ℕ → A) (v : A → ℕ) (n : ℕ) : ℕ :=
  (PSSValuation.sumSet w v n).card

/-- Popoli–Shallit–Stipulanti, Question 31. -/
def wishpool_target_prop : Prop :=
  ∀ (A : Type) [Fintype A] (w : ℕ → A),
    ∃ v : A → ℕ, ∀ n : ℕ,
      PSSValuation.additiveComplexity w v n = PSSValuation.abelianComplexity w n
