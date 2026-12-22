// ============================================================================
// FREE $0 LEAD MAGNET — AP CALCULUS BC EXAM SURVIVAL KIT
// File: 00_FREE_Calc_BC_Survival_Kit.typ
// ============================================================================

#set page(paper: "us-letter", margin: (top: 0.55in, bottom: 0.55in, left: 0.6in, right: 0.6in))
#set text(font: ("Inter", "Helvetica Neue", "Arial"), size: 9.2pt, fill: rgb("#1E293B"))
#set par(leading: 0.52em, justify: false)
#set block(spacing: 6pt)

#let primary-navy = rgb("#0F172A")
#let accent-cyan  = rgb("#0284C7")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")
#let boxed(..args)  = box(stroke: 0.75pt, inset: 3pt, baseline: 25%, fill: white)[$#args.pos().join(", ")$]

// ============================================================================
// PAGE 1: FREE AP CALCULUS BC SURVIVAL KIT COVER & TOP 7 BC SCORE KILLERS
// ============================================================================
#block(width: 100%, fill: primary-navy, inset: 18pt, radius: 7pt)[
  #text(font: "Inter", weight: "bold", size: 9.5pt, fill: rgb("#38BDF8"), tracking: 1.4pt)[
    FREE 2027 EXAM SURVIVAL KIT  •  SCIENCE BEHIND THINGS
  ]
  #v(4pt)
  #text(font: "Inter", weight: "black", size: 25pt, fill: white, hyphenate: false)[
    AP CALCULUS BC SURVIVAL KIT
  ]
  #v(2pt)
  #text(size: 10.5pt, fill: rgb("#E2E8F0"))[
    Top 7 BC Score Killers + Timed Series/Polar Diagnostic FRQ + Official-Style Rubric
  ]
]

#v(8pt)
#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy)[
  TOP 7 AP CALCULUS BC EXAM SCORE KILLERS (AND HOW TO FIX THEM)
]
#v(4pt)

#table(
  columns: (0.4fr, 2.2fr, 3.4fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(text(fill: white, weight: "bold")[\#], text(fill: white, weight: "bold")[BC Score Killer], text(fill: white, weight: "bold")[First-Principles Fix]),
  [*1*], [Computing $(d^2 y)/(d x^2) = y''(t) / x''(t)$], [Differentiate $d y / d x$ wrt $t$ and divide by $x'(t)$ a *second* time!],
  [*2*], [Omitting $1/2$ in Polar Area $1/2 integral r^2 d theta$], [Polar wedges are circular sectors ($1/2 r^2 d theta$), never rectangles.],
  [*3*], [Using $n$th-Term Test to Prove Convergence], [$lim a_n = 0$ is inconclusive; $n$th-Term Test *only* proves divergence.],
  [*4*], [Using Ratio Test on Power-Series Endpoints], [Ratio Test gives $L = 1$ at endpoints; test $x = c plus.minus R$ with $p$-series or AST.],
  [*5*], [Forgetting $k!$ in Taylor Coefficients], [Always divide $f^((k))(c)$ by $k!$ and match $(n+1)!$ in Lagrange Error.],
  [*6*], [Writing $lim_(b arrow.r infinity)$ Too Late on Improper Integrals], [Replace $infinity$ with $lim_(b arrow.r infinity)$ on step 1 before integrating.],
  [*7*], [Reading Logistic $L$ Without Factoring $k P$], [Factor $(d P)/(d t) = k P (1 - P/L)$ first; max growth is at $P = L/2$.]
)

#v(8pt)
#block(width: 100%, fill: rgb("#F0F9FF"), stroke: (left: 4pt + accent-cyan, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray), inset: 10pt, radius: 4pt)[
  #text(weight: "bold", size: 10pt, fill: primary-navy)[VIP BC Upgrade Pass: Save 15% on Any BC Vault With Code BCVAULT15!]
  #v(2pt)
  Want all *10 Units (AB + BC), 40 Timed FRQs (600 Rubric Points), and 2 Full-Length BC Practice Exams*? Visit *sciencebehindthings.com* and enter *BCVAULT15* (15% off) or *VIP50* (\$50 off the \$299 Ultimate BC System)!
]

#pagebreak()

// ============================================================================
// PAGE 2: TIMED BC DIAGNOSTIC SYNTHESIS FRQ & READER SCORING RUBRIC
// ============================================================================
#block(width: 100%, fill: primary-navy, inset: (x: 10pt, y: 7pt), radius: 4pt)[
  #text(font: "Inter", weight: "bold", size: 11pt, fill: white)[TIMED BC DIAGNOSTIC SYNTHESIS FRQ (15 MINUTES • 9 POINTS)]
]
#v(4pt)

#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 9pt, radius: 5pt)[
  *Prompt:* Consider the power series $f(x) = sum_(n=1)^infinity ((x - 1)^n) / (n dot 2^n)$ and the polar curve $r = 2 + 2 cos theta$.
  - *(a)* *(3 pts)* Find the radius of convergence $R$ and the exact interval of convergence of $f(x)$.
  - *(b)* *(2 pts)* Write the third-degree Taylor polynomial $P_3(x)$ for $f(x)$ about $x = 1$, and approximate $f(0)$.
  - *(c)* *(2 pts)* Use the Alternating Series Error Bound to show that $|f(0) - P_3(0)| <= 1 / 64$.
  - *(d)* *(2 pts)* Set up, but do not evaluate, an integral for the area inside one full loop of the cardioid $r = 2 + 2 cos theta$.
]

#v(8pt)
#text(font: "Inter", weight: "bold", size: 10pt, fill: primary-navy)[OFFICIAL-STYLE READER SCORING RUBRIC (9 POINTS)]
#v(3pt)

#table(
  columns: (0.5fr, 4.7fr, 0.8fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(text(fill: white, weight: "bold")[Part], text(fill: white, weight: "bold")[Scoring Criteria & Complete Solution], text(fill: white, weight: "bold")[Points]),
  [*(a)*], [Ratio Test: $|x - 1|/2 < 1 arrow.r.double boxed(R = 2)$. At $x = -1$: $sum (-1)^n / n$ converges (AST); at $x = 3$: $sum 1/n$ diverges (harmonic). Interval: $boxed([-1, 3))$.], [*3 pts*],
  [*(b)*], [$P_3(x) = boxed((x - 1)/2 - (x - 1)^2/8 + (x - 1)^3/24)$; at $x = 0$, $P_3(0) = -1/2 - 1/8 - 1/24 = boxed(-2 / 3)$.], [*2 pts*],
  [*(c)*], [At $x = 0$, series is alternating with $b_n = 1/(n dot 2^n)$; $|f(0) - P_3(0)| <= b_4 = 1 / (4 dot 2^4) = boxed(1 / 64)$.], [*2 pts*],
  [*(d)*], [Cardioid traces full loop on $[0, 2 pi]$: $boxed(A = 1/2 integral_0^(2 pi) (2 + 2 cos theta)^2 d theta)$.], [*2 pts*]
)
