/-
  SIDE-orchestrator v0.1

  Federation kernel that composes theorems from sister kernels into a single
  composite theorem — the SPIRALING THEOREM.

  This is the first instance of the orchestrator pattern: a kernel that
  vendors content from multiple sister kernels (with attribution) and proves
  composite theorems unreachable from any single source kernel alone.

  v0.1 composes:
   * SIDE-substrate-cluster v0.4 (PairingObstruction) — the orbit-pairing
     structure of (ℤ/2)³ \ {0}, including the unique unpaired weight-3
     diagonal element.
   * SIDE-coupling v0.1 — the abstract substrate + faithful coupling +
     local observer framework.

  Composite theorem: in any faithful coupling from the (ℤ/2)³ substrate
  to a gauge substrate with a local observer, exactly one configuration
  is undetected — the weight-3 diagonal.  This packages the matter-as-
  remainder cascade as a single Lean theorem.

  Vanilla Lean 4, no Mathlib, no sorry, no axioms.
-/

import SIDEOrchestrator.Vendored
import SIDEOrchestrator.Spiraling
