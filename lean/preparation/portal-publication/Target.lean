import Mathlib

open Matrix Complex
open scoped BigOperators Classical

def WeiLiuCCZ.qUpper {n : ℕ} (c : Fin n → Fin n → ZMod 2)
    (x : Fin n → ZMod 2) : ZMod 2 :=
  ∑ i, ∑ j, if i ≤ j then c i j * x i * x j else 0

def WeiLiuCCZ.IsQuad {n : ℕ} (q : (Fin n → ZMod 2) → ZMod 2) : Prop :=
  ∃ c : Fin n → Fin n → ZMod 2, q = WeiLiuCCZ.qUpper c

noncomputable def WeiLiuCCZ.stabVec (n : ℕ) (K : AffineSubspace (ZMod 2) (Fin n → ZMod 2))
    (q : (Fin n → ZMod 2) → ZMod 2) (b : Fin n → ZMod 2) (x : Fin n → Bool) : ℂ :=
  let bits : Fin n → ZMod 2 := fun i => if x i then 1 else 0
  if bits ∈ K then
    ((Real.sqrt ((K : Set (Fin n → ZMod 2)).toFinset.card) : ℂ))⁻¹ *
      Complex.I ^ (∑ i, (b i).val * (bits i).val) * (-1) ^ (q bits).val
  else 0

def WeiLiuCCZ.IsPureStab (n : ℕ) (ρ : Matrix (Fin n → Bool) (Fin n → Bool) ℂ) : Prop :=
  ∃ (K : AffineSubspace (ZMod 2) (Fin n → ZMod 2))
    (q : (Fin n → ZMod 2) → ZMod 2) (b : Fin n → ZMod 2),
    (K : Set (Fin n → ZMod 2)).Nonempty ∧ WeiLiuCCZ.IsQuad q ∧
    ρ = vecMulVec (WeiLiuCCZ.stabVec n K q b) (star (WeiLiuCCZ.stabVec n K q b))

noncomputable def WeiLiuCCZ.STAB (n : ℕ) : Set (Matrix (Fin n → Bool) (Fin n → Bool) ℂ) :=
  convexHull ℝ {ρ | WeiLiuCCZ.IsPureStab n ρ}

noncomputable def WeiLiuCCZ.depolarized {d : ℕ}
    (Φ : Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ) (lam : ℝ) :
    Matrix (Fin d) (Fin d) ℂ →ₗ[ℂ] Matrix (Fin d) (Fin d) ℂ :=
  ((1 - lam : ℝ) : ℂ) • Φ +
    ((lam / d : ℝ) : ℂ) •
      ((Matrix.traceLinearMap (Fin d) ℂ ℂ).smulRight (1 : Matrix (Fin d) (Fin d) ℂ))

noncomputable def WeiLiuCCZ.depol (lam : ℝ) (ρ : Matrix Bool Bool ℂ) : Matrix Bool Bool ℂ :=
  Matrix.reindex finTwoEquiv finTwoEquiv
    (WeiLiuCCZ.depolarized (d := 2) LinearMap.id lam
      (Matrix.reindex finTwoEquiv.symm finTwoEquiv.symm ρ))

noncomputable def WeiLiuCCZ.depolAt (lam : ℝ) (j : Fin 6)
    (ρ : Matrix (Fin 6 → Bool) (Fin 6 → Bool) ℂ) :
    Matrix (Fin 6 → Bool) (Fin 6 → Bool) ℂ :=
  fun x y => WeiLiuCCZ.depol lam
    (fun u v => ρ (Function.update x j u) (Function.update y j v)) (x j) (y j)

noncomputable def WeiLiuCCZ.depolA (lam : ℝ) (ρ : Matrix (Fin 6 → Bool) (Fin 6 → Bool) ℂ) :
    Matrix (Fin 6 → Bool) (Fin 6 → Bool) ℂ :=
  WeiLiuCCZ.depolAt lam 2 (WeiLiuCCZ.depolAt lam 1 (WeiLiuCCZ.depolAt lam 0 ρ))

noncomputable def WeiLiuCCZ.cczSign (x : Fin 3 → Bool) : ℂ :=
  if x 0 && x 1 && x 2 then -1 else 1

noncomputable def WeiLiuCCZ.CCZ : Matrix (Fin 3 → Bool) (Fin 3 → Bool) ℂ :=
  Matrix.diagonal WeiLiuCCZ.cczSign

noncomputable def WeiLiuCCZ.CCZA : Matrix (Fin 6 → Bool) (Fin 6 → Bool) ℂ :=
  Matrix.diagonal (fun x => WeiLiuCCZ.CCZ (fun i => x (i.castAdd 3)) (fun i => x (i.castAdd 3)))

noncomputable def WeiLiuCCZ.chan (lam : ℝ) (ρ : Matrix (Fin 6 → Bool) (Fin 6 → Bool) ℂ) :
    Matrix (Fin 6 → Bool) (Fin 6 → Bool) ℂ :=
  WeiLiuCCZ.depolA lam (WeiLiuCCZ.CCZA * ρ * WeiLiuCCZ.CCZA)

def wishpool_target_prop : Prop :=
  (∀ lam : ℝ, lam ∈ Set.Icc (1 / 3) 1 →
    ∀ ρ, WeiLiuCCZ.IsPureStab 6 ρ → WeiLiuCCZ.chan lam ρ ∈ WeiLiuCCZ.STAB 6) ∧
  (∀ lam : ℝ, lam ∈ Set.Ico 0 (1 / 3) →
    ∃ ρ, WeiLiuCCZ.IsPureStab 6 ρ ∧ WeiLiuCCZ.chan lam ρ ∉ WeiLiuCCZ.STAB 6)
