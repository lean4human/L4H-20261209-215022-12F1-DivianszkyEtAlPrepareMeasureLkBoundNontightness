import Mathlib.Basic.Real.Basic
import Mathlib.Basic.Sign.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.Linarith

open scoped BigOperators Matrix

noncomputable def DivianszkyPrepareMeasure.signValue (s : Fin 2) : ℝ :=
  if s = 0 then -1 else 1

noncomputable def DivianszkyPrepareMeasure.manhattan {α β : Type*}
    [Fintype α] [Fintype β] (A : Matrix α β ℝ) : ℝ :=
  ∑ i, ∑ j, |A i j|

/-- The entry of the grouped matrix at message j and measurement q. -/
noncomputable def DivianszkyPrepareMeasure.fiberSum {n m k : ℕ} (f : Fin n → Fin k)
    (M : Matrix (Fin n) (Fin m) ℝ) (j : Fin k) (q : Fin m) : ℝ :=
  ∑ i, if f i = j then M i q else 0

private noncomputable def DivianszkyPrepareMeasure.fiberMax {n m k : ℕ}
    (hk : 0 < k) (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  letI : Nonempty (Fin n → Fin k) := ⟨fun _ => ⟨0, hk⟩⟩
  (Finset.univ : Finset (Fin n → Fin k)).sup'
    Finset.univ_nonempty
    (fun f => DivianszkyPrepareMeasure.manhattan
      (fun j q => DivianszkyPrepareMeasure.fiberSum f M j q))

/-- The k-message classical bound from Eq. (39). -/
noncomputable def DivianszkyPrepareMeasure.Lk (k : ℕ) {n m : ℕ}
    (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  if hk : 0 < k then DivianszkyPrepareMeasure.fiberMax hk M else 0

/-- The sign-vector bound from Eq. (40). -/
noncomputable def DivianszkyPrepareMeasure.L {n m : ℕ}
    (M : Matrix (Fin n) (Fin m) ℝ) : ℝ :=
  letI : Nonempty (Fin n → Fin 2) := ⟨fun _ => 0⟩
  (Finset.univ : Finset (Fin n → Fin 2)).sup'
    Finset.univ_nonempty
    (fun v => ∑ j, |∑ i, DivianszkyPrepareMeasure.signValue (v i) * M i j|)

/-- The coefficient in Lemma III.4 can be uniformly improved for each k ≥ 3. -/
def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 3 ≤ k → ∃ c : ℝ, c < k ∧
    ∀ n m (M : Matrix (Fin n) (Fin m) ℝ),
      DivianszkyPrepareMeasure.Lk k M ≤ c * DivianszkyPrepareMeasure.L M
