import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
import Mathlib.Topology.Algebra.InfiniteSum.Real

open scoped BigOperators

/-- Elementary symmetric function of a vector, retaining repeated entries. -/
def KKConjectureOneNonpositive.esymm {p : ℕ} (a : Fin p → ℝ) (k : ℕ) : ℝ :=
  ((Finset.univ : Finset (Fin p)).val.map a).esymm k

/-- Consecutive inequalities in (12), including the last ratio with e₀ = 1. -/
def KKConjectureOneNonpositive.cond12 {p q : ℕ}
    (a : Fin p → ℝ) (b : Fin q → ℝ) : Prop :=
  ∀ j : ℕ, j < q →
    esymm a (p - j) / esymm b (q - j) ≤
      esymm a (p - j - 1) / esymm b (q - j - 1)

/-- The nth summand of (10), with every parameter shifted by t. -/
noncomputable def KKConjectureOneNonpositive.term {p q : ℕ}
    (a : Fin p → ℝ) (b : Fin q → ℝ) (t x : ℝ) (n : ℕ) : ℝ :=
  ((∏ i, Real.Gamma (a i + (t + n))) /
    (∏ j, Real.Gamma (b j + (t + n)))) * x ^ n / (n.factorial : ℝ)

/-- Equation (10) has the real series sum u. -/
def KKConjectureOneNonpositive.hasValue {p q : ℕ}
    (a : Fin p → ℝ) (b : Fin q → ℝ) (t x u : ℝ) : Prop :=
  HasSum (term a b t x) u

/-- Conjecture 1, the nonpositive function clause of Theorem 3,
on the common finite-series-sum domain of all four factors of (9). -/
def wishpool_target_prop : Prop :=
  ∀ (p q : ℕ) (a : Fin p → ℝ) (b : Fin q → ℝ),
    q ≤ p → (∀ i, 0 < a i) → (∀ j, 0 < b j) →
    KKConjectureOneNonpositive.cond12 a b →
    ∀ μ α β x : ℝ, 1 ≤ μ → 0 ≤ α → 0 ≤ β → 0 ≤ x →
      ∀ u₀ uα uβ uαβ : ℝ,
        KKConjectureOneNonpositive.hasValue a b μ x u₀ →
        KKConjectureOneNonpositive.hasValue a b (μ + α) x uα →
        KKConjectureOneNonpositive.hasValue a b (μ + β) x uβ →
        KKConjectureOneNonpositive.hasValue a b (μ + α + β) x uαβ →
        uα * uβ - u₀ * uαβ ≤ 0
