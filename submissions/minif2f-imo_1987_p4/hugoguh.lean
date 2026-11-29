import Mathlib

theorem LeanGolf.minif2f.imo_1987_p4 (f : ℕ → ℕ) : ∃ n, f (f n) ≠ n + 1987 := by
  by_contra! h
  have b k n : f (n + 1987 * k) = f n + 1987 * k := by
    induction' k with k ih
    rfl
    rw [mul_add_one, ← add_assoc, ← h (n + _), h, ih, add_assoc]
  have c x : x + 1987 = f (f x % 1987) + 1987 * (f x / 1987) := by
    rw [← b, Nat.mod_add_div, h]
  have i : Function.Involutive fun x : Fin 1987 ↦ Fin.ofNat 1987 (f x) := by
    intro x
    ext
    have := c x
    show f (f x % 1987) % 1987 = x
    omega
  have ⟨r, hr⟩ := Equiv.Perm.exists_fixed_point_of_prime
    (by simp) (Equiv.ext i : i.toPerm _ ^ 2 ^ 1 = 1)
  have e : f r % 1987 = r := Fin.ext_iff.1 hr
  have := e ▸ c r
  omega
