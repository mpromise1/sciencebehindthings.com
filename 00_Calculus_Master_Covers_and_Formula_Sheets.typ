// ============================================================================
// AP CALCULUS AB & BC — MASTER COVER PAGES & TEAR-OUT FORMULA SHEETS
// File: 00_Calculus_Master_Covers_and_Formula_Sheets.typ
// Chunk 1A (Pages 1–3): AB & BC Master Covers + AB Formula Reference Sheets
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.55in, bottom: 0.55in, left: 0.6in, right: 0.6in),
  footer: context {
    if counter(page).get().first() > 2 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8pt, fill: rgb("#64748B"))
      Science Behind Things • AP Calculus AB & BC Tear-Out Formula Reference Sheet #h(1fr) Page #counter(page).display()
    ]
  }
)

#set text(font: ("Inter", "Helvetica Neue", "Arial"), size: 9pt, fill: rgb("#1E293B"))
#set par(leading: 0.5em, justify: false)
#set block(spacing: 5.5pt)

#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let accent-cyan  = rgb("#0284C7")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")

#let formula-box(title, accent, body) = {
  block(
    width: 100%,
    fill: white,
    stroke: (top: 2.5pt + accent, left: 0.6pt + border-gray, right: 0.6pt + border-gray, bottom: 0.6pt + border-gray),
    inset: 7.5pt,
    radius: (bottom: 4pt),
    breakable: false,
    [
      #text(font: "Inter", weight: "bold", size: 8.8pt, fill: primary-navy)[#title]
      #v(2pt)
      #set text(size: 8.4pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: MASTER COVER — AP CALCULUS AB (UNITS 01–08)
// ============================================================================
#block(
  width: 100%,
  fill: primary-navy,
  inset: 22pt,
  radius: 8pt,
  [
    #text(font: "Inter", weight: "bold", size: 10pt, fill: rgb("#FBBF24"), tracking: 1.5pt)[
      SCIENCE BEHIND THINGS  •  COMPLETE 8-UNIT CURRICULUM VAULT
    ]
    #v(6pt)
    #text(font: "Inter", weight: "black", size: 30pt, fill: white, hyphenate: false)[
      AP CALCULUS AB
    ]
    #v(-4pt)
    #text(font: "Inter", weight: "bold", size: 18pt, fill: rgb("#FBBF24"))[
      FIRST-PRINCIPLES MASTERY VAULT (UNITS 01–08)
    ]
    #v(8pt)
    #text(font: "New Computer Modern", style: "italic", size: 11.5pt, fill: rgb("#E2E8F0"))[
      Limits, Differentiation, Related Rates, Analytical Theorems, Integration, Differential Equations & Volumes
    ]
  ]
)

#v(14pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[#text(size: 17pt, weight: "bold", fill: accent-gold)[8 Units] \ #text(size: 8.5pt, weight: "bold")[100% CED Aligned]])],
  [#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[#text(size: 17pt, weight: "bold", fill: accent-gold)[32 FRQs] \ #text(size: 8.5pt, weight: "bold")[480 Rubric Points]])],
  [#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[#text(size: 17pt, weight: "bold", fill: accent-gold)[Reader Keys] \ #text(size: 8.5pt, weight: "bold")[Zero Skipped Steps]])]
)

#v(14pt)
#table(
  columns: (1.1fr, 4.9fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(text(fill: white, weight: "bold")[Unit], text(fill: white, weight: "bold")[AP Calculus AB Core Curriculum Module]),
  [*Unit 01*], [*Limits & Continuity:* Algebraic limits, trig limits, Squeeze Theorem, asymptotes & IVT proofs.],
  [*Unit 02*], [*Differentiation Fundamentals:* Difference quotients, differentiability, Power/Product/Quotient rules.],
  [*Unit 03*], [*Chain Rule, Implicit & Inverse Derivatives:* Composite functions, `dy/dx`, `d^2y/dx^2` & inverse trig.],
  [*Unit 04*], [*Contextual Applications:* Rectilinear motion `s, v, a`, Related Rates, linearization & L'Hopital's Rule.],
  [*Unit 05*], [*Analytical Applications:* Mean Value Theorem, Candidates Test, graph-of-`f'` analysis & Optimization.],
  [*Unit 06*], [*Integration & Accumulation:* Riemann sums, Trapezoidal Rule, FTC Parts 1 & 2, and `u`-substitution.],
  [*Unit 07*], [*Differential Equations:* Slope fields, 5-point Separation of Variables, and exponential cooling models.],
  [*Unit 08*], [*Applications of Integration:* Average value, `dx`/`dy` area, cross-sections & shifted-axis washers.]
)

#pagebreak()

// ============================================================================
// PAGE 2: MASTER COVER — AP CALCULUS BC (UNITS 01–10)
// ============================================================================
#block(
  width: 100%,
  fill: primary-navy,
  inset: 22pt,
  radius: 8pt,
  [
    #text(font: "Inter", weight: "bold", size: 10pt, fill: rgb("#38BDF8"), tracking: 1.5pt)[
      SCIENCE BEHIND THINGS  •  COMPLETE 10-UNIT CURRICULUM VAULT
    ]
    #v(6pt)
    #text(font: "Inter", weight: "black", size: 30pt, fill: white, hyphenate: false)[
      AP CALCULUS BC
    ]
    #v(-4pt)
    #text(font: "Inter", weight: "bold", size: 18pt, fill: rgb("#38BDF8"))[
      FIRST-PRINCIPLES MASTERY VAULT (UNITS 01–10)
    ]
    #v(8pt)
    #text(font: "New Computer Modern", style: "italic", size: 11.5pt, fill: rgb("#E2E8F0"))[
      Complete AB Core PLUS Integration by Parts, Partial Fractions, Euler/Logistic ODEs, Parametric/Polar & Series
    ]
  ]
)

#v(14pt)
#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[#text(size: 17pt, weight: "bold", fill: accent-cyan)[10 Units] \ #text(size: 8.5pt, weight: "bold")[Full AB + BC CED]])],
  [#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[#text(size: 17pt, weight: "bold", fill: accent-cyan)[40 FRQs] \ #text(size: 8.5pt, weight: "bold")[600 Rubric Points]])],
  [#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[#text(size: 17pt, weight: "bold", fill: accent-cyan)[BC Proofs] \ #text(size: 8.5pt, weight: "bold")[Series & Lagrange]])]
)

#v(12pt)
#table(
  columns: (1.1fr, 4.9fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(text(fill: white, weight: "bold")[Unit], text(fill: white, weight: "bold")[AP Calculus BC Complete Curriculum Module (Units 01–10)]),
  [*Units 01–05*], [*Limits & Complete Differential Calculus:* Limits, IVT, Chain/Implicit/Inverse, Related Rates, MVT & Optimization.],
  [*Unit 06*], [*Integration & Accumulation (+ BC Techniques):* FTC 1 & 2, `u`-sub, *Integration by Parts, Partial Fractions & Improper Integrals*.],
  [*Unit 07*], [*Differential Equations (+ BC Models):* Slope fields, Separation of Variables, *Euler's Method & Logistic Growth*.],
  [*Unit 08*], [*Applications of Integration (+ BC Arc Length):* Area, Cross-Sections, Disks/Washers & *Smooth Curve Arc Length*.],
  [*Unit 09 (BC)*], [*Parametric, Polar & Vector-Valued Functions:* `dy/dx`, `d^2y/dx^2`, 2D speed/distance & polar sector area `1/2 r^2 d theta`.],
  [*Unit 10 (BC)*], [*Infinite Sequences & Series:* All 10 convergence tests, Interval of Convergence, Taylor/Maclaurin & Lagrange Error.]
)

#pagebreak()

// ============================================================================
// PAGE 3: TEAR-OUT MASTER FORMULA SHEET — PAGE 1 (LIMITS & DERIVATIVES)
// ============================================================================
#block(width: 100%, fill: primary-navy, inset: (x: 10pt, y: 6pt), radius: 4pt)[
  #text(font: "Inter", weight: "bold", size: 11pt, fill: white)[AP CALCULUS MASTER FORMULA SHEET • PAGE 1: LIMITS, THEOREMS & DERIVATIVES]
]
#v(4pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
    #formula-box("1. Essential Limits & Continuity", accent-gold)[
      - $lim_(u arrow.r 0) (sin u)/u = 1$, $lim_(u arrow.r 0) (1 - cos u)/u = 0$, $lim_(u arrow.r 0) (e^u - 1)/u = 1$
      - *Continuity at $x = c$:* (1) $f(c)$ defined, (2) $lim_(x arrow.r c) f(x)$ exists, (3) $lim_(x arrow.r c) f(x) = f(c)$.
      - *IVT:* $f$ continuous on $[a, b]$, $k$ between $f(a), f(b) arrow.r.double exists c in (a, b)$ with $f(c) = k$.
      - *MVT:* $f$ continuous on $[a, b]$ & differentiable on $(a, b) arrow.r.double exists c in (a, b)$ with $f'(c) = (f(b) - f(a))/(b - a)$.
    ]
    #v(5pt)
    #formula-box("2. Core Differentiation Rules", accent-gold)[
      - *Definition:* $f'(x) = lim_(h arrow.r 0) (f(x+h) - f(x))/h$
      - *Product:* $(f g)' = f' g + f g'$
      - *Quotient:* $(u/v)' = (v u' - u v')/v^2$
      - *Chain:* $(d/(d x))[f(g(x))] = f'(g(x)) g'(x)$
      - *Inverse:* $(f^(-1))'(b) = 1 / f'(a)$ where $f(a) = b$
    ]
  ],
  [
    #formula-box("3. Transcendental & Inverse Trig Derivatives", accent-gold)[
      - $(d/(d x))(e^u) = e^u u'$, $(d/(d x))(b^u) = b^u (ln b) u'$
      - $(d/(d x))(ln |u|) = u'/u$, $(d/(d x))(log_b u) = u'/(u ln b)$
      - $(d/(d x))(sin u) = cos u dot u'$, $(d/(d x))(cos u) = -sin u dot u'$
      - $(d/(d x))(tan u) = sec^2 u dot u'$, $(d/(d x))(cot u) = -csc^2 u dot u'$
      - $(d/(d x))(sec u) = sec u tan u dot u'$, $(d/(d x))(csc u) = -csc u cot u dot u'$
      - $(d/(d x))(arcsin u) = u'/sqrt(1 - u^2)$, $(d/(d x))(arctan u) = u'/(1 + u^2)$
    ]
    #v(5pt)
    #formula-box("4. Motion, Linearization & Extrema", accent-gold)[
      - *Speeding Up:* $v(t)$ and $a(t)$ share the *same sign*.
      - *Tangent Approximation:* $L(x) = f(c) + f'(c)(x - c)$ ($f'' > 0 arrow.r$ underestimate).
      - *2nd Derivative Test:* $f'(c) = 0$ & $f''(c) < 0 arrow.r$ local max; $f''(c) > 0 arrow.r$ local min.
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 4: TEAR-OUT MASTER FORMULA SHEET — PAGE 2 (INTEGRALS, VOLUMES & BC SERIES)
// ============================================================================
#block(width: 100%, fill: primary-navy, inset: (x: 10pt, y: 6pt), radius: 4pt)[
  #text(font: "Inter", weight: "bold", size: 11pt, fill: white)[AP CALCULUS MASTER FORMULA SHEET • PAGE 2: INTEGRALS, VOLUMES, POLAR & SERIES]
]
#v(4pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  [
    #formula-box("5. FTC, Integration & Volumes (AB & BC)", accent-cyan)[
      - *FTC 1:* $(d/(d x))[integral_a^(u(x)) f(t) d t] = f(u(x)) dot u'(x)$
      - *FTC 2:* $integral_a^b f(x) d x = F(b) - F(a)$; $f_"avg" = (1/(b - a)) integral_a^b f(x) d x$
      - *Basic Integrals:* $integral u^n d u = u^(n+1)/(n+1) + C$; $integral (d u)/u = ln|u| + C$; $integral (d u)/(u^2 + a^2) = (1/a) arctan(u/a) + C$; $integral (d u)/sqrt(a^2 - u^2) = arcsin(u/a) + C$
      - *Washer Volume:* $V = pi integral_a^b ([R(x)]^2 - [r(x)]^2) d x$
      - *Cross-Sections:* Square $s^2$; Semicircle $(pi/8) s^2$; Equilateral Triangle $(sqrt(3)/4) s^2$
      - *Logistic ODE (BC):* $(d P)/(d t) = k P (1 - P/L) arrow.r P(t) = L/(1 + A e^(-k t))$
    ]
    #v(5pt)
    #formula-box("6. Parametric, Polar & Vectors (BC)", accent-cyan)[
      - *Parametric Slope:* $(d y)/(d x) = ((d y)/(d t))/((d x)/(d t))$; $(d^2 y)/(d x^2) = ((d/(d t))(d y/d x))/((d x)/(d t))$
      - *2D Speed & Arc Length:* $L = integral_a^b sqrt([x'(t)]^2 + [y'(t)]^2) d t$
      - *Polar Area:* $A = 1/2 integral_alpha^beta ([R(theta)]^2 - [r(theta)]^2) d theta$
    ]
  ],
  [
    #formula-box("7. Infinite Series & Convergence Tests (BC)", accent-cyan)[
      - *Geometric:* $sum_(n=0)^infinity a r^n = a/(1 - r)$ iff $|r| < 1$
      - *$p$-Series:* $sum 1/n^p$ converges iff $p > 1$
      - *Ratio Test:* $L = lim_(n arrow.r infinity) |a_(n+1)/a_n|$ ($< 1$ abs. conv.; $> 1$ div.)
      - *AST Error Bound:* $|S - S_N| <= b_(N+1)$ (first omitted term)
    ]
    #v(5pt)
    #formula-box("8. Taylor Series & Lagrange Error (BC)", accent-cyan)[
      - *Taylor Series:* $f(x) = sum_(n=0)^infinity (f^((n))(c))/n! (x - c)^n$
      - *Lagrange Error:* $|f(x) - P_n(x)| <= (M |x - c|^(n+1))/(n + 1)!$
      - *Benchmark Maclaurin Series:*
        - $1/(1 - x) = 1 + x + x^2 + x^3 + dots.h$ ($|x| < 1$)
        - $e^x = 1 + x + x^2/2! + x^3/3! + dots.h$ (all $x$)
        - $sin x = x - x^3/3! + x^5/5! - dots.h$ (all $x$)
        - $cos x = 1 - x^2/2! + x^4/4! - dots.h$ (all $x$)
    ]
  ]
)
