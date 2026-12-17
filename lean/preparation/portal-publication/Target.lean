import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Powerset
import Mathlib.Data.Finset.Union
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Choose.Basic

def sat600 {α : Type} [DecidableEq α] (E : Finset α)
    (C : Finset (Finset α)) (F : Finset α) : Prop :=
  F ⊆ E ∧ (∀ c ∈ C, ¬ c ⊆ F) ∧
    ∀ e ∈ E, e ∉ F → ∃ c ∈ C, c ⊆ insert e F

def exact600 {α : Type} [DecidableEq α] (E : Finset α)
    (C : Finset (Finset α)) (r : ℕ) : Prop :=
  (∃ F, sat600 E C F ∧ F.card = r) ∧ ∀ F, sat600 E C F → r ≤ F.card

def pairs600 {n : ℕ} (s : Finset (Fin n)) : Finset (Finset (Fin n)) :=
  s.powerset.filter fun e => e.card = 2

def cliques600 (n k : ℕ) : Finset (Finset (Finset (Fin n))) :=
  ((Finset.univ : Finset (Fin n)).powerset.filter fun s => s.card = k).image pairs600

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 2 ≤ k → k ≤ n →
    exact600 (pairs600 Finset.univ) (cliques600 n k) (n.choose 2) ∧
    n.choose 2 = (n-k+2).choose 2