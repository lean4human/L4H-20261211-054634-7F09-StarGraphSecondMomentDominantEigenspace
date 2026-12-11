import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (m q : ℕ), 0 < m → 2 ≤ q →
    let weight : Bool → ℝ := fun b => if b then (q : ℝ) - 1 else (q : ℝ) + 1
    let pairProjection : Bool → Bool → Bool → Bool → ℝ := fun a b c d =>
      if a = b then
        if c = d then weight a * weight c / (2 * ((q : ℝ)^2 + 1)) else 0
      else if c ≠ d then 1 / 2 else 0
    let Site := Sum Bool (Fin (q^4 - 2))
    let Index := Site × (Fin m → Site)
    let fullPair : Site → Site → Site → Site → ℂ := fun a b c d =>
      match a, b, c, d with
      | Sum.inl x, Sum.inl y, Sum.inl z, Sum.inl w => (pairProjection x y z w : ℂ)
      | _, _, _, _ => 0
    let moment : Matrix Index Index ℂ := fun x y =>
      ((m : ℂ)⁻¹) * Finset.univ.sum (fun i : Fin m =>
        if ∀ j : Fin m, j ≠ i → x.2 j = y.2 j then
          fullPair x.1 (x.2 i) y.1 (y.2 i)
        else 0)
    let Orbit : ℕ → Type := fun k =>
      Bool × Bool × Fin (k + 1) × Fin (k + 1) × Fin (k + 1)
    let orbitOf : (k : ℕ) →
        Bool → (Fin k → Bool) → Bool → (Fin k → Bool) → Orbit k :=
      fun k a x b y =>
        let count : Bool → Bool → Fin (k + 1) := fun c d =>
          ⟨(Finset.univ.filter (fun j : Fin k => x j = c ∧ y j = d)).card % (k + 1),
            Nat.mod_lt _ (Nat.succ_pos k)⟩
        (a, b, count false false, count false true, count true false)
    let orbitMatrix : (k : ℕ) → Matrix (Orbit k) (Orbit k) ℝ := fun k o p =>
      let (a, b, n00, n01, n10) := o
      let t00 : ℕ := n00.val
      let t01 : ℕ := t00 + n01.val
      let t10 : ℕ := t01 + n10.val
      if t10 ≤ k then
        let x : Fin k → Bool := fun j => decide (t01 ≤ j.val)
        let y : Fin k → Bool := fun j =>
          decide ((t00 ≤ j.val ∧ j.val < t01) ∨ t10 ≤ j.val)
        Finset.univ.sum (fun i : Fin k =>
          Finset.univ.sum (fun c : Bool => Finset.univ.sum (fun d : Bool =>
          if orbitOf k c (fun j => if j = i then d else x j) b y = p then
            pairProjection a (x i) c d
          else 0)))
      else 0
    let starRoot : ℝ → Prop := fun r =>
      r = 0 ∨ ∃ k : ℕ, 0 < k ∧ k ≤ m ∧
        Matrix.det (((m : ℝ) * r) • (1 : Matrix (Orbit k) (Orbit k) ℝ) -
          orbitMatrix k) = 0
    ∃ (roots : List ℝ) (lead : ℝ),
      roots.Nodup ∧ (∀ r : ℝ, r ∈ roots ↔ starRoot r) ∧
      lead ∈ roots ∧ lead < 1 ∧ (∀ r : ℝ, r ∈ roots → r < 1 → r ≤ lead) ∧
      (∀ r : ℝ, starRoot r ↔
        ∃ v : Index → ℂ, v ≠ 0 ∧ moment.mulVec v = (r : ℂ) • v) ∧
      let projector : Matrix Index Index ℂ := roots.foldl
        (fun acc r => if r = lead then acc else
          acc * (((lead - r : ℝ) : ℂ)⁻¹ • (moment - (r : ℂ) • 1))) 1
      projector * projector = projector ∧
      projector.conjTranspose = projector ∧
      ∀ v : Index → ℂ, projector.mulVec v = v ↔ moment.mulVec v = (lead : ℂ) • v
