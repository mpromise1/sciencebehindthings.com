// ============================================================================
// AP CALCULUS AB & BC — UNIT 01 MASTERY VAULT
// Unit 01: Limits & Continuity (unit_01_limits_continuity.typ)
// Chunk 1A (Pages 1–2): Cover Page & Master Limit Setup Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 01* #h(1fr) *Limits & Continuity*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 01 • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 6.5pt)

// --- Color Palette & Helpers ---
#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let accent-blue  = rgb("#1D4ED8")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")
#let boxed(..args)  = box(stroke: 0.75pt, inset: 3.5pt, baseline: 25%, fill: white)[$#args.pos().join(", ")$]

#let section-banner(tag, title, subtitle) = {
  block(
    width: 100%,
    fill: primary-navy,
    inset: (x: 12pt, y: 8pt),
    radius: 4pt,
    breakable: false,
    [
      #text(font: "Inter", fill: rgb("#FBBF24"), size: 8.5pt, weight: "bold", tracking: 0.8pt)[#tag]
      #v(-2pt)
      #text(font: "Inter", fill: white, size: 13pt, weight: "bold")[#title]
      #if subtitle != "" [
        #v(-2pt)
        #text(fill: rgb("#E2E8F0"), size: 8.5pt)[#subtitle]
      ]
    ]
  )
  v(4pt)
}

#let callout(title, body, bg: box-gray, border: accent-gold) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3.5pt + border, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
    inset: 8.5pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(font: "Inter", weight: "bold", fill: primary-navy, size: 9.2pt)[#title]
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: UNIT 01 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 28pt, fill: primary-navy, hyphenate: false)[
  UNIT 01: LIMITS & CONTINUITY
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Algebraic Limit Laws, Squeeze Theorem, Asymptotes & IVT Proofs
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.9em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[10–12%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight (AB)] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[4–7% on BC • Foundation of every derivative & integral]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[3-Part Test] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Continuity & IVT Rigor] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Exact AP Reader phrasing for guaranteed FRQ points]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[4 FRQs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[60 Rubric Points] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Timed 15-minute workspaces + AP Reader rubrics]
      ]
    )
  ]
)

#v(1.0em)
#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy, tracking: 0.5pt)[
  UNIT 01 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
]
#v(0.35em)

#table(
  columns: (1.2fr, 4.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Pages],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Module & Core Learning Objectives],
  ),
  [*Pages 2–3*], [*Limit Setup Decision Matrix & 10-Phrase Word-Problem Decoder:* Classifying `0/0` holes, `c/0` vertical asymptotes, and `x -> infinity` end behavior on sight.],
  [*Pages 4–5*], [*Section 1 — Algebraic Limits, Special Trig Limits & Squeeze Theorem:* Factoring, conjugate rationalization, `sin(x)/x -> 1`, and bounding inequalities.],
  [*Pages 6–8*], [*Section 2 — Limits at Infinity, Asymptotes & Continuity:* Horizontal/vertical asymptotes, growth-rate hierarchy, and the 3-condition continuity definition.],
  [*Pages 9–10*], [*Section 3 — Intermediate Value Theorem (IVT) & Top 7 Score Killers:* Exact AP Reader IVT proof script and avoiding `0/0 != DNE` traps.],
  [*Pages 11–15*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level piecewise, theorem, and asymptotic analysis + complete grading keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of Limits: Direct Substitution Diagnoses the Case",
  [
    Always plug $x = c$ into $f(x)$ first! What pops out tells you the *exact* next move:
    1. *Finite number $L$ (with non-zero denominator):* Done — the limit equals $L$.
    2. *Indeterminate $0 / 0$:* Removable hole — simplify algebraically (factor, rationalize, clear fractions, or use special trig limits) before plugging in $c$.
    3. *Non-zero over zero ($k / 0$, $k != 0$):* Vertical asymptote — check left/right signs ($+infinity$, $-infinity$, or DNE).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER LIMIT EVALUATION SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Limit Evaluation Setup Decision Matrix", "How to classify any limit structure and select the fastest algebraic method in 15 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Direct Substitution Result],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Technique],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Execution Rule & Algebraic Move],
  ),

  [*$0 / 0$ With Polynomials*],
  [Factor & Cancel Common $(x - c)$],
  [Factor numerator and denominator, cancel the $(x - c)$ zero-factor, then re-substitute $x = c$.],

  [*$0 / 0$ With Square Roots* ($sqrt(a) - b$)],
  [Multiply by Conjugate],
  [Multiply top and bottom by $(sqrt(a) + b)$, expand $(a - b^2)$ without expanding the other factor, and cancel $(x - c)$.],

  [*$0 / 0$ With Compound Fractions*],
  [Clear Internal Denominators],
  [Multiply numerator and denominator by the LCD of all mini-fractions, simplify, and cancel $(x - c)$.],

  [*$0 / 0$ With $|x - c|$ Absolute Value*],
  [Split Into One-Sided Limits],
  [Evaluate $x arrow.r c^-$ ($|u| = -u$) and $x arrow.r c^+$ ($|u| = +u$) separately; limit exists iff $L^- = L^+$.],

  [*$0 / 0$ With $sin(u)$ or $1 - cos(u)$*],
  [Special Trig Limit Identities],
  [Match argument $u$: $lim_(u arrow.r 0) (sin u) / u = 1$ and $lim_(u arrow.r 0) (1 - cos u) / u = 0$.],

  [*$x arrow.r plus.minus infinity$ Rational Function*],
  [Divide by Highest Power in Denominator],
  [Compare leading degrees: top $<$ bottom $arrow.r 0$; top $=$ bottom $arrow.r a_n / b_m$; top $>$ bottom $arrow.r plus.minus infinity$.]
)

#v(8pt)

#callout(
  "Critical AP Notation Warning: Never Write '= 0/0' on Free-Response Questions!",
  [
    AP Calculus Readers penalize writing $lim_(x arrow.r c) f(x) = 0/0$ because $0/0$ is not a number! On FRQs, show that numerator and denominator approach $0$ separately (e.g., $lim_(x arrow.r c) "num" = 0$ and $lim_(x arrow.r c) "den" = 0$), or rewrite the algebra inside the $lim$ expression before evaluating.
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 01 Hidden-Clue Word-Problem Translations", "Decode College Board limit, asymptote, continuity, and theorem phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"$f$ is continuous at $x = c$"*], [Three conditions hold: (1) $f(c)$ is defined, (2) $lim_(x arrow.r c) f(x)$ exists, and (3) $lim_(x arrow.r c) f(x) = f(c)$.],

  [*"Removable discontinuity at $x = c$"*], [$lim_(x arrow.r c) f(x) = L$ exists and is finite, but $f(c) != L$ or $f(c)$ is undefined (a point hole).],

  [*"Jump discontinuity at $x = c$"*], [Both one-sided limits exist and are finite, but $lim_(x arrow.r c^-) f(x) != lim_(x arrow.r c^+) f(x)$.],

  [*"Infinite discontinuity / vertical asymptote at $x = c$"*], [At least one one-sided limit equals $+infinity$ or $-infinity$ (denominator $arrow.r 0$ while numerator $arrow.r k != 0$).],

  [*"Horizontal asymptote $y = L$"*], [$lim_(x arrow.r +infinity) f(x) = L$ or $lim_(x arrow.r -infinity) f(x) = L$ (a function *can* cross a horizontal asymptote!).],

  [*"End behavior of $f(x)$"*], [Evaluate both $lim_(x arrow.r +infinity) f(x)$ and $lim_(x arrow.r -infinity) f(x)$ separately (watch even/odd roots like $sqrt(x^2) = |x|$!).],

  [*"$g(x) <= f(x) <= h(x)$ near $x = c$ with $lim g = lim h = L$"*], [Apply the *Squeeze (Sandwich) Theorem* to conclude $lim_(x arrow.r c) f(x) = L$.],

  [*"Show there is a value $c$ in $(a, b)$ such that $f(c) = k$"*], [Use the *Intermediate Value Theorem (IVT)*: verify $f$ is continuous on $[a, b]$ and $k$ lies between $f(a)$ and $f(b)$.],

  [*"Limit of a composite function $lim_(x arrow.r c) f(g(x))$"*], [Evaluate inner limit $L = lim_(x arrow.r c) g(x)$ first; if $f$ is continuous at $L$, the limit equals $f(L)$.],

  [*"$lim_(h arrow.r 0) (f(a + h) - f(a)) / h$"*], [Hidden derivative definition! Equals $f'(a)$ (covered in Unit 02, often tested conceptually in Unit 01).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: ALGEBRAIC LIMITS & SPECIAL TRIG IDENTITIES
// ============================================================================
#section-banner("SECTION 1 • PART A", "Algebraic Limit Manipulation & Special Trig Limits", "Eliminating 0/0 indeterminate forms via conjugates, LCDs, and sin(u)/u -> 1.")

#text(size: 9.3pt)[
  *1. Core Trigonometric & Exponential Limit Identities:*
  $ lim_(u arrow.r 0) (sin u) / u = 1, quad quad lim_(u arrow.r 0) (tan u) / u = 1, quad quad lim_(u arrow.r 0) (1 - cos u) / u = 0, quad quad lim_(u arrow.r 0) (e^u - 1) / u = 1 $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Conjugate Rationalization & Trigonometric Argument Matching]
    #v(3pt)
    *Part A (Radical Conjugate):* Evaluate $lim_(x arrow.r 4) (sqrt(2 x + 1) - 3) / (x - 4)$.
    - *Step 1 (Check substitution):* Numerator $sqrt(9) - 3 = 0$ and denominator $4 - 4 = 0$ ($0/0$ form).
    - *Step 2 (Multiply by conjugate $(sqrt(2 x + 1) + 3)$):*
      $ lim_(x arrow.r 4) ((sqrt(2 x + 1) - 3)(sqrt(2 x + 1) + 3)) / ((x - 4)(sqrt(2 x + 1) + 3)) = lim_(x arrow.r 4) ((2 x + 1) - 9) / ((x - 4)(sqrt(2 x + 1) + 3)) $
    - *Step 3 (Factor, cancel $(x - 4)$, and substitute $x = 4$):*
      $ = lim_(x arrow.r 4) (2(x - 4)) / ((x - 4)(sqrt(2 x + 1) + 3)) = 2 / (sqrt(9) + 3) = 2 / 6 = boxed(1 / 3) $
    #v(4pt)
    *Part B (Special Trig Limit):* Evaluate $lim_(x arrow.r 0) (sin(5 x)) / (tan(3 x))$.
    - *Rewrite $tan(3 x) = sin(3 x) / cos(3 x)$ and match each argument $u = 5 x$ and $u = 3 x$:*
      $ lim_(x arrow.r 0) (sin(5 x)) / (5 x) dot (3 x) / (sin(3 x)) dot (5 / 3) cos(3 x) = (1) dot (1) dot (5 / 3) cos(0) = boxed(5 / 3) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: THE SQUEEZE (SANDWICH) THEOREM
// ============================================================================
#section-banner("SECTION 1 • PART B", "The Squeeze (Sandwich) Theorem for Bounded Oscillations", "Proving limits of oscillatory products like x^2 sin(1/x) when standard limit laws fail.")

#callout(
  "Squeeze Theorem Statement & 3-Step AP Proof Template",
  [
    If $g(x) <= f(x) <= h(x)$ for all $x$ in an open interval containing $c$ (except possibly at $c$ itself), and $lim_(x arrow.r c) g(x) = lim_(x arrow.r c) h(x) = L$, then $lim_(x arrow.r c) f(x) = L$.
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Proving $lim_(x arrow.r 0) x^2 cos(1 / x^3) = 0$ via Squeeze Theorem]
    #v(3pt)
    *Why Product Rule Fails:* Writing $lim_(x arrow.r 0) x^2 dot lim_(x arrow.r 0) cos(1 / x^3)$ is *invalid* because $lim_(x arrow.r 0) cos(1 / x^3)$ does not exist (oscillates infinitely between $-1$ and $+1$).
    #v(3pt)
    *Complete AP Reader Proof:*
    1. *Start with the universal cosine bound (for all $x != 0$):*
       $ -1 <= cos(1 / x^3) <= 1 $
    2. *Multiply all three parts by $x^2 > 0$ (inequality signs stay preserved since $x^2 >= 0$):*
       $ -x^2 <= x^2 cos(1 / x^3) <= x^2 $
    3. *Evaluate the outer bounding limits as $x arrow.r 0$:*
       $ lim_(x arrow.r 0) (-x^2) = 0 quad "and" quad lim_(x arrow.r 0) (x^2) = 0 $
    4. *State conclusion explicitly:* By the Squeeze Theorem, $boxed(lim_(x arrow.r 0) x^2 cos(1 / x^3) = 0)$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: LIMITS AT INFINITY, ASYMPTOTES & DOMINANCE
// ============================================================================
#section-banner("SECTION 2 • PART A", "Limits at Infinity, Horizontal Asymptotes & Growth Dominance", "Comparing end behavior at +infinity and -infinity, sqrt(x^2) = |x| traps, and growth hierarchy.")

#text(size: 9.3pt)[
  *1. End-Behavior Dominance Hierarchy (as $x arrow.r +infinity$):*
  $ ln(x) << x^p quad (p > 0) << b^x quad (b > 1)  0$, and $sqrt(x^2) = |x| = -x$ when $x < 0$!
    - *Case 1 ($x arrow.r +infinity$, so $x > 0$ and $sqrt(x^2) = +x$):* Divide numerator and denominator by $x = +sqrt(x^2)$:
      $ lim_(x arrow.r +infinity) (3 - 5 / x) / sqrt(4 + 7 / x^2) = 3 / sqrt(4) = boxed(3 / 2) quad (y = 3 / 2 " is a horizontal asymptote") $
    - *Case 2 ($x arrow.r -infinity$, so $x < 0$ and $sqrt(x^2) = -x$, meaning $x = -sqrt(x^2)$):*
      $ lim_(x arrow.r -infinity) (3 - 5 / x) / (-sqrt(4 + 7 / x^2)) = 3 / (-sqrt(4)) = boxed(-3 / 2) quad (y = -3 / 2 " is a second horizontal asymptote") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: CONTINUITY AT A POINT & DISCONTINUITY TYPES
// ============================================================================
#section-banner("SECTION 2 • PART B", "Continuity at a Point & Classifying Discontinuities", "Mastering the 3-condition AP continuity definition and solving piecewise parameter problems.")

#callout(
  "The 3-Condition Pointwise Continuity Definition (Memorize Verbatim for AP FRQs)",
  [
    A function $f$ is *continuous at $x = c$* if and only if all three conditions hold:
    1. *$f(c)$ is defined* ($c$ is in the domain of $f$).
    2. *$lim_(x arrow.r c) f(x)$ exists* (meaning $lim_(x arrow.r c^-) f(x) = lim_(x arrow.r c^+) f(x) = L$, finite).
    3. *$lim_(x arrow.r c) f(x) = f(c)$* (the limit equals the actual function value).
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Two-Parameter Piecewise Continuity System]
    #v(3pt)
    *Problem:* Find the constants $a$ and $b$ that make $f(x)$ continuous for all real numbers:
    $ f(x) = cases(
      a x + 2 b & "if " x <= -1,
      x^2 - a x + 3 & "if " -1 < x < 2,
      b x^2 - 5 & "if " x >= 2
    ) $
    #v(3pt)
    *Step-by-Step Solution:*
    - *Enforce continuity at $x = -1$ ($lim_(x arrow.r -1^-) f(x) = lim_(x arrow.r -1^+) f(x) = f(-1)$):*
      $ a(-1) + 2 b = (-1)^2 - a(-1) + 3 arrow.r.double -a + 2 b = 4 + a arrow.r.double 2 b - 2 a = 4 arrow.r.double b - a = 2 $
    - *Enforce continuity at $x = 2$ ($lim_(x arrow.r 2^-) f(x) = lim_(x arrow.r 2^+) f(x) = f(2)$):*
      $ (2)^2 - a(2) + 3 = b(2)^2 - 5 arrow.r.double 7 - 2 a = 4 b - 5 arrow.r.double 2 a + 4 b = 12 arrow.r.double a + 2 b = 6 $
    - *Solve the $2 times 2$ linear system:* Substitute $b = a + 2$ into $a + 2(a + 2) = 6$:
      $ 3 a + 4 = 6 arrow.r.double boxed(a = 2 / 3), quad quad b = 2 / 3 + 2 = boxed(8 / 3) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 8: SECTION 3 — INTERMEDIATE VALUE THEOREM (IVT) & AP READER RIGOR
// ============================================================================
#section-banner("SECTION 3 • EXISTENCE THEOREMS", "The Intermediate Value Theorem (IVT): Exact AP Proof Script", "How to earn every justification point on AP Calculus FRQ existence questions.")

#callout(
  "Intermediate Value Theorem (IVT) Statement & 3-Step Reader Script",
  [
    If $f$ is *continuous on the closed interval $[a, b]$* and $k$ is any number strictly between $f(a)$ and $f(b)$ ($f(a) != f(b)$), then there exists at least one number $c$ in the open interval $(a, b)$ such that $f(c) = k$.
    - *Required FRQ Check 1 (Hypothesis):* Explicitly state *"$f$ is continuous on $[a, b]$"* (and note why—e.g., *"because $f$ is differentiable"* or *"as a sum of continuous functions"*).
    - *Required FRQ Check 2 (Endpoint Comparison):* Compute $f(a)$ and $f(b)$ and write the inequality *$f(a) < k < f(b)$* (or *$f(b) < k < f(a)$*).
    - *Required FRQ Check 3 (Conclusion):* Conclude *"Therefore, by the Intermediate Value Theorem, there is at least one value $c$ in $(a, b)$ where $f(c) = k$."*
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Proving Two Functions Intersect Using IVT]
    #v(3pt)
    *Problem:* Let $g(x) = e^x - 4 x$ for all real $x$. Prove that the equation $e^x = 4 x$ has at least one solution in the open interval $(0, 1)$, and at least one solution in $(2, 3)$.
    #v(3pt)
    *Complete AP Reader Solution:*
    1. *Define auxiliary difference function:* Let $h(x) = e^x - 4 x$. Since $e^x$ and $4 x$ are continuous everywhere, $h(x)$ is *continuous on $[0, 1]$ and $[2, 3]$*.
    2. *Check interval $(0, 1)$:*
       - $h(0) = e^0 - 4(0) = 1 > 0$ and $h(1) = e^1 - 4(1) = e - 4 approx -1.282 < 0$.
       - Since $h(1) < 0 < h(0)$ and $h$ is continuous on $[0, 1]$, by the *Intermediate Value Theorem*, there exists at least one $c_1 in (0, 1)$ such that $h(c_1) = 0 arrow.r.double e^(c_1) = 4 c_1$.
    3. *Check interval $(2, 3)$:*
       - $h(2) = e^2 - 8 approx 7.389 - 8 = -0.611 < 0$ and $h(3) = e^3 - 12 approx 20.086 - 12 = +8.086 > 0$.
       - Since $h(2) < 0 < h(3)$ and $h$ is continuous on $[2, 3]$, by the *Intermediate Value Theorem*, there exists at least one $c_2 in (2, 3)$ such that $h(c_2) = 0 arrow.r.double e^(c_2) = 4 c_2$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TOP 7 UNIT 01 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 01 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency limit, asymptote, continuity, and IVT mistakes.")

#table(
  columns: (0.4fr, 1.8fr, 1.8fr, 2.0fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[\#],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The Common Mistake],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Why It Fails],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The First-Principles Fix],
  ),

  [*1*],
  [Concluding a limit is "DNE" immediately upon getting $0 / 0$],
  [$0 / 0$ is *indeterminate*, meaning a removable hole likely exists with a finite limit.],
  [Factor, rationalize, or use trig identities before deciding whether a limit exists.],

  [*2*],
  [Writing $lim_(x arrow.r c) f(x) = 0 / 0$ on AP Free-Response Questions],
  [AP Readers deduct presentation/linkage points because $0 / 0$ is undefined.],
  [Evaluate numerator and denominator limits separately before applying algebra or L'Hopital.],

  [*3*],
  [Replacing $sqrt(x^2)$ with $+x$ as $x arrow.r -infinity$],
  [For negative $x$, $sqrt(x^2) = |x| = -x$, which flips the sign of the horizontal asymptote!],
  [Substitute $sqrt(x^2) = -x$ whenever taking limits as $x arrow.r -infinity$.],

  [*4*],
  [Assuming $lim_(x arrow.r c) f(x)$ depends on the value of $f(c)$],
  [Limits depend *only* on behavior as $x$ approaches $c$, never on the dot at $x = c$.],
  [Ignore any isolated dot at $x = c$ when computing $lim_(x arrow.r c) f(x)$.],

  [*5*],
  [Applying IVT without explicitly stating *continuity on $[a, b]$*],
  [IVT fails if a jump or vertical asymptote sits inside $[a, b]$; Readers require the hypothesis.],
  [Always write: *"Since $f$ is continuous on $[a, b]$ and $f(a) < k < f(b)$, by IVT..."*],

  [*6*],
  [Assuming a function can *never* cross its horizontal asymptote],
  [Horizontal asymptotes describe end behavior as $x arrow.r plus.minus infinity$, not finite $x$.],
  [Only *vertical* asymptotes (outside domain) can never be crossed by a continuous branch.],

  [*7*],
  [Evaluating $lim_(x arrow.r 0) (sin(a x)) / (b x)$ as $1$ instead of $a / b$],
  [Forgets to match the denominator argument to $a x$.],
  [Multiply by $(a / a)$ to form $(a / b) dot (sin(a x)) / (a x) arrow.r a / b$.]
)

#v(8pt)
#callout(
  "Unit 01 Pre-Exam Diagnostic Checklist",
  [
    - *[ ] Continuity Check:* Did you verify all 3 conditions ($f(c)$ defined, two-sided limit exists, and limit $= f(c)$)?
    - *[ ] Asymptote Check:* Did you check *both* $x arrow.r +infinity$ and $x arrow.r -infinity$ when radicals ($sqrt(x^2)$) or exponentials ($e^x$) appear?
  ]
)

#pagebreak()
// ============================================================================
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 1 (PIECEWISE CONTINUITY & ASYMPTOTES)
// ============================================================================
#section-banner("UNIT 01 • FRQ 1", "Piecewise Function Continuity, Holes & Asymptotic Behavior", "Suggested Time: 15 Minutes • 15 Points • Continuity Definition & Algebraic Limits")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $f$ be the function defined for all real numbers $x != -2$ by:
    $ f(x) = cases(
      (x^2 + k x - 6) / (x^2 - 4) & "if " x < 2 " and " x != -2,
      m & "if " x = 2,
      (sqrt(x + 7) - 3) / (x - 2) + n & "if " x > 2
    ) $
    where $k, m$, and $n$ are real constants.

    - *(a)* *(4 pts)* Find the unique value of $k$ for which $lim_(x arrow.r 2^-) f(x)$ exists as a finite real number, and evaluate $lim_(x arrow.r 2^-) f(x)$ for that value of $k$.
    - *(b)* *(4 pts)* Using your value of $k$ from part (a), determine whether $f$ has a removable discontinuity or a vertical asymptote at $x = -2$. Justify your answer using limits.
    - *(c)* *(4 pts)* Evaluate $lim_(x arrow.r 2^+) f(x)$ in terms of $n$, and find the exact values of $m$ and $n$ that make $f$ continuous at $x = 2$.
    - *(d)* *(3 pts)* Find all horizontal asymptotes of $f(x)$ by evaluating $lim_(x arrow.r -infinity) f(x)$ and $lim_(x arrow.r +infinity) f(x)$.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.5in,
  stroke: 0.75pt + rgb("#94A3B8"),
  radius: 4pt,
  inset: 9pt,
  [
    #text(font: "Inter", weight: "bold", size: 8pt, fill: rgb("#94A3B8"), tracking: 0.8pt)[
      STUDENT CALCULATION WORKSPACE — FRQ 1
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 2 (SQUEEZE THEOREM & TRIG LIMITS)
// ============================================================================
#section-banner("UNIT 01 • FRQ 2", "Trigonometric Limits, Squeeze Theorem & Removable Holes", "Suggested Time: 15 Minutes • 15 Points • Analytical Limit Proofs")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the function $g(x)$ defined for $x != 0$ by:
    $ g(x) = (1 - cos(4 x)) / (x sin(2 x)) + x^2 sin(1 / x^2) $

    - *(a)* *(5 pts)* Using trigonometric identities and special limit laws, evaluate $lim_(x arrow.r 0) (1 - cos(4 x)) / (x sin(2 x))$. Show all intermediate algebraic steps clearly.
    - *(b)* *(5 pts)* Use the Squeeze Theorem to prove that $lim_(x arrow.r 0) x^2 sin(1 / x^2) = 0$. State every inequality and bounding limit explicitly.
    - *(c)* *(2 pts)* Combine your results from parts (a) and (b) to state the value of $g(0)$ required so that $g$ can be extended continuously to $x = 0$.
    - *(d)* *(3 pts)* Evaluate $lim_(x arrow.r +infinity) g(x)$ and explain whether $y = 0$ is a horizontal asymptote of $g$.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.5in,
  stroke: 0.75pt + rgb("#94A3B8"),
  radius: 4pt,
  inset: 9pt,
  [
    #text(font: "Inter", weight: "bold", size: 8pt, fill: rgb("#94A3B8"), tracking: 0.8pt)[
      STUDENT CALCULATION WORKSPACE — FRQ 2
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 3 (IVT & TABULAR DATA ANALYSIS)
// ============================================================================
#section-banner("UNIT 01 • FRQ 3", "Tabular Data Analysis & Intermediate Value Theorem Proofs", "Suggested Time: 15 Minutes • 15 Points • AP Reader Justification Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Twice-differentiable functions $p$ and $q$ are continuous for all real numbers. Selected values of $p(x)$ and $q(x)$ are given in the table below:

    #align(center)[
      #table(
        columns: 6,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*$x$*], [-2], [0], [1], [3], [5],
        [*$p(x)$*], [7], [2], [-3], [1], [8],
        [*$q(x)$*], [-1], [4], [2], [-2], [3],
      )
    ]

    - *(a)* *(4 pts)* Explain why there must be at least one value $c$ in the interval $(0, 3)$ such that $p(c) = 0$.
    - *(b)* *(5 pts)* Let $w(x) = p(x) - 2 q(x) + 1$. Prove that there must be at least one value $r$ in the interval $(1, 3)$ such that $w(r) = 0$.
    - *(c)* *(3 pts)* Evaluate $lim_(x arrow.r 1) (p(x)^2 - 9) / (q(x) - 2)$ given that $p'(1) = -4$ and $q'(1) = -3$, or explain why it cannot be determined from the table alone.
    - *(d)* *(3 pts)* What is the minimum number of zeros that $p(x)$ is guaranteed to have on the closed interval $[-2, 5]$? Justify your answer.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.3in,
  stroke: 0.75pt + rgb("#94A3B8"),
  radius: 4pt,
  inset: 9pt,
  [
    #text(font: "Inter", weight: "bold", size: 8pt, fill: rgb("#94A3B8"), tracking: 0.8pt)[
      STUDENT CALCULATION WORKSPACE — FRQ 3
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 13: TIMED AP FREE-RESPONSE QUESTION 4 (RADICAL ASYMPTOTES & PARAMETER FIT)
// ============================================================================
#section-banner("UNIT 01 • FRQ 4", "Asymptotic End Behavior & Radical Domain Analysis", "Suggested Time: 15 Minutes • 15 Points • Two-Sided Infinity & Removable Holes")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the function $h(x)$ defined by:
    $ h(x) = (sqrt(9 x^2 + 4 x + 1) - a x) / (2 x - 6) $
    where $a$ is a real constant.

    - *(a)* *(4 pts)* Find all vertical asymptotes of $h(x)$ and evaluate the one-sided limits $\lim_{x \to 3^-} h(x)$ and $\lim_{x \to 3^+} h(x)$ when $a = 1$.
    - *(b)* *(4 pts)* Evaluate $lim_(x arrow.r +infinity) h(x)$ in terms of $a$, and determine the unique value of $a$ for which $lim_(x arrow.r +infinity) h(x) = 0$.
    - *(c)* *(4 pts)* Using your value of $a$ from part (b), evaluate $lim_(x arrow.r -infinity) h(x)$ (remembering that $sqrt(x^2) = |x| = -x$ for $x < 0$).
    - *(d)* *(3 pts)* State the equations of all horizontal asymptotes of $h(x)$ for the value of $a$ found in part (b).
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.5in,
  stroke: 0.75pt + rgb("#94A3B8"),
  radius: 4pt,
  inset: 9pt,
  [
    #text(font: "Inter", weight: "bold", size: 8pt, fill: rgb("#94A3B8"), tracking: 0.8pt)[
      STUDENT CALCULATION WORKSPACE — FRQ 4
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 01 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 1 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Denominator approaches $0$ as $x arrow.r 2^-$, so numerator must also approach $0$: $(2)^2 + 2 k - 6 = 0 arrow.r.double boxed(k = 1)$ *(2 pts)*. Factoring: $lim_(x arrow.r 2^-) ((x - 2)(x + 3)) / ((x - 2)(x + 2)) = (2 + 3) / (2 + 2) = boxed(5 / 4)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - For $k = 1$, $lim_(x arrow.r -2) (x + 3) / (x + 2)$ has numerator $arrow.r 1 != 0$ and denominator $arrow.r 0$: $lim_(x arrow.r -2^-) f(x) = -infinity$ and $lim_(x arrow.r -2^+) f(x) = +infinity$, so $f$ has a *vertical asymptote* at $x = -2$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Multiply by conjugate $(sqrt(x + 7) + 3)$: $lim_(x arrow.r 2^+) ((x + 7 - 9)) / ((x - 2)(sqrt(x + 7) + 3)) + n = 1 / 6 + n$ *(2 pts)*. Setting $1 / 6 + n = 5 / 4$ gives $boxed(n = 13 / 12)$, and $m = lim_(x arrow.r 2) f(x) = boxed(5 / 4)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $lim_(x arrow.r -infinity) (x + 3) / (x + 2) = boxed(1)$ *(1.5 pts)*; $lim_(x arrow.r +infinity) ((sqrt(x + 7) - 3)/(x - 2) + 13 / 12) = 0 + 13 / 12 = boxed(13 / 12)$ *(1.5 pts)*. Horizontal asymptotes: $y = 1$ and $y = 13 / 12$.
  ],
  [*3 pts*]
)

#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 2 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Using $1 - cos(4 x) = 2 sin^2(2 x)$: $lim_(x arrow.r 0) (2 sin^2(2 x)) / (x sin(2 x)) = lim_(x arrow.r 0) (2 sin(2 x)) / x = 4 lim_(x arrow.r 0) (sin(2 x)) / (2 x) = boxed(4)$ *(5 pts)*
  ],
  [*5 pts*],
  [*(b)*],
  [
    - Since $-1 <= sin(1 / x^2) <= 1$ for $x != 0$, multiplying by $x^2 > 0$ gives $-x^2 <= x^2 sin(1 / x^2) <= x^2$ *(3 pts)*. Since $lim_(x arrow.r 0) (-x^2) = 0$ and $lim_(x arrow.r 0) (x^2) = 0$, by the Squeeze Theorem $lim_(x arrow.r 0) x^2 sin(1 / x^2) = boxed(0)$ *(2 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
    - $g(0) = lim_(x arrow.r 0) g(x) = 4 + 0 = boxed(4)$ *(2 pts)*
  ],
  [*2 pts*],
  [*(d)*],
  [
    - As $x arrow.r +infinity$, $x^2 sin(1 / x^2) = (sin(1 / x^2)) / (1 / x^2) arrow.r 1$, while $(1 - cos(4 x)) / (x sin(2 x))$ oscillates infinitely near $x = k pi / 2$; thus $lim_(x arrow.r +infinity) g(x)$ *does not exist* and $y = 0$ is *not* a horizontal asymptote *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 15: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 02
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 01 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 3 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Since $p$ is continuous on $[0, 3]$ and $p(1) = -3 < 0 < 2 = p(0)$ (or $p(1) < 0 < p(3)$), by the *Intermediate Value Theorem* there exists at least one $c in (0, 3)$ such that $p(c) = 0$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $w(x)$ is continuous on $[1, 3]$ as a linear combination of continuous functions *(1 pt)*. $w(1) = p(1) - 2 q(1) + 1 = -3 - 4 + 1 = -6 < 0$ and $w(3) = p(3) - 2 q(3) + 1 = 1 - (-4) + 1 = +6 > 0$ *(2 pts)*. Since $w(1) < 0 < w(3)$, by IVT there is at least one $r in (1, 3)$ where $w(r) = 0$ *(2 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
    - $0/0$ form ($p(1)^2 - 9 = 0$, $q(1) - 2 = 0$); by L'Hopital's Rule (or derivative definition): $lim_(x arrow.r 1) (2 p(x) p'(x)) / (q'(x)) = (2 (-3)(-4)) / (-3) = boxed(-8)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(d)*],
  [
    - Sign changes occur on $(0, 1)$ ($2 arrow.r -3$) and $(1, 3)$ ($-3 arrow.r +1$); by IVT, $p(x)$ is guaranteed to have at least *2 zeros* on $[-2, 5]$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 4 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Vertical asymptote at $x = 3$ (numerator approaches $sqrt(94) - 3 > 0$ while denominator $arrow.r 0$): $lim_(x arrow.r 3^-) h(x) = boxed(-infinity)$ and $lim_(x arrow.r 3^+) h(x) = boxed(+infinity)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - For $x > 0$, $sqrt(9 x^2 + 4 x + 1) approx 3 x$, so $lim_(x arrow.r +infinity) h(x) = boxed((3 - a) / 2)$ *(2 pts)*. Setting $(3 - a) / 2 = 0$ gives $boxed(a = 3)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - For $a = 3$ and $x < 0$ ($sqrt(x^2) = -x$): $lim_(x arrow.r -infinity) (sqrt(9 x^2 + 4 x + 1) - 3 x) / (2 x - 6) = (-3 x - 3 x) / (2 x) = (-6 x) / (2 x) = boxed(-3)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Horizontal asymptotes for $a = 3$: $boxed(y = 0)$ (as $x arrow.r +infinity$) and $boxed(y = -3)$ (as $x arrow.r -infinity$) *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 01 Complete (60 Rubric Points) • Bridge to Unit 02: Differentiation",
  [
    In Unit 01, you mastered evaluating $0/0$ limits. In *Unit 02: Differentiation*, we apply that exact limit engine to the difference quotient $f'(x) = lim_(h arrow.r 0) (f(x + h) - f(x)) / h$ — mastering differentiability vs. continuity, Power/Product/Quotient rules, and tangent-line approximations!
  ]
)
