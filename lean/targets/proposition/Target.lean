import Mathlib.Data.Nat.PrimeFin
import Mathlib.Data.Nat.Dist
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

def edgeRad (u v : ℕ) : ℕ := ∏ p ∈ (u * v).primeFactors, p

def radicalOption (a : ℕ → ℕ) (n x : ℕ) : Prop :=
  0 < x ∧ (∀ j : ℕ, 1 ≤ j → j < n → a j ≠ x) ∧
  1 < Nat.gcd x (a (n - 1)) ∧
  ∀ j : ℕ, 1 ≤ j → j + 1 < n → edgeRad x (a (n - 1)) ≠ edgeRad (a j) (a (j + 1))

def nearestRadicalPrefix (a : ℕ → ℕ) (N : ℕ) : Prop :=
  a 1 = 1 ∧ a 2 = 2 ∧
  ∀ n : ℕ, 3 ≤ n → n ≤ N →
    radicalOption a n (a n) ∧
    ∀ x : ℕ, radicalOption a n x →
      Nat.dist (a n) (a (n - 1)) < Nat.dist x (a (n - 1)) ∨
      (Nat.dist (a n) (a (n - 1)) = Nat.dist x (a (n - 1)) ∧ a n ≤ x)

def shannonPrimeValues (a : ℕ → ℕ) (N : ℕ) : List ℕ :=
  ((List.range N).map (fun i => a (i + 1))).filter (fun x => decide x.Prime)

def wishpool_target_prop : Prop :=
  ∃ a : ℕ → ℕ, nearestRadicalPrefix a 10000000 ∧
    shannonPrimeValues a 10000000 = [2,7,31,53,23,83,1847,1223,37,127,5531,2591] ∧
    a 6547201 = 2591
