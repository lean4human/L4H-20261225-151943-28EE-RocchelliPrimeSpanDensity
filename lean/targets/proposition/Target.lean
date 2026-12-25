import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Data.Nat.Nth
import Mathlib.NumberTheory.PrimeCounting

def rocSpanTriple (q p r : ℕ) : Prop :=
  q.Prime ∧ p.Prime ∧ r.Prime ∧ q < p ∧ p < r ∧
  (∀ m : ℕ, q < m → m < p → ¬ m.Prime) ∧
  (∀ m : ℕ, p < m → m < r → ¬ m.Prime)

def rocShortSpan (p : ℕ) : Prop :=
  ∃ q r : ℕ, rocSpanTriple q p r ∧
    (r : ℝ) - (q : ℝ) < 2 * Real.log (p : ℝ)

noncomputable def rocSpanTerm (n : ℕ) : ℕ :=
  Nat.nth rocShortSpan (n - 1)

def wishpool_target_prop : Prop :=
  Set.Infinite {p : ℕ | rocShortSpan p} ∧
  Filter.Tendsto
    (fun n : ℕ => (n : ℝ) / (Nat.primeCounting (rocSpanTerm n) : ℝ))
    Filter.atTop (nhds (1 - 3 / (Real.exp 1) ^ 2 : ℝ))
