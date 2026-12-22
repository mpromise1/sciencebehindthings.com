// ============================================================================
// AP PHYSICS C: MECHANICS — SEMESTER 1 BUNDLE (UNITS 01–04)
// Front Matter (Pages 1–2): Semester 1 Cover, TOC & Translational Formula Sheet
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Semester 1 Mastery Bundle* #h(1fr) *Units 01–04 • Translational Mechanics*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Semester 1 • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 7pt)

// --- Color Palette & Helpers ---
#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")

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

// ============================================================================
// PAGE 1: SEMESTER 1 BUNDLE COVER PAGE
// ============================================================================
#v(1.0em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS
]
#v(0.3em)
#text(font: "Inter", weight: "black", size: 28pt, fill: primary-navy, hyphenate: false)[
  SEMESTER 1 MASTERY BUNDLE
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12.5pt, fill: rgb("#475569"))[
  Units 01–04: Calculus Kinematics, Newton's Laws, Work-Energy & Linear Momentum
]
#v(0.7em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(1.1em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 11pt,
      radius: 5pt,
      align(center)[
        #text(size: 19pt, weight: "bold", fill: accent-gold)[Units 01–04] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[60–75% of AP Exam] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Complete first-semester translational mechanics foundation]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 11pt,
      radius: 5pt,
      align(center)[
        #text(size: 19pt, weight: "bold", fill: accent-gold)[83 Pages] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[First-Principles System] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Decision flowcharts, word-problem decoders & calculus proofs]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 11pt,
      radius: 5pt,
      align(center)[
        #text(size: 19pt, weight: "bold", fill: accent-gold)[16 FRQs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[240 Rubric Points] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[4 timed 15-point AP-style FRQs & grading keys per unit]
      ]
    )
  ]
)

#v(1.2em)

#text(font: "Inter", weight: "bold", size: 11.5pt, fill: primary-navy, tracking: 0.6pt)[
  INCLUDED MODULES & PAGE MAP
]
#v(0.5em)

#let toc-item(unit, title, desc, pages) = {
  grid(
    columns: (1fr, auto),
    gutter: 12pt,
    [
      #text(font: "Inter", weight: "bold", size: 10.5pt, fill: primary-navy)[#unit: #title] \
      #text(size: 9.2pt, fill: rgb("#475569"))[#desc]
    ],
    align(right + top)[
      #text(font: "Inter", weight: "bold", size: 9.2pt, fill: accent-gold)[#pages]
    ]
  )
  v(0.55em)
}

#toc-item(
  "Front Matter",
  "Semester 1 Bundle Overview & Translational Formula Sheet",
  "Curriculum Weightings, Study Protocol & Units 01–04 Calculus Reference",
  "Pages 1–2"
)
#toc-item(
  "Unit 01",
  "Kinematics Mastery Vault (10–15% Exam Weight)",
  "Calculus Derivatives/Integrals, Variable a(t) & a(x), Motion Graphs, 2D Projectiles & Relative Velocity",
  "20 Pages • 4 FRQs"
)
#toc-item(
  "Unit 02",
  "Force & Translational Dynamics Vault (20–25% Exam Weight)",
  "FBD Grading Rules, Coupled Pulleys, Friction Thresholds, Linear/Quadratic Drag ODEs & Circular Dynamics",
  "21 Pages • 4 FRQs"
)
#toc-item(
  "Unit 03",
  "Work, Energy & Power Mastery Vault (15–25% Exam Weight)",
  "Line Integrals, Potential Energy Curves U(x), Conservative Force Tests, Power Calculus & Non-Linear Springs",
  "20 Pages • 4 FRQs"
)
#toc-item(
  "Unit 04",
  "Linear Momentum & Center of Mass Vault (10–20% Exam Weight)",
  "Continuous Center-of-Mass Integrals, Impulse-Momentum, 1D/2D Collisions, Ballistic Pendulums & Variable Mass",
  "20 Pages • 4 FRQs"
)

#v(1fr)

#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 4pt + accent-gold, rest: 0.5pt + border-gray),
  inset: 11pt,
  radius: (right: 4pt),
  [
    #text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[
      SEMESTER 1 EXAM EXECUTION STRATEGY
    ]
    #v(3pt)
    - *Always check whether acceleration or force is constant* before using algebraic formulas—whenever $t$, $x$, or $v$ appears inside $a$ or $F$, switch immediately to calculus.
    - *Separate multi-stage collision problems* into distinct phases: conserve *momentum* during instantaneous impacts, then apply *work-energy* before and after.
    - *Published by Promise Media and Education, LLC* • `sciencebehindthings.com` • Licensed for individual student and classroom print use.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: SEMESTER 1 MASTER FORMULA REFERENCE SHEET (UNITS 01–04)
// ============================================================================
#section-banner("SEMESTER 1 REFERENCE", "Translational Mechanics & Calculus Formula Sheet (Units 01–04)", "Tear-out equation summary for Kinematics, Forces, Drag ODEs, Work-Energy & Momentum.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Kinematics & Vector Calculus (Unit 01)]
        #v(3pt)
        - *Instantaneous Definitions:*
          $ arrow(v) = (d arrow(r))/(d t), quad arrow(a) = (d arrow(v))/(d t) = (d^2 arrow(r))/(d t^2) $
        - *General Integration (Variable Acceleration):*
          $ Delta x = integral_(t_1)^(t_2) v(t) d t, quad Delta v = integral_(t_1)^(t_2) a(t) d t $
        - *Chain-Rule Acceleration ($a(x)$):*
          $ a = v (d v)/(d x) arrow.r.double integral_(v_0)^v v' d v' = integral_(x_0)^x a(x') d x' $
        - *Constant Acceleration (Big Four):*
          $ v = v_0 + a t, quad x = x_0 + v_0 t + 1/2 a t^2 $
          $ v^2 = v_0^2 + 2 a Delta x, quad Delta x = 1/2 (v_0 + v) t $
        - *2D Projectile ($g = 9.81 "m/s"^2$ downward):*
          $ x(t) = (v_0 cos theta) t, quad y(t) = y_0 + (v_0 sin theta) t - 1/2 g t^2 $
        - *Uniform Circular Motion:*
          $ a_c = v^2 / r = omega^2 r, quad T = (2 pi r) / v = (2 pi) / omega $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[3. Work, Energy & Power (Unit 03)]
        #v(3pt)
        - *Work Line Integral & Work-Energy Theorem:*
          $ W = integral_(arrow(r)_1)^(arrow(r)_2) arrow(F) dot d arrow(r), quad W_"net" = Delta K = 1/2 m v_f^2 - 1/2 m v_i^2 $
        - *Potential Energy & Force Gradient:*
          $ Delta U = -W_c = -integral_(x_1)^(x_2) F_x(x) d x arrow.r.double F_x = -(d U)/(d x) $
        - *Equilibrium Stability:*
          - Stable: $(d U)/(d x) = 0$ and $(d^2 U)/(d x^2) > 0$ (local min)
          - Unstable: $(d U)/(d x) = 0$ and $(d^2 U)/(d x^2) < 0$ (local max)
        - *Standard Potential Energies:*
          $ U_g = m g y quad ("near surface"), quad U_s = 1/2 k x^2 $
        - *Non-Conservative Energy Balance:*
          $ K_i + U_i + W_"nc" = K_f + U_f $
        - *Instantaneous & Average Power:*
          $ P = (d W)/(d t) = arrow(F) dot arrow(v) = F v cos theta, quad P_"avg" = (Delta W)/(Delta t) $
      ]
    )
  ],
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Forces & Resistive Drag ODEs (Unit 02)]
        #v(3pt)
        - *Newton's 2nd Law (General & Constant Mass):*
          $ sum arrow(F) = (d arrow(p))/(d t) = m arrow(a) $
        - *Dry Friction Laws:*
          $ f_s <= mu_s N quad ("static"), quad f_k = mu_k N quad ("kinetic") $
        - *Linear Drag ($arrow(F)_d = -b arrow(v)$) Falling from Rest:*
          $ m (d v)/(d t) = m g - b v arrow.r.double v_T = (m g) / b $
          $ v(t) = v_T (1 - e^(-(b / m) t)), quad a(t) = g e^(-(b / m) t) $
- Quadratic Drag ($F_d = c v^2$) Falling:
$ m (d v)/(d t) = m g - c v^2 arrow.r.double v_T = sqrt((m g) / c) $
- Banked Curve & Conical Pendulum:
$ tan theta = v^2 / (r g) arrow.r.double v_"ideal" = sqrt(r g tan theta) $
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 8pt,
radius: 4pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.5pt)[4. Linear Momentum & Center of Mass (Unit 04)]
#v(3pt)
- Center of Mass (Discrete & Continuous):
$ arrow(r)"cm" = (sum m_i arrow(r)i) / M"tot", quad x"cm" = 1 / M_"tot" integral x d m $
$ sum arrow(F)"ext" = M"tot" arrow(a)"cm" $
- Impulse-Momentum Theorem:
$ arrow(J) = integral(t_1)^(t_2) arrow(F)"net"(t) d t = Delta arrow(p) = m arrow(v)f - m arrow(v)i $
- *Conservation of Momentum ($sum arrow(F)"ext" = 0$):*
$ m_1 arrow(v)(1 i) + m_2 arrow(v)(2 i) = m_1 arrow(v)(1 f) + m_2 arrow(v)(2 f) $
- 1D Elastic Collision ($K$ & $p$ Conserved):
$ v_(1 i) - v_(2 i) = -(v_(1 f) - v_(2 f)) $
$ v_(1 f) = ((m_1 - m_2)/(m_1 + m_2)) v_(1 i) + ((2 m_2)/(m_1 + m_2)) v_(2 i) $
]
)
]
)