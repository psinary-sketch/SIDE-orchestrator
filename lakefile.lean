import Lake
open Lake DSL

package «side-orchestrator» where

@[default_target]
lean_lib SIDEOrchestrator where
  globs := #[.submodules `SIDEOrchestrator]
