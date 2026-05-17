/-
  SIDEOrchestrator.Vendored

  Vendored definitions from sister kernels (with attribution).

  This is the federation pattern: minimal copy of needed content from
  source kernels, attributed, with no Lake dependency.  The orchestrator
  combines these into composite theorems.

   * From SIDE-substrate-cluster v0.4 (PairingObstruction):
       Triple, inSubstrate, hammingWeight, antipode, diagonal,
       zero, e1, e2, e3, f1, f2, f3
   * From SIDE-coupling v0.1:
       AbstractSubstrate, primitiveAccessible, placeRequiring,
       Coupling, FaithfulCoupling, LocalObserver,
       and the supporting theorems.

  Vanilla Lean 4, no Mathlib, no sorry, no axioms.
-/

namespace SIDEOrchestrator

-- ============================================================================
-- VENDORED from SIDE-substrate-cluster v0.4 (PairingObstruction)
-- ============================================================================

namespace V_PairingObstruction

structure Triple where
  x : Bool
  y : Bool
  z : Bool
  deriving DecidableEq, Repr

def zero : Triple := ⟨false, false, false⟩
def diagonal : Triple := ⟨true, true, true⟩
def inSubstrate (t : Triple) : Bool := t.x || t.y || t.z

def hammingWeight (t : Triple) : Nat :=
  (if t.x then 1 else 0) + (if t.y then 1 else 0) + (if t.z then 1 else 0)

def antipode (t : Triple) : Triple := ⟨!t.x, !t.y, !t.z⟩

def e1 : Triple := ⟨true, false, false⟩
def e2 : Triple := ⟨false, true, false⟩
def e3 : Triple := ⟨false, false, true⟩
def f1 : Triple := ⟨false, true, true⟩
def f2 : Triple := ⟨true, false, true⟩
def f3 : Triple := ⟨true, true, false⟩

theorem diagonal_weight_eq_three : hammingWeight diagonal = 3 := by decide
theorem diagonal_in_substrate : inSubstrate diagonal = true := by decide
theorem zero_not_in_substrate : inSubstrate zero = false := by decide

end V_PairingObstruction

-- ============================================================================
-- VENDORED from SIDE-coupling v0.1
-- ============================================================================

namespace V_SIDECoupling

structure AbstractSubstrate where
  Config : Type
  Primitive : Type
  generates : Primitive → Config → Prop

def primitiveAccessible (S : AbstractSubstrate) (c : S.Config) : Prop :=
  ∃ p : S.Primitive, S.generates p c

def placeRequiring (S : AbstractSubstrate) (c : S.Config) : Prop :=
  ¬ primitiveAccessible S c

structure Coupling (A B : AbstractSubstrate) where
  map : A.Config → B.Config
  primitive_preserving :
    ∀ (p : A.Primitive) (c : A.Config),
      A.generates p c → ∃ (p' : B.Primitive), B.generates p' (map c)

structure FaithfulCoupling (A B : AbstractSubstrate) extends Coupling A B where
  primitive_reflecting :
    ∀ (c : A.Config) (p' : B.Primitive),
      B.generates p' (toCoupling.map c) → ∃ p : A.Primitive, A.generates p c

structure LocalObserver (S : AbstractSubstrate) where
  detected : S.Config → Prop
  primitiveOnly : ∀ c, detected c ↔ primitiveAccessible S c

theorem coupling_preserves_accessibility
    {A B : AbstractSubstrate} (coup : Coupling A B) (c : A.Config) :
    primitiveAccessible A c → primitiveAccessible B (coup.map c) := by
  rintro ⟨p, hp⟩
  exact coup.primitive_preserving p c hp

theorem coupled_observer_sees_primitive_images
    {A B : AbstractSubstrate} (coup : Coupling A B) (obs : LocalObserver B)
    (c : A.Config) :
    primitiveAccessible A c → obs.detected (coup.map c) := by
  intro hA
  rw [obs.primitiveOnly]
  exact coupling_preserves_accessibility coup c hA

theorem faithful_detected_image_iff_primitive_source
    {A B : AbstractSubstrate} (coup : FaithfulCoupling A B) (obs : LocalObserver B)
    (c : A.Config) :
    obs.detected (coup.toCoupling.map c) ↔ primitiveAccessible A c := by
  constructor
  · intro h_det
    rw [obs.primitiveOnly] at h_det
    obtain ⟨p', hp'⟩ := h_det
    exact coup.primitive_reflecting c p' hp'
  · intro hA
    exact coupled_observer_sees_primitive_images coup.toCoupling obs c hA

end V_SIDECoupling

end SIDEOrchestrator
