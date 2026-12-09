import Mathlib.GroupTheory.SemidirectProduct
import Mathlib.Algebra.Group.Equiv.TypeTags
import Mathlib.Data.ZMod.Basic
import Mathlib.Combinatorics.SimpleGraph.Cayley
import Mathlib.Tactic

/-!
The affine action, generator labels and literal replacement are adapted from
TrureTuring's `ErdosGyarfasGarciaOrientationBase` (Apache-2.0).
-/

private def garciaAGL31ScalarAut {p : ℕ} (x : (ZMod p)ˣ) : MulAut (Multiplicative (ZMod p)) :=
  (show ZMod p ≃+ ZMod p from
    { toFun := fun y => (x : ZMod p) * y
      invFun := fun y => (↑x⁻¹ : ZMod p) * y
      left_inv := by intro y; simp [-ZMod.inv_coe_unit]
      right_inv := by intro y; simp [-ZMod.inv_coe_unit]
      map_add' := by intro y z; exact mul_add _ _ _ }).toMultiplicative

private def garciaAGL31ScalarAction {p : ℕ} : (ZMod p)ˣ →* MulAut (Multiplicative (ZMod p)) where
  toFun := garciaAGL31ScalarAut
  map_one' := by ext y; simp [-ZMod.inv_coe_unit, garciaAGL31ScalarAut]
  map_mul' := by intro x z; ext y; simp [-ZMod.inv_coe_unit, garciaAGL31ScalarAut, mul_assoc]

abbrev GarciaAGL31Affine (p : ℕ) := SemidirectProduct (Multiplicative (ZMod p)) ((ZMod p)ˣ) garciaAGL31ScalarAction

private def garciaAGL31Multiplier (p : ℕ) [Fact (Nat.Prime p)] (a : ℕ) : (ZMod p)ˣ :=
  if h : (a : ZMod p) ≠ 0 then Units.mk0 (a : ZMod p) h else 1

/-- The labels `0`, `1`, `2` denote the right steps `t`, `g`, `g⁻¹`. -/
private def garciaAGL31Generator {p : ℕ} [Fact (Nat.Prime p)] (a : ℕ) (j : Fin 3) : GarciaAGL31Affine p :=
  if j = 0 then ⟨Multiplicative.ofAdd 0, -1⟩
  else if j = 1 then ⟨Multiplicative.ofAdd 1, garciaAGL31Multiplier p a⟩
  else (⟨Multiplicative.ofAdd 1, garciaAGL31Multiplier p a⟩ : GarciaAGL31Affine p)⁻¹

private def garciaAGL31InverseType (j : Fin 3) : Fin 3 := if j = 0 then 0 else if j = 1 then 2 else 1

/-- The vertices of `H₇` are numbered `u, v, w, a, b, c, d` from `0` to `6`. -/
private def garciaAGL31H7Edges : List (ℕ × ℕ) :=
  [(1, 3), (3, 4), (4, 2), (5, 1), (2, 6), (3, 5), (5, 0), (0, 6), (6, 4)]

private def garciaAGL31H15Edges : List (ℕ × ℕ) :=
  garciaAGL31H7Edges ++ garciaAGL31H7Edges.map (fun e => (e.1 + 7, e.2 + 7)) ++
    [(1, 8), (2, 14), (14, 9)]

private def garciaAGL31H15Adj (x y : Fin 15) : Prop :=
  (x.val, y.val) ∈ garciaAGL31H15Edges ∨ (y.val, x.val) ∈ garciaAGL31H15Edges

private instance garciaAGL31DecidableH15Adj : DecidableRel garciaAGL31H15Adj := by
  intro x y
  unfold garciaAGL31H15Adj
  infer_instance

private def garciaAGL31H15 : SimpleGraph (Fin 15) where
  Adj := garciaAGL31H15Adj
  symm := ⟨fun _ _ h => h.symm⟩
  loopless := ⟨by decide⟩

/-- The labels `0`, `1`, `2` denote the attachment vertices `u`, `v`, `w`. -/
private def garciaAGL31Port (p : Fin 3) : Fin 15 :=
  if p = 0 then 14 else if p = 1 then 7 else 0

private def garciaAGL31Base {p : ℕ} [Fact (Nat.Prime p)] (a : ℕ) : SimpleGraph (GarciaAGL31Affine p) :=
  SimpleGraph.mulCayley (Set.range (garciaAGL31Generator a))

def garciaAGL31Replacement {p : ℕ} [Fact (Nat.Prime p)] (a : ℕ) (tau : GarciaAGL31Affine p → (Fin 3 ≃ Fin 3)) :
    SimpleGraph (GarciaAGL31Affine p × Fin 15) :=
  SimpleGraph.fromRel (fun x y =>
    (x.1 = y.1 ∧ garciaAGL31H15.Adj x.2 y.2) ∨
    ((garciaAGL31Base a).Adj x.1 y.1 ∧ ∃ j : Fin 3,
      y.1 = x.1 * garciaAGL31Generator a j ∧ x.2 = garciaAGL31Port (tau x.1 j) ∧
      y.2 = garciaAGL31Port (tau y.1 (garciaAGL31InverseType j)) ∧
      x.1 = y.1 * garciaAGL31Generator a (garciaAGL31InverseType j)))

private instance garciaAGL31Prime : Fact (Nat.Prime 31) := ⟨by decide⟩

/-- One of the four specified affine bases admits an attachment assignment avoiding 64-cycles. -/
def wishpool_target_prop : Prop :=
  ∃ a : ℕ, a ∈ ({11, 17, 22, 24} : Finset ℕ) ∧
  ∃ sigma : GarciaAGL31Affine 31 → Fin 3, ∃ tau : GarciaAGL31Affine 31 → (Fin 3 ≃ Fin 3),
    (∀ v, tau v (sigma v) = 0) ∧
    ∀ v : GarciaAGL31Affine 31 × Fin 15, ∀ p : (garciaAGL31Replacement a tau).Walk v v,
      p.IsCycle → p.length ≠ 64
