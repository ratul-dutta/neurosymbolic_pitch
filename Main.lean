import VersoSlides
import PitchSlides

open VersoSlides

/-- Renders `PitchSlides` to `_slides/index.html` (reveal.js, fully offline). -/
def main : IO UInt32 :=
  slidesMain
    (config := { theme := "white", slideNumber := true, transition := "fade", width := 1650, height := 950, margin := 0.04 })
    (doc := %doc PitchSlides)
