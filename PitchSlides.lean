/-
  PitchSlides.lean
  ─────────────────
  "Neurosymbolic AI & Formal Verification" — VersoSlides deck.

  SCOPE NOTE (read this before you build):
  Every ```lean block in this file is REAL Lean 4 code, elaborated and
  type-checked by the compiler when you `lake build` — that is the whole
  point of building the deck this way. To keep the build fast and robust
  enough to trust minutes before you present, these snippets depend on
  *only* Lean 4's core library — no Mathlib, and no direct dependency on
  Velvet / Veil / Loom / PastaLean / TorchLean themselves (those are real
  research libraries with their own heavy dependency chains — SMT
  binaries, lean-auto, IEEE-754 float kernels, etc. — which is more risk
  than you want riding on a projector). Where I quote another project's
  *own* DSL syntax (from papers/repos), it sits in a plain, non-`lean`-
  tagged code fence, clearly marked as reference syntax rather than
  something this deck compiles. See the README for the full rationale.

-/
import VersoSlides
import Verso.Doc.Concrete

open VersoSlides

set_option maxHeartbeats 800000
set_option linter.unusedVariables false
set_option verso.code.warnLineLength 0

#doc (Slides) "LEAN is All You Need: Formalizing Invariants, AI-Synthesized Programs and Neural Networks" =>


# LEAN is All You Need: Formalizing Invariants, AI-Synthesized Programs and Neural Networks

%%%
backgroundColor := "#12213A"
transition := "zoom"
%%%

Towards Trustworthy AI, AI-Generated Software and Proofs

- Ratul Dutta
- M.Sc. Mathematics & Computing, Banaras Hindu University
- Summer School, Dept. of Mathematics, *IISc Bengaluru*
- Research Intern, Dept. of Mathematical Science, *IIT(BHU)*


Dissertation Pitch · 6th Aug 2026

:::notes
Over the last year I have moved from using Lean as a mathematics student to using it as a verification engineer. Today's talk is that arc  where i will introduce 3 emerging frameworks for formal and system verification using LEAN, and 2 proposals where i would like to further work on
:::


# Roadmap

- The Rise of Lean & the ITP Community
- The Ecosystem/ToolBox — Mathlib4, CSlib, TauCeti, PastaLean, ...
- The Frontier — ML Meets Formal Verification -– TorchLEAN
- Hands-On at IISc — Velvet, Veil, Loom, ....
- The Pitch — 2 concrete thesis proposals


# The Crisis of Trust

- LLMs now *write* code — and increasingly, *write* proofs
- Neither testing nor human review scales to AI's output volume
- Testing samples behaviour v/s a machine-checked proof that covers *every* input

:::notes
Generative AI has a major flaw: it can give wrong answers that sound incredibly confident and believable.
Instead of just testing a program with a few examples and hoping for the best, formal verification mathematically proves that the software will work exactly as intended for every possible situation.

:::

# What Is Lean?

- A *programming language* *and* a *proof assistant* — one language, no translation layer
- A small, independently-checkable trusted kernel that rechecks every proof term, or you can implement your own kernel as well.
- Lean is implemented in Lean — the community can extend it
- "Propositions as types": a specification is just a type; a proof is a value of that type


```lean
def isEvenBool (n : Nat) : Bool := n % 2 == 0
#eval isEvenBool 10

def IsEven (n : Nat) : Prop := ∃ k, n = 2 * k
example : IsEven 10 := ⟨5, by decide⟩

def reverse : List α → List α
  | [] => []
  | x :: xs => reverse xs ++ [x]

theorem reverse_append (xs ys : List α)
    : reverse (xs ++ ys) = reverse ys ++ reverse xs := by
  induction xs with
  | nil => simp [reverse]
  | cons x xs ih => simp [reverse, ih]

#eval reverse [1, 2, 3]
```
:::notes
- The Kernel is essentially just a rigid rule-checker that enforces the axioms of the Calculus of Inductive Constructions (the formal logic system Lean is built on).
- By the Curry-Howard correspondence, mathematical propositions are types, and proofs are programs. Therefore, verifying a proof mathematically is exactly the same as type-checking a program.
:::

# The Lean Tooling Ecosystem

- *elan* — toolchain manager, like `rustup` for Rust or `ghcup` for Haskell; a `lean-toolchain` file pins the exact version per project
- *Lake* — the build system, itself written in Lean; `lake new` scaffolds a package, `lake build` compiles it, `lake exe <target>` runs it
- *VS Code extension* — live goal state, hover docs, go-to-definition, code actions — 200,000+ installs
- *Lean Zulip* (`leanprover.zulipchat.com`) — the community hub; a searchable archive of nearly every question already asked
- *Loogle* (`loogle.lean-lang.org`) — search Mathlib's 200,000+ theorems by type signature, also reachable in Zulip via `#loogle`


# Case Study — Terence Tao & the PFR Project

- Polynomial Freiman–Ruzsa (PFR) conjecture — open for decades, then formalised in Lean
- `github.com/teorth/pfr` — collaborative, pull-request-driven formalisation of a *research-level* result
- "formalisation at the speed of research" instead of years after the fact: mostly by non-full time mathematicians.

- *Equational Theories Project* — automation + human review at scale

# Case Study — Kevin Buzzard & Fermat's Last Theorem

- The flagship formalisation project of the decade.
- Imperial College London, led by Kevin Buzzard
- Route planned by *Richard Taylor* — Wiles' original co-author — in discussion with Buzzard
- EPSRC-funded (EP/Y022904/1) through *September 2029*
- Progress tracked live via a public LaTeX "blueprint" dependency graph
- https://github.com/ImperialCollegeLondon/FLT

> "You have written my favorite computer game." — Kevin Buzzard


# Lean Goes Enterprise

- *AWS Cedar* — access-control engine deployed in Rust, verified in LEAN; no release ships unless the proofs pass
- *Microsoft SymCrypt* — core cryptographic library, verified via Aeneas + Lean, on *production Rust as written*

> "We've found Lean to be a great tool for verified software development." — Emina Torlak, AWS

:::notes
AWS Cedar :  access-control engine deployed in Rust to satisfy industrial-scale performance requirements.
AWS has a  "reference model" of Cedar in Lean. Production deployments are strictly gated by differential testing to ensure the optimized Rust execution perfectly mirrors the verified Lean model.
Microsoft SymCrypt :
software engineers – write rust code
Aeneas → convert into LEAN
Verification engineers – verify the LEAN code
:::


# SymCrypt : pipeline

{image "static/images/SymCrypt2.png"}[CSlib 4pillars]
- Source : Christian Pfrang


# Why This Is Urgent, Not Academic

- AI-generated code is already shipping at scale, faster than review can keep up
- a checking layer is needed that is not itself trained by gradient descent, because anything optimised end-to-end against a reward signal will eventually find that signal's blind spots.
- The kernel is the one thing an RL-trained model *cannot* learn to fool


# Section Takeaway

- Why LEAN? Why Now? – DONE
- Lean is no longer "a proof assistant mathematicians use"
- It is where *mathematics, industry, and AI safety* currently meet
- NEXT UP -- What's inside the toolbox?


:::notes
=========================================================================
PART II — THE ECOSYSTEM & CORE LIBRARIES
-- ======================================================================
:::

# The Ecosystem & Core Libraries

%%%
backgroundColor := "#12213A"
transition := "zoom"
%%%

Mathlib4 · CSlib · Physlib · TauCeti · PastaLean · TorchLean · Velvet · Veil · Loom


# The Mathematics

- *Mathlib4* :
  - The community's single collaborative library of formalised mathematics
  - 200,000+ theorems · 750+ contributors
  - Everything else builds on top of it. Every AI math-reasoning system currently trains against it in some form
  - `github.com/leanprover-community/mathlib4`
- *TauCeti* :
  - new library of AI formalised mathematics, with human curated roadmaps and adversial review against rubrics
    - AI reviewers checking AI-authored PRs against a human-written checklist
  - `github.com/TauCetiProject/TauCeti`

# CSlib: The Computer Science

- Mathlib's counterpart for *computer science* foundations
- Backed by AWS, Google DeepMind, Stanford CENTAUR, and a Renaissance Philanthropy program
- `github.com/leanprover-community/cslib`

{image "static/images/CSlib_4pillars.png"}[CSlib 4pillars]


# Section Takeaway

- Mathlib (math) + CSlib (CS) + Physlib (Physics) + ArkLib + ...= the toolbox
- Now: what was actually *built* with this toolbox


:::notes
-- ======================================================================
-- PART III — THE FRONTIER: ML MEETS FORMAL VERIFICATION
-- ======================================================================
:::

# The Frontier

%%%
backgroundColor := "#12213A"
transition := "zoom"
%%%

ML Meets Formal Verification


# TorchLean: Formalizing Neural Networks in Lean

- George, Cruden, Adkisson, Zhong, Zhang & Anandkumar (2026) — arXiv:2602.22631

- "The first unified Lean 4 framework for neural-network specification, execution, and verification"
- Typed tensors, a shared graph IR, autograd, finite-precision (IEEE-754) semantics

# TorchLean: The Pipeline

{image "static/images/torchlean_pipeline2.png"}[torchlean pipeline]

# the disconnect in current ML pipeline

- export boundary failure, *Semantic Gap*, implicit translation
- *Solution*: TorchLean
  - It formalise the math, execute the program and verify safety constraints all in one place
- *questions* :
    - how it doesn’t crush a computer's memory?
    - why not use pytorch.compile?
    - how do we build imperative programs?

:::notes
- Before going deep into how torchlean works and what problem it solves, let’s see what is currently wrong with the current ML pipeline
  - Theoretical math is not equivalent to actual running code
  - Export boundary failure when we use trace based methods, exporter records a specific path in a single run of a model (maze eg)
    - Looks into very specific version of operator sets and background assumptions can easily drift across diff software runtime
  - Pytorch semantics v/s verifier semantics
    - Verifier : bound checking tools. ; exact real arithmetic → perfect theoretical math
    - Pytorch : approximation using IEEE754 floating point arithmetic
      - Floating pt corner cases : rounding, NaN, signed zero
  - Implicit translation : Verifier can give robustness certificates for what i call plumbing problems in DL architecture like wrong tensor shape, unintended data broadcasting, padding mismatch, causal mask leak, and so on and so forth
- Now, lets look at how torchLean resolves these problems
  - It formalise the math, execute the program and verify safety constraints all in one place
    - Ques : how it doesn’t crush a computer's memory?
      - Operator tagged SSA/DAG IR computation graph
        - One way map of entire mathematical process, permanent record of every single intermediate step
      - NN → both executable prog and 1st class mathematical object
  - Ques : why not use pytorch.compile?
    - Pytorch.compile → compiling for hardware optimization
      - Fuse operations together to make it fast
    - Torchlean’s compiler → compiles for semantic truth
      - Here, verifier and executor are looking at the same mathematical denotion, hence no translation error.
  - Ques :  If we are developing a program about the prog, then how can we apprach imperative type programs?
    - Using eager tape, it builds a dynamic path as we run it.
      - But SSA/DAG IR underneath to ensure same semantic truth
:::

# DL failures and how TORCHLEAN corrects them
{image "static/images/DLfailures.png"}[DL failures and how TORCHLEAN corrects them]

:::notes
- shape / broadcast bug : reject at compile time
- Causal mask / KV cache leak : specifies masked attention as a formal mathematical operator
- 3rd eg : the math itself is broken.
- Float 32 and stable loss bug are identical to the standard verifier, but on hardware float 32 crashes.
  - Soln : explicit IEEE32 bounding
:::


#  how torchlean handles backpropagation and CUDA code?
- *reverse mode automatic differentiation*: computes adjoint Frechet derivative
    -  gradient correctness is a proven semantic property
- *Explicit FFI boundaries*: it's like a customs agent at border for such proprietary tools



# mapping the trust boundary
- *different scalar semantics for different jobs* :
  - for pure mathematical proofs, we have \R
  - executing math on hardware, we have IEEE 32
  - for bounds checking, we have interval or affine domains : LiRPA/CROWN
{image "static/images/trust_boundary2.png"}[mapping the trust boundary]

# TorchLean: Semantics
{image "static/images/torchlean_semantics.png"}[torchlean semantics]

# TorchLean: code comparison with pytorch

```lean
def relu (x : Int) : Int := if x ≥ 0 then x else 0
example : relu 5 = 5 := by decide
example : relu (-3) = 0 := by decide

axiom relu_monotone : ∀ x y : Int, x ≤ y → relu x ≤ relu y
```

{image "static/images/torchlean_code_comparison2.png"}[code comparison with pytorch]


# Section Takeaway

- The gap is not "can AI write proofs" — increasingly, it can
- The gap is: *who checks the AI*, and *how is that checking layer built*

:::notes
-- ======================================================================
-- PART IV — Exploring Verification Frameworks
-- ======================================================================
:::

# Exploring Verification Frameworks

%%%
backgroundColor := "#12213A"
transition := "zoom"
%%%

PastaLean · Velvet · Veil

# LeanLang Summer School 2026, IISc Bengaluru

- July 6–10, 2026 · IISc Bengaluru, with Emergence AI
- Speakers:
  -  Siddhartha Gadgil (IISc)
  - KC Sivaramakrishnan (IIT M)
  - Komondoor V. Raghavan (IISc)
  - *Ilya Sergey* (NUS)
  - Deepak D'Souza (IISc)
- Five days of labs and tutorials, "LeanLang for Verified Autonomy" hackathon projects presentation


# `grind`: SMT-Style Proof Automation

- New tactic (since Lean v4.22), developed by Leonardo de Moura and Kim Morrison
- Inspired by SMT solvers: congruence closure, E-matching, linear arithmetic, and ring reasoning all cooperate on one shared "whiteboard" of facts
    - Discovers new equalities and inequalities, merges equivalent terms, and hands off to satellite theory solvers as needed
- Produces an ordinary, kernel-checked Lean proof term for every fact
- Already doing the work in this deck's Hoare-logic examples coming up next (`unfold; grind`)

> "It can report a success within seconds." — Terence Tao, on `grind`




# Foundations: Floyd–Hoare Logic

- `{ pre } c { post }` — the common ancestor of every verifier in this talk
- If `pre` holds before `c` runs, and `c` terminates, then `post` holds after
- `hoare_seq` : if `c1` takes `pre` to `mid`, and `c2` takes `mid` to `post`, then running `c1` followed by `c2` takes `pre` all the way to `post`
```lean
def HoareTriple {σ : Type} (pre : σ → Prop) (c : σ → σ)
    (post : σ → Prop) : Prop :=
  ∀ s, pre s → post (c s)

theorem hoare_seq {σ : Type} (pre mid post : σ → Prop) (c1 c2 : σ → σ)
    (h1 : HoareTriple pre c1 mid) (h2 : HoareTriple mid c2 post) :
    HoareTriple pre (fun s => c2 (c1 s)) post := by
  intro s hs
  exact h2 (c1 s) (h1 s hs)
```

# Floyd–Hoare Logic : Example

```lean
-- Worked example: state is a single Nat. Two commands.
def double (n : Nat) : Nat := 2 * n
def addFour (n : Nat) : Nat := n + 4

-- Triple 1: { True } double { n is even }
example : HoareTriple (fun _ => True) double (fun n => n % 2 = 0) := by
  intro n _
  unfold double
  grind

-- Triple 2: { n is even } addFour { n is even }
example : HoareTriple (fun n => n % 2 = 0) addFour (fun n => n % 2 = 0) := by
  intro n hn
  unfold addFour
  grind

-- hoare_seq chains them: { True } double; addFour { n is even }
example : HoareTriple (fun _ => True) (fun n => addFour (double n)) (fun n => n % 2 = 0) :=
  hoare_seq (fun _ => True) (fun n => n % 2 = 0) (fun n => n % 2 = 0)
    double addFour
    (by intro n _; unfold double; grind)
    (by intro n hn; unfold addFour; grind)
```

:::notes
- rather than reasoning about the composed function
- `addFour (double n)` directly — `hoare_seq` lets you snap together the two *already-proved* triples and get the composed correctness fact for free, with the intermediate "is even" condition as the glue.

That’s what lets Velvet — and every verifier built on Hoare logic — check a
multi-statement program one small step at a time, instead of needing one
giant proof about the entire program body at once.
:::

# LeetProof: Agentic Vericoding on Velvet

- Feng, Kafle, Gladshtein, Kurin, Pîrlea, Zhao, Müller, Sergey — ASE'26
- *Certified program synthesis ("vericoding")*: from a natural-language task, produce a program, its formal spec, *and* a machine-checked proof — in one agentic pipeline built on Velvet
- Three stages, each matched to its cheapest sufficient reasoning mode:
  - *Specification* — LLM drafts it, type-checked, then validated by property-based testing *before* any code is written
  - *Program + invariants* — LLM-synthesised Velvet code, checked by build + PBT
  - *Proof* — SMT / `grind` / `aesop` first; residual VCs delegated to an AI prover (Aristotle)
- 50-problem LeetCode benchmark: 28/50 fully certified vs. 17/50 for single-mode Lean, same $5 budget — and PBT alone caught defects in ~10% of VERINA/CLEVER's reference specs

> Multi-modality is not merely a convenience but a practical necessity. — Feng et al.



# Velvet: A Dafny-Style Verifier, Natively in Lean

- Gladshtein, Pîrlea, Zhao, Kurin, Sergey —'26
- Verifies stateful, possibly non-terminating imperative programs — *inside* Lean
- Combines SMT automation (`lean-auto` → cvc5) *with* interactive Lean tactics
    - Property-based testing *before* attempting a proof at all



# Velvet in Action: Checking Non-Primality
- *loop invariant*: statement or condition about program variables that is true before and after each iteration of a loop (identical to weak induction)

```
method IsNonPrime (n: Nat)
  return (result: Bool)
  ensures result ↔ ¬isPrime n
  do
    if n ≤ 1 then
      return true
    let mut i: Nat := 2
    let mut ret: Bool := false
    while i * i ≤ n
    invariant 2 ≤ i
    invariant (ret = false ↔ ∀ d, 2 ≤ d ∧ d < i → n % d ≠ 0) -- no divisor below `i` has been found yet
    invariant (i - 1) * (i - 1) ≤ n -- ties the loop counter to `√n`
    do
      if n % i = 0 then
        ret := true
      i := i + 1
    return ret
prove_correct IsNonPrime by loom_solve; try simp_all
```
- `loom_solve` auto-generates and discharges as much of the verification condition as SMT can handle;
- `try simp_all` cleans up what's left before handing off to ITP that does the real mathematical work in interactive mode





# Neurosymbolic AI: Creativity, Checked

- Deep learning: fast, creative, statistically confident — *not* exhaustively reliable
- ITP: exhaustively reliable — *not* creative or fast to author
- Neurosymbolic AI: let the network *propose*, let the kernel *dispose*

- *Radix: Ten AI Agents, One Weekend*
  - 10 AI agents, zero human-written lines, built a *verified embedded DSL* (domain specific language) — in a single weekend
  - Zero `sorry`: 52 theorems, all complete; 5 verified compiler optimizations
  - Determinism, type safety, memory safety, and interpreter correctness — all machine-checked
  - 27 modules, ~7,400 lines of Lean · `github.com/leodemoura/RadixExperiment`


# Section Takeaway

- Hands-on experience with a real, current-generation Lean verifier (Velvet)
- VELVET 2.0 : in the pipeline, ilya said that he and his team will launch it very soon.



:::notes
-- ======================================================================
-- PART V — THE PITCH
-- ======================================================================
:::

# Dissertation Pitch

%%%
backgroundColor := "#12213A"
transition := "zoom"
%%%

- *GOAL:* Not just to *use* these tools but, to *contribute to them*
- 2 Concrete Proposals --- coming up...

# Proposal A — Formalizing Invariants in Velvet

*"Formalizing Invariants in Imperative Programs: A Rigorous Approach using Velvet"*

- LeetProof already runs one LLM-in-the-loop invariant proposer on Velvet
- *Target*: Benchmark — classical generation (Diakon) *vs.* LLM-in-the-loop *vs.* human, mapped by invariant difficulty class
	- builds a map of which invariants fall to cheap classical methods, which need the LLM loop, and which resist both
- Deliverable: new case studies + a difficulty map + (if warranted) a reusable invariant-suggestion workflow
  - Extend Velvet's case-study base beyond sorting / search / sparse matrices — into graph and string algorithms


# Proposal B — Multi-Modal Certification in TorchLean

*"Staged Robustness Certification: Property-Based Testing Before Interval-Bound Proof"*

- TorchLean always proves IBP / CROWN / α,β-CROWN directly — even when a random input could falsify robustness in milliseconds
- Borrow the staging principle behind Velvet/Loom and LeetProof — *test cheaply first, prove expensively only if testing finds nothing* — and apply it to NN robustness certification for the first time
- Target: a property-based falsifier wired in front of TorchLean's existing IBP/CROWN pipeline; worked example on the newest, most expensive case — self-attention
- Deliverable: a staged certification workflow (cheap filter + expensive proof) + a case study measuring the cost saved, proposed upstream to TorchLean




# Proposal B — Code Sketch

```
def brute_force_counterexample(lo, hi, prop_function):
    current_x = lo
    while current_x <= hi:
        if not prop_function(current_x):
            return current_x
        current_x = current_x + 1
    return None
def property_to_check(x):
    return (x * x) >= 0
result = brute_force_counterexample(-5, 5, property_to_check)
print(result)
```
# Proposal B — Code Sketch (2)

```lean
-- Stage 1: cheap falsification attempt — a simplified stand-in for Plausible-style counterexample search
def bruteForceCounterexample (lo hi : Int) (prop : Int → Bool) : Option Int :=
  let rec go (n : Nat) (x : Int) : Option Int :=
    match n with
    | 0 => none
    | n + 1 =>
      if x > hi then none
      else if !(prop x) then some x
      else go n (x + 1)
  go (hi - lo + 1).toNat lo
-- Try to falsify a candidate robustness claim on a small interval before committing to the expensive interval-bound proof below.
#eval bruteForceCounterexample (-5) 5 (fun x => x * x ≥ 0)   -- none found ⇒ escalate

-- Stage 2: the expensive proof — only reached if Stage 1 finds nothing.
def Interval.add (a b : Int × Int) : Int × Int :=
  (a.1 + b.1, a.2 + b.2)
def within (x lo hi : Int) : Prop := lo ≤ x ∧ x ≤ hi

theorem add_bound_sound (x y : Int) (a b : Int × Int)
    (hx : within x a.1 a.2) (hy : within y b.1 b.2) :
    within (x + y) (Interval.add a b).1 (Interval.add a b).2 := by
  simp only [Interval.add]
  obtain ⟨hxl, hxh⟩ := hx
  obtain ⟨hyl, hyh⟩ := hy
  constructor <;> omega
```

:::notes
`bruteForceCounterexample` - exhaustive sampling over a bounded range, looking for a witness that breaks the claimed property (`#eval` at the bottom)

`add_bound_sound` – soundness lemma
using interval arithmetic (the foundation of IBP). It formally proves that if “x” is within one interval, and “y” is within another, “x + y” must be within the combined interval.
:::




# Thank You
%%%
backgroundColor := "#12213A"
transition := "zoom"
%%%
- Questions?
- ratuldutta.dstcims.2025@bhu.ac.in
- https://github.com/ratul-dutta
