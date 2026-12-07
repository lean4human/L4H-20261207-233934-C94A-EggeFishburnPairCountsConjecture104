import Mathlib

/-- In a one-line permutation, forbid a rising adjacent pair followed later by the
    predecessor of its first value. List positions are zero-based. -/
def EggeTenFour.IsFishburn (p : List ℕ) : Prop :=
  ∀ i j, i + 1 < j → j < p.length →
    ¬ (p.getD i 0 = p.getD j 0 + 1 ∧ p.getD j 0 + 1 < p.getD (i + 1) 0)

/-- Realize a classical permutation pattern by replacing its ranks by increasing
    values and taking the resulting list as a subsequence. -/
def EggeTenFour.Occurs (pattern p : List ℕ) : Prop :=
  let k := pattern.foldr max 0
  ∃ x : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < k → x i < x (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ k → x i ∈ p) ∧
    (pattern.map x).Sublist p

/-- The finite set of length-`n` Fishburn permutations avoiding every listed pattern. -/
def EggeTenFour.avoiders (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧ EggeTenFour.IsFishburn p ∧
    ∀ pattern ∈ patterns, ¬ EggeTenFour.Occurs pattern p}

/-- Egge, arXiv:2208.01484v1, Conjecture 10.4. At `n = 1` the formula is `1`. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    (EggeTenFour.avoiders n [[1, 3, 2, 4], [2, 1, 4, 3]]).ncard = (n - 1) * 2 ^ (n - 2) + 1 ∧
    (EggeTenFour.avoiders n [[1, 4, 2, 3], [2, 1, 4, 3]]).ncard = (n - 1) * 2 ^ (n - 2) + 1 ∧
    (EggeTenFour.avoiders n [[1, 4, 2, 3], [3, 1, 2, 4]]).ncard = (n - 1) * 2 ^ (n - 2) + 1
