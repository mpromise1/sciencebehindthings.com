// ============================================================================
// FREE $0 LEAD MAGNET — AP CALCULUS AB EXAM SURVIVAL KIT
// File: 00_FREE_Calc_AB_Survival_Kit.typ
// ============================================================================

#set page(paper: "us-letter", margin: (top: 0.55in, bottom: 0.55in, left: 0.6in, right: 0.6in))
#set text(font: ("Inter", "Helvetica Neue", "Arial"), size: 9.2pt, fill: rgb("#1E293B"))
#set par(leading: 0.52em, justify: false)
#set block(spacing: 6pt)

#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")
#let boxed(..args)  = box(stroke: 0.75pt, inset: 3pt, baseline: 25%, fill: white)[$#args.pos().join(", ")$]

// ============================================================================
// PAGE 1: FREE AP CALCULUS AB SURVIVAL KIT COVER & TOP 7 SCORE KILLERS
// ============================================================================
#block(width: 100%, fill: primary-navy, inset: 18pt, radius: 7pt)[
  #text(font: "Inter", weight: "bold", size: 9.5pt, fill: rgb("#FBBF24"), tracking: 1.4pt)[
    FREE 2027 EXAM SURVIVAL KIT  •  SCIENCE BEHIND THINGS
  ]
  #v(4pt)
  #text(font: "Inter", weight: "black", size: 25pt, fill: white, hyphenate: false)[
    AP CALCULUS AB SURVIVAL KIT
  ]
  #v(2pt)
  #text(size: 10.5pt, fill: rgb("#E2E8F0"))[
    Top 7 AP Reader Score Killers + Timed Synthesis FRQ + Official-Style Scoring Rubric
  ]
]

#v(8pt)
#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy)[
  TOP 7 AP CALCULUS AB EXAM SCORE KILLERS (AND HOW TO FIX THEM)
]
#v(4pt)

#table(
  columns: (0.4fr, 2.2fr, 3.4fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(text(fill: white, weight: "bold")[\#], text(fill: white, weight: "bold")[Score Killer], text(fill: white, weight: "bold")[First-Principles Fix]),
  [*1*], [Writing $= 0/0$ on Limits / L'Hopital], [Show $lim "num" = 0$ and $lim "den" = 0$ separately to avoid linkage penalties.],
  [*2*], [Unlabeled `+ / -` Sign Charts], [Sign charts earn 0 points; write *"because $f'(x)$ changes sign from $+$ to $-$."*],
  [*3*], [Forgetting Endpoints in Absolute Extrema], [Always evaluate $f(x)$ at *both* endpoints AND critical points in a Candidates table.],
  [*4*], [Plugging Snapshot Numbers Before $d/(d t)$], [In Related Rates, differentiate first and substitute instantaneous values second.],
  [*5*], [Mismatched Limits in Definite $u$-Sub], [Convert $x$-limits $a, b$ into $u$-limits $u(a), u(b)$ immediately upon substituting.],
  [*6*], [Using $(R - r)^2$ Instead of $(R^2 - r^2)$], [Washer area is outer disk minus inner hole: $pi ([R(x)]^2 - [r(x)]^2)$.],
  [*7*], [Omitting Separation or $+ C$ on ODEs], [Separate $y d y$ and $x d x$ first (0/5 points otherwise) and solve for $+ C$ immediately.]
)

#v(8pt)
#block(width: 100%, fill: rgb("#FFFBEB"), stroke: (left: 4pt + accent-gold, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray), inset: 10pt, radius: 4pt)[
  #text(weight: "bold", size: 10pt, fill: primary-navy)[VIP Student Upgrade Pass: Save \$50 on the Complete 8-Unit AB Vault!]
  #v(2pt)
  Want all *8 Units, 32 Timed FRQs (480 Rubric Points), and 2 Full-Length Practice Exams*? Visit *sciencebehindthings.com* and enter coupon code *VIP50* at checkout for *\$50 off* the Ultimate AP Calculus AB System!
]

#pagebreak()

// ============================================================================
// PAGE 2: TIMED DIAGNOSTIC SYNTHESIS FRQ & READER SCORING RUBRIC
// ============================================================================
#block(width: 100%, fill: primary-navy, inset: (x: 10pt, y: 7pt), radius: 4pt)[
  #text(font: "Inter", weight: "bold", size: 11pt, fill: white)[TIMED DIAGNOSTIC SYNTHESIS FRQ (15 MINUTES • 9 POINTS)]
]
#v(4pt)

#block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 9pt, radius: 5pt)[
  *Prompt:* Let $f$ be a twice-differentiable function defined on $[0, 4]$ with $f(0) = 2$, $f'(0) = 3$, and $f''(x) = -2 e^(-x)$ for all $x >= 0$.
  - *(a)* *(2 pts)* Write the equation of the line tangent to $y = f(x)$ at $x = 0$, and use it to approximate $f(0.2)$. Is this an overestimate or underestimate? Justify.
  - *(b)* *(3 pts)* Find $f'(x)$ and $f(x)$ explicitly by integrating $f''(x)$ twice with the given initial conditions.
  - *(c)* *(2 pts)* Evaluate $lim_(x arrow.r 0) (f(x) - 3 x - 2) / x^2$ using L'Hopital's Rule.
  - *(d)* *(2 pts)* Set up, but do not evaluate, an integral for the volume when the region under $y = f(x)$ on $[0, 2]$ is revolved around $y = -1$.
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
  [*(a)*], [Tangent: $y = 2 + 3 x arrow.r.double f(0.2) approx boxed(2.6)$. Since $f''(x) = -2 e^(-x) < 0$, $f$ is concave down, so $2.6$ is an *overestimate*.], [*2 pts*],
  [*(b)*], [$f'(x) = 2 e^(-x) + C_1$; $f'(0) = 3 arrow.r.double C_1 = 1$. Integrate again: $f(x) = -2 e^(-x) + x + C_2$; $f(0) = 2 arrow.r.double C_2 = 4 arrow.r.double boxed(f(x) = 4 + x - 2 e^(-x))$.], [*3 pts*],
  [*(c)*], [$lim_(x arrow.r 0) (f(x) - 3 x - 2) = 0$ and $lim_(x arrow.r 0) x^2 = 0$. L'Hopital twice: $lim_(x arrow.r 0) (f'(x) - 3)/(2 x) = lim_(x arrow.r 0) (f''(x))/2 = (-2)/2 = boxed(-1)$.], [*2 pts*],
  [*(d)*], [Disk around $y = -1$ ($R(x) = f(x) + 1$): $boxed(V = pi integral_0^2 (5 + x - 2 e^(-x))^2 d x)$.], [*2 pts*]
)
