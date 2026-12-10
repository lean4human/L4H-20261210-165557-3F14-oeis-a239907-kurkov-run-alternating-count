import Mathlib.Data.Nat.Size
import Mathlib.NumberTheory.Padics.PadicVal.Basic

open Finset

def A239907.cn (n k : ℕ) : ℕ :=
  ((range n.size).filter fun i => ∀ j < k, n.testBit (i + j) = true).card

noncomputable def A239907.b (n : ℕ) : ℕ :=
  ((range n.size).filter fun i => Odd (padicValNat 2 (n / 2 ^ i + 1))).card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (n : ℤ) - ∑ k ∈ Finset.Icc 1 n.size, (-1 : ℤ) ^ (k + 1) * (A239907.cn n k : ℤ) =
      (n : ℤ) - (A239907.b n : ℤ)
