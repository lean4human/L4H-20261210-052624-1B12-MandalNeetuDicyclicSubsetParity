import Mathlib

open Finset

def dicyclicQ63ProductSet {G : Type*} [Group G] [DecidableEq G]
    (A : Finset G) : Finset G :=
  (A.product A).image fun xy => xy.1 * xy.2

def dicyclicQ63RightQuotientSet {G : Type*} [Group G] [DecidableEq G]
    (A : Finset G) : Finset G :=
  (A.product A).image fun xy => xy.1 * xy.2⁻¹

def dicyclicQ63SumDominantCount (G : Type*) [Group G] [Fintype G] [DecidableEq G]
    (m : ℕ) : ℕ :=
  ((univ : Finset G).powersetCard m |>.filter fun A =>
    (dicyclicQ63RightQuotientSet A).card < (dicyclicQ63ProductSet A).card).card

def dicyclicQ63DifferenceDominantCount (G : Type*) [Group G] [Fintype G] [DecidableEq G]
    (m : ℕ) : ℕ :=
  ((univ : Finset G).powersetCard m |>.filter fun A =>
    (dicyclicQ63ProductSet A).card < (dicyclicQ63RightQuotientSet A).card).card

def dicyclicQ63BalancedCount (G : Type*) [Group G] [Fintype G] [DecidableEq G]
    (m : ℕ) : ℕ :=
  ((univ : Finset G).powersetCard m |>.filter fun A =>
    (dicyclicQ63ProductSet A).card = (dicyclicQ63RightQuotientSet A).card).card

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (hn : 3 ≤ n),
    letI : NeZero n := ⟨by omega⟩
    ∀ (m : ℕ), 2 ≤ m → m ≤ 2 * n →
      Even (dicyclicQ63SumDominantCount (QuaternionGroup n) m) ∧
      Even (dicyclicQ63DifferenceDominantCount (QuaternionGroup n) m) ∧
      Even (dicyclicQ63BalancedCount (QuaternionGroup n) m)
