// ============================================================================
// AP CALCULUS AB & BC — UNIT 03 MASTERY VAULT
// Unit 03: Differentiation: Composite, Implicit & Inverse Functions
// Chunk 1A (Pages 1–2): Cover Page & Master Setup Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 03* #h(1fr) *Chain Rule, Implicit & Inverse Differentiation*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 03 • Page #counter(page).display("1 of 1", both: true)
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
#let arcsec = math.op("arcsec")
#let arccot = math.op("arccot")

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
// PAGE 1: UNIT 03 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 03: CHAIN RULE, IMPLICIT & INVERSE DERIVATIVES
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Composite Functions, Implicit Curves, Inverse Trig & Logarithmic Differentiation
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[9–13%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight (AB)] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[4–7% on BC • Used inside nearly every FRQ on the exam]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[Implicit FRQs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Guaranteed AP Topic] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[dy/dx, d^2y/dx^2 & horizontal/vertical tangents]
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
  UNIT 03 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Composite, Implicit & Inverse Decision Matrix + 10-Phrase Decoder:* Choosing between Chain Rule, Implicit `dy/dx`, Logarithmic Diff, and Inverse Swap.],
  [*Pages 4–5*], [*Section 1 — Multi-Layer Chain Rule & Logarithmic Differentiation:* Peeling nested compositions `f(g(h(x)))` and differentiating variable-exponent `f(x)^g(x)`.],
  [*Pages 6–7*], [*Section 2 — Implicit Differentiation & Second Derivatives:* Finding `dy/dx`, horizontal/vertical tangents, and `d^2 y / dx^2` on closed curves.],
  [*Pages 8–9*], [*Section 3 — Inverse Function Theorem, Inverse Trig & Top 7 Score Killers:* Computing `(f^(-1))'(b)` without finding `f^(-1)(x)` and mastering `arcsin`/`arctan`.],
  [*Pages 10–14*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level implicit curve, inverse, and tabular FRQ practice + grading keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of Implicit Differentiation: Every y-Term Gets a dy/dx!",
  [
    When differentiating an equation implicitly with respect to $x$, treat $y = y(x)$ as an inner composite function of $x$:
    - *Pure $x$-term:* $(d / (d x))(x^3) = 3 x^2$
    - *Pure $y$-term:* $(d / (d x))(y^3) = 3 y^2 (d y)/(d x)$ *(Chain Rule multiplier!)*
    - *Mixed $x y$-term:* $(d / (d x))(x^2 y^3) = 2 x y^3 + x^2 [3 y^2 (d y)/(d x)]$ *(Product Rule + Chain Rule!)*
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER COMPOSITE, IMPLICIT & INVERSE DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Composite, Implicit & Inverse Decision Matrix", "How to select the exact differentiation technique in the first 15 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Function / Equation Type],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Method],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Formula & Execution Rule],
  ),

  [*Nested Composition* $f(g(x))$ or $sin^3(4 x)$],
  [Chain Rule (Outside-In)],
  [$(d / (d x))[f(g(x))] = f'(g(x)) dot g'(x)$; rewrite $sin^3(4 x)$ as $[sin(4 x)]^3$ first!],

  [*Variable in BOTH Base & Exponent* ($x^(sin x)$)],
  [Logarithmic Differentiation],
  [Take $ln$ of both sides ($ln y = sin x dot ln x$), differentiate implicitly ($y' / y = ...$), then multiply by $y$.],

  [*Equation Mixing $x$ and $y$* ($x^2 + x y + y^3 = 7$)],
  [Implicit Differentiation],
  [Differentiate both sides wrt $x$, attach $(d y)/(d x)$ to every $y$-derivative, group $(d y)/(d x)$ terms, and factor.],

  [*Inverse Function Derivative* $(f^(-1))'(b)$],
  [Reciprocal Slope Theorem],
  [Find $a$ such that $f(a) = b$ (so $f^(-1)(b) = a$), then evaluate $(f^(-1))'(b) = 1 / f'(a)$.],

  [*Inverse Trig Function* ($arcsin u, arctan u, arcsec u$)],
  [Inverse Trig + Chain Rule],
  [$(d / (d x))(arcsin u) = u' / sqrt(1 - u^2)$; $(d / (d x))(arctan u) = u' / (1 + u^2)$; $(d / (d x))(arcsec u) = u' / (|u| sqrt(u^2 - 1))$.]
)

#v(8pt)

#callout(
  "Why Inverse Function Slopes Are Reciprocals: (f^(-1))'(b) = 1 / f'(a)",
  [
    Reflection across the line $y = x$ swaps every point $(a, b)$ on $f$ to $(b, a)$ on $f^(-1)$ and swaps rise over run ($Delta y / Delta x$) to run over rise ($Delta x / Delta y$). Thus the tangent slope to $f^(-1)$ at $x = b$ is the exact reciprocal of the tangent slope to $f$ at $x = a$: $(f^(-1))'(b) = 1 / f'(a)$.
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 03 Hidden-Clue Word-Problem Translations", "Decode College Board composite, implicit curve, and inverse phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Rate of change of $f(g(x))$ at $x = c$"*], [Apply Chain Rule: $f'(g(c)) dot g'(c)$ (evaluate inner $g(c)$ first, then $f'$ at $g(c)$!).],

  [*"$h(x) = f(g(k(x)))$ (3-layer composition)"*], [Peel outside-in: $h'(x) = f'(g(k(x))) dot g'(k(x)) dot k'(x)$.],

  [*"Points on an implicit curve where tangent line is horizontal"*], [Set numerator of $(d y)/(d x)$ equal to $0$ (with denominator $!= 0$) AND substitute back into original curve.],

  [*"Points on an implicit curve where tangent line is vertical"*], [Set denominator of $(d y)/(d x)$ equal to $0$ (with numerator $!= 0$) AND substitute back into original curve.],

  [*"Find $(d^2 y)/(d x^2)$ at point $(x_0, y_0)$ on an implicit curve"*], [Differentiate $(d y)/(d x)$ via Quotient Rule, then substitute your numerical $(d y)/(d x)$ value directly!],

  [*"$g = f^(-1)$ and $f(a) = b$; find $g'(b)$"*], [$g'(b) = 1 / f'(a)$ (never plug $b$ into $f'$—plug $a = f^(-1)(b)$ into $f'$!).],

  [*"Find $(d / (d x))[ln(u(x))]$"*], [$u'(x) / u(x)$ (use log laws to expand products/powers/quotients *before* differentiating!).],

  [*"Find $(d / (d x))[e^(u(x))]$"*], [$e^(u(x)) dot u'(x)$ (exponential repeats unchanged, multiplied by derivative of exponent).],

  [*"Differentiate $y = [f(x)]^(g(x))$"*], [Logarithmic differentiation: $ln y = g(x) ln f(x) arrow.r.double y' = [f(x)]^(g(x)) [g'(x) ln f(x) + (g(x) f'(x)) / f(x)]$.],

  [*"Find $(d / (d x))[arctan(u(x))]$"*], [$u'(x) / (1 + [u(x)]^2)$ (note: no square root and plus sign in denominator!).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: MULTI-LAYER CHAIN RULE & LOGARITHMIC DIFF
// ============================================================================
#section-banner("SECTION 1 • PART A", "Multi-Layer Chain Rule & Logarithmic Differentiation", "Peeling nested compositions outside-in and differentiating variable-exponent functions.")

#text(size: 9.3pt)[
  *1. The Chain Rule (Leibniz & Prime Forms):*
  $ (d y)/(d x) = (d y)/(d u) dot (d u)/(d x) quad "or" quad d / (d x) [f(g(x))] = f'(g(x)) dot g'(x) $
  - *3-Layer Nesting:* $d / (d x) [f(g(h(x)))] = f'(g(h(x))) dot g'(h(x)) dot h'(x)$.
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: 3-Layer Trig Chain Rule & Logarithmic Differentiation]
    #v(3pt)
    *Part A (3-Layer Composition):* Differentiate $y = sin^4(e^(3 x))$.
    - *Rewrite power notation explicitly:* $y = [sin(e^(3 x))]^4$.
    - *Peel outside-in (Power $4$ $arrow.r$ Sine $arrow.r$ Exponential $3 x$):*
      $ (d y)/(d x) = 4 [sin(e^(3 x))]^3 dot cos(e^(3 x)) dot (e^(3 x) dot 3) = boxed(12 e^(3 x) sin^3(e^(3 x)) cos(e^(3 x))) $
    #v(4pt)
    *Part B (Logarithmic Differentiation for Variable Exponent):* Find $(d y)/(d x)$ for $y = x^(cos x)$ ($x > 0$).
    - *Step 1 (Take natural log of both sides & bring exponent down):* $ln y = cos x dot ln x$.
    - *Step 2 (Differentiate both sides implicitly wrt $x$ using Product Rule on right):*
      $ (1 / y) (d y)/(d x) = (-sin x) ln x + (cos x) (1 / x) $
    - *Step 3 (Multiply by $y = x^(cos x)$):*
      $ (d y)/(d x) = boxed(x^(cos x) ((cos x) / x - sin x ln x)) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 2 — IMPLICIT DIFFERENTIATION & SECOND DERIVATIVES
// ============================================================================
#section-banner("SECTION 2 • IMPLICIT CURVES", "Implicit Differentiation, Tangents & Second Derivatives", "Finding dy/dx, horizontal/vertical tangents, and d^2y/dx^2 along closed curves.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Implicit Curve Tangents & Second Derivative $(d^2 y)/(d x^2)$]
    #v(3pt)
    *Problem:* Consider the curve defined by $x^2 - x y + y^2 = 3$. *(a)* Derive $(d y)/(d x)$ in terms of $x$ and $y$. *(b)* Find all points on the curve where the tangent line is horizontal. *(c)* Evaluate $(d^2 y)/(d x^2)$ at the point $(1, 2)$.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) Differentiate both sides wrt $x$ (apply Product Rule to $-x y$):*
      $ 2 x - [1 dot y + x (d y)/(d x)] + 2 y (d y)/(d x) = 0 arrow.r.double (2 y - x) (d y)/(d x) = y - 2 x arrow.r.double boxed((d y)/(d x) = (y - 2 x) / (2 y - x)) $
    - *(b) Horizontal Tangents (Numerator $= 0$, Denominator $!= 0$):*
      - Set $y - 2 x = 0 arrow.r.double y = 2 x$. Substitute into *original curve equation*:
        $ x^2 - x(2 x) + (2 x)^2 = 3 arrow.r.double 3 x^2 = 3 arrow.r.double x = plus.minus 1 $
      - Points: $boxed((1, 2) " and " (-1, -2))$ (at both points, $2 y - x = plus.minus 3 != 0$).
    - *(c) Second Derivative at $(1, 2)$:* At $(1, 2)$, $(d y)/(d x) = 0$. Differentiate $(d y)/(d x)$ via Quotient Rule:
      $ (d^2 y)/(d x^2) = ((2 y - x)(y' - 2) - (y - 2 x)(2 y' - 1)) / (2 y - x)^2 $
      Plug in $x = 1, y = 2, y' = 0$:
      $ (d^2 y)/(d x^2) |_{(1, 2)} = ((3)(0 - 2) - (0)(-1)) / 3^2 = -6 / 9 = boxed(-2 / 3) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 3 — INVERSE FUNCTIONS & INVERSE TRIGONOMETRIC DERIVATIVES
// ============================================================================
#section-banner("SECTION 3 • INVERSE & TRIG", "Inverse Function Derivative Theorem & Inverse Trig Rules", "Evaluating (f^(-1))'(b) without finding f^(-1)(x) and mastering arcsin/arctan/arcsec.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Inverse Function Derivative Formula]
        #v(3pt)
        If $g = f^(-1)$ and $f(a) = b$ (so $g(b) = a$) with $f'(a) != 0$:
        $ g'(b) = (f^(-1))'(b) = boxed(1 / f'(a)) = 1 / f'(f^(-1)(b)) $
        - *Never* plug $b$ into $f'(x)$! Always solve $f(a) = b$ for $a$ first, then plug $a$ into $f'(a)$.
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Inverse Trig Derivative Formulas]
        #v(3pt)
        - $(d / (d x))(arcsin u) = u' / sqrt(1 - u^2)$
        - $(d / (d x))(arccos u) = -u' / sqrt(1 - u^2)$
        - $(d / (d x))(arctan u) = u' / (1 + u^2)$
        - $(d / (d x))(arccot u) = -u' / (1 + u^2)$
        - $(d / (d x))(arcsec u) = u' / (|u| sqrt(u^2 - 1))$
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Derivative of an Inverse Function & Inverse Trig Chain Rule]
    #v(3pt)
    *Part A (Inverse Function Slope Without Finding $f^(-1)$):* Let $f(x) = x^3 + 2 x + 1$ and $g = f^(-1)$. Find $g'(4)$.
    - *Step 1 (Solve $f(a) = 4$ by inspection):* $a^3 + 2 a + 1 = 4 arrow.r.double a^3 + 2 a = 3 arrow.r.double a = 1$ (since $f'(x) = 3 x^2 + 2 > 0$, $f$ is strictly increasing and $a = 1$ is unique!).
    - *Step 2 (Apply reciprocal slope formula at $a = 1$):*
      $ f'(1) = 3(1)^2 + 2 = 5 arrow.r.double g'(4) = 1 / f'(1) = boxed(1 / 5) $
    #v(4pt)
    *Part B (Inverse Trig Chain Rule):* Differentiate $y = arctan(e^(2 x)) + arcsin(3 x)$.
    - *Apply Chain Rule to each term ($u_1 = e^(2 x) arrow.r u_1' = 2 e^(2 x)$; $u_2 = 3 x arrow.r u_2' = 3$):*
      $ (d y)/(d x) = (2 e^(2 x)) / (1 + (e^(2 x))^2) + 3 / sqrt(1 - (3 x)^2) = boxed((2 e^(2 x)) / (1 + e^(4 x)) + 3 / sqrt(1 - 9 x^2)) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: TOP 7 UNIT 03 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 03 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency Chain Rule, implicit differentiation, and inverse mistakes.")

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
  [Differentiating outer and inner functions *simultaneously*: $(sin(3 x))' = cos(3)$],
  [Chain Rule evaluates $f'$ at the *unchanged* inner function $g(x)$, then multiplies by $g'(x)$.],
  [Keep the inside frozen first ($cos(3 x)$), then multiply by $(3 x)' = 3$.],

  [*2*],
  [Forgetting to attach $(d y)/(d x)$ when differentiating a $y$-term implicitly],
  [Because $y$ is a function of $x$, $(d / (d x))(y^2) = 2 y (d y)/(d x)$, not $2 y$.],
  [Say *"times dy/dx"* out loud every time you differentiate any expression containing $y$.],

  [*3*],
  [Forgetting the Product Rule on $x y$ terms inside implicit equations],
  [$x y$ is a product of $x$ and $y(x)$, so $(d / (d x))(x y) = 1 dot y + x (d y)/(d x)$.],
  [Put parentheses around $(x y)' = (y + x y')$, especially when preceded by a minus sign!],

  [*4*],
  [Differentiating a constant right-hand side ($= 7$) as $7$ instead of $0$],
  [The derivative of any constant is $0$.],
  [Check the right-hand side of every implicit equation first and write $= 0$.],

  [*5*],
  [Computing $(f^(-1))'(b)$ as $1 / f'(b)$ instead of $1 / f'(a)$ where $f(a) = b$],
  [Plugs the $y$-coordinate $b$ into $f'$ instead of the matching $x$-coordinate $a$.],
  [Write the point pair $(a, b)$ on $f$ and $(b, a)$ on $f^(-1)$ before taking $1 / f'(a)$.],

  [*6*],
  [Confusing $arcsin u$ ($1 / sqrt(1 - u^2)$) with $arctan u$ ($1 / (1 + u^2)$)],
  [Swaps square roots and plus/minus signs between the two inverse trig derivatives.],
  [Remember: $arctan$ has *no* square root and a *plus* sign ($1 + u^2$).],

  [*7*],
  [Leaving $(d y)/(d x)$ un-substituted inside $(d^2 y)/(d x^2)$],
  [AP Readers require $(d^2 y)/(d x^2)$ in terms of $x$ and $y$ only (or evaluated numerically).],
  [Substitute your expression (or number) for $(d y)/(d x)$ into $(d^2 y)/(d x^2)$.]
)

#pagebreak()
// ============================================================================
// PAGE 8: TIMED AP FREE-RESPONSE QUESTION 1 (IMPLICIT CURVE & TANGENTS)
// ============================================================================
#section-banner("UNIT 03 • FRQ 1", "Implicit Curve Analysis: Tangents & Second Derivatives", "Suggested Time: 15 Minutes • 15 Points • AP Exam Classic Implicit FRQ")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the curve given by the equation $2 y^2 - x^2 y = 6$.

    - *(a)* *(4 pts)* Show that $(d y)/(d x) = (2 x y) / (4 y - x^2)$.
    - *(b)* *(4 pts)* Write an equation for the line tangent to the curve at the point $(-1, 2)$, and use this tangent line to approximate the $y$-coordinate of the point on the curve where $x = -1.1$.
    - *(c)* *(4 pts)* Determine whether the curve has any horizontal tangent lines. If so, find their coordinates; if not, explain why not.
    - *(d)* *(3 pts)* Evaluate $(d^2 y)/(d x^2)$ at the point $(-1, 2)$ and determine whether the curve is concave up or concave down at $(-1, 2)$.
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
// PAGE 9: TIMED AP FREE-RESPONSE QUESTION 2 (TABULAR COMPOSITE & INVERSE)
// ============================================================================
#section-banner("UNIT 03 • FRQ 2", "Tabular Composite Functions & Inverse Derivative Analysis", "Suggested Time: 15 Minutes • 15 Points • Multi-Layer Chain Rule & Reciprocal Slopes")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Twice-differentiable functions $f$ and $g$ are strictly monotonic for all real numbers. Selected values of $f, f', g$, and $g'$ are given in the table below:

    #align(center)[
      #table(
        columns: 5,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*$x$*], [1], [2], [3], [4],
        [*$f(x)$*], [3], [1], [4], [2],
        [*$f'(x)$*], [-2], [-3], [5], [4],
        [*$g(x)$*], [2], [4], [1], [3],
        [*$g'(x)$*], [3], [2], [-4], [1],
      )
    ]

    - *(a)* *(4 pts)* Let $H(x) = f(g(x^2))$. Find $H'(2)$.
    - *(b)* *(4 pts)* Let $K(x) = [f(3 x - 5)]^3$. Find $K'(3)$.
    - *(c)* *(4 pts)* Let $P(x) = f^(-1)(x)$. Find $P'(3)$ and write the equation of the tangent line to $y = P(x)$ at $x = 3$.
    - *(d)* *(3 pts)* Let $W(x) = g^(-1)(2 f(x))$. Find $W'(4)$.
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
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 3 (INVERSE TRIG & LOGARITHMIC DIFF)
// ============================================================================
#section-banner("UNIT 03 • FRQ 3", "Inverse Trigonometric Derivatives & Logarithmic Differentiation", "Suggested Time: 15 Minutes • 15 Points • Analytical Symbolic Differentiation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the two functions $f(x) = arctan(2 x) - ln(1 + 4 x^2)$ for all real $x$, and $g(x) = (x^2 + 1)^(sin x)$ for all real $x$.

    - *(a)* *(4 pts)* Find $f'(x)$ and simplify your answer into a single fraction over $1 + 4 x^2$.
    - *(b)* *(4 pts)* Find all critical numbers $x$ where $f'(x) = 0$, and write the equation of the horizontal tangent line to $y = f(x)$ at that point.
    - *(c)* *(4 pts)* Using logarithmic differentiation, derive $g'(x)$ in terms of $x$.
    - *(d)* *(3 pts)* Evaluate $g'(pi / 2)$ and write the equation of the tangent line to $y = g(x)$ at $x = pi / 2$.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 4 (IMPLICIT TRIG/EXPONENTIAL CURVE)
// ============================================================================
#section-banner("UNIT 03 • FRQ 4", "Transcendental Implicit Curve & Vertical Tangent Analysis", "Suggested Time: 15 Minutes • 15 Points • Product + Chain Implicit Differentiation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the curve defined implicitly by $e^(x y) + sin(y) = 1 + x$ near the origin $(0, 0)$.

    - *(a)* *(4 pts)* Verify that $(0, 0)$ lies on the curve, and derive $(d y)/(d x)$ in terms of $x$ and $y$.
    - *(b)* *(4 pts)* Evaluate $(d y)/(d x)$ at $(0, 0)$ and write the equation of the tangent line to the curve at $(0, 0)$.
    - *(c)* *(4 pts)* Find $(d^2 y)/(d x^2)$ at $(0, 0)$.
    - *(d)* *(3 pts)* Suppose a curve satisfies $(d y)/(d x) = (3 x - y) / (x + 2 y)$ and $x^2 + x y + y^2 = 7$. Find the coordinates of all points on this curve where the tangent line is *vertical*.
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
// PAGE 12: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 03 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Differentiate wrt $x$: $4 y (d y)/(d x) - [2 x y + x^2 (d y)/(d x)] = 0 arrow.r.double (4 y - x^2)(d y)/(d x) = 2 x y arrow.r.double boxed((d y)/(d x) = (2 x y) / (4 y - x^2))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Slope at $(-1, 2)$: $m = (2(-1)(2)) / (4(2) - 1) = boxed(-4 / 7)$ *(2 pts)*. Tangent line: $boxed(y - 2 = (-4 / 7)(x + 1))$; at $x = -1.1$, $y approx 2 - (4 / 7)(-0.1) = 2 + 0.4 / 7 = boxed(72 / 35 approx 2.057)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Set $2 x y = 0 arrow.r.double x = 0$ or $y = 0$. If $y = 0$, $2(0) - 0 = 6$ (impossible). If $x = 0$, $2 y^2 = 6 arrow.r.double y = plus.minus sqrt(3)$. Points: $boxed((0, sqrt(3)) " and " (0, -sqrt(3)))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $(d^2 y)/(d x^2) = ((4 y - x^2)(2 y + 2 x y') - 2 x y (4 y' - 2 x)) / (4 y - x^2)^2$. At $(-1, 2)$ with $y' = -4 / 7$: $((7)(4 + 8/7) - (-4)(-16/7 + 2)) / 49 = (36 - 8/7) / 49 = boxed(244 / 343 > 0)$ (*concave up*) *(3 pts)*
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
    - $H'(x) = f'(g(x^2)) dot g'(x^2) dot 2 x arrow.r.double H'(2) = f'(g(4)) dot g'(4) dot 4 = f'(3) dot (1) dot 4 = (5)(1)(4) = boxed(20)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $K'(x) = 3 [f(3 x - 5)]^2 dot f'(3 x - 5) dot 3 arrow.r.double K'(3) = 9 [f(4)]^2 f'(4) = 9 (2)^2 (4) = boxed(144)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Since $f(1) = 3$, $P(3) = 1$ and $P'(3) = 1 / f'(1) = boxed(-1 / 2)$ *(2 pts)*. Tangent line: $boxed(y - 1 = (-1 / 2)(x - 3))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $W'(x) = (g^(-1))'(2 f(x)) dot 2 f'(x)$. At $x = 4$, $2 f(4) = 4$; since $g(2) = 4$, $(g^(-1))'(4) = 1 / g'(2) = 1 / 2$. Thus $W'(4) = (1 / 2)(2)(4) = boxed(4)$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 04
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 03 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - $f'(x) = 2 / (1 + 4 x^2) - (8 x) / (1 + 4 x^2) = boxed((2 - 8 x) / (1 + 4 x^2))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Set $2 - 8 x = 0 arrow.r.double boxed(x = 1 / 4)$ *(2 pts)*. $f(1 / 4) = arctan(1 / 2) - ln(5 / 4) arrow.r.double boxed(y = arctan(1 / 2) - ln(5 / 4))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $ln g(x) = sin x ln(x^2 + 1) arrow.r.double g'(x) = boxed((x^2 + 1)^(sin x) [cos x ln(x^2 + 1) + (2 x sin x) / (x^2 + 1)])$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $g(pi / 2) = (pi^2 / 4 + 1)^1 = pi^2 / 4 + 1$; $g'(pi / 2) = (pi^2 / 4 + 1)[0 + pi / (pi^2 / 4 + 1)] = boxed(pi)$ *(2 pts)*. Tangent: $boxed(y - (pi^2 / 4 + 1) = pi(x - pi / 2))$ *(1 pt)*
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
    - At $(0, 0)$: $e^0 + sin(0) = 1 + 0 = 1$ *(1 pt)*. Differentiating: $e^(x y)(y + x y') + cos(y) y' = 1 arrow.r.double boxed((d y)/(d x) = (1 - y e^(x y)) / (x e^(x y) + cos y))$ *(3 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - At $(0, 0)$: $(d y)/(d x) = (1 - 0) / (0 + 1) = boxed(1)$ *(2 pts)*; tangent line: $boxed(y = x)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Differentiating numerator $N = 1 - y e^(x y)$ gives $N'(0, 0) = -y'(0) e^0 = -1$; denominator $D = x e^(x y) + cos y$ gives $D'(0, 0) = e^0 - sin(0) y'(0) = 1$. Quotient Rule: $(d^2 y)/(d x^2) = ((1)(-1) - (1)(1)) / 1^2 = boxed(-2)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Vertical tangent requires denominator $x + 2 y = 0 arrow.r.double x = -2 y$. Substitute into $x^2 + x y + y^2 = 7$: $4 y^2 - 2 y^2 + y^2 = 7 arrow.r.double 3 y^2 = 7 arrow.r.double y = plus.minus sqrt(7 / 3)$. Points: $boxed((-2 sqrt(7 / 3), sqrt(7 / 3)) " and " (2 sqrt(7 / 3), -sqrt(7 / 3)))$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 03 Complete (60 Rubric Points) • Bridge to Unit 04: Contextual Applications of Differentiation",
  [
    In Unit 03, you mastered implicit differentiation with respect to $x$. In *Unit 04: Contextual Applications of Differentiation*, every variable becomes a function of *time $t$* — powering *Related Rates* ($d V / d t$, $d A / d t$, $d theta / d t$), *Rectilinear Particle Motion* ($s(t), v(t), a(t)$), *L'Hopital's Rule* for $0/0$ and $infinity / infinity$ indeterminate limits, and *Linearization Error Bounds*!
  ]
)
