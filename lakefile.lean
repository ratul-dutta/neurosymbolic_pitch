import Lake
open System Lake DSL

require «verso-slides» from git
  "https://github.com/leanprover/verso-slides.git" @ "main"

package «neurosymbolic-pitch» where
  version := v!"0.1.0"

lean_lib PitchSlides

@[default_target]
lean_exe «neurosymbolic-pitch» where
  root := `Main
