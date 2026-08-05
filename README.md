# LEAN is All You Need — Dissertation Pitch Deck

A 40-slide presentation, written as a real Lean 4 document and rendered to an offline `reveal.js` deck by [VersoSlides](https://github.com/leanprover/verso-slides).

Dissertation pitch at IIT(BHU), covering the Lean/ITP ecosystem, formal verification in practice (Velvet, Loom, LeetProof), the ML/formal-verification frontier (TorchLean, neurosymbolic AI), and two concrete dissertation proposals.

## Files

| File                | Purpose                                                           |
|---------------------|-------------------------------------------------------------------|
| `PitchSlides.lean`  | The deck itself — all 40 slides, content + speaker notes          |
| `Main.lean`         | entry point that calls `slidesMain`                               |
| `lakefile.lean`     | build config, pulls in VersoSlides                                |
| `lean-toolchain`    | pinned Lean version                                               |

## What's in the deck (roadmap order)

1. **The Rise of Lean & the ITP Community** — what Lean is, PFR/Tao, FLT/Buzzard,
   AWS Cedar, Microsoft SymCrypt
2. **The Ecosystem/ToolBox** — Mathlib4, CSlib, the tooling stack (elan, Lake,
   VS Code, Zulip, Loogle)
3. **The Frontier — ML Meets Formal Verification** — TorchLean, neurosymbolic
   AI, the Radix agentic-formalisation experiment
4. **Exploring Verification Frameworks** — the `grind` tactic, Floyd–Hoare
   logic, Velvet, Loom, LeetProof (agentic vericoding on Velvet), PastaLean
5. **The Pitch** — Proposal A (loop-invariant inference in Velvet) and
   Proposal B (verified bound propagation for attention in TorchLean)


## Build & run

```bash
lake build
lake exe <your-executable-target-name>
python3 -m http.server -d _slides
```

Then open `http://localhost:8000`. Press `S` during the talk to open speaker
view (notes + next-slide preview) on a second screen — the standard
`reveal.js` Notes plugin, wired up automatically by VersoSlides.

**Before you present:** run `lake build` at least once, well before you walk
into the room, so any type-checking failure surfaces with time to fix it.

## Required image assets

Eight slides reference images under `static/images/` that must exist
relative to your build output for those slides to render correctly:

```
static/images/SymCrypt.png
static/images/CSlib_4pillars.png
static/images/torchlean_pipeline2.png
static/images/DLfailures.png
static/images/trust_boundary2.png
static/images/torchlean_semantics.png
static/images/torchlean_code_comparison2.png
static/images/attention2.png
```

These aren't included in this deliverable — make sure they're present in
your project directory before building, or those eight slides will fail to
render the image (the surrounding text/code still builds fine).

## Scope decisions — what's real, what's illustrative

Every fenced ` ```lean ` block in `PitchSlides.lean` is genuine Lean 4 code,
elaborated and type-checked when you build — that's the whole point of a
"formally verified" deck. To keep that build fast and dependable minutes
before a talk, every compiled snippet depends on **Lean 4's core library
only** — no Mathlib, and no direct dependency on Velvet, Veil, Loom,
PastaLean, or TorchLean themselves. Those are real research systems with
heavyweight dependency chains (SMT solver binaries, `lean-auto`, IEEE-754
float kernels) — wiring them in directly is a great follow-up project, but
it's more build risk than you want minutes before walking into a panel room.

One slide ("Velvet in Action: Checking Non-Primality") shows Velvet's *own*
DSL syntax, reproduced from the paper — it sits in a plain, un-tagged code
fence and is **not** elaborated by Lean; it's there as reference syntax. If a
panelist asks whether the deck "really" runs Velvet live: the honest answer
is no — the compiled snippets are plain Lean 4 that mirror the specification
style, and the Velvet-specific slide quotes real syntax for reference. That's
an easy, fair thing to say out loud.

