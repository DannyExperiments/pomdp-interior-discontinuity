import Std

namespace BeliefFilter

open Lean.Grind Std

inductive Act where | wait | test | commit
inductive Signal where | W | R | F

/-- Unnormalized posterior mass on nonabsorbing signals.
W carries W₀, W₁, W_B; R carries R_G, R_B; F has a single hidden state. -/
inductive Mass (R : Type) where
  | w (x₀ x₁ b : R)
  | r (good bad : R)
  | f (total : R)

variable {R : Type} [CommRing R] [LE R] [LT R] [IsLinearOrder R]
  [LawfulOrderLT R] [OrderedRing R]

/-- Filter a single observed action/signal pair using P_h=(1-h)I+hP.
Here t represents one half. An impossible live branch has zero mass.
The separate terminal function below records absorbing branches. -/
def step (h t : R) (m : Mass R) (a : Act) (o : Signal) : Mass R :=
  match m,a,o with
  | .w x y b,.wait,.W => .w ((1-h)*x+h*y) ((1-h)*y+h*x) b
  | .w x y b,.test,.W | .w x y b,.commit,.W => .w ((1-h)*x) ((1-h)*y) ((1-h)*b)
  | .w _ y b,.test,.R => .r (h*y) (h*t*b)
  | .w x _ b,.test,.F => .f (h*(x+t*b))
  | .r g b,_,.R => .r ((1-h)*g) ((1-h)*b)
  | .r g b,_,.W => .w (h*g) 0 (h*b)
  | .f f,_,.F => .f ((1-h)*f)
  | .f f,_,.W => .w (h*t*f) 0 (h*t*f)
  | _,_,_ => .f 0

def terminal (h : R) (m : Mass R) (a : Act) : R × R :=
  match m,a with
  | .w x y b,.commit => (h*(x+y),h*b)
  | _,_ => (0,0)

def cone : Mass R → Prop
  | .w x y b => 0 ≤ y ∧ y ≤ x ∧ x+y ≤ b
  | .r g b => 0 ≤ g ∧ g ≤ b
  | .f f => 0 ≤ f

private theorem ordered_scale {a b k : R} (ha : 0 ≤ a) (hab : a ≤ b) (hk : 0 ≤ k) :
    0 ≤ k*a ∧ k*a ≤ k*b :=
  ⟨OrderedRing.mul_nonneg hk ha, OrderedRing.mul_le_mul_of_nonneg_left hab hk⟩

theorem step_cone (h t : R) (hh : 0 ≤ h) (edge : 2*h ≤ 1)
    (ht : 0 ≤ t) (half : t+t=1) (m : Mass R) (hm : cone m) (a : Act) (o : Signal) :
    cone (step h t m a o) := by
  have hold : 0 ≤ 1-h := by grind
  cases m with
  | w x y b =>
    obtain ⟨hy,hyx,hb⟩ := hm
    have hx : 0 ≤ x := by grind
    have nb : 0 ≤ b := by grind
    have ng := OrderedRing.mul_nonneg (show 0 ≤ 1-2*h by grind) (show 0 ≤ x-y by grind)
    have a₁ := OrderedRing.mul_nonneg hold hy
    have a₂ := OrderedRing.mul_nonneg hh hx
    have a₃ := OrderedRing.mul_le_mul_of_nonneg_left hyx hold
    have a₄ := OrderedRing.mul_le_mul_of_nonneg_left hb hold
    have a₅ := OrderedRing.mul_le_mul_of_nonneg_left (show y+y ≤ b by grind) ht
    have yt : y ≤ t*b := by
      have eq : (t+t)*y = y := by rw [half]; grind
      grind
    have a₆ := ordered_scale hy yt hh
    have a₇ := OrderedRing.mul_nonneg ht nb
    have a₈ := OrderedRing.mul_nonneg hh (show 0 ≤ x+t*b by grind)
    cases a <;> cases o <;> simp only [step,cone] <;> grind
  | r g b =>
    obtain ⟨hg,hgb⟩ := hm
    have a₁ := ordered_scale hg hgb hold
    have a₂ := ordered_scale hg hgb hh
    cases a <;> cases o <;> simp only [step,cone] <;> grind
  | f f =>
    change 0 ≤ f at hm
    have a₁ := OrderedRing.mul_nonneg hold hm
    have a₂ := OrderedRing.mul_nonneg (OrderedRing.mul_nonneg hh ht) hm
    cases a <;> cases o <;> simp only [step,cone] <;> grind

theorem terminal_order (h : R) (hh : 0 ≤ h) (m : Mass R) (hm : cone m) (a : Act) :
    (terminal h m a).1 ≤ (terminal h m a).2 := by
  cases m with
  | w x y b =>
    have ab := OrderedRing.mul_le_mul_of_nonneg_left hm.2.2 hh
    cases a <;> simp [terminal] <;> grind
  | r g b => cases a <;> simp [terminal] <;> grind
  | f f => cases a <;> simp [terminal] <;> grind

def history (h t : R) (m : Mass R) : List (Act × Signal) → Mass R
  | [] => m
  | (a,o) :: rest => history h t (step h t m a o) rest

theorem history_cone (h t : R) (hh : 0 ≤ h) (edge : 2*h ≤ 1)
    (ht : 0 ≤ t) (half : t+t=1) (m : Mass R) (hm : cone m) (trace : List (Act × Signal)) :
    cone (history h t m trace) := by
  induction trace generalizing m with
  | nil => exact hm
  | cons head rest ih =>
    exact ih _ (step_cone h t hh edge ht half m hm head.1 head.2)

theorem initial_terminal_order (h t : R) (hh : 0 ≤ h) (edge : 2*h ≤ 1)
    (ht : 0 ≤ t) (half : t+t=1) (trace : List (Act × Signal)) (a : Act) :
    let m := history h t (.w t 0 t) trace
    (terminal h m a).1 ≤ (terminal h m a).2 := by
  apply terminal_order h hh
  exact history_cone h t hh edge ht half _ (by simp [cone]; grind) trace

omit [LE R] [LT R] [IsLinearOrder R] [LawfulOrderLT R] [OrderedRing R] in
/-- After Wait/W, Test/R from balanced W mass the two weights are h²x
and htx. The good mass strictly exceeds the bad mass exactly above t. -/
theorem first_success (h t x : R) :
    history h t (.w x 0 x) [(.wait,.W),(.test,.R)] = .r (h*h*x) (h*t*x) := by
  simp only [history,step]; congr 1 <;> grind

theorem success_threshold (h t x : R) (hp : 0 < h) (xp : 0 < x) :
    h*t*x < h*h*x ↔ t < h := by
  constructor
  · intro cmp
    apply Classical.byContradiction
    intro h'
    have rev : h ≤ t := by grind
    have scale := OrderedRing.mul_le_mul_of_nonneg_left rev (show 0 ≤ h by grind)
    have both := OrderedRing.mul_le_mul_of_nonneg_right scale (show 0 ≤ x by grind)
    grind
  · intro cmp
    exact OrderedRing.mul_lt_mul_of_pos_right (OrderedRing.mul_lt_mul_of_pos_left cmp hp) xp

end BeliefFilter
#print axioms BeliefFilter.initial_terminal_order
#print axioms BeliefFilter.first_success
#print axioms BeliefFilter.success_threshold
