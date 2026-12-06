import Mathlib.Algebra.Divisibility.Basic
import Mathlib.Tactic.Ring
import Mathlib.Data.Nat.Prime.Basic

theorem _root_.LeanGolf.compfiles.imo1959_p1 : ∀ n : ℕ, Nat.Coprime (21 * n + 4) (14 * n + 3) :=
fun n =>
  Nat.coprime_of_dvd' fun k _ h1 h2 =>
    (Nat.dvd_add_right (h1.mul_left 2)).mp ((by ring : 3 * (14 * n + 3) = 2 * (21 * n + 4) + 1) ▸ h2.mul_left 3)
