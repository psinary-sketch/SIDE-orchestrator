# SIDE-orchestrator v0.1

Federation kernel that composes theorems from sister kernels into a single
composite theorem — the **Spiraling Theorem**.

This is the first instance of the orchestrator pattern in the SIDE
federation: a kernel that vendors content from multiple sister kernels
(with attribution) and proves composite theorems unreachable from any
single source kernel alone.

## What it composes

* `SIDE-substrate-cluster v0.4` (PairingObstruction) — the orbit-pairing
  structure of (ℤ/2)³ \ {0}, including the unique unpaired weight-3 diagonal.
* `SIDE-coupling v0.1` — abstract substrate + faithful coupling +
  local observer framework.

## The Spiraling Theorem

```
theorem spiraling_theorem
    {B : AbstractSubstrate}
    (coup : FaithfulCoupling Z2_3_Substrate B)
    (obs : LocalObserver B) :
    (¬ obs.detected (coup.toCoupling.map diagonalConfig)) ∧
    obs.detected (coup.toCoupling.map ⟨e1, by decide⟩) ∧
    ... (and similarly for e2, e3, f1, f2, f3)
```

Statement: in any faithful coupling from the (ℤ/2)³ \ {0} substrate to a
gauge substrate B with a local observer, exactly one configuration is
undetected — the weight-3 diagonal — while every paired-element
configuration is detected.

Cosmological reading: the 1/12 residual of MATTER §V.2 Item 2 is the
structural shadow of this unique unpaired configuration — present in the
substrate's accounting, invisible to local-α detection.  The matter-as-
remainder cascade is now a single Lean theorem.

## Apply

```powershell
# Place repository at D:\SIDE-orchestrator
cd D:\SIDE-orchestrator
git init
git add .
lake build         # verify before commit
git commit -m "v0.1 — Spiraling theorem composing PairingObstruction + SIDECoupling"
git tag v0.1
```

Expected: 3 jobs (Vendored + Spiraling + root SIDEOrchestrator).

## Federation discipline

Each kernel pins its own toolchain (`leanprover/lean4:v4.29.0-rc8`), has
its own git history, no Lake cross-dependencies.  Sister-kernel content
is vendored locally with attribution rather than imported as a dependency.

## What's next

Future v0.2+ could add other composite theorems via the same orchestrator
pattern:
* PairingObstruction × SIDE-omega-b → composite theorem about Ω_b structure
* PairingObstruction × CONSERVATION_OF_SPECTRA → product-formula composite
* SIDE-bijection × SIDECoupling → corpus-level bijection-faithfulness theorem

The pattern: vendor minimal content from two or more sister kernels;
prove composite theorems that close synthesis-suggested gaps in the
corpus by establishing the chain as a single named theorem in Lean.
