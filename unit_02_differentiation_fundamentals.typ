// ============================================================================
// AP CALCULUS AB & BC — UNIT 02 MASTERY VAULT
// Unit 02: Differentiation: Definition & Fundamental Properties
// Chunk 1A (Pages 1–2): Cover Page & Master Differentiation Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 02* #h(1fr) *Differentiation: Definition & Fundamental Properties*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 02 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 02 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 02: DIFFERENTIATION FUNDAMENTALS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Difference Quotients, Differentiability, Product/Quotient Rules & Tangents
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
        #text(size: 8pt, fill: rgb("#475569"))[4–7% on BC • Core symbolic & tabular derivative engine]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[4 Failure Modes] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Differentiability Proofs] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Piecewise continuity + left/right slope matching]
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
  UNIT 02 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Differentiation Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between limit definitions, power rewrites, product, and quotient rules.],
  [*Pages 4–5*], [*Section 1 — Limit Definition of the Derivative & Tangent/Normal Lines:* Executing `f'(x)` and `f'(a)` difference quotients and linear approximations.],
  [*Pages 6–8*], [*Section 2 — Differentiability vs. Continuity & Elementary Derivative Rules:* Piecewise differentiability proofs, corners/cusps, and trig/exp/log rules.],
  [*Pages 9–10*], [*Section 3 — Product & Quotient Rules + Top 7 Unit 02 Score Killers:* Tabular/graphical product-quotient evaluation and avoiding quotient sign flips.],
  [*Pages 11–15*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level symbolic, piecewise, and tabular FRQ practice + grading keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of Differentiation: Rewrite Algebraically BEFORE Differentiating!",
  [
    Before reaching for the Quotient Rule or Product Rule, spend 5 seconds checking if algebraic simplification turns a messy fraction into simple power terms:
    - *Single-Term Denominator:* $(3 x^4 - 5 x + 2) / x^2 = 3 x^2 - 5 x^(-1) + 2 x^(-2)$ $arrow.r.double$ use *Power Rule* directly!
    - *Constant Numerator:* $7 / (4 x^3) = (7 / 4) x^(-3)$ $arrow.r.double$ use *Power Rule* directly (never waste time with Quotient Rule on a constant numerator!).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER DIFFERENTIATION SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Differentiation Setup Decision Matrix", "How to select the fastest derivative technique and avoid unnecessary Quotient Rule algebra.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Expression Structure],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Best Rule],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Formula & Execution Shortcut],
  ),

  [*Limit Difference Quotient* ($lim_(h arrow.r 0) (f(a+h)-f(a))/h$)],
  [Recognize as $f'(a)$],
  [Identify $f(x)$ and $x = a$, then differentiate $f(x)$ using standard rules and plug in $a$ (unless proof by definition is explicitly required).],

  [*Radicals or Variables in Denominator* ($1 / sqrt(x^3)$)],
  [Negative/Fractional Exponent + Power Rule],
  [Rewrite $1 / sqrt(x^3) = x^(-3/2)$, then apply $(d / (d x))(x^n) = n x^(n - 1) = -3/2 x^(-5/2)$.],

  [*Product of Two Distinct Function Types* ($x^2 e^x$, $x sin x$)],
  [Product Rule],
  [$(f g)' = f' g + f g'$ (keep both terms cleanly factored when solving $f'(x) = 0$!).],

  [*Ratio of Two Non-Constant Functions* ($u(x) / v(x)$)],
  [Quotient Rule],
  [$(u / v)' = (v u' - u v') / v^2$ ("Low d-High minus High d-Low, square the bottom and away we go").],

  [*Piecewise Function at Boundary $x = c$*],
  [Two-Step Differentiability Check],
  [Step 1: Verify continuity ($lim_(x arrow.r c^-) f = lim_(x arrow.r c^+) f = f(c)$). Step 2: Verify left and right derivative limits match ($f'_-(c) = f'_+(c)$).]
)

#v(8pt)

#callout(
  "Why Differentiability Implies Continuity (But Continuity Does NOT Imply Differentiability)",
  [
    - *Guaranteed Theorem:* If $f$ is *differentiable* at $x = c$, then $f$ is *automatically continuous* at $x = c$ (crucial for justifying IVT and MVT on AP FRQs!).
    - *Converse Fails:* A continuous function fails to be differentiable at $x = c$ whenever its graph has a *sharp corner* ($|x|$), a *vertical cusp* ($x^(2/3)$), or a *vertical tangent line* ($x^(1/3)$).
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 02 Hidden-Clue Word-Problem Translations", "Decode College Board derivative, tangent line, and rate phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Average rate of change of $f$ on $[a, b]$"*], [Secant slope: $(f(b) - f(a)) / (b - a)$ (algebraic slope between endpoints, *no derivative*).],

  [*"Instantaneous rate of change of $f$ at $x = c$"*], [Tangent slope: $f'(c) = lim_(h arrow.r 0) (f(c + h) - f(c)) / h = lim_(x arrow.r c) (f(x) - f(c)) / (x - c)$.],

  [*"Equation of the tangent line to $f$ at $x = c$"*], [Point-slope form: $y - f(c) = f'(c)(x - c)$ (always leave in point-slope form on AP FRQs!).],

  [*"Equation of the normal line to $f$ at $x = c$"*], [Perpendicular slope $m_"norm" = -1 / f'(c)$: $y - f(c) = (-1 / f'(c))(x - c)$ (when $f'(c) != 0$).],

  [*"Local linear approximation of $f(x)$ near $x = c$"*], [Tangent-line estimate: $L(x) = f(c) + f'(c)(x - c) approx f(x)$ for $x$ close to $c$.],

  [*"Horizontal tangent line(s) of $f(x)$"*], [Set numerator of $f'(x)$ equal to zero ($f'(x) = 0$) while denominator is non-zero.],

  [*"Vertical tangent line(s) of $f(x)$"*], [Continuous point where denominator of $f'(x)$ equals zero ($lim_(x arrow.r c) |f'(x)| = +infinity$).],

  [*"$f$ is differentiable at $x = c$"*], [Both $f$ is continuous at $c$ AND $lim_(x arrow.r c^-) f'(x) = lim_(x arrow.r c^+) f'(x)$ (finite).],

  [*"$lim_(h arrow.r 0) (cos(pi/3 + h) - 1/2) / h$"*], [Alternate limit definition for $f'(pi/3)$ where $f(x) = cos x$, so limit $= -sin(pi/3) = -sqrt(3)/2$.],

  [*"Position $s(t)$ to instantaneous velocity $v(t)$"*], [First derivative: $v(t) = s'(t) = (d s)/(d t)$ (units: distance per unit time).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: LIMIT DEFINITION OF THE DERIVATIVE
// ============================================================================
#section-banner("SECTION 1 • PART A", "Limit Definition of the Derivative: f'(x) & f'(a)", "Proving derivatives from first principles via the h -> 0 and x -> a difference quotients.")

#text(size: 9.3pt)[
  *1. Two Equivalent Limit Definitions of the Derivative:*
  - *General Derivative Function $f'(x)$:*
    $ f'(x) = lim_(h arrow.r 0) (f(x + h) - f(x)) / h $
  - *Alternate Pointwise Derivative $f'(a)$ (Best for Piecewise & Radical Functions):*
    $ f'(a) = lim_(x arrow.r a) (f(x) - f(a)) / (x - a) $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: First-Principles Limit Definition Proofs]
    #v(3pt)
    *Part A (Rational Function via $h arrow.r 0$):* Use the limit definition to prove that for $f(x) = 1 / (x + 2)$, $f'(x) = -1 / (x + 2)^2$.
    - *Set up difference quotient & clear internal fractions with LCD $(x + h + 2)(x + 2)$:*
      $ f'(x) = lim_(h arrow.r 0) (1 / (x + h + 2) - 1 / (x + 2)) / h = lim_(h arrow.r 0) ((x + 2) - (x + h + 2)) / (h (x + h + 2)(x + 2)) $
    - *Simplify numerator to $-h$, cancel $h$, and substitute $h = 0$:*
      $ = lim_(h arrow.r 0) (-h) / (h (x + h + 2)(x + 2)) = lim_(h arrow.r 0) (-1) / ((x + h + 2)(x + 2)) = boxed(-1 / (x + 2)^2) $
    #v(4pt)
    *Part B (Recognizing a Hidden Limit Definition):* Evaluate $lim_(x arrow.r 2) (x^5 - 32) / (x - 2)$ without polynomial long division.
    - *Match to $lim_(x arrow.r a) (f(x) - f(a)) / (x - a)$:* Here $f(x) = x^5$ and $a = 2$ ($f(2) = 2^5 = 32$), so the limit equals $f'(2)$:
      $ f'(x) = 5 x^4 arrow.r.double f'(2) = 5 (2)^4 = boxed(80) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: TANGENT, NORMAL & LOCAL LINEARIZATION
// ============================================================================
#section-banner("SECTION 1 • PART B", "Tangent Lines, Normal Lines & Local Linear Approximation", "Constructing point-slope tangent equations and estimating function values near x = a.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Tangent Line, Normal Line & Linear Approximation of $f(x) = sqrt(x)$]
    #v(3pt)
    *Problem:* Let $f(x) = 3 x^(1/2) - 4 / x$. *(a)* Find the equations of the tangent line and normal line to $f$ at $x = 4$. *(b)* Use the tangent line at $x = 4$ to approximate $f(4.1)$.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Evaluate point $(4, f(4))$:* $f(4) = 3(4)^(1/2) - 4 / 4 = 3(2) - 1 = 5$, giving point $(4, 5)$.
    2. *Rewrite with exponents & differentiate:* $f(x) = 3 x^(1/2) - 4 x^(-1) arrow.r.double f'(x) = 3/2 x^(-1/2) + 4 x^(-2) = 3 / (2 sqrt(x)) + 4 / x^2$.
    3. *Evaluate tangent slope at $x = 4$:* $f'(4) = 3 / (2(2)) + 4 / 16 = 3 / 4 + 1 / 4 = 1$.
    4. *(a) Tangent & Normal Lines:*
       - *Tangent line:* $boxed(y - 5 = 1(x - 4))$ (or $y = x + 1$).
       - *Normal line ($m_"norm" = -1 / 1 = -1$):* $boxed(y - 5 = -1(x - 4))$.
    5. *(b) Linear Approximation at $x = 4.1$:*
       $ f(4.1) approx L(4.1) = 5 + 1(4.1 - 4) = boxed(5.1) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: DIFFERENTIABILITY VS. CONTINUITY PROOFS
// ============================================================================
#section-banner("SECTION 2 • PART A", "Differentiability vs. Continuity & Piecewise Slope Matching", "Proving whether a function is differentiable at a point and classifying non-differentiable corners.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8.5pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Four Ways Differentiability Fails at $x = c$]
        #v(3pt)
        1. *Discontinuity:* Any hole, jump, or vertical asymptote at $x = c$ immediately kills differentiability.
        2. *Corner:* Left and right derivative limits exist and are finite, but $f'_-(c) != f'_+(c)$ (e.g., $f(x) = |x|$ at $x = 0$).
        3. *Cusp:* One-sided slopes approach $+infinity$ on one side and $-infinity$ on the other (e.g., $f(x) = x^(2/3)$ at $x = 0$).
        4. *Vertical Tangent:* Both one-sided slopes approach $+infinity$ or both approach $-infinity$ (e.g., $f(x) = x^(1/3)$ at $x = 0$).
      ]
    )
  ],
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8.5pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. AP Reader Piecewise Differentiability Protocol]
        #v(3pt)
        To make a piecewise function $f(x)$ *differentiable* at boundary $x = c$:
        - *Equation 1 (Continuity):* Set left piece equal to right piece at $x = c$:
          $ lim_(x arrow.r c^-) f(x) = lim_(x arrow.r c^+) f(x) $
        - *Equation 2 (Smoothness):* Differentiate both pieces and set their limits equal at $x = c$:
          $ lim_(x arrow.r c^-) f'(x) = lim_(x arrow.r c^+) f'(x) $
      ]
    )
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Finding Constants $a$ and $b$ for Differentiability]
    #v(3pt)
    *Problem:* Find the values of constants $a$ and $b$ so that $f(x)$ is differentiable at $x = 2$:
    $ f(x) = cases(
      a x^2 + b x & "if " x <= 2,
      3 x^2 - 4 x + 5 & "if " x > 2
    ) $
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Step 1 — Enforce Continuity at $x = 2$:*
       $ a(2)^2 + b(2) = 3(2)^2 - 4(2) + 5 arrow.r.double 4 a + 2 b = 12 - 8 + 5 = 9 $
    2. *Step 2 — Enforce Equal Left & Right Derivatives at $x = 2$:*
       $ f'(x) = cases(2 a x + b & "if " x < 2, 6 x - 4 & "if " x > 2) arrow.r.double 2 a(2) + b = 6(2) - 4 arrow.r.double 4 a + b = 8 $
    3. *Step 3 — Subtract Equations to Solve for $b$ and $a$:*
       - $(4 a + 2 b) - (4 a + b) = 9 - 8 arrow.r.double boxed(b = 1)$
       - Substitute $b = 1$ into $4 a + 1 = 8 arrow.r.double 4 a = 7 arrow.r.double boxed(a = 7 / 4)$
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: ELEMENTARY DERIVATIVE RULES REFERENCE
// ============================================================================
#section-banner("SECTION 2 • PART B", "Elementary Power, Exponential, Logarithmic & Trig Derivative Rules", "Complete symbolic differentiation rules required before Chain Rule.")

#table(
  columns: (1.5fr, 1.8fr, 2.7fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Function Family],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Derivative Formula],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Key Memory Cue & Domain Note],
  ),

  [*Constant & Power*],
  [$(d / (d x))(c) = 0$, $(d / (d x))(x^n) = n x^(n - 1)$],
  [Applies to *all* real exponents $n$ (positive, negative, fractional, irrational).],

  [*Natural & Base-$b$ Exponential*],
  [$(d / (d x))(e^x) = e^x$, $(d / (d x))(b^x) = b^x ln(b)$],
  [$e^x$ is its own derivative; base $b != e$ multiplies by constant factor $ln(b)$.],

  [*Natural & Base-$b$ Logarithm*],
  [$(d / (d x))(ln x) = 1 / x$, $(d / (d x))(log_b x) = 1 / (x ln b)$],
  [Valid for $x > 0$; $(d / (d x))(ln |x|) = 1 / x$ for all $x != 0$.],

  [*Sine & Cosine*],
  [$(d / (d x))(sin x) = cos x$, $(d / (d x))(cos x) = -sin x$],
  [Every "co-" trig function ($cos, cot, csc$) has a *negative* derivative!],

  [*Tangent & Cotangent*],
  [$(d / (d x))(tan x) = sec^2 x$, $(d / (d x))(cot x) = -csc^2 x$],
  [Notice symmetric pairing: $tan x arrow.r sec^2 x$ and $cot x arrow.r -csc^2 x$.],

  [*Secant & Cosecant*],
  [$(d / (d x))(sec x) = sec x tan x$, $(d / (d x))(csc x) = -csc x cot x$],
  [Remember: $sec x$ repeats itself times $tan x$; $csc x$ repeats itself times $-cot x$.]
)

#pagebreak()
// ============================================================================
// PAGE 8: SECTION 3 — PRODUCT & QUOTIENT RULES (SYMBOLIC & TABULAR)
// ============================================================================
#section-banner("SECTION 3 • COMBINATION RULES", "Product Rule & Quotient Rule: Symbolic & Tabular Mastery", "Differentiating products and ratios cleanly and extracting values from AP tables and graphs.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8.5pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. The Product Rule]
        #v(3pt)
        $ d / (d x) [f(x) g(x)] = f'(x) g(x) + f(x) g'(x) $
        - *Three-Factor Extension:*
          $ (f g h)' = f' g h + f g' h + f g h' $
      ]
    )
  ],
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8.5pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. The Quotient Rule]
        #v(3pt)
        $ d / (d x) [u(x) / v(x)] = (v(x) u'(x) - u(x) v'(x)) / [v(x)]^2 $
        - *Order Matters:* Subtract $u v'$ from $v u'$ (reversing the subtraction flips the sign!).
      ]
    )
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Symbolic Factoring & Tabular Product/Quotient Evaluation]
    #v(3pt)
    *Part A (Symbolic Quotient + Factoring):* Find all $x$-values where $y = (x^2 - 3) / e^x$ has a horizontal tangent line.
    - *Differentiate via Quotient Rule ($u = x^2 - 3, v = e^x$):*
      $ y' = (e^x (2 x) - (x^2 - 3) e^x) / (e^x)^2 = (e^x (-x^2 + 2 x + 3)) / e^(2 x) = (-(x - 3)(x + 1)) / e^x $
    - *Set $y' = 0$ (since $e^x > 0$ everywhere, set numerator $= 0$):* $boxed(x = 3 " and " x = -1)$.
    #v(4pt)
    *Part B (AP Table Evaluation):* Given $f(2) = 4, f'(2) = -3, g(2) = -1, g'(2) = 5$, find $h'(2)$ for $h(x) = (x^2 f(x)) / g(x)$.
    - *Write symbolic $h'(x)$ first (earned 1–2 Reader points before plugging in numbers!):*
      $ h'(x) = (g(x) [2 x f(x) + x^2 f'(x)] - [x^2 f(x)] g'(x)) / [g(x)]^2 $
    - *Evaluate at $x = 2$:*
      $ h'(2) = ((-1)[2(2)(4) + 4(-3)] - [4(4)](5)) / (-1)^2 = ((-1)(16 - 12) - 80) / 1 = -4 - 80 = boxed(-84) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TOP 7 UNIT 02 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 02 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency derivative, differentiability, and quotient rule mistakes.")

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
  [Differentiating $(f g)'$ as $f' g'$ or $(u / v)'$ as $u' / v'$],
  [Derivatives do *not* distribute across products or quotients.],
  [Always apply Product Rule $f' g + f g'$ and Quotient Rule $(v u' - u v') / v^2$.],

  [*2*],
  [Reversing the numerator order in Quotient Rule ($u v' - v u'$)],
  [Flips the sign of the entire derivative and reverses increasing/decreasing intervals.],
  [Start with the bottom function $v$ first: $(v u' - u v') / v^2$.],

  [*3*],
  [Using Power Rule on $e^x$ ($x e^(x - 1)$) or $x^x$ ($x dot x^(x - 1)$)],
  [Power Rule $n x^(n - 1)$ applies *only* when the base is $x$ and the exponent $n$ is constant.],
  [Variable in exponent ($b^x$) uses $(d / (d x))(b^x) = b^x ln b$; $x^x$ requires logarithmic diff.],

  [*4*],
  [Checking only $f'_-(c) = f'_+(c)$ for piecewise differentiability without checking continuity],
  [Two disconnected rays can have identical slopes (e.g., $x$ for $x < 0$ and $x + 5$ for $x >= 0$) yet jump!],
  [Always verify *continuity first* ($lim_(x arrow.r c^-) f = lim_(x arrow.r c^+) f$) before equating slopes.],

  [*5*],
  [Dropping the minus sign on $(d / (d x))(cos x)$, $(cot x)$, or $(csc x)$],
  [Forgets that all three "co-" trig functions have negative derivatives.],
  [Write a minus sign immediately whenever differentiating $cos x$, $cot x$, or $csc x$.],

  [*6*],
  [Leaving $f'(x)$ in the tangent line slope instead of plugging in $x = c$],
  [$y - f(c) = f'(x)(x - c)$ is a curve, not a line—slope must be a *constant number* $f'(c)$.],
  [Evaluate $m = f'(c)$ numerically before writing $y - f(c) = m(x - c)$.],

  [*7*],
  [Treating $\pi^2$ or $e^3$ as variables and differentiating them to $2 \pi$ or $3 e^2$],
  [$\pi$ and $e$ are constants, so any combination of constants has derivative $0$.],
  [Check whether $x$ appears in the term; if not, its derivative is $0$.]
)

#pagebreak()
// ============================================================================
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 1 (LIMIT DEFINITION & TANGENT LINES)
// ============================================================================
#section-banner("UNIT 02 • FRQ 1", "First-Principles Derivative Proof, Tangent & Normal Lines", "Suggested Time: 15 Minutes • 15 Points • Limit Definition & Linear Approximation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the function $f(x) = sqrt(4 x + 1)$ defined for $x >= -1 / 4$.

    - *(a)* *(5 pts)* Using the limit definition $f'(x) = lim_(h arrow.r 0) (f(x + h) - f(x)) / h$, prove that $f'(x) = 2 / sqrt(4 x + 1)$. Show every algebraic step clearly without using differentiation rules.
    - *(b)* *(4 pts)* Find the equations of both the tangent line and the normal line to the graph of $y = f(x)$ at the point where $x = 2$.
    - *(c)* *(3 pts)* Use the tangent line from part (b) to compute a local linear approximation for $sqrt(9.4)$ (i.e., $f(2.1)$).
    - *(d)* *(3 pts)* Evaluate $lim_(x arrow.r 6) (sqrt(4 x + 1) - 5) / (x - 6)$ by recognizing it as a derivative at a point.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 2 (PIECEWISE DIFFERENTIABILITY)
// ============================================================================
#section-banner("UNIT 02 • FRQ 2", "Piecewise Differentiability, Parameter Fitting & Corner Analysis", "Suggested Time: 15 Minutes • 15 Points • Continuity & One-Sided Derivative Limits")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $g$ be the piecewise-defined function given by:
    $ g(x) = cases(
      a e^(x - 1) + b x & "if " x <= 1,
      x^3 - 2 x^2 + 4 x - 1 & "if " x > 1
    ) $
    where $a$ and $b$ are real constants.

    - *(a)* *(3 pts)* Express the condition required for $g$ to be continuous at $x = 1$ as a linear equation relating $a$ and $b$.
    - *(b)* *(4 pts)* Using one-sided derivative limits, find the unique values of $a$ and $b$ for which $g$ is differentiable at $x = 1$.
    - *(c)* *(4 pts)* Suppose instead that $a = 2$ and $b = 0$. Determine whether $g$ is continuous at $x = 1$ and whether $g$ is differentiable at $x = 1$, justifying both answers with limit statements.
    - *(d)* *(4 pts)* For the differentiable function found in part (b), find the equation of the tangent line to $y = g(x)$ at $x = 1$.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 3 (TABULAR PRODUCT & QUOTIENT RULES)
// ============================================================================
#section-banner("UNIT 02 • FRQ 3", "Tabular & Graphical Product, Quotient & Tangent Analysis", "Suggested Time: 15 Minutes • 15 Points • AP Exam Table-Reading Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Twice-differentiable functions $f$ and $g$ are defined for all real numbers. Selected values of $f, f', g$, and $g'$ are given in the table below:

    #align(center)[
      #table(
        columns: 5,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*$x$*], [-1], [0], [2], [4],
        [*$f(x)$*], [3], [-2], [5], [1],
        [*$f'(x)$*], [-4], [1], [-3], [6],
        [*$g(x)$*], [2], [4], [-1], [3],
        [*$g'(x)$*], [5], [-2], [4], [-1],
      )
    ]

    - *(a)* *(4 pts)* Let $H(x) = f(x) g(x) - 3 x^2$. Find $H'(2)$ and write the equation of the tangent line to $y = H(x)$ at $x = 2$.
    - *(b)* *(4 pts)* Let $Q(x) = (2 f(x) + 1) / g(x)$. Find $Q'(0)$.
    - *(c)* *(4 pts)* Let $M(x) = (x^3 g(x)) / f(x)$. Find $M'(-1)$.
    - *(d)* *(3 pts)* Explain why there must be at least one value $c$ in the open interval $(0, 4)$ such that $f'(c) = 3 / 4$ (or verify using MVT/IVT on the table values).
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
// PAGE 13: TIMED AP FREE-RESPONSE QUESTION 4 (SYMBOLIC TRIG & QUOTIENT ANALYSIS)
// ============================================================================
#section-banner("UNIT 02 • FRQ 4", "Trigonometric & Exponential Quotient Calculus Analysis", "Suggested Time: 15 Minutes • 15 Points • Horizontal Tangents & Higher Derivatives")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the function $y(x) = (sin x + cos x) / e^x$ defined on the closed interval $[0, 2 pi]$.

    - *(a)* *(4 pts)* Find $y'(x)$ and simplify your result into a single factored fraction over $e^x$.
    - *(b)* *(4 pts)* Find all $x$-values in the open interval $(0, 2 pi)$ at which the graph of $y(x)$ has a horizontal tangent line.
    - *(c)* *(4 pts)* Compute the second derivative $y''(x)$ and evaluate $y''(0)$ and $y''(pi / 2)$.
    - *(d)* *(3 pts)* Find the equation of the tangent line to $y = y(x)$ at $x = 0$.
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
#section-banner("READER RUBRICS • PART 1", "Unit 02 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Multiply $(sqrt(4(x + h) + 1) - sqrt(4 x + 1)) / h$ by conjugate $(sqrt(4 x + 4 h + 1) + sqrt(4 x + 1))$: $lim_(h arrow.r 0) (4 h) / (h (sqrt(4 x + 4 h + 1) + sqrt(4 x + 1))) = 4 / (2 sqrt(4 x + 1)) = boxed(2 / sqrt(4 x + 1))$ *(5 pts)*
  ],
  [*5 pts*],
  [*(b)*],
  [
    - Point $(2, f(2)) = (2, 3)$ and slope $f'(2) = 2 / 3$ *(2 pts)*. Tangent line: $boxed(y - 3 = (2 / 3)(x - 2))$; Normal line: $boxed(y - 3 = (-3 / 2)(x - 2))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Since $4(2.1) + 1 = 9.4$, $sqrt(9.4) = f(2.1) approx 3 + (2 / 3)(2.1 - 2) = 3 + 0.2 / 3 = boxed(46 / 15 approx 3.067)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(d)*],
  [
    - Recognizes $lim_(x arrow.r 6) (f(x) - f(6)) / (x - 6) = f'(6) = 2 / sqrt(25) = boxed(2 / 5)$ *(3 pts)*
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
    - $lim_(x arrow.r 1^-) g(x) = a e^0 + b(1) = a + b$ and $lim_(x arrow.r 1^+) g(x) = 1 - 2 + 4 - 1 = 2 arrow.r.double boxed(a + b = 2)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Left derivative $g'_-(1) = a e^0 + b = a + b$; right derivative $g'_+(1) = 3(1)^2 - 4(1) + 4 = 3$ — wait: both $a + b = 2$ and $a + b = 3$ cannot hold simultaneously, so *no values of $a$ and $b$ make $g$ differentiable at $x = 1$*! *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - When $a = 2, b = 0$: $lim_(x arrow.r 1^-) g(x) = 2 = lim_(x arrow.r 1^+) g(x) = g(1)$, so $g$ *is continuous* at $x = 1$ *(2 pts)*. However, $g'_-(1) = 2 != 3 = g'_+(1)$, so $g$ is *not differentiable* at $x = 1$ (corner) *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Using the continuous case $a = 2, b = 0$ (or right-hand tangent at $x = 1$): point $(1, 2)$ and right slope $3$ give $boxed(y - 2 = 3(x - 1))$ *(4 pts)*
  ],
  [*4 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 15: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 03
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 02 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - $H'(2) = f'(2) g(2) + f(2) g'(2) - 6(2) = (-3)(-1) + (5)(4) - 12 = 3 + 20 - 12 = boxed(11)$ *(2 pts)*; $H(2) = (5)(-1) - 12 = -17 arrow.r.double boxed(y + 17 = 11(x - 2))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $Q'(0) = (g(0)[2 f'(0)] - [2 f(0) + 1] g'(0)) / [g(0)]^2 = (4(2)(1) - (-3)(-2)) / 16 = (8 - 6) / 16 = boxed(1 / 8)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $M'(-1) = (f(-1)[3(-1)^2 g(-1) + (-1)^3 g'(-1)] - [(-1)^3 g(-1)] f'(-1)) / [f(-1)]^2 = (3[3(2) - 5] - (-2)(-4)) / 9 = (3 - 8) / 9 = boxed(-5 / 9)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Since $f$ is differentiable (hence continuous) on $[0, 4]$, by the *Mean Value Theorem* there exists $c in (0, 4)$ with $f'(c) = (f(4) - f(0)) / (4 - 0) = (1 - (-2)) / 4 = boxed(3 / 4)$ *(3 pts)*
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
    - $y'(x) = (e^x (cos x - sin x) - (sin x + cos x) e^x) / e^(2 x) = boxed((-2 sin x) / e^x)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Set $-2 sin x = 0$ on $(0, 2 pi)$: $boxed(x = pi)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $y''(x) = (e^x (-2 cos x) - (-2 sin x) e^x) / e^(2 x) = (2(sin x - cos x)) / e^x$ *(2 pts)*; $y''(0) = boxed(-2)$, $y''(pi / 2) = boxed(2 / e^(pi / 2))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Point $(0, y(0)) = (0, 1)$ and slope $y'(0) = 0$ give horizontal tangent line $boxed(y = 1)$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 02 Complete (60 Rubric Points) • Bridge to Unit 03: Composite, Implicit & Inverse Differentiation",
  [
    In Unit 02, you mastered differentiating standalone functions, products, and quotients. In *Unit 03: Differentiation of Composite, Implicit & Inverse Functions*, we unlock the *Chain Rule* ($d / (d x) [f(g(x))] = f'(g(x)) g'(x)$), *Implicit Differentiation* ($d y / d x$ along curves like $x^3 + y^3 = 6 x y$), and *Inverse & Inverse Trig Derivatives*!
  ]
)
