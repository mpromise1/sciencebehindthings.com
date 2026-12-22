// ============================================================================
// AP PHYSICS C: MECHANICS — COMPLETE 7-UNIT MASTER VAULT
// Front Matter (Pages 1–4): Flagship Cover, Master TOC & Formula Reference Sheet
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Complete Master Vault* #h(1fr) *Curriculum Roadmap & Formula Reference*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Front Matter • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Helvetica Neue", "Arial"),
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 7pt)

// --- Color Palette ---
#let navy = rgb("#0F172A")
#let slate-dark = rgb("#1E293B")
#let slate-muted = rgb("#475569")
#let accent-blue = rgb("#1D4ED8")
#let accent-light = rgb("#EFF6FF")
#let border-gray = rgb("#CBD5E1")
#let warn-amber = rgb("#B45309")
#let warn-bg = rgb("#FFFBEB")

// --- Reusable Helper Functions ---
#let section-banner(num, title, subtitle) = {
  block(
    width: 100%,
    fill: navy,
    inset: (x: 12pt, y: 8pt),
    radius: 4pt,
    breakable: false,
    [
      #text(fill: rgb("#93C5FD"), size: 8.5pt, weight: "bold")[#num]
      #v(-3pt)
      #text(fill: white, size: 13.5pt, weight: "bold")[#title]
      #if subtitle != "" [
        #v(-2pt)
        #text(fill: rgb("#E2E8F0"), size: 8.5pt)[#subtitle]
      ]
    ]
  )
  v(4pt)
}

#let callout(title, body, bg: accent-light, border: accent-blue) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3.5pt + border, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
    inset: 8.5pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(weight: "bold", fill: border, size: 9pt)[#title]
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: MASTER COVER PAGE
// ============================================================================
#align(center)[
  #v(0.55in)
  #block(
    fill: accent-light,
    stroke: 1.2pt + accent-blue,
    inset: (x: 16pt, y: 6pt),
    radius: 20pt,
    text(fill: accent-blue, weight: "bold", size: 9.5pt)[COMPLETE 7-UNIT CURRICULUM • AP PHYSICS C: MECHANICS]
  )
  #v(18pt)
  #text(size: 30pt, weight: "bold", fill: navy)[
    AP Physics C: Mechanics\
    The Complete Master Vault
  ]
  #v(10pt)
  #text(size: 12pt, fill: slate-muted)[
    Calculus-Based Classical Mechanics: First-Principles Derivations,\
    Decision Matrices, Word-Problem Decoders & 28 Timed AP-Style FRQs
  ]
  #v(24pt)
  #line(length: 45%, stroke: 2.2pt + accent-blue)
  #v(24pt)
]

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      fill: rgb("#F8FAFC"),
      stroke: 1pt + border-gray,
      inset: 12pt,
      radius: 6pt,
      align(center)[
        #text(size: 20pt, weight: "bold", fill: accent-blue)[7 Units] \
        #text(size: 8.5pt, weight: "bold", fill: navy)[100% CED Aligned] \
        #v(2pt)
        #text(size: 8pt, fill: slate-muted)[Complete coverage from 1D Kinematics through Orbital Gravitation]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: rgb("#F8FAFC"),
      stroke: 1pt + border-gray,
      inset: 12pt,
      radius: 6pt,
      align(center)[
        #text(size: 20pt, weight: "bold", fill: accent-blue)[140+ Pages] \
        #text(size: 8.5pt, weight: "bold", fill: navy)[Structured Mastery] \
        #v(2pt)
        #text(size: 8pt, fill: slate-muted)[20 pages per unit with worked calculus proofs & score-killer audits]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: rgb("#F8FAFC"),
      stroke: 1pt + border-gray,
      inset: 12pt,
      radius: 6pt,
      align(center)[
        #text(size: 20pt, weight: "bold", fill: accent-blue)[28 FRQs] \
        #text(size: 8.5pt, weight: "bold", fill: navy)[420 Rubric Points] \
        #v(2pt)
        #text(size: 8pt, fill: slate-muted)[4 timed 15-point AP-style problems & official rubrics per unit]
      ]
    )
  ]
)

#v(16pt)

#callout(
  [The First-Principles Mastery Architecture],
  [
    Every unit in this Master Vault follows a uniform 6-section engineering workflow designed to turn calculus fluency into automatic AP exam execution:
    1. *Master Decision Matrix:* Select the fastest conservation law, differential equation, or kinematic model on sight.
    2. *Hidden Clue Word-Problem Decoder:* Translate standard College Board phrasing into exact mathematical boundary conditions.
    3. *Calculus Derivations & Worked Proofs:* Step-by-step integrations, differential equations, and graphical analyses.
    4. *Top 7 Score Killers & Diagnostic Checklist:* Eliminate algebra, sign, vector, and unit traps before test day.
    5. *Timed AP-Style FRQs & Point-by-Point Rubrics:* Practice under real 15-minute exam pacing with complete grading keys.
  ]
)

#v(1fr)
#align(center)[
  #text(size: 9.5pt, weight: "bold", fill: navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8pt, fill: slate-muted)[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: MASTER TABLE OF CONTENTS & EXAM WEIGHTING ROADMAP
// ============================================================================
#section-banner("MASTER ROADMAP", "Complete Curriculum Table of Contents & Exam Weightings", "Structured 7-unit sequence aligned with the College Board AP Physics C: Mechanics framework.")

#table(
  columns: (0.7fr, 2.1fr, 1.0fr, 2.2fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Unit],
  text(fill: white, weight: "bold")[Unit Title & Module],
  text(fill: white, weight: "bold")[Exam Weight],
  text(fill: white, weight: "bold")[Core Calculus & Mechanics Focus],

  [*Unit 01*],
  [*Kinematics* \ (20 Pages • 4 FRQs)],
  [10–15%],
  [Calculus derivatives/integrals ($v = d x / d t$, $a = d v / d t$), non-constant $a(t)$, 2D projectile vectors, relative motion.],

  [*Unit 02*],
  [*Force & Translational Dynamics* \ (20 Pages • 4 FRQs)],
  [20–25%],
  [Free-body diagrams, Atwood & pulley constraints, resistive drag ($F_d = -b v$ ODEs & terminal speed), circular banking.],

  [*Unit 03*],
  [*Work, Energy & Power* \ (20 Pages • 4 FRQs)],
  [15–25%],
  [Line integrals $W = integral arrow(F) dot d arrow(r)$, conservative potential curves $F_x = -d U / d x$, non-conservative work, instantaneous power $P = arrow(F) dot arrow(v)$.],

  [*Unit 04*],
  [*Linear Momentum* \ (20 Pages • 4 FRQs)],
  [10–20%],
  [Center-of-mass integrals $x_"cm" = (1/M) integral x d m$, impulse $J = integral F d t$, 1D/2D elastic & inelastic collisions, zero-momentum frames.],

  [*Unit 05*],
  [*Torque & Rotational Dynamics* \ (20 Pages • 4 FRQs)],
  [10–15%],
  [Rotational inertia $I = integral r^2 d m$, Parallel-Axis Theorem, static equilibrium, rolling without slipping, angular momentum conservation.],

  [*Unit 06*],
  [*Simple Harmonic Motion* \ (20 Pages • 4 FRQs)],
  [10–15%],
  [Restoring ODEs $(d^2 q)/(d t^2) = -omega^2 q$, phase constants $phi$, series/parallel springs, simple, physical & torsional pendulums.],

  [*Unit 07*],
  [*Gravitation* \ (20 Pages • 4 FRQs)],
  [10–15%],
  [Universal gravitation, Gauss's Law & Shell Theorem $g(r)$, gravitational potential energy $U_g = -G M m / r$, escape speed, Kepler's 3 laws.]
)

#v(8pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [AP Physics C: Mechanics Exam Format],
      [
        - *Section I — Multiple Choice:* 40 Questions • 80 Minutes • 50% of Score (5 discrete & set-based conceptual/calculus questions).
        - *Section II — Free Response:* 4 Questions • 100 Minutes • 50% of Score (Mathematical Routines, Translation Between Representations, Experimental Design & Analysis, Qualitative/Quantitative Translation).
        - *Tools Allowed:* Graphing calculator permitted on *both* sections; official Equation Sheet provided.
      ]
    )
  ],
  [
    #callout(
      [Recommended 7-Week Mastery Pacing],
      [
        - *Weeks 1–2 (Units 01–02):* Master calculus kinematics and separable drag differential equations ($d v / d t = g - (b/m) v$).
        - *Weeks 3–4 (Units 03–04):* Drill potential energy wells ($U(x)$) and two-stage ballistic pendulum / collision sequences.
        - *Weeks 5–7 (Units 05–07):* Connect rotational dynamics, small-angle SHM linearizations, and orbital energy/angular momentum.
      ]
    )
  ]
)

#v(6pt)
#callout(
  [Unit System Standard Across All 7 Modules],
  [
    All derivations, worked examples, and FRQ rubrics operate strictly in *SI Metric Units* ($"m"$, $"kg"$, $"s"$, $"N"$, $"J"$, $"W"$, $"rad/s"$), with US Customary equivalents ($"ft/s"^2$, $"mph"$, $"lbf/in"$, $"miles"$) provided inside decoder notes for engineering intuition. Always set calculators to *Radian Mode* before evaluating trigonometric functions.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 3: MASTER FORMULA REFERENCE SHEET — PART I (UNITS 01–04)
// ============================================================================
#section-banner("FORMULA SHEET I", "Master Mechanics & Calculus Reference (Units 01–04)", "Kinematics, Newton's Laws, Drag ODEs, Work-Energy, and Linear Momentum.")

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
        #text(weight: "bold", fill: navy, size: 9.5pt)[1. Kinematics & Vector Calculus (Unit 01)]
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
        #text(weight: "bold", fill: navy, size: 9.5pt)[3. Work, Energy & Power (Unit 03)]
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
        #text(weight: "bold", fill: navy, size: 9.5pt)[2. Forces & Resistive Drag ODEs (Unit 02)]
        #v(3pt)
        - *Newton's 2nd Law (General & Constant Mass):*
          $ sum arrow(F) = (d arrow(p))/(d t) = m arrow(a) $
        - *Dry Friction Laws:*
          $ f_s <= mu_s N quad ("static"), quad f_k = mu_k N quad ("kinetic") $
        - *Linear Drag ($arrow(F)_d = -b arrow(v)$) Falling from Rest:*
          $ m (d v)/(d t) = m g - b v arrow.r.double v_T = (m g) / b $
          $ v(t) = v_T (1 - e^(-(b / m) t)), quad a(t) = g e^(-(b / m) t) $
        - *Quadratic Drag ($F_d = c v^2$) Falling:*
          $ m (d v)/(d t) = m g - c v^2 arrow.r.double v_T = sqrt((m g) / c) $
        - *Ideal Spring Hooke's Law:*
          $ arrow(F)_s = -k Delta arrow(x) $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: navy, size: 9.5pt)[4. Linear Momentum & Center of Mass (Unit 04)]
        #v(3pt)
        - *Center of Mass (Discrete & Continuous):*
          $ arrow(r)_"cm" = (sum m_i arrow(r)_i) / M_"tot", quad x_"cm" = 1 / M_"tot" integral x d m $
          $ sum arrow(F)_"ext" = M_"tot" arrow(a)_"cm" $
        - *Impulse-Momentum Theorem:*
          $ arrow(J) = integral_(t_1)^(t_2) arrow(F)_"net"(t) d t = Delta arrow(p) = m arrow(v)_f - m arrow(v)_i $
        - *Conservation of Momentum ($sum arrow(F)_"ext" = 0$):*
          $ m_1 arrow(v)_(1 i) + m_2 arrow(v)_(2 i) = m_1 arrow(v)_(1 f) + m_2 arrow(v)_(2 f) $
        - *1D Elastic Collision ($K$ & $p$ Conserved):*
          $ v_(1 i) - v_(2 i) = -(v_(1 f) - v_(2 f)) $
          $ v_(1 f) = ((m_1 - m_2)/(m_1 + m_2)) v_(1 i) + ((2 m_2)/(m_1 + m_2)) v_(2 i) $
      ]
    )
  ]
)

#pagebreak()

// ============================================================================
// PAGE 4: MASTER FORMULA REFERENCE SHEET — PART II (UNITS 05–07)
// ============================================================================
#section-banner("FORMULA SHEET II", "Master Rotational, SHM & Gravitation Reference (Units 05–07)", "Rotational Inertia, Rolling Dynamics, Oscillators, Universal Gravitation & Orbits.")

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
        #text(weight: "bold", fill: navy, size: 9.5pt)[5. Torque & Rotational Dynamics (Unit 05)]
        #v(3pt)
        - *Angular Kinematics & Tangential Links ($theta$ in rad):*
          $ s = r theta, quad v_t = r omega, quad a_t = r alpha, quad a_c = omega^2 r $
          $ omega = omega_0 + alpha t, quad theta = theta_0 + omega_0 t + 1/2 alpha t^2 $
        - *Torque & Rotational 2nd Law:*
          $ arrow(tau) = arrow(r) times arrow(F) quad (tau = r F sin phi), quad sum arrow(tau)_"ext" = I arrow(alpha) = (d arrow(L))/(d t) $
        - *Rotational Inertia & Parallel-Axis Theorem:*
          $ I = sum m_i r_i^2 = integral r^2 d m, quad I_"parallel" = I_"cm" + M d^2 $
        - *Rolling Without Slipping ($v_"cm" = omega R, a_"cm" = alpha R$):*
          $ K_"total" = K_"trans" + K_"rot" = 1/2 M v_"cm"^2 + 1/2 I_"cm" omega^2 $
        - *Angular Momentum (Point Particle & Rigid Body):*
          $ arrow(L) = arrow(r) times arrow(p) = m r v sin phi, quad arrow(L) = I arrow(omega) $
        - *Rotational Work & Power:*
          $ W_"rot" = integral_(theta_1)^(theta_2) tau d theta, quad P_"rot" = tau omega $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: navy, size: 9.5pt)[Common Moments of Inertia ($I_"cm"$)]
        #v(3pt)
        - *Thin Hoop / Hollow Cylinder:* $I_"cm" = M R^2$
        - *Uniform Solid Disk / Cylinder:* $I_"cm" = 1/2 M R^2$
        - *Uniform Solid Sphere:* $I_"cm" = 2/5 M R^2$
        - *Thin Spherical Shell:* $I_"cm" = 2/3 M R^2$
        - *Thin Rod (about center):* $I_"cm" = 1/12 M L^2$
        - *Thin Rod (about end):* $I_"end" = 1/3 M L^2$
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
        #text(weight: "bold", fill: navy, size: 9.5pt)[6. Simple Harmonic Motion (Unit 06)]
        #v(3pt)
        - *SHM Differential Equation & Solution:*
          $ (d^2 x)/(d t^2) = -omega^2 x arrow.r.double x(t) = A cos(omega t + phi) $
          $ v(t) = -A omega sin(omega t + phi), quad a(t) = -A omega^2 cos(omega t + phi) $
        - *Period, Frequency & Velocity-Position Link:*
          $ T = (2 pi) / omega = 1 / f, quad v(x) = plus.minus omega sqrt(A^2 - x^2) $
        - *Oscillator Frequencies:*
          - Mass-Spring: $omega = sqrt(k / m), quad T = 2 pi sqrt(m / k)$
          - Simple Pendulum: $omega = sqrt(g / L), quad T = 2 pi sqrt(L / g)$
          - Physical Pendulum: $omega = sqrt((M g d) / I), quad T = 2 pi sqrt(I / (M g d))$
          - Torsional Pendulum: $omega = sqrt(kappa / I), quad T = 2 pi sqrt(I / kappa)$
        - *Spring Combinations:*
          $ k_"parallel" = k_1 + k_2, quad 1 / k_"series" = 1 / k_1 + 1 / k_2 $
        - *Total Energy:* $E = 1/2 m v^2 + 1/2 k x^2 = 1/2 k A^2$
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: navy, size: 9.5pt)[7. Gravitation & Orbital Mechanics (Unit 07)]
        #v(3pt)
        - *Universal Law & Gravitational Field:*
          $ arrow(F)_g = -(G M m) / r^2 hat(r), quad g(r) = (G M_"enc"(r)) / r^2 $
          $ G = 6.67 times 10^(-11) "N" dot "m"^2 / "kg"^2, quad G M = g_0 R^2 $
        - *Gravitational Potential Energy & Escape Speed:*
          $ U_g(r) = -(G M m) / r, quad v_"esc" = sqrt((2 G M) / r) $
        - *Circular Orbits & Kepler's 3rd Law:*
          $ v_"orb" = sqrt((G M) / r), quad T^2 = ((4 pi^2) / (G M)) a^3 $
        - *Orbital Energy & Vis-Viva Equation:*
          $ E_"circ" = -(G M m) / (2 r), quad E_"ellipse" = -(G M m) / (2 a) $
          $ v(r) = sqrt(G M (2 / r - 1 / a)), quad r_p v_p = r_a v_a $
      ]
    )
  ]
)
