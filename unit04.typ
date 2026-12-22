#set page(
  paper: "us-letter",
  margin: (top: 0.85in, bottom: 0.85in, left: 0.85in, right: 0.85in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: luma(110))
      *AP Physics C: Mechanics Mastery Vault* #h(1fr) Unit 04: Linear Momentum & Collisions
      #v(-6pt)
      #line(length: 100%, stroke: 0.5pt + luma(200))
    ]
  },
  footer: context {
    set text(size: 8.5pt, fill: luma(110))
    line(length: 100%, stroke: 0.5pt + luma(200))
    v(-4pt)
    [SI Metric Standard Edition #h(1fr) Page #counter(page).display("1 of 1", both: true)]
  }
)

#set text(font: "New Computer Modern", size: 10.5pt, fill: rgb("#1a1a1a"))
#set par(justify: true, leading: 0.65em)
#set heading(numbering: "1.1")

// --- Reusable Styled Components ---
#let formula-box(title, body) = {
  block(
    width: 100%,
    fill: rgb("#f4f7fa"),
    stroke: (left: 3pt + rgb("#1d4ed8"), top: 0.5pt + rgb("#cbd5e1"), right: 0.5pt + rgb("#cbd5e1"), bottom: 0.5pt + rgb("#cbd5e1")),
    inset: 10pt,
    radius: (right: 4pt),
    breakable: false,
  )[
    #text(weight: "bold", size: 9.5pt, fill: rgb("#1e3a8a"))[#title]
    #v(2pt)
    #body
  ]
}

#let side-note(title, body) = {
  block(
    width: 100%,
    fill: rgb("#fefce8"),
    stroke: (left: 3pt + rgb("#ca8a04"), top: 0.5pt + rgb("#fef08a"), right: 0.5pt + rgb("#fef08a"), bottom: 0.5pt + rgb("#fef08a")),
    inset: 9pt,
    radius: (right: 4pt),
    breakable: false,
  )[
    #text(weight: "bold", size: 9pt, fill: rgb("#854d0e"))[#title]
    #v(2pt)
    #text(size: 9.5pt)[#body]
  ]
}

#let ap-tip(body) = {
  block(
    width: 100%,
    fill: rgb("#f0fdf4"),
    stroke: 0.75pt + rgb("#16a34a"),
    inset: 9pt,
    radius: 4pt,
    breakable: false,
  )[
    #text(weight: "bold", size: 9.5pt, fill: rgb("#15803d"))[AP Exam Strategy: ]
    #text(size: 9.5pt)[#body]
  ]
}

// --- Title Banner ---
#block(
  width: 100%,
  fill: rgb("#0f172a"),
  inset: 16pt,
  radius: 5pt,
)[
  #text(fill: rgb("#93c5fd"), size: 9pt, weight: "bold", tracking: 1pt)[AP PHYSICS C: MECHANICS — CORE CURRICULUM]
  #v(2pt)
  #text(fill: white, size: 20pt, weight: "bold")[Unit 04: Linear Momentum & Collisions]
  #v(2pt)
  #text(fill: rgb("#cbd5e1"), size: 10pt)[Impulse-Momentum Calculus, 1D/2D Conservation Laws, and Center-of-Mass Dynamics]
]

#v(8pt)

= Center of Mass ($"CM"$)

For a system of discrete particles or a continuous rigid body, the center of mass is the mass-weighted average position that translates as if all external forces acted directly upon it.

== Discrete vs. Continuous Mass Distributions

#formula-box("Center of Mass Position Vector")[
  *Discrete System ($N$ particles):*
  $ arrow(r)_("cm") = (sum_(i=1)^N m_i arrow(r)_i) / (sum_(i=1)^N m_i) = 1/M sum_(i=1)^N m_i arrow(r)_i $

  *Continuous Body (Differential Mass Element $d m$):*
  $ x_("cm") = 1/M integral x \, d m, quad y_("cm") = 1/M integral y \, d m, quad z_("cm") = 1/M integral z \, d m $
]

To evaluate $integral x \, d m$, express $d m$ in terms of spatial coordinates using the appropriate mass density:
- *Linear mass density ($lambda$, in $"kg/m"$):* $d m = lambda(x) \, d x$
- *Surface mass density ($sigma$, in $"kg/m"^2$):* $d m = sigma \, d A$
- *Volumetric mass density ($rho$, in $"kg/m"^3$):* $d m = rho \, d V$

== Dynamics of the Center of Mass
Differentiating $M arrow(r)_("cm") = sum m_i arrow(r)_i$ with respect to time yields the system's total linear momentum and Newton's Second Law for a multi-particle system:

$ arrow(P)_("sys") = sum_(i=1)^N m_i arrow(v)_i = M arrow(v)_("cm") $
$ sum arrow(F)_("ext") = (d arrow(P)_("sys")) / (d t) = M arrow(a)_("cm") $

#ap-tip[
  Internal forces between particles inside a closed system cancel in action-reaction pairs. If $sum arrow(F)_("ext") = 0$, the velocity of the center of mass ($arrow(v)_("cm")$) remains strictly constant—even if components of the system explode, collide, or shift internally.
]

#pagebreak()

= Impulse and Linear Momentum

Newton's Second Law in its fundamental calculus form states that the net external force equals the time rate of change of linear momentum: $arrow(F)_("net") = (d arrow(p)) / (d t)$.

== The Impulse-Momentum Theorem

#formula-box("Impulse-Momentum Theorem")[
  $ arrow(J) = integral_(t_1)^(t_2) arrow(F)_("net")(t) \, d t = Delta arrow(p) = arrow(p)_f - arrow(p)_i = m arrow(v)_f - m arrow(v)_i $
  - *SI Units:* $"N" dot "s"$ or $"kg" dot "m/s"$ (vector quantity).
  - *Graphical Interpretation:* $arrow(J)$ equals the signed area under a Force vs. Time ($F(t)$) curve.
  - *Average Force:* $arrow(F)_("avg") = (arrow(J)) / (Delta t) = (Delta arrow(p)) / (Delta t)$
]

#side-note("Imperial Intuition Note: Force & Impulse")[
  In standard SI units, a $1500 "kg"$ vehicle decelerating by $10 "m/s"$ experiences an impulse magnitude of $15,000 "N" dot "s"$. In US Customary units, mass is measured in *slugs* ($1 "slug" approx 14.59 "kg"$) and impulse in $"lbf" dot "s"$ ($1 "lbf" dot "s" approx 4.448 "N" dot "s"$). Always convert Imperial inputs to SI kilograms, meters, and seconds before applying calculus derivations.
]

== Worked Calculus Example: Time-Varying Impact Force
*Problem:* A $0.40 "kg"$ ball moving at $v_i = -15 "m/s"$ is struck by a bat over $Delta t = 0.020 "s"$, experiencing a force $F(t) = A sin((pi t) / (0.020))$ in the $+x$-direction, where $A = 800 "N"$. Find the impulse delivered and the ball's final velocity.

*Solution:*
1. *Integrate $F(t)$ over the contact interval:*
   $ J_x = integral_(0)^(0.020) 800 sin((pi t) / (0.020)) \, d t = 800 [ -(0.020) / pi cos((pi t) / (0.020)) ]_0^(0.020) $
   $ J_x = -(16) / pi (cos(pi) - cos(0)) = -(16) / pi (-1 - 1) = (32) / pi "N" dot "s" approx +10.19 "N" dot "s" $

2. *Apply Impulse-Momentum Theorem ($J_x = m v_f - m v_i$):*
   $ 10.19 = (0.40) v_f - (0.40)(-15) = 0.40 v_f + 6.0 $
   $ v_f = (10.19 - 6.0) / (0.40) = +10.47 "m/s" $

#pagebreak()

= Conservation of Linear Momentum & Collisions

When the net external impulse on a system is zero ($sum arrow(F)_("ext") = 0$), total linear momentum is conserved along each independent coordinate axis:

$ sum arrow(p)_i = sum arrow(p)_f quad arrow.r.double.long quad cases(sum p_(x,i) = sum p_(x,f), sum p_(y,i) = sum p_(y,f)) $

== Classification of Collisions

#table(
  columns: (1.3fr, 1.1fr, 1.1fr, 1.8fr),
  inset: 8pt,
  align: left,
  fill: (col, row) => if row == 0 { rgb("#1e3a8a") } else if calc.odd(row) { rgb("#f8fafc") } else { white },
  stroke: 0.5pt + rgb("#cbd5e1"),
  [#text(fill: white, weight: "bold")[Collision Type]],
  [#text(fill: white, weight: "bold")[Momentum ($arrow(p)$)]],
  [#text(fill: white, weight: "bold")[Kinetic Energy ($K$)]],
  [#text(fill: white, weight: "bold")[Key Governing Equations]],

  [*Elastic*],
  [Conserved],
  [Conserved ($Delta K = 0$)],
  [$m_1 v_(1i) + m_2 v_(2i) = m_1 v_(1f) + m_2 v_(2f)$ \ $v_(1i) - v_(2i) = -(v_(1f) - v_(2f))$ (1D relative velocity)],

  [*Inelastic*],
  [Conserved],
  [Not conserved ($Delta K < 0$)],
  [$m_1 arrow(v)_(1i) + m_2 arrow(v)_(2i) = m_1 arrow(v)_(1f) + m_2 arrow(v)_(2f)$ \ Energy lost to heat, sound, or deformation],

  [*Perfectly Inelastic*],
  [Conserved],
  [Maximum $K$ lost],
  [$m_1 arrow(v)_(1i) + m_2 arrow(v)_(2i) = (m_1 + m_2) arrow(v)_f$ \ Objects stick together ($arrow(v)_(1f) = arrow(v)_(2f) = arrow(v)_f$)],

  [*Explosion / Recoil*],
  [Conserved],
  [Increases ($Delta K > 0$)],
  [$0 = m_1 arrow(v)_(1f) + m_2 arrow(v)_(2f)$ (if initially at rest) \ Internal chemical/spring energy converts to $K$],
)

#v(6pt)

== 2D Oblique Collisions (Glancing Impacts)
For two-dimensional collisions in the $x y$-plane, momentum conservation must be decomposed into orthogonal scalar equations:
1. *Along the $x$-axis:* $m_1 v_(1i) cos theta_(1i) + m_2 v_(2i) cos theta_(2i) = m_1 v_(1f) cos theta_(1f) + m_2 v_(2f) cos theta_(2f)$
2. *Along the $y$-axis:* $m_1 v_(1i) sin theta_(1i) + m_2 v_(2i) sin theta_(2i) = m_1 v_(1f) sin theta_(1f) + m_2 v_(2f) sin theta_(2f)$

#ap-tip[
  Never apply conservation of mechanical energy *during* an inelastic impact (such as a ballistic pendulum). Break multi-stage problems into distinct phases:
  - *Phase 1 (Impact):* Apply conservation of momentum ($m v_0 = (m + M) v_f$).
  - *Phase 2 (Post-Impact Swing/Slide):* Apply conservation of energy ($1/2 (m + M) v_f^2 = (m + M) g h$) or kinematics.
]
Add a 4th page with 2–3 AP-level calculus FRQ practice problems (including continuous rod \(\text{CM}\) integration and a ballistic pendulum)

#pagebreak()

#set par(leading: 0.55em)
#show heading.where(level: 2): set block(above: 8pt, below: 4pt)

= AP Calculus FRQ Practice & Scoring Guide

== FRQ 1: Non-Uniform Rod Center of Mass (Continuous Integration)
*Prompt:* A thin, non-uniform rod of length $L = 2.0 "m"$ lies along the $x$-axis from $x = 0$ to $x = L$. Its linear mass density varies with position according to $lambda(x) = lambda_0 (1 + (3 x^2) / L^2)$, where $lambda_0 = 0.50 "kg/m"$.
- *(a)* Derive an expression for the total mass $M$ of the rod in terms of $lambda_0$ and $L$, then compute its numerical value.
- *(b)* Derive the $x$-coordinate of the rod's center of mass $x_("cm")$ in terms of $L$, then compute its numerical position.

#block(
  width: 100%,
  fill: rgb("#f4f7fa"),
  stroke: (left: 3pt + rgb("#1d4ed8"), top: 0.5pt + rgb("#cbd5e1"), right: 0.5pt + rgb("#cbd5e1"), bottom: 0.5pt + rgb("#cbd5e1")),
  inset: 7pt,
  radius: (right: 4pt),
  breakable: false,
)[
  #text(weight: "bold", size: 9.5pt, fill: rgb("#1e3a8a"))[FRQ 1 Complete Solution & Rubric Breakdown]
  #v(2pt)
  *(a) Total Mass Integration (3 Points):* Set $d m = lambda(x) \, d x = lambda_0 (1 + (3 x^2) / L^2) d x$:
  $ M = integral_0^L lambda_0 (1 + (3 x^2) / L^2) d x = lambda_0 [ x + x^3 / L^2 ]_0^L = 2 lambda_0 L = 2 (0.50 "kg/m")(2.0 "m") = 2.0 "kg" $
  *(b) Center of Mass Position (4 Points):* Apply $x_("cm") = 1 / M integral_0^L x \, d m$:
  $ x_("cm") = 1 / (2 lambda_0 L) integral_0^L x dot lambda_0 (1 + (3 x^2) / L^2) d x = 1 / (2 L) [ x^2 / 2 + (3 x^4) / (4 L^2) ]_0^L = 1 / (2 L) ((5 L^2) / 4) = 5 / 8 L = 1.25 "m" $
]

== FRQ 2: Multi-Stage Inelastic Collision & Spring Compression
*Prompt:* A dart of mass $m = 0.10 "kg"$ traveling horizontally at $v_0 = 40 "m/s"$ embeds itself into a stationary wooden block of mass $M = 1.90 "kg"$ resting on a frictionless track. The combined system then compresses an ideal horizontal spring ($k = 200 "N/m"$).
- *(a)* Calculate the speed $v_f$ of the block-dart system immediately after impact.
- *(b)* Calculate the fraction of initial kinetic energy lost during the collision.
- *(c)* Determine the maximum compression $Delta x_("max")$ of the spring.

#block(
  width: 100%,
  fill: rgb("#f4f7fa"),
  stroke: (left: 3pt + rgb("#1d4ed8"), top: 0.5pt + rgb("#cbd5e1"), right: 0.5pt + rgb("#cbd5e1"), bottom: 0.5pt + rgb("#cbd5e1")),
  inset: 7pt,
  radius: (right: 4pt),
  breakable: false,
)[
  #text(weight: "bold", size: 9.5pt, fill: rgb("#1e3a8a"))[FRQ 2 Complete Solution & Rubric Breakdown]
  #v(2pt)
  *(a) Phase 1 — Perfectly Inelastic Impact (2 Points):* Conserve linear momentum during impact:
  $ m v_0 = (m + M) v_f arrow.r.double v_f = (m v_0) / (m + M) = ((0.10 "kg")(40 "m/s")) / (0.10 "kg" + 1.90 "kg") = 2.0 "m/s" $
  *(b) Kinetic Energy Dissipation (2 Points):* $K_i = 1 / 2 (0.10)(40)^2 = 80 "J"$, $K_f = 1 / 2 (2.00)(2.0)^2 = 4.0 "J"$:
  $ "Fraction Lost" = (K_i - K_f) / K_i = (80 - 4.0) / 80 = 76 / 80 = 0.95 quad (95% "dissipated") $
  *(c) Phase 2 — Post-Impact Elastic Spring Compression (3 Points):* Conserve mechanical energy ($K_f = U_(s,max)$):
  $ 1 / 2 (m + M) v_f^2 = 1 / 2 k (Delta x_("max"))^2 arrow.r.double Delta x_("max") = v_f sqrt((m + M) / k) = (2.0 "m/s") sqrt((2.00 "kg") / (200 "N/m")) = 0.20 "m" $
]

#v(4pt)
#block(
  width: 100%,
  fill: rgb("#f0fdf4"),
  stroke: 0.75pt + rgb("#16a34a"),
  inset: 7pt,
  radius: 4pt,
  breakable: false,
)[
  #text(weight: "bold", size: 9pt, fill: rgb("#15803d"))[AP Exam Strategy: ]
  #text(size: 9pt)[On FRQ 1, check physical intuition: because density increases toward $x = L$, $x_("cm")$ must lie strictly past the midpoint ($0.5 L$). Getting $0.625 L$ ($1.25 "m"$) confirms your limits and algebra are sound.]
]