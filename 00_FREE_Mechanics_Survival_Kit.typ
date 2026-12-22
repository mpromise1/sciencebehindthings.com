// ============================================================================
// SCIENCE BEHIND THINGS — AP PHYSICS C: MECHANICS
// FREE LEAD-MAGNET SURVIVAL KIT (10 PAGES TOTAL)
// Chunk 1 (Pages 1–5): Cover, Master Formula Sheet, Decision Matrix & Clues
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Free Exam Survival Kit* #h(1fr) *Science Behind Things*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Free Study Resource • Promise Media and Education, LLC #h(1fr) Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9.2pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.54em, justify: false)
#set block(spacing: 6.5pt)

// --- Color Palette & Helpers ---
#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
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
      #text(font: "Inter", weight: "bold", fill: primary-navy, size: 9pt)[#title]
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: FREE SURVIVAL KIT COVER PAGE
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  COMPLIMENTARY EXAM RESOURCE
]
#v(0.3em)
#text(font: "Inter", weight: "black", size: 28pt, fill: primary-navy, hyphenate: false)[
  AP PHYSICS C: MECHANICS
]
#v(-0.2em)
#text(font: "Inter", weight: "black", size: 24pt, fill: accent-gold, hyphenate: false)[
  EXAM SURVIVAL KIT
]
#v(0.25em)
#text(font: "New Computer Modern", style: "italic", size: 12.5pt, fill: rgb("#475569"))[
  2-Page Master Formula Sheet, Setup Decision Matrix, Word-Problem Decoders & Graded FRQ
]
#v(0.7em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(1.0em)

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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[Units 01–07] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Complete Formula Sheet] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Every calculus identity & conservation law on 2 pages]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[15 Decoders] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[+ 14 Score Killers] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Translate AP phrasing & eliminate common traps]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[15-Pt FRQ] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[+ Reader Rubric] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Timed practice with point-by-point grading key]
      ]
    )
  ]
)

#v(1.1em)

#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy, tracking: 0.5pt)[
  INSIDE THIS 10-PAGE SURVIVAL KIT
]
#v(0.4em)

#table(
  columns: (1.1fr, 4.9fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Pages],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[High-Yield Exam Tool],
  ),
  [*Pages 2–3*], [*Tear-Out Master Formula Reference Sheet (Units 01–07):* All calculus kinematics, drag ODEs, conservative force tests, moments of inertia, SHM oscillators, and orbital equations.],
  [*Page 4*], [*The 30-Second Setup Decision Matrix:* Know immediately whether an FRQ requires Newton's 2nd Law, Work-Energy, Impulse-Momentum, or Angular Momentum.],
  [*Page 5*], [*Top 15 Hidden-Clue Word-Problem Translations:* Convert College Board phrases like "on the verge of slipping" and "rolls without slipping" into exact equations.],
  [*Pages 6–7*], [*Top 14 Score Killers & Pre-Exam Checklist:* Eliminate the highest-frequency FBD, sign, and integration traps across all 7 units.],
  [*Pages 8–9*], [*Timed AP-Style Diagnostic FRQ + Official-Style Rubric:* Test yourself on a 15-point multi-concept problem and grade every step.],
  [*Page 10*], [*Complete 7-Unit Mastery Roadmap:* How to scale up to our full 212-page curriculum & video walkthrough system.]
)

#v(1fr)

#callout(
  "How to Get Maximum Value From This Free Kit",
  [
    Print *Pages 2–4* and keep them beside you while solving homework and practice exams. When you get stuck on any problem, check the *Decision Matrix (Page 4)* first to identify the governing conservation law or differential equation, then check the *Hidden-Clue Decoder (Page 5)* for boundary conditions.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: MASTER FORMULA SHEET — PART 1 (UNITS 01–04)
// ============================================================================
#section-banner("FORMULA REFERENCE • PART 1", "Translational Mechanics & Calculus (Units 01–04)", "Keep this tear-out sheet handy for Kinematics, Forces, Drag ODEs, Energy & Momentum.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Unit 01: Kinematics & Vector Calculus]
        #v(3pt)
        - *Instantaneous Rates:*
          $ arrow(v) = (d arrow(r))/(d t), quad arrow(a) = (d arrow(v))/(d t) = (d^2 arrow(r))/(d t^2) $
        - *General Integration ($a(t)$ or $v(t)$):*
          $ Delta x = integral_(t_1)^(t_2) v(t) d t, quad Delta v = integral_(t_1)^(t_2) a(t) d t $
        - *Position-Dependent Acceleration ($a(x)$):*
          $ a = v (d v)/(d x) arrow.r.double integral_(v_0)^v v' d v' = integral_(x_0)^x a(x') d x' $
        - *Constant Acceleration (Big Four):*
          $ v = v_0 + a t, quad x = x_0 + v_0 t + 1/2 a t^2 $
          $ v^2 = v_0^2 + 2 a Delta x, quad Delta x = 1/2 (v_0 + v) t $
        - *2D Projectile ($g = 9.8 "m/s"^2$ downward):*
          $ x(t) = (v_0 cos theta) t, quad y(t) = y_0 + (v_0 sin theta) t - 1/2 g t^2 $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Unit 03: Work, Energy & Power]
        #v(3pt)
        - *Work Line Integral & Work-Energy Theorem:*
          $ W = integral_(arrow(r)_1)^(arrow(r)_2) arrow(F) dot d arrow(r), quad W_"net" = Delta K = 1/2 m v_f^2 - 1/2 m v_i^2 $
        - *Conservative Force & Potential Energy:*
          $ Delta U = -W_c = -integral_(x_1)^(x_2) F_x(x) d x arrow.r.double F_x = -(d U)/(d x) $
        - *Equilibrium Stability:*
          - Stable: $(d U)/(d x) = 0$ and $(d^2 U)/(d x^2) > 0$
          - Unstable: $(d U)/(d x) = 0$ and $(d^2 U)/(d x^2) < 0$
        - *Energy Conservation With Friction ($W_"nc"$):*
          $ K_i + U_i + W_"nc" = K_f + U_f $
        - *Instantaneous Power:* $P = (d W)/(d t) = arrow(F) dot arrow(v) = F v cos theta$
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Unit 02: Forces, Friction & Drag ODEs]
        #v(3pt)
        - *Newton's 2nd Law:*
          $ sum arrow(F) = (d arrow(p))/(d t) = m arrow(a) $
        - *Dry Friction:*
          $ f_s <= mu_s N quad ("static"), quad f_k = mu_k N quad ("kinetic") $
        - *Linear Drag ($F_d = -b v$) Falling from Rest:*
          $ m (d v)/(d t) = m g - b v arrow.r.double v_t = (m g) / b, quad tau = m / b $
          $ v(t) = v_t (1 - e^(-t / tau)), quad a(t) = g e^(-t / tau) $
        - *Quadratic Drag ($F_d = c v^2$) Falling:*
          $ m (d v)/(d t) = m g - c v^2 arrow.r.double v_t = sqrt((m g) / c) $
        - *Uniform Circular Motion & Banked Curve:*
          $ a_c = v^2 / r = omega^2 r, quad v_"bank, ideal" = sqrt(r g tan theta) $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
stroke: 0.75pt + border-gray,
inset: 8pt,
radius: 4pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.5pt)[Unit 04: Linear Momentum & Center of Mass]
#v(3pt)
- Center of Mass (Discrete & Continuous):
$ arrow(r)"cm" = (sum m_i arrow(r)i) / M"tot", quad x"cm" = 1 / M_"tot" integral x d m $
$ sum arrow(F)"ext" = M"tot" arrow(a)"cm" $
- Impulse-Momentum Theorem:
$ arrow(J) = integral(t_1)^(t_2) arrow(F)"net"(t) d t = Delta arrow(p) = m arrow(v)f - m arrow(v)i $
- *Conservation of Momentum ($sum arrow(F)"ext" = 0$):*
$ m_1 arrow(v)(1 i) + m_2 arrow(v)(2 i) = m_1 arrow(v)(1 f) + m_2 arrow(v)(2 f) $
- 1D Elastic Collision Relative Velocity:
$ v_(1 i) - v_(2 i) = -(v_(1 f) - v_(2 f)) $
]
)
]
)
#pagebreak()
// ============================================================================
// PAGE 3: MASTER FORMULA SHEET — PART 2 (UNITS 05–07)
// ============================================================================
#section-banner("FORMULA REFERENCE • PART 2", "Rotational Dynamics, SHM & Orbital Gravitation (Units 05–07)", "Complete second-semester calculus equations and common moments of inertia.")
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Unit 05: Torque & Rotational Dynamics]
        #v(3pt)
        - *Angular Links ($theta$ in radians):*
          $ s = r theta, quad v_t = r omega, quad a_t = r alpha, quad a_c = omega^2 r $
        - *Torque & Rotational 2nd Law:*
          $ arrow(tau) = arrow(r) times arrow(F) quad (tau = r F sin phi), quad sum arrow(tau)_"ext" = I arrow(alpha) = (d arrow(L))/(d t) $
        - *Rotational Inertia & Parallel-Axis Theorem:*
          $ I = integral r^2 d m, quad I_"parallel" = I_"cm" + M d^2 $
        - *Rolling Without Slipping ($v_"cm" = omega R, a_"cm" = alpha R$):*
          $ K_"total" = 1/2 M v_"cm"^2 + 1/2 I_"cm" omega^2, quad a_"cm" = (g sin theta) / (1 + I_"cm" / (M R^2)) $
        - *Angular Momentum:*
          $ arrow(L) = arrow(r) times arrow(p) = m r v sin phi, quad arrow(L) = I arrow(omega) $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Common Moments of Inertia ($I_"cm"$)]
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Unit 06: Simple Harmonic Motion]
        #v(3pt)
        - *SHM Differential Equation & Kinematics:*
          $ (d^2 x)/(d t^2) = -omega^2 x arrow.r.double x(t) = A cos(omega t + phi) $
          $ v(x) = plus.minus omega sqrt(A^2 - x^2), quad T = (2 pi) / omega = 1 / f $
        - *Standard Oscillators:*
          - Mass-Spring: $omega = sqrt(k / m), quad T = 2 pi sqrt(m / k)$
          - Simple Pendulum: $omega = sqrt(g / L), quad T = 2 pi sqrt(L / g)$
          - Physical Pendulum: $omega = sqrt((M g d) / I), quad T = 2 pi sqrt(I / (M g d))$
          - Torsional Pendulum: $omega = sqrt(kappa / I), quad T = 2 pi sqrt(I / kappa)$
        - *Spring Combinations:*
          $ k_"parallel" = k_1 + k_2, quad 1 / k_"series" = 1 / k_1 + 1 / k_2 $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Unit 07: Gravitation & Orbital Mechanics]
        #v(3pt)
        - *Universal Law & Shell Theorem:*
          $ F_g = (G M m) / r^2, quad g(r) = (G M_"enc"(r)) / r^2 $
        - *Potential Energy & Escape Speed:*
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

#pagebreak()

// ============================================================================
// PAGE 4: THE 30-SECOND SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The 30-Second Setup Decision Matrix", "How to pick the exact right calculus tool or conservation law on sight.")

#text(size: 9.2pt)[
  Most AP Physics C students lose points in the first 30 seconds of a problem by choosing the wrong starting equation. Use this decision table to match the physical scenario to its primary method:
]
#v(4pt)

#table(
  columns: (1.8fr, 1.8fr, 2.4fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[What the Problem Gives / Asks],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Primary Method],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Starting Equation & Boundary Condition],
  ),

  [*Acceleration or force depends on time $t$* ($a(t)$ or $F(t)$)],
  [Direct Time Integration],
  [$Delta v = integral_(t_1)^(t_2) a(t) d t$ or $Delta p = integral_(t_1)^(t_2) F(t) d t$],

  [*Force or acceleration depends on position $x$* ($F(x)$ or $a(x)$)],
  [Work-Energy Theorem or Chain-Rule Integral],
  [$Delta K = integral_(x_1)^(x_2) F_x(x) d x$ or $integral_(v_0)^v v' d v' = integral_(x_0)^x a(x') d x'$],

  [*Drag force depends on velocity $v$* ($F_d = -b v$ or $-c v^2$)],
  [Separation of Variables (ODE)],
  [$m (d v)/(d t) = sum F(v) arrow.r.double integral_(v_0)^v (d v')/(sum F(v')) = integral_0^t (d t') / m$],

  [*Asks for tension $T$, normal force $N$, or acceleration $a$*],
  [Newton's Second Law ($sum F = m a$)],
  [Draw a clean FBD (forces only, no components), choose axes along $arrow(a)$, and sum forces.],

  [*Asks for speed $v$ or height $h$ along a curved/smooth track*],
  [Conservation of Mechanical Energy],
  [$K_i + U_i + W_"nc" = K_f + U_f$ (include $1/2 I_"cm" omega^2$ if rolling!)],

  [*Two objects collide, explode, or stick together*],
  [Conservation of Linear Momentum],
  [$m_1 arrow(v)_(1 i) + m_2 arrow(v)_(2 i) = m_1 arrow(v)_(1 f) + m_2 arrow(v)_(2 f)$ (Never conserve $K$ across an inelastic impact!)],

  [*Off-center impact or spinning object changes shape*],
  [Conservation of Angular Momentum],
  [$L_i = L_f arrow.r.double m r v_"perp" + I_1 omega_1 = I_"tot" omega_f$ (when $sum tau_"ext" = 0$)],

  [*Object displaced slightly from equilibrium*],
  [SHM Differential Equation],
  [Show $(d^2 x)/(d t^2) = -omega^2 x$ to read off $omega$ and $T = 2 pi / omega$.]
)

#v(8pt)
#callout(
  "The Golden Rule of Multi-Stage AP FRQs (e.g., Ballistic Pendulum + Spring)",
  [
    Whenever a problem combines an *instantaneous collision* with *subsequent motion* (swinging up a ramp, compressing a spring, or orbiting):
    1. *Phase 1 (During Impact):* Conserve *Momentum* ($arrow(p)$ or $arrow(L)$) to find the speed right after impact.
    2. *Phase 2 (After Impact):* Conserve *Mechanical Energy* ($K + U$) to find maximum height, angle, or spring compression.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: TOP 15 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 15 Hidden-Clue Word-Problem Translations", "Decode exact College Board phrasing into mathematical boundary conditions instantly.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Released from rest" / "Starts from rest"*], [$v_0 = 0$ and $omega_0 = 0$ at $t = 0$.],
  [*"Reaches maximum height / turning point"*], [$v_y = 0$ (projectile) or $v = 0$ (1D motion); instant where $v(t)$ changes sign.],
  [*"On the verge of slipping"*], [Static friction hits its ceiling: $f_s = f_"s, max" = mu_s N$ while $a = 0$.],
  [*"Barely maintains contact at top of loop"*], [Normal force drops to zero: $N_"top" = 0 arrow.r.double m g = m v_"top"^2 / R arrow.r.double v_"top" = sqrt(g R)$.],
  [*"Terminal velocity / long time later ($t arrow.r infinity$)"*], [Acceleration vanishes ($a = 0, d v / d t = 0$), so driving force balances drag ($F_"drag" = m g$).],
  [*"Light string / ideal pulley"*], [Neglect mass ($m_"string" = 0, I_"pulley" = 0$); tension $T$ is uniform on both sides of pulley.],
  [*"Massive pulley (disk/cylinder)"*], [Tensions differ ($T_2 != T_1$); include $(T_2 - T_1) R = I_p alpha$ with $alpha = a / R$.],
  [*"Elastic collision"*], [Both total momentum $arrow(p)$ AND total kinetic energy $K$ are conserved ($K_i = K_f$).],
  [*"Completely inelastic / sticks together"*], [Momentum $arrow(p)$ is conserved, objects share common final velocity $v_f$, and $K$ is *not* conserved.],
  [*"Rolls without slipping"*], [$v_"cm" = omega R$, $a_"cm" = alpha R$, and static friction does *zero* net work ($W_(f_s) = 0$).],
  [*"Small-angle oscillations"*], [$sin theta approx theta$ (in radians), guaranteeing Simple Harmonic Motion ($T$ is independent of amplitude).],
  [*"At equilibrium position"*], [Net force/torque is zero ($a = 0$); speed $v_"max" = A omega$ and kinetic energy $K_"max"$ are at their peak.],
  [*"Circular orbit"*], [Gravity provides exact centripetal force: $(G M m) / r^2 = m v^2 / r arrow.r.double v = sqrt((G M) / r)$.],
  [*"Escape speed / barely reaches infinity"*], [Total mechanical energy equals zero: $E = K + U_g = 0 arrow.r.double v_"esc" = sqrt((2 G M) / r)$.],
  [*"Conservative force field"*], [$F_x = -(d U)/(d x)$, work is path-independent, and closed-loop work is zero ($integral.cont arrow(F) dot d arrow(r) = 0$).]
)

#pagebreak()
// ============================================================================
// PAGE 6: TOP 14 SCORE KILLERS ACROSS UNITS 01–07 (PART 1: UNITS 01–04)
// ============================================================================
#section-banner("STRATEGY TOOL 3", "Top 14 AP Physics C Score Killers (Units 01–04)", "Eliminate the highest-frequency translational, calculus, and FBD traps before test day.")

#table(
  columns: (0.4fr, 1.8fr, 1.8fr, 2.0fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[\#],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The Common Mistake],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Why It Fails],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The First-Principles Fix],
  ),

  [*1*],
  [Computing total distance as $integral_(t_1)^(t_2) v(t) d t$],
  [Signed integration cancels backward travel against forward travel.],
  [Find all roots where $v(t) = 0$ on $(t_1, t_2)$, split the integral at each root, and sum $|Delta x_i|$.],

  [*2*],
  [Using $v^2 = v_0^2 + 2 a Delta x$ when $a(x)$ varies with position],
  [The Big Four apply *only* when acceleration is strictly constant.],
  [Set up $v (d v)/(d x) = a(x)$ and integrate $integral_(v_0)^v v' d v' = integral_(x_0)^x a(x') d x'$.],

  [*3*],
  [Drawing components ($m g sin theta$) or $m a$ on graded FBDs],
  [AP Readers deduct points for extra vectors that are not physical forces.],
  [Draw *only* physical forces ($m arrow(g), arrow(N), arrow(T), arrow(f)$) on the graded dot; resolve components off to the side.],

  [*4*],
  [Blindly writing $N = m g$ or $N = m g cos theta$],
  [Fails whenever angled pushes/pulls or vertical/radial accelerations exist.],
  [Always solve $sum F_"perp" = m a_"perp"$ explicitly from your FBD to find $N$.],

  [*5*],
  [Setting $T = m_2 g$ for an accelerating hanging block],
  [If $m_2$ accelerates downward ($a > 0$), $m_2 g - T = m_2 a arrow.r.double T < m_2 g$.],
  [Write $sum F = m a$ for the hanging mass; $T = m g$ holds *only* when $a = 0$.],

  [*6*],
  [Forgetting the minus sign in $F_x = -(d U)/(d x)$],
  [Without the minus sign, particles accelerate *uphill* toward higher potential energy.],
  [Conservative forces always point toward *decreasing* potential energy ($F_x = -d U / d x$).],

  [*7*],
  [Conserving kinetic energy across an inelastic collision],
  [Deformation and heat dissipate kinetic energy whenever objects stick together.],
  [Conserve *momentum* during the impact, then apply *energy* before and after.]
)

#v(8pt)
#callout(
  "Quick Diagnostic Check: Spring + Friction Chains",
  [
    When a block compresses a spring by $x$ and slides across a rough table by $D$:
    - *If friction acts only after launch:* $1/2 k x^2 = mu_k m g D$.
    - *If friction also acts during compression:* $1/2 k x^2 = mu_k m g (x + D)$. Always check whether the spring zone is smooth or rough!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: TOP 14 SCORE KILLERS (PART 2: UNITS 05–07) & PRE-EXAM CHECKLIST
// ============================================================================
#section-banner("STRATEGY TOOL 3", "Top 14 AP Physics C Score Killers (Units 05–07)", "Eliminate rotational inertia, SHM radian-mode, and orbital energy sign traps.")

#table(
  columns: (0.4fr, 1.8fr, 1.8fr, 2.0fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[\#],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The Common Mistake],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Why It Fails],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The First-Principles Fix],
  ),

  [*8*],
  [Using $I_"cm"$ when a rigid body pivots off-center],
  [Rotational inertia increases whenever the axis shifts away from the center of mass.],
  [Always apply the Parallel-Axis Theorem: $I_"pivot" = I_"cm" + M d^2$.],

  [*9*],
  [Forgetting $K_"rot" = 1/2 I_"cm" omega^2$ for rolling objects],
  [Rolling objects split gravitational energy between translation and rotation.],
  [Include *both* $1/2 M v_"cm"^2 + 1/2 I_"cm" omega^2$ with $omega = v_"cm" / R$.],

  [*10*],
  [Leaving calculator in Degree Mode during SHM problems],
  [Evaluating $cos(omega t + phi)$ in degrees gives completely wrong positions/speeds.],
  [Switch your calculator to *Radian Mode* before starting any SHM or rotational problem.],

  [*11*],
  [Using $T = 2 pi sqrt(L / g)$ for a uniform rod pendulum],
  [A rigid bar's mass is distributed along its length, not concentrated at the tip.],
  [Use the physical pendulum formula $T = 2 pi sqrt(I_"pivot" / (M g d))$ ($L_"eff" = 2/3 L$ for a rod pivoted at one end).],

  [*12*],
  [Using $g(r) = G M / r^2$ *inside* a solid planet ($r < R$)],
  [Only the mass enclosed inside radius $r$ pulls inward (Newton's Shell Theorem).],
  [For a uniform sphere, $M_"enc" = M (r / R)^3$, so $g(r) = (G M / R^3) r$ increases linearly with $r$.],

  [*13*],
  [Dropping the negative sign in $U_g(r) = -(G M m) / r$],
  [Bound orbits have negative total mechanical energy ($E = -(G M m)/(2 a) < 0$).],
  [Keep the negative sign in $U_g$ and $E$; escaping to infinity means $E = 0$.],

  [*14*],
  [Computing experimental slope from a single data point],
  [AP Readers deduct credit when students plug $(x_1, y_1)$ instead of a best-fit line.],
  [Draw a ruler best-fit line and pick two widely separated points *on the line* ($m = Delta Y / Delta X$).]
)

#v(8pt)
#callout(
  "60-Second Pre-Exam Execution Checklist",
  [
    - *[ ] Radian Mode Verified* on your graphing/scientific calculator.
    - *[ ] Clean FBDs Audited* (zero component arrows or $m arrow(a)$ vectors drawn on the body).
    - *[ ] Fundamental Equation Written First* ($sum arrow(F) = m arrow(a)$, $Delta K = W_"net"$, or $L_i = L_f$) on every FRQ part.
    - *[ ] SI Units Included* on every numerical final answer (2–3 significant digits).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: TIMED SAMPLE AP-STYLE DIAGNOSTIC FRQ (STUDENT WORKSPACE)
// ============================================================================
#section-banner("DIAGNOSTIC FRQ", "Timed AP-Style Sample FRQ: Ballistic Rod & Spring Oscillator", "Suggested Time: 15 Minutes • 15 Points • Multi-Concept Synthesis (Units 03, 05 & 06)")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A uniform thin horizontal rod of mass $M = 1.50 "kg"$ and length $L = 1.20 "m"$ ($I_"cm" = 1/12 M L^2$) is free to rotate in a horizontal plane about a frictionless vertical pivot pin passing through its left end ($x = 0$). Initially, the rod is at rest along the $x$-axis, with its right tip ($x = L$) resting against an uncompressed ideal horizontal spring of spring constant $k = 250 "N/m"$ oriented perpendicular to the rod. At $t = 0$, a small clay pellet of mass $m = 0.25 "kg"$ moving horizontally at speed $v_0 = 8.0 "m/s"$ perpendicular to the rod strikes the rod at distance $d = 0.80 "m"$ from the pivot and sticks to it instantaneously.

    - *(a)* *(4 pts)* Calculate the total rotational inertia $I_"tot"$ of the rod-pellet system about the vertical pivot at $x = 0$.
    - *(b)* *(4 pts)* Calculate the angular speed $omega_0$ of the rod-pellet system immediately after the pellet sticks to the rod.
    - *(c)* *(4 pts)* As the rod rotates into the spring, the spring compresses by a small maximum distance $x_"max"$ before bringing the rod momentarily to rest. Assuming $x_"max" << L$ so the spring force remains perpendicular to the rod, calculate $x_"max"$.
    - *(d)* *(3 pts)* Determine the fraction of the pellet's initial kinetic energy dissipated into thermal energy during the inelastic collision.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.8in,
  stroke: 0.75pt + rgb("#94A3B8"),
  radius: 4pt,
  inset: 9pt,
  [
    #text(font: "Inter", weight: "bold", size: 8pt, fill: rgb("#94A3B8"), tracking: 0.8pt)[
      STUDENT WORKSPACE — TIME YOURSELF FOR 15 MINUTES BEFORE CHECKING PAGE 9
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: OFFICIAL-STYLE 15-POINT GRADING RUBRIC & SOLUTIONS
// ============================================================================
#section-banner("READER RUBRIC", "Sample Diagnostic FRQ — Official-Style 15-Point Scoring Key", "Grade your work line-by-line to see exactly how AP Readers award partial credit.")

#table(
  columns: (0.5fr, 3.8fr, 0.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Step-by-Step Solution & AP Reader Point Criteria],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Points],
  ),

  [*(a)*],
  [
    *Total rotational inertia $I_"tot"$ about the pivot at $x = 0$:* \
    - Parallel-Axis Theorem for the uniform rod pivoted at its end ($d_"cm" = L / 2$): \
      $I_"rod" = 1/12 M L^2 + M (L / 2)^2 = 1/3 M L^2 = 1/3 (1.50 "kg")(1.20 "m")^2 = 0.720 "kg" dot "m"^2$ *(2 pts)* \
    - Adding point-mass pellet at $d = 0.80 "m"$ ($I_"pellet" = m d^2 = (0.25)(0.80)^2 = 0.160 "kg" dot "m"^2$): \
      $I_"tot" = 0.720 + 0.160 = boxed(0.880 "kg" dot "m"^2)$ *(2 pts)*
  ],
  [*4 pts*],

  [*(b)*],
  [
    *Angular speed $omega_0$ immediately after impact:* \
- Statement of conservation of angular momentum about the pivot ($L_i = L_f$): 
$m v_0 d = I_"tot" omega_0$ (2 pts) 
- Substituting values: $(0.25 "kg")(8.0 "m/s")(0.80 "m") = (0.880 "kg" dot "m"^2) omega_0$ (1 pt) 
- Solving for $omega_0$: $omega_0 = 1.60 / 0.880 = boxed(1.82 "rad/s")$ (1 pt)
],
[4 pts],
[(c)],
[
Maximum spring compression $x_"max"$: 
- Conservation of mechanical energy after collision ($K_"rot, i" = U_"spring, f"$): 
$1/2 I_"tot" omega_0^2 = 1/2 k x_"max"^2$ (2 pts) 
- Substituting $I_"tot" = 0.880 "kg" dot "m"^2$, $omega_0 = 1.818 "rad/s"$, and $k = 250 "N/m"$: 
$1/2 (0.880)(1.818)^2 = 1/2 (250) x_"max"^2 arrow.r.double 1.455 = 125 x_"max"^2$ (1 pt) 
- Solving for $x_"max"$: $x_"max" = sqrt(1.455 / 125) = sqrt(0.01164) = boxed(0.108 "m")$ (1 pt)
],
[4 pts],
[(d)],
[
Fraction of initial kinetic energy dissipated during collision: 
- Initial kinetic energy of pellet: $K_i = 1/2 m v_0^2 = 1/2 (0.25)(8.0)^2 = 8.00 "J"$ (1 pt) 
- Rotational kinetic energy right after impact: $K_f = 1/2 I_"tot" omega_0^2 = 1.455 "J"$ (1 pt) 
- Fractional energy lost: 
$(Delta K) / K_i = (K_i - K_f) / K_i = (8.00 - 1.455) / 8.00 = 6.545 / 8.00 = boxed(0.818 " (81.8%)")$ (1 pt)
],
[3 pts]
)
#v(8pt)
#callout(
"Self-Scoring Diagnostic Check",
[
- 12–15 pts: Strong command of rotational collisions and energy transitions!
- 8–11 pts: Solid setup—review Parallel-Axis Theorem ($I_"end" = 1/3 M L^2$) and remember that angular momentum ($L = m v_0 d$) is conserved during off-center impacts, not linear momentum (because the pivot pin exerts an external impulse!).
]
)
#pagebreak()
// ============================================================================
// PAGE 10: UPGRADE ROADMAP — COMPLETE AP PHYSICS C: MECHANICS SYSTEM
// ============================================================================
#section-banner("NEXT STEPS", "Ready to Master All 7 Units of AP Physics C: Mechanics?", "Scale from this 10-page Survival Kit to our complete 212-page curriculum & video library.")
#text(size: 9.5pt)[
If you found the tear-out formula sheets, 30-second decision matrix, and point-by-point rubric in this Free Exam Survival Kit helpful, explore our complete self-paced study tiers at Science Behind Things:
]
#v(6pt)
#table(
columns: (1.6fr, 0.8fr, 3.6fr),
inset: 7pt,
stroke: 0.6pt + border-gray,
fill: (_, y) => if y == 0 { primary-navy } else if y == 4 { rgb("#FEF3C7") } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Study Tier],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Format],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[What's Included],
),
[Tier 1: Individual Unit Vaults \ (Units 01–07)],
[20 Pages \ per Unit],
[Deep-dive calculus derivations, worked examples, Top 7 Score Killers, and 4 timed 15-point AP-style FRQs with rubrics for any single unit.],
[Tier 2: Semester 1 or 2 Bundles \ (Units 01–04 or 05–07)],
[79–83 Pages \ + 16 FRQs],
[Complete semester study system with dedicated tear-out formula sheets and 240 points of timed FRQ practice (Semester 2 includes a full-length diagnostic exam).],
[Tier 3: Complete 7-Unit Master Vault \ (Phase 1 Curriculum)],
[162 Pages \ + 32 FRQs],
[All 7 Unit Mastery Vaults, Master Formula Sheets, 28 unit FRQs, plus a full-length 40-MCQ + 4-FRQ Cumulative Diagnostic Exam with AP 1–5 score estimator.],
[Tier 4: Ultimate Exam-Prep & Simulation System \ (Phase 1 + 2 + 3)],
[212 Pages \ + 7 HD Videos],
[Our Complete Flagship Suite: Everything in Tier 3 PLUS the Lab Design & Linearization Playbook, the 21-Problem FRQ Mastery Bank (315 rubric points), 2 Full-Length Timed Practice Exams (Forms A & B), and 7 1080p60 Manim Video Walkthroughs.]
)
#v(10pt)
#callout(
"Exclusive Survival Kit Subscriber Bonus — Save 15% Today",
[
As a thank-you for downloading the AP Physics C: Mechanics Exam Survival Kit, use promo code SURVIVAL15 at checkout on our Payhip store (https://payhip.com) to take 15% off any Individual Unit Vault, Semester Bundle, or the Complete 212-Page Ultimate Exam-Prep System.
],
bg: rgb("#FFFBEB"),
border: accent-gold
)
#v(1fr)
#align(center)[
#text(font: "Inter", weight: "bold", size: 10pt, fill: primary-navy)[Science Behind Things • Promise Media and Education, LLC] 
#text(size: 8.5pt, fill: rgb("#64748B"))[sciencebehindthings.com • Engineered for First-Principles Mastery]
]