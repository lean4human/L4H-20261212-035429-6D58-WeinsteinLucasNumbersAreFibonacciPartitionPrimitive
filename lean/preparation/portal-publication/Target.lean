import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let f (j : ℕ) : ℕ := Nat.fib (j + 1)
  let weight (s : Finset ℕ) : ℕ := ∑ j ∈ s, f j
  let isPartition (n : ℕ) (s : Finset ℕ) : Prop :=
    (∀ j ∈ s, 1 ≤ j) ∧ weight s = n
  let partitionCount (n : ℕ) : ℕ := Nat.card {s : Finset ℕ // isPartition n s}
  let isZeckendorf (n : ℕ) (s : Finset ℕ) : Prop :=
    isPartition n s ∧ ∀ a ∈ s, ∀ b ∈ s, a < b → a + 2 ≤ b
  let isFSimple (n : ℕ) : Prop :=
    ∃ s : Finset ℕ, isZeckendorf n s ∧ ∀ a ∈ s, ∀ b ∈ s, a % 2 = b % 2
  let isFPrimitive (k : ℕ) : Prop :=
    1 < k ∧ ∃ n : ℕ,
      0 < n ∧ partitionCount n = k ∧
      (∀ m : ℕ, 0 < m → partitionCount m = k → n ≤ m) ∧ isFSimple n
  ∀ i : ℕ, 1 < i → isFPrimitive (f i + f (i + 2))
