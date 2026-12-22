// ============================================================================
// AP CALCULUS AB & BC — UNIT 06 MASTERY VAULT
// Unit 06: Integration & Accumulation of Change
// Chunk 1A (Pages 1–2): Cover Page & Master Integration Setup Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 06* #h(1fr) *Integration & Accumulation of Change*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 06 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 06 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 06: INTEGRATION & ACCUMULATION OF CHANGE
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Riemann Sums, FTC Parts 1 & 2, u-Substitution & BC Integration Techniques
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[17–20%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight (AB & BC)] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Highest-weighted unit across both AP Calculus exams]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[FTC 1 & 2] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Accumulation Functions] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Guaranteed FRQ on g(x) = integral_a^x f(t) dt]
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
  UNIT 06 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Integration Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between Riemann sums, FTC 1 & 2, u-substitution, and BC techniques.],
  [*Pages 4–5*], [*Section 1 — Riemann Sums, Trapezoidal Rule & Limit of a Sum:* Left/Right/Midpoint/Trapezoid approximations, over/underestimates, and sigma limits.],
  [*Pages 6–7*], [*Section 2 — Fundamental Theorem of Calculus (Parts 1 & 2) & u-Substitution:* Differentiating accumulation integrals and changing limits on definite integrals.],
  [*Pages 8–9*], [*Section 3 (BC Exclusive) — Integration by Parts, Partial Fractions & Improper Integrals + Top 7 Score Killers:* LIATE tabular method and convergence limits.],
  [*Pages 10–14*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level FTC accumulation, tabular Riemann, and BC integration FRQs.]
)

#v(1fr)
#callout(
  "The Golden Rule of Definite u-Substitution: Change the Limits Immediately!",
  [
    Whenever you substitute $u = g(x)$ inside a definite integral $integral_a^b f(g(x)) g'(x) d x$, *convert the $x$-limits $a$ and $b$ into $u$-limits $u(a)$ and $u(b)$ right away*:
    $ integral_a^b f(g(x)) g'(x) d x = integral_(u(a))^(u(b)) f(u) d u $
    Never write $integral_a^b f(u) d u$ with mismatched $x$-limits on an AP FRQ—AP Readers penalize mismatched limits as a linkage error!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER INTEGRATION SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Integration Setup Decision Matrix", "How to classify any integrand structure and select the fastest antiderivative method.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Integrand / Question Form],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Technique],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Formula & Execution Rule],
  ),

  [*$d / (d x) [integral_a^(u(x)) f(t) d t]$*],
  [FTC Part 1 + Chain Rule],
  [Plug upper limit into $f$ and multiply by its derivative: $f(u(x)) dot u'(x)$ (if lower limit is $v(x)$, subtract $f(v(x)) v'(x)$).],

  [*Composite $f(g(x)) dot g'(x)$*],
  [$u$-Substitution],
  [Set $u = g(x)$, $d u = g'(x) d x$; for definite integrals, change limits to $u(a)$ and $u(b)$ and never back-substitute!],

  [*Improper Rational $P(x) / Q(x)$* ($deg P >= deg Q$)],
  [Polynomial Long Division First],
  [Divide $P(x)$ by $Q(x)$ to write $P/Q = "Quotient" + "Remainder"/Q(x)$ before integrating.],

  [*$1 / (x^2 + b x + c)$ (Irreducible Quadratic)*],
  [Complete the Square $arrow.r arctan$],
  [Rewrite denominator as $(x + h)^2 + a^2$ and use $integral (d u) / (u^2 + a^2) = (1 / a) arctan(u / a) + C$.],

  [*Product of Two Unrelated Types* ($x e^x, x ln x$ — BC)],
  [Integration by Parts (LIATE)],
    [$integral u d v = u v - integral v d u$ (pick $u$ by *LIATE*: Log, Inverse trig, Algebraic, Trig, Exponential).],

  [*Rational With Factorable Denominator* (BC)],
  [Linear Partial Fractions],
  [Split $P(x) / ((x - r_1)(x - r_2)) = A / (x - r_1) + B / (x - r_2)$ and integrate into natural logs.]
)

#v(8pt)

#callout(
  "Overestimate vs. Underestimate Rules for Riemann Sums & Trapezoidal Rule",
  [
    - *Left & Right Riemann Sums depend on MONOTONICITY ($f'$ sign):*
      - If $f$ is *increasing* ($f' > 0$): Left sum is an *underestimate*; Right sum is an *overestimate*.
      - If $f$ is *decreasing* ($f' < 0$): Left sum is an *overestimate*; Right sum is an *underestimate*.
    - *Trapezoidal Rule depends on CONCAVITY ($f''$ sign):*
      - If $f$ is *concave up* ($f'' > 0$): Trapezoidal approximation is an *overestimate*.
      - If $f$ is *concave down* ($f'' < 0$): Trapezoidal approximation is an *underestimate*.
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 06 Hidden-Clue Word-Problem Translations", "Decode College Board Riemann sum, FTC accumulation, and BC integral phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Net change of quantity $Q$ from $t = a$ to $t = b$"*], [Definite integral of rate: $Q(b) - Q(a) = integral_a^b Q'(t) d t$ (FTC Part 2).],

  [*"Total amount at time $t = b$ given initial amount $Q(a)$"*], [Initial value plus accumulation: $Q(b) = Q(a) + integral_a^b Q'(t) d t$.],

  [*"$g(x) = integral_a^x f(t) d t$ (Accumulation function)"*], [$g(a) = 0$, $g'(x) = f(x)$, and $g''(x) = f'(x)$ (FTC Part 1).],

  [*"$lim_(n arrow.r infinity) sum_(k=1)^n f(a + k Delta x) Delta x$"*], [Limit definition of definite integral: $integral_a^b f(x) d x$ where $Delta x = (b - a) / n$.],

  [*"Trapezoidal sum with $n$ unequal subintervals"*], [Sum individual trapezoids: $sum 1/2 [f(x_(i-1)) + f(x_i)] (x_i - x_(i-1))$ (never factor out a single $Delta x$ when spacing varies!).],

  [*"Average value of $f$ on $[a, b]$"*], [$f_"avg" = (1 / (b - a)) integral_a^b f(x) d x$ (note: *average value* uses an integral; *average rate of change* uses $(f(b) - f(a)) / (b - a)$!).],

  [*"$integral_a^b f(x) d x$ for an even or odd function on $[-a, a]$"*], [If $f$ is *even*: $2 integral_0^a f(x) d x$. If $f$ is *odd*: $0$ immediately!],

  [*"$integral u d v$ where $u$ differentiates to $0$ in 2–3 steps" (BC)*], [Use **Tabular Integration by Parts** (alternating $+, -, +$ signs down the $u$-derivatives column).],

  [*"Improper integral $integral_a^infinity f(x) d x$" (BC)*], [Replace $infinity$ with limit parameter $b$: $lim_(b arrow.r infinity) integral_a^b f(x) d x$ (converges iff limit is finite).],

  [*"$p$-integral $integral_1^infinity (1 / x^p) d x$" (BC)*], [Converges if $p > 1$ (to $1 / (p - 1)$), and diverges if $p <= 1$.]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — RIEMANN SUMS, TRAPEZOIDAL RULE & LIMIT OF A SUM
// ============================================================================
#section-banner("SECTION 1 • RIEMANN & SIGMA", "Riemann Sums, Trapezoidal Rule & Sigma Limit Conversion", "Computing tabular approximations on unequal intervals and translating Riemann limits into integrals.")

#text(size: 9.3pt)[
  *1. Translating a Right Riemann Limit Into a Definite Integral:*
    $ lim_(n arrow.r infinity) sum_(k=1)^n f(x_k^*) Delta x = integral_a^b f(x) d x, quad "where " Delta x = (b - a) / n " and " x_k = a + k Delta x $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Unequal-Subinterval Trapezoidal Sum & Sigma Limit Identification]
    #v(3pt)
    *Part A (Tabular Trapezoidal Approximation):* The rate $R(t)$ (in gal/min) at which water enters a tank is strictly decreasing and recorded at selected times: $R(0) = 12$, $R(2) = 9$, $R(5) = 5$, and $R(9) = 2$. Use a trapezoidal sum with the three subintervals $[0, 2]$, $[2, 5]$, and $[5, 9]$ to approximate $integral_0^9 R(t) d t$.
    - *Compute each trapezoid's area separately ($1/2 (b_1 + b_2) Delta t$):*
      $ integral_0^9 R(t) d t approx 1/2 (12 + 9)(2 - 0) + 1/2 (9 + 5)(5 - 2) + 1/2 (5 + 2)(9 - 5) $
      $ = 21 + 21 + 14 = boxed(56 "gallons") $
    - *Over/Underestimate Note:* A *Left Riemann Sum* ($12(2) + 9(3) + 5(4) = 71$) is an *overestimate* because $R(t)$ is strictly decreasing.
    #v(4pt)
    *Part B (Converting a Riemann Limit Into a Definite Integral):* Express $lim_(n arrow.r infinity) sum_(k=1)^n (3 / n) sqrt(2 + (3 k) / n)$ as a definite integral.
    - *Match $Delta x = 3 / n$ (width $b - a = 3$):*
      - *Choice 1 ($a = 2, b = 5$):* Let $x_k = 2 + (3 k) / n arrow.r.double boxed(integral_2^5 sqrt(x) d x)$.
      - *Choice 2 ($a = 0, b = 3$):* Let $x_k = (3 k) / n arrow.r.double boxed(integral_0^3 sqrt(2 + x) d x)$ (both are 100% equivalent!).
  ]
)

#pagebreak()
// ============================================================================
// PAGE 5: SECTION 2 — PART A: FUNDAMENTAL THEOREM OF CALCULUS (PARTS 1 & 2)
// ============================================================================
#section-banner("SECTION 2 • PART A", "Fundamental Theorem of Calculus: FTC Parts 1 & 2", "Differentiating accumulation functions g(x) = integral_a^(u(x)) f(t) dt and evaluating net change.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. FTC Part 1 (Accumulation Derivative)]
        #v(3pt)
        - *Constant Lower Limit:*
          $ d / (d x) [integral_a^(u(x)) f(t) d t] = f(u(x)) dot u'(x) $
        - *Two Variable Limits:*
          $ d / (d x) [integral_(v(x))^(u(x)) f(t) d t] = f(u(x)) u'(x) - f(v(x)) v'(x) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. FTC Part 2 (Evaluation & Net Change)]
        #v(3pt)
        If $F'(x) = f(x)$ on $[a, b]$:
        $ integral_a^b f(x) d x = F(b) - F(a) $
        - *Reversing Limits:* $integral_b^a f(x) d x = -integral_a^b f(x) d x$.
        - *Splitting Intervals:* $integral_a^c f + integral_c^b f = integral_a^b f$.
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Accumulation Function Extrema & Variable-Limit FTC Differentiation]
    #v(3pt)
    *Part A (Variable-Limit Derivative):* Find $H'(x)$ for $H(x) = integral_(2 x)^(x^3) cos(t^2) d t$.
    - *Apply FTC Part 1 with $u(x) = x^3$ ($u'(x) = 3 x^2$) and $v(x) = 2 x$ ($v'(x) = 2$):*
      $ H'(x) = cos((x^3)^2) dot 3 x^2 - cos((2 x)^2) dot 2 = boxed(3 x^2 cos(x^6) - 2 cos(4 x^2)) $
    #v(4pt)
    *Part B (Graphical Accumulation Analysis):* Let $g(x) = integral_1^x f(t) d t$, where $f$ is continuous on $[-2, 5]$.
    - *Key Values:* $g(1) = integral_1^1 f(t) d t = 0$, $g'(x) = f(x)$, and $g''(x) = f'(x)$.
    - *Local Extrema & Inflection Points:* $g$ has a local maximum wherever $g'(x) = f(x)$ crosses the $x$-axis from $+$ to $-$, and an inflection point wherever $g''(x) = f'(x)$ changes sign (peaks/valleys of $f$).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 6: SECTION 2 — PART B: u-SUBSTITUTION, LONG DIVISION & COMPLETING SQUARE
// ============================================================================
#section-banner("SECTION 2 • PART B", "u-Substitution Limit Swaps, Long Division & Completing the Square", "Mastering definite integral limit conversions and rational/arctan antiderivatives.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Definite u-Substitution & Completing the Square into arctan]
    #v(3pt)
    *Part A (Definite $u$-Substitution With Limit Conversion):* Evaluate $integral_0^2 x e^(x^2 + 1) d x$.
    - *Step 1 (Set $u$ and $d u$):* Let $u = x^2 + 1 arrow.r.double d u = 2 x d x arrow.r.double x d x = 1/2 d u$.
    - *Step 2 (Convert limits immediately):* When $x = 0$, $u = 1$; when $x = 2$, $u = 5$.
    - *Step 3 (Evaluate directly in $u$ without back-substituting):*
      $ integral_0^2 x e^(x^2 + 1) d x = 1/2 integral_1^5 e^u d u = 1/2 [e^u]_1^5 = boxed((e^5 - e) / 2) $
    #v(4pt)
    *Part B (Completing the Square into Inverse Tangent):* Evaluate $integral (d x) / (x^2 - 6 x + 13)$.
    - *Complete the square in the denominator:* $x^2 - 6 x + 13 = (x^2 - 6 x + 9) + 4 = (x - 3)^2 + 2^2$.
    - *Apply $integral (d u) / (u^2 + a^2) = (1 / a) arctan(u / a) + C$ with $u = x - 3$ and $a = 2$:*
      $ integral (d x) / ((x - 3)^2 + 2^2) = boxed(1/2 arctan((x - 3) / 2) + C) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 7: SECTION 3 (BC EXCLUSIVE) — INTEGRATION BY PARTS, PARTIAL FRACTIONS & IMPROPER
// ============================================================================
#section-banner("SECTION 3 • BC EXCLUSIVE", "Integration by Parts, Partial Fractions & Improper Integrals", "Mastering the three BC-only integration techniques tested on May FRQs and MCQs.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Integration by Parts (LIATE Rule)]
        #v(3pt)
        $ integral u d v = u v - integral v d u $
        - *Choose $u$ via LIATE:* Logarithms, Inverse trig, Algebraic ($x^n$), Trig, Exponential.
        - *Definite Integral Form:*
          $ integral_a^b u d v = [u v]_a^b - integral_a^b v d u $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Improper Integrals (Limit Rigor)]
        #v(3pt)
        - *Infinite Upper Limit:*
          $ integral_a^infinity f(x) d x = lim_(b arrow.r infinity) integral_a^b f(x) d x $
        - *Interior Discontinuity at $c in (a, b)$:* Split into $lim_(t arrow.r c^-) integral_a^t + lim_(s arrow.r c^+) integral_s^b$ (*both* must be finite to converge!).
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1 (BC): Partial Fractions Decomposition & Improper Integral Limit]
    #v(3pt)
    *Problem:* Evaluate the improper integral $integral_2^infinity 6 / (x^2 + 2 x - 3) d x$, or show that it diverges.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    1. *Factor Denominator & Decompose Into Partial Fractions:*
       $ 6 / ((x - 1)(x + 3)) = A / (x - 1) + B / (x + 3) arrow.r.double 6 = A(x + 3) + B(x - 1) $
       - Plug in $x = 1$: $6 = 4 A arrow.r.double A = 3 / 2$.
       - Plug in $x = -3$: $6 = -4 B arrow.r.double B = -3 / 2$.
    2. *Rewrite Improper Integral Using Explicit Limit Parameter $b arrow.r infinity$:*
       $ lim_(b arrow.r infinity) integral_2^b (3/2 / (x - 1) - 3/2 / (x + 3)) d x = lim_(b arrow.r infinity) 3/2 [ln |x - 1| - ln |x + 3|]_2^b = lim_(b arrow.r infinity) 3/2 [ln |(x - 1) / (x + 3)|]_2^b $
    3. *Evaluate Upper & Lower Limits:*
       $ = lim_(b arrow.r infinity) 3/2 (ln ((b - 1) / (b + 3)) - ln (1 / 5)) = 3/2 (ln(1) - ln(1 / 5)) = 3/2 (0 + ln 5) = boxed(3/2 ln 5) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: TOP 7 UNIT 06 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 06 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency FTC, u-substitution, Riemann sum, and BC integral mistakes.")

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
  [Forgetting the Chain Rule factor $u'(x)$ in FTC Part 1 when upper limit is $u(x)$],
  [$d / (d x) [integral_a^(x^2) f(t) d t]$ is $f(x^2) dot 2 x$, not $f(x^2)$.],
  [Always multiply by the derivative of the upper limit: $f(u(x)) dot u'(x)$.],

  [*2*],
  [Leaving old $x$-limits on a definite $u$-substitution integral ($integral_a^b f(u) d u$)],
  [AP Readers deduct linkage points when limits do not match the variable of integration.],
  [Convert $a arrow.r u(a)$ and $b arrow.r u(b)$ immediately when replacing $d x$ with $d u$.],

  [*3*],
  [Multiplying by a single uniform $Delta x$ on an *unequal-subinterval* table],
  [AP FRQ tables intentionally use uneven time steps (e.g., $t = 0, 2, 5, 9$).],
  [Compute each rectangle or trapezoid's width $(x_i - x_(i-1))$ individually.],

  [*4*],
  [Forgetting $+ C$ on indefinite integrals or differential equations],
  [Omitting $+ C$ loses the constant of integration point on every general antiderivative.],
  [Write $+ C$ immediately upon dropping the integral sign on any indefinite integral.],

  [*5*],
  [Substituting $infinity$ directly into antiderivatives without writing $lim_(b arrow.r infinity)$ (BC)],
  [AP Readers require proper limit notation on improper integrals for full credit.],
  [Always replace $infinity$ (or a vertical asymptote endpoint) with $lim_(b arrow.r infinity)$.],

  [*6*],
  [Forgetting to distribute the minus sign in Integration by Parts: $u v - integral v d u$],
  [Sign errors compound when applying Integration by Parts twice.],
  [Put parentheses around $- (integral v d u)$ or use the alternating-sign Tabular Method.],

  [*7*],
  [Integrating $1 / (x^2 + 9)$ as $ln(x^2 + 9)$ instead of $(1/3) arctan(x/3)$],
  [$ln u$ requires $u' = 2 x$ in the numerator; a constant numerator gives $arctan$!],
  [Check numerator degree: constant over $u^2 + a^2$ is always $(1 / a) arctan(u / a)$.]
)

#pagebreak()
// ============================================================================
// PAGE 9: TIMED AP FREE-RESPONSE QUESTION 1 (FTC ACCUMULATION FUNCTION)
// ============================================================================
#section-banner("UNIT 06 • FRQ 1", "Accumulation Function g(x) = integral_0^x f(t) dt Analysis", "Suggested Time: 15 Minutes • 15 Points • FTC Parts 1 & 2 Graph Analysis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $f$ be the continuous function defined on $[-3, 6]$ consisting of three line segments and a semicircle of radius $2$: $f$ connects $(-3, 2)$ to $(-1, 0)$, $(-1, 0)$ to $(1, -2)$, $(1, -2)$ to $(2, 0)$, and forms the upper semicircle centered at $(4, 0)$ from $(2, 0)$ to $(6, 0)$. Define the accumulation function $g(x) = integral_1^x f(t) d t$ for $-3 <= x <= 6$.

    - *(a)* *(4 pts)* Compute exact values for $g(-3)$, $g(1)$, $g(2)$, and $g(6)$.
    - *(b)* *(4 pts)* Find the $x$-coordinate of each relative maximum and relative minimum of $g$ on $(-3, 6)$, justifying your answers using $g'(x) = f(x)$.
    - *(c)* *(4 pts)* Find the absolute minimum value and absolute maximum value of $g(x)$ on the closed interval $[-3, 6]$ using the Candidates Test.
    - *(d)* *(3 pts)* Let $h(x) = integral_1^(2 x) f(t) d t$. Find $h'(2)$ and $h''(2)$ (or explain why $h''(2)$ is undefined).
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
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 2 (TABULAR RIEMANN & NET ACCUMULATION)
// ============================================================================
#section-banner("UNIT 06 • FRQ 2", "Tabular Riemann Sums, Trapezoidal Rule & Rate Accumulation", "Suggested Time: 15 Minutes • 15 Points • AP Exam Rate-In / Rate-Out Classic")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Water is pumped into a municipal storage tank at a differentiable rate $E(t)$ (in hundreds of gallons per hour) and drains out at rate $L(t) = 3 e^(-0.1 t)$ (in hundreds of gallons per hour) for $0 <= t <= 10$. Selected values of $E(t)$ are given in the table below, and $E(t)$ is strictly increasing on $[0, 10]$:

    #align(center)[
      #table(
        columns: 6,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*$t$ (hours)*], [0], [2], [5], [8], [10],
        [*$E(t)$ ($10^2$ gal/hr)*], [4], [7], [11], [16], [20],
      )
    ]

    - *(a)* *(4 pts)* Use a Right Riemann Sum with the four subintervals indicated by the table to approximate $integral_0^(10) E(t) d t$. Is this approximation an overestimate or underestimate? Give a reason.
    - *(b)* *(4 pts)* Use a Trapezoidal Sum with the four subintervals indicated by the table to approximate the average rate at which water is pumped into the tank on $[0, 10]$.
    - *(c)* *(4 pts)* At $t = 0$, the tank contains $50$ hundred gallons of water. Using your trapezoidal approximation from part (b) for $integral_0^(10) E(t) d t$, estimate the total amount of water in the tank at $t = 10$.
    - *(d)* *(3 pts)* Use data from the table to estimate $E'(3.5)$, showing the difference quotient and units.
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
      STUDENT CALCULATION WORKSPACE — FRQ 2
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 3 (u-SUBSTITUTION & LONG DIVISION)
// ============================================================================
#section-banner("UNIT 06 • FRQ 3", "Definite u-Substitution, Polynomial Long Division & arctan Integrals", "Suggested Time: 15 Minutes • 15 Points • Symbolic Antiderivative Mastery")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Evaluate each of the following integrals analytically, showing all limit conversions and algebraic rewrites clearly:

    - *(a)* *(4 pts)* $integral_0^(sqrt(pi / 2)) x sin(x^2) cos^2(x^2) d x$
    - *(b)* *(4 pts)* $integral_0^2 (x^2 + 3 x + 5) / (x + 1) d x$
    - *(c)* *(4 pts)* $integral (2 x + 5) / (x^2 + 4 x + 13) d x$
    - *(d)* *(3 pts)* Let $F(x) = integral_1^x (ln t) / t d t$ for $x > 0$. Find the exact value of $F(e^3)$ and the average value of $f(t) = (ln t) / t$ on $[1, e^3]$.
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
      STUDENT CALCULATION WORKSPACE — FRQ 3
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 4 (BC INTEGRATION TECHNIQUES)
// ============================================================================
#section-banner("UNIT 06 • FRQ 4 (BC)", "Integration by Parts, Partial Fractions & Improper Integrals", "Suggested Time: 15 Minutes • 15 Points • AP Calculus BC Symbolic Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Evaluate each of the following AP Calculus BC integrals analytically, showing all limit notation and partial-fraction constants clearly:

    - *(a)* *(4 pts)* Using Integration by Parts, evaluate the definite integral $integral_1^e x^3 ln(x) d x$.
    - *(b)* *(4 pts)* Using Tabular Integration by Parts, find the general antiderivative $integral (x^2 + 1) e^(-2 x) d x$.
    - *(c)* *(4 pts)* Using partial fractions, evaluate $integral_0^1 (5 x + 1) / (x^2 + x - 2) d x$ (or $integral_3^4 (5 x + 1) / (x^2 + x - 2) d x$ — evaluate on $[3, 4]$ so the integrand is continuous!).
    - *(d)* *(3 pts)* Determine whether the improper integral $integral_0^infinity x e^(-x^2) d x$ converges or diverges. If it converges, find its exact value using proper limit notation.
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
      STUDENT CALCULATION WORKSPACE — FRQ 4 (BC)
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 06 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - $g(1) = boxed(0)$; $g(-3) = -integral_(-3)^1 f(t) d t = -[1/2(2)(2) - 1/2(2)(2)] = boxed(0)$; $g(2) = -1/2(1)(2) = boxed(-1)$; $g(6) = -1 + 1/2 pi (2)^2 = boxed(2 pi - 1)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - *Relative max at $x = -1$* ($g' = f$ changes $+$ to $-$); *relative min at $x = 2$* ($g' = f$ changes $-$ to $+$) *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Candidates $x = -3, -1, 2, 6$: $g(-3) = 0$, $g(-1) = 2$, $g(2) = -1$, $g(6) = 2 pi - 1 approx 5.283$. *Absolute min:* $boxed(-1)$; *Absolute max:* $boxed(2 pi - 1)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $h'(x) = 2 f(2 x) arrow.r.double h'(2) = 2 f(4) = 2(2) = boxed(4)$ *(1.5 pts)*; $h''(2) = 4 f'(4) = 4(0) = boxed(0)$ (horizontal tangent at top of semicircle) *(1.5 pts)*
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
    - Right sum: $7(2) + 11(3) + 16(3) + 20(2) = 14 + 33 + 48 + 40 = boxed(135)$ ($13,500 "gal"$). *Overestimate* because $E(t)$ is strictly increasing on $[0, 10]$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Trapezoidal sum $= 1/2(4+7)(2) + 1/2(7+11)(3) + 1/2(11+16)(3) + 1/2(16+20)(2) = 11 + 27 + 40.5 + 36 = 114.5$. Average rate $= 114.5 / 10 = boxed(11.45)$ hundred gal/hr *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $W(10) = 50 + 114.5 - integral_0^(10) 3 e^(-0.1 t) d t = 164.5 - 30(1 - e^(-1)) = boxed(134.5 + 30 e^(-1))$ hundred gal *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
        - $E'(3.5) approx (E(5) - E(2)) / (5 - 2) = (11 - 7) / 3 = boxed(4 / 3)$ hundred gal/$"hr"^2$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 07
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 06 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Let $u = cos(x^2) arrow.r.double d u = -2 x sin(x^2) d x$; limits $x = 0 arrow.r u = 1$, $x = sqrt(pi / 2) arrow.r u = 0$: $-1/2 integral_1^0 u^2 d u = 1/2 [u^3 / 3]_0^1 = boxed(1 / 6)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Long division: $(x^2 + 3 x + 5)/(x + 1) = x + 2 + 3 / (x + 1)$. Integrating on $[0, 2]$: $[1/2 x^2 + 2 x + 3 ln|x + 1|]_0^2 = 2 + 4 + 3 ln 3 = boxed(6 + 3 ln 3)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Split numerator $(2 x + 4) + 1$ over $(x + 2)^2 + 3^2$: $integral (2 x + 4)/(x^2 + 4 x + 13) d x + integral (d x)/((x + 2)^2 + 9) = boxed(ln(x^2 + 4 x + 13) + 1/3 arctan((x + 2) / 3) + C)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $F(e^3) = [1/2 (ln t)^2]_1^(e^3) = boxed(9 / 2)$ *(1.5 pts)*; average value $= (9 / 2) / (e^3 - 1) = boxed(9 / (2 (e^3 - 1)))$ *(1.5 pts)*
  ],
  [*3 pts*]
)

#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 4 (BC) Scoring Rubric (15 Points Total)]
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
    - $u = ln x, d v = x^3 d x arrow.r.double [1/4 x^4 ln x]_1^e - 1/4 integral_1^e x^3 d x = 1/4 e^4 - 1/16 (e^4 - 1) = boxed((3 e^4 + 1) / 16)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Tabular signs ($+, -, +$): $(x^2 + 1)(-1/2 e^(-2 x)) - (2 x)(1/4 e^(-2 x)) + (2)(-1/8 e^(-2 x)) + C = boxed(-1/4 e^(-2 x)(2 x^2 + 2 x + 3) + C)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $(5 x + 1)/((x - 1)(x + 2)) = 2 / (x - 1) + 3 / (x + 2)$. Integrating on $[3, 4]$: $[2 ln|x - 1| + 3 ln|x + 2|]_3^4 = boxed(2 ln(3 / 2) + 3 ln(6 / 5))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $lim_(b arrow.r infinity) integral_0^b x e^(-x^2) d x = lim_(b arrow.r infinity) [-1/2 e^(-x^2)]_0^b = lim_(b arrow.r infinity) (1/2 - 1/2 e^(-b^2)) = boxed(1 / 2)$ (*converges*) *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 06 Complete (60 Rubric Points) • Bridge to Unit 07: Differential Equations",
  [
    In Unit 06, you integrated explicit functions of $x$. In *Unit 07: Differential Equations*, the derivative $d y / d x$ depends on *both $x$ and $y$* — unlocking **Slope Fields**, **Separation of Variables** ($y(x)$ with initial conditions), **Euler's Method (BC)**, and **Logistic Growth Models (BC)**!
  ]
)
