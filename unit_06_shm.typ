// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 6: SIMPLE HARMONIC MOTION MASTERY VAULT
// Pages 1–6: Cover, Decision Matrix, Hidden Clue Decoder & Differential Equations
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Unit 6 Mastery Vault* #h(1fr) *Simple Harmonic Motion (SHM)*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Page #counter(page).display("1 of 1", both: true)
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
#let boxed(..args) = box(
  stroke: 0.85pt + navy,
  inset: (x: 5pt, y: 4pt),
  baseline: 25%,
  fill: white
)[$#args.pos().join(", ")$]

#let section-banner(num, title, subtitle) = {
  block(
    width: 100%,
    fill: navy,
    inset: (x: 12pt, y: 8pt),
    radius: 4pt,
    breakable: false,
    [
      #text(fill: rgb("#93C5FD"), size: 8.5pt, weight: "bold")[SECTION #num]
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
// PAGE 1: COVER PAGE
// ============================================================================
#align(center)[
  #v(0.45in)
  #block(
    fill: accent-light,
    stroke: 1pt + accent-blue,
    inset: (x: 14pt, y: 5pt),
    radius: 20pt,
    text(fill: accent-blue, weight: "bold", size: 9pt)[AP PHYSICS C: MECHANICS • UNIT 6 VAULT]
  )
  #v(14pt)
  #text(size: 27pt, weight: "bold", fill: navy)[
    Simple Harmonic Motion:\
    The First-Principles Mastery Vault
  ]
  #v(8pt)
  #text(size: 11.5pt, fill: slate-muted)[
    Restoring Differential Equations, Phase Constants, Energy Transformations,\
    Spring Combinations, and Physical & Torsional Pendulums
  ]
  #v(20pt)
  #line(length: 40%, stroke: 2pt + accent-blue)
  #v(20pt)
]

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 1pt + border-gray,
  inset: 14pt,
  radius: 6pt,
  [
    #text(size: 11.5pt, weight: "bold", fill: navy)[What Is Inside This 20-Page Workbook]
    #v(5pt)
    - *Section 1 (Page 2): SHM Differential Equation vs. Energy vs. Kinematics Decision Matrix* — Choosing between $(d^2 x)/(d t^2) = -omega^2 x$, $E = 1/2 k A^2$, and $x(t) = A cos(omega t + phi)$.
    - *Section 2 (Pages 3–4): Hidden Clue Word-Problem Decoder* — Translating AP exam cues ("small oscillations," "vertical spring equilibrium," "inelastic hit into spring") into exact equations.
    - *Section 3 (Pages 5–6): SHM Differential Equations, Phase Constants ($phi$) & Graphical Analysis* — Proving SHM from $F_"net"$ or $tau_"net"$ and matching initial conditions ($x_0, v_0$).
    - *Section 4 (Pages 7–9): Energy in SHM, Vertical Springs & Series/Parallel Spring Combinations* — Effective stiffness $k_"eff"$, split-energy positions ($x = plus.minus A \/ sqrt(2)$), and collision-induced SHM.
    - *Section 5 (Pages 10–13): Simple, Physical, Torsional & Rolling-Cylinder Pendulums* — Small-angle linearization, Parallel-Axis Theorem in $T = 2 pi sqrt(I \/ (M g d))$, and damped/driven notes.
    - *Section 6 (Pages 14–20): Top 7 Score Killers & 4 AP-Style FRQs with Rubrics* — Timed exam workspaces paired with official-style point-by-point grading rubrics.
  ]
)

#v(12pt)

#callout(
  [How to Use This Vault Effectively],
  [
    Every Simple Harmonic Motion problem on AP Physics C reduces to recognizing the *linear restoring signature*: $(d^2 q)/(d t^2) = -omega^2 q$, where $q$ is linear displacement $x$ or angular displacement $theta$. Once you isolate the positive constant grouping $omega^2$, the angular frequency $omega$, period $T = 2 pi \/ omega$, and frequency $f = 1 \/ T$ follow immediately—and *never* depend on amplitude $A$. Work in *SI metric units* ($"N/m"$, $"kg"$, $"rad/s"$, $"s"$), using optional US imperial notes ($"lbf/in"$) strictly for intuition.
  ]
)

#v(1fr)
#align(center)[
  #text(size: 9pt, weight: "bold", fill: navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8pt, fill: slate-muted)[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: SECTION 1 — SHM MASTER DECISION MATRIX
// ============================================================================
#section-banner("1", "SHM Differential Equation vs. Energy vs. Kinematics Matrix", "Select the fastest mathematical approach for any oscillating mechanical system.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Step 1: Choose the ODE Method ($(d^2 q)/(d t^2) = -omega^2 q$) When...],
      [
        Use Newton's 2nd Law ($sum F = m a$ or $sum tau = I alpha$) whenever:
        - The prompt asks you to *"write a differential equation"* or *"derive the period $T$"* of an unfamiliar system (U-tube liquid, floating cylinder, physical pendulum, rolling disk + spring).
        - You need $omega$ before finding anything else.
      ]
    )
  ],
  [
    #callout(
      [Step 2: Choose Energy or Time Equations When...],
      [
        - *Use Energy ($1/2 m v^2 + 1/2 k x^2 = 1/2 k A^2$):* When linking speed $v$ directly to position $x$ ($v = plus.minus omega sqrt(A^2 - x^2)$) without needing time $t$.
        - *Use $x(t) = A cos(omega t + phi)$:* When asked for position, velocity, or acceleration at a specific time $t$ (e.g., $t = T \/ 6$).
      ]
    )
  ]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Universal SHM Oscillator Reference Table]
#v(4pt)

#table(
  columns: (1.5fr, 2.1fr, 1.2fr, 1.2fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Oscillator System],
  text(fill: white, weight: "bold")[Restoring Law & Differential Equation],
  text(fill: white, weight: "bold")[Angular Freq. $omega$],
  text(fill: white, weight: "bold")[Period $T = 2 pi \/ omega$],

  [*Horizontal or Vertical Mass-Spring* ($m, k$)],
  [$F_"net" = -k x arrow.r.double (d^2 x)/(d t^2) = -(k / m) x$],
  [$omega = sqrt(k / m)$],
  [$T = 2 pi sqrt(m / k)$],

  [*Simple Pendulum* (point mass $m$, length $L$)],
  [$tau = -m g L sin theta approx -m g L theta arrow.r.double (d^2 theta)/(d t^2) = -(g / L) theta$],
  [$omega = sqrt(g / L)$],
  [$T = 2 pi sqrt(L / g)$],

  [*Physical Pendulum* (rigid body $I$, pivot-to-CM $d$)],
  [$tau = -M g d sin theta approx -M g d theta arrow.r.double (d^2 theta)/(d t^2) = -((M g d) / I) theta$],
  [$omega = sqrt((M g d) / I)$],
  [$T = 2 pi sqrt(I / (M g d))$],

  [*Torsional Pendulum* (inertia $I$, constant $kappa$)],
  [$tau = -kappa theta$ (exact for all $theta$) $arrow.r.double (d^2 theta)/(d t^2) = -(kappa / I) theta$],
  [$omega = sqrt(kappa / I)$],
  [$T = 2 pi sqrt(I / kappa)$],

  [*Two-Body Spring* ($m_1, m_2$, reduced mass $mu$)],
  [$mu (d^2 x_"rel")/(d t^2) = -k x_"rel"$ where $mu = (m_1 m_2)/(m_1 + m_2)$],
  [$omega = sqrt(k / mu)$],
  [$T = 2 pi sqrt(mu / k)$]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Kinematic Extrema & Position Milestones in SHM]
#v(4pt)

#table(
  columns: (1.5fr, 1.5fr, 1.5fr, 1.5fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { accent-blue } else { white },
  text(fill: white, weight: "bold")[Position $x$],
  text(fill: white, weight: "bold")[Speed $|v|$],
  text(fill: white, weight: "bold")[Acceleration $|a|$],
  text(fill: white, weight: "bold")[Energy Split],

  [$x = 0$ *(Equilibrium)*],
  [$v_"max" = A omega$ *(Maximum)*],
  [$a = 0$ *(Zero net force)*],
  [$K = E_"total", quad U_s = 0$],

  [$x = plus.minus A$ *(Turning Points)*],
  [$v = 0$ *(Momentary rest)*],
  [$a_"max" = A omega^2$ *(Maximum)*],
  [$K = 0, quad U_s = E_"total"$],

  [$x = plus.minus A / 2$ *(Half-Amplitude)*],
  [$v = (sqrt(3) / 2) v_"max" approx 0.866 v_"max"$],
  [$a = 1/2 a_"max"$],
  [$K = 3/4 E_"total", quad U_s = 1/4 E_"total"$],

  [$x = plus.minus A / sqrt(2)$ *(Equal Energy)*],
  [$v = v_"max" / sqrt(2) approx 0.707 v_"max"$],
  [$a = a_"max" / sqrt(2)$],
  [$K = 1/2 E_"total", quad U_s = 1/2 E_"total"$]
)

#v(6pt)
#callout(
  [AP Grader Rule: Amplitude $A$ Does NOT Affect Period $T$ or Frequency $f$],
  [
    Doubling the amplitude $A$ doubles $v_"max" = A omega$, quadruples $a_"max" = A omega^2$ and total energy $E = 1/2 k A^2$, and *leaves the period $T$ completely unchanged* (provided small-angle limits hold for pendulums).
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 3: SECTION 2 — HIDDEN CLUE WORD-PROBLEM DECODER
// ============================================================================
#section-banner("2", "Hidden Clue Word-Problem Decoder", "Translate AP Physics C oscillation qualifiers directly into differential equations and initial conditions.")

#text(size: 9pt, fill: slate-muted)[
  AP Physics C SHM prompts embed equilibrium offsets, small-angle approximations, and initial phase angles inside standard phrasing. Decode every clue before writing equations.
]
#v(4pt)

#table(
  columns: (1.7fr, 2.0fr, 2.3fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Exam Phrase / Keyword],
  text(fill: white, weight: "bold")[Physical Meaning],
  text(fill: white, weight: "bold")[Mathematical Translation],

  ["Undergoes small oscillations" ($theta lt.eq.slant 15^degree$)],
  [Higher-order terms in $sin theta = theta - theta^3 \/ 3! + dots.c$ are negligible],
  [Replace $sin theta approx theta$ (strictly in *radians*!) to linearize ODE],

  ["Hung vertically and allowed to reach equilibrium"],
  [Static stretch $Delta y_0 = m g \/ k$ shifts the equilibrium origin downward],
  [Measure $y'$ from new equilibrium: $F_"net" = -k y'$ and $T = 2 pi sqrt(m / k)$ is unchanged!],

  ["Pulled a distance $d$ from equilibrium and released from rest"],
  [Initial displacement equals amplitude; initial velocity is zero],
  [$x(0) = +d arrow.r.double A = d$, $v(0) = 0 arrow.r.double phi = 0 arrow.r.double x(t) = d cos(omega t)$],

  ["Struck while at equilibrium, giving initial speed $v_0$"],
  [Initial position is zero; initial speed equals maximum speed],
  [$x(0) = 0$, $v(0) = +v_0 arrow.r.double A = v_0 \/ omega arrow.r.double x(t) = (v_0 \/ omega) sin(omega t)$],

  ["A bullet embeds into the oscillating block at $t = 0$"],
  [Two-stage event: momentum conserved *only* during impact; system mass increases to $m + M$],
  [1. $m v_0 = (m+M) v_"max"$\ 2. $omega_"new" = sqrt(k / (m+M))$, $A = v_"max" \/ omega_"new"$],

  ["Top block rides on bottom block without slipping"],
  [Maximum acceleration $a_"max" = A omega^2$ cannot exceed static friction limit $mu_s g$],
  [$m_"top" a_"max" lt.eq.slant mu_s m_"top" g arrow.r.double A_"max" = (mu_s g) / omega^2 = (mu_s (m_1 + m_2) g) / k$],

  ["Cylinder rolls without slipping while attached to a spring"],
  [Both translational ($1/2 M v^2$) and rotational ($1/2 I_"cm" omega_"rot"^2$) kinetic energy oscillate],
  [$M_"eff" = M + I_"cm" \/ R^2 arrow.r.double T = 2 pi sqrt(M_"eff" / k)$ (e.g., $M_"eff" = 3/2 M$ for solid disk)],

  ["Restoring force from a general potential well $U(x)$"],
  [Curvature $U''(x_0)$ at a local minimum acts as effective spring constant $k_"eff"$],
  [$k_"eff" = U''(x_0) arrow.r.double omega = sqrt(U''(x_0) / m)$],

  ["Oscillator on an accelerating elevator or planet with $g_"eff"$"],
  [Effective gravitational field replaces $g$ in pendulum formulas (does NOT affect springs!)],
  [Pendulum: $T = 2 pi sqrt(L / g_"eff")$ ($g_"eff" = g plus.minus a$); Spring: $T = 2 pi sqrt(m / k)$ unchanged]
)

#v(8pt)
#callout(
  [Units Sanity Check: Metric (SI) vs. Imperial Intuition],
  [
    In AP Physics C, spring constants $k$ are measured in $"N/m"$, torsion constants $kappa$ in $"N" dot "m/rad"$, angular frequency $omega$ in $"rad/s"$, and frequency $f$ in $"Hz"$ ($"s"^(-1)$). In US Customary engineering, spring rates are specified in $"lbf/in"$ ($1 "lbf/in" approx 175.13 "N/m"$). Always convert $"lbf/in"$ to $"N/m"$, inches to meters, and angles to radians before computing $omega$ or $T$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 4: WORKED TRANSLATION EXAMPLES (VERTICAL SPRING & TOP-BLOCK SLIP)
// ============================================================================
#section-banner("2B", "Worked Translation Examples", "Mastering vertical spring equilibrium shifts and two-block static friction limits.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Example 6.1: Mass Dropped onto an Unstretched Vertical Spring]
    #v(3pt)
    *Prompt:* A $2.0 "kg"$ block is attached to the bottom end of an unstretched vertical spring of constant $k = 200 "N/m"$ and released from rest at $y = 0$. Use $g = 10 "m/s"^2$.
    - *(a)* Find the new static equilibrium stretch $y_"eq"$ below the release point.
    - *(b)* Determine the amplitude $A$, angular frequency $omega$, and maximum speed $v_"max"$ of the resulting SHM.
    - *(c)* Find the maximum stretch $y_"max"$ below the initial release point.
    #v(4pt)
    *Solution:*
    1. *(a) Set net force to zero at static equilibrium ($k y_"eq" = m g$):*
       $ y_"eq" = (m g) / k = ((2.0 "kg")(10 "m/s"^2)) / (200 "N/m") = boxed(0.10 "m") $
    2. *(b) Identify amplitude $A$ as the distance from release ($y = 0$) to equilibrium ($y_"eq" = 0.10 "m"$):*
       - Because the block starts at rest ($v_0 = 0$) a distance $0.10 "m"$ above equilibrium, $y = 0$ is its upper turning point!
       $ A = boxed(0.10 "m"), quad omega = sqrt(k / m) = sqrt(200 / 2.0) = boxed(10 "rad/s") $
       $ v_"max" = A omega = (0.10 "m")(10 "rad/s") = boxed(1.0 "m/s") quad ("occurring at " y = y_"eq" = 0.10 "m") $
    3. *(c) Locate the lower turning point ($A$ below equilibrium):*
$ y_"max" = y_"eq" + A = 0.10 "m" + 0.10 "m" = boxed(0.20 "m") $
(Energy check: $m g y_"max" = (2.0)(10)(0.20) = 4.0 "J"$ and $1/2 k y_"max"^2 = 1/2 (200)(0.20)^2 = 4.0 "J"$!)
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Example 6.2: Two-Block Piggyback Oscillator (Maximum Non-Slip Amplitude)]
#v(3pt)
Prompt: Block $B$ ($M = 3.0 "kg"$) rests on a frictionless horizontal table attached to a spring ($k = 100 "N/m"$). Block $A$ ($m = 1.0 "kg"$) sits on top of Block $B$, with coefficient of static friction $mu_s = 0.40$ between the two blocks. Find the maximum oscillation amplitude $A_"max"$ for which Block $A$ does not slip on Block $B$. Use $g = 10 "m/s"^2$.
#v(4pt)
Solution:
1. Compute the system angular frequency $omega$ while the blocks move together ($M_"tot" = m + M = 4.0 "kg"$):
$ omega^2 = (k) / (m + M) = (100 "N/m") / (4.0 "kg") = 25 "rad"^2 / "s"^2 quad (omega = 5.0 "rad/s") $
2. Apply Newton's 2nd Law to top Block $A$ at the turning point ($x = plus.minus A$), where acceleration is greatest ($a_"max" = A omega^2$):
- Only static friction accelerates Block $A$ horizontally: $f_s = m a_"max" = m A omega^2 lt.eq.slant mu_s m g$.
$ A_"max" omega^2 = mu_s g arrow.r.double A_"max" = (mu_s g) / (omega^2) = ((0.40)(10 "m/s"^2)) / (25 "s"^(-2)) = boxed(0.16 "m") $
]
)
#v(6pt)
#callout(
[Why Slipping Always Starts at the Turning Points ($x = plus.minus A$)],
[
At equilibrium ($x = 0$), acceleration is zero ($a = 0$), so zero static friction is required between the blocks. Required friction peaks at $x = plus.minus A$ where $|a| = A omega^2$ is largest!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION 3 — DIFFERENTIAL EQUATIONS & PHASE CONSTANTS (phi)
// ============================================================================
#section-banner("3", "SHM Differential Equations & Phase Constants", "Proving SHM from first principles and solving for amplitude A and phase phi from (x_0, v_0).")
#text(size: 9pt)[
To write $x(t) = A cos(omega t + phi)$ from arbitrary initial conditions $x(0) = x_0$ and $v(0) = v_0$ (with $omega$ already known from system parameters), match both initial values at $t = 0$:
]
#v(4pt)
#callout(
[Exact Algebraic Formulas for Amplitude $A$ and Phase Constant $phi$],
[
At $t = 0$: $x_0 = A cos phi$ and $v_0 = -A omega sin phi arrow.r.double sin phi = -v_0 / (A omega)$.
1. Amplitude $A$ (Always Positive):
$ A = sqrt(x_0^2 + (v_0 / omega)^2) $
2. Phase Constant $phi$ (Quadrant Check Required!):
$ tan phi = -(v_0) / (omega x_0) $
- If $v_0 < 0$ (moving toward $-x$ at $t = 0$): $sin phi > 0 arrow.r.double 0 < phi < pi$.
- If $v_0 > 0$ (moving toward $+x$ at $t = 0$): $sin phi < 0 arrow.r.double -pi < phi < 0$ (or $pi < phi < 2 pi$).
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.3: Finding $x(t)$ from Non-Zero Initial Position and Velocity]
#v(3pt)
Prompt: A $0.50 "kg"$ glider attached to an ideal spring ($k = 8.0 "N/m"$) on a frictionless air track is observed at $t = 0$ to be at position $x_0 = +0.30 "m"$ moving in the $+x$ direction with speed $v_0 = +1.20 "m/s"$. Determine:
- (a) The angular frequency $omega$ and period $T$.
- (b) The amplitude $A$ and phase constant $phi$ (in radians, choosing $-pi < phi lt.eq.slant pi$).
- (c) The position $x(t)$ at $t = 0.50 "s"$.
#v(4pt)
Solution:
1. (a) Compute $omega$ and $T$:
$ omega = sqrt(k / m) = sqrt((8.0 "N/m") / (0.50 "kg")) = sqrt(16) = boxed(4.0 "rad/s"), quad T = (2 pi) / omega = (2 pi) / 4.0 = boxed(1.57 "s") $
2. (b) Compute $A$ and $phi$:
$ A = sqrt((0.30)^2 + (1.20 / 4.0)^2) = sqrt(0.09 + 0.09) = sqrt(0.18) approx boxed(0.424 "m") $
$ tan phi = -(v_0) / (omega x_0) = -(+1.20) / ((4.0)(+0.30)) = -1.0 $
Since $x_0 > 0$ ($cos phi > 0$) and $v_0 > 0$ ($sin phi < 0$), $phi$ lies in Quadrant IV:
$ phi = boxed(-pi / 4 "rad" approx -0.785 "rad") $
3. (c) Write $x(t)$ and evaluate at $t = 0.50 "s"$ (using radian mode!):
$ x(t) = 0.424 cos(4.0 t - pi / 4) arrow.r.double x(0.50) = 0.424 cos(2.0 - 0.785) = 0.424 cos(1.215 "rad") = boxed(+0.148 "m") $
]
)
#v(6pt)
#callout(
[Calculator Warning: Radian Mode is Mandatory],
[
In $x(t) = A cos(omega t + phi)$, the argument $omega t + phi$ is strictly in radians. Leaving your calculator in Degree mode will produce completely wrong numerical positions and velocities!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 6: DERIVING SHM DIFFERENTIAL EQUATIONS FOR UNFAMILIAR SYSTEMS
// ============================================================================
#section-banner("3B", "Proving SHM in Non-Standard Systems", "Step-by-step calculus protocol for U-tubes, buoyant cylinders, and rolling-spring oscillators.")
#text(size: 9pt)[
Whenever AP Physics C introduces an unfamiliar oscillating setup, follow this 3-step protocol:
1. Displace the system by a small coordinate $y$ (or $theta$) from static equilibrium.
2. Write Newton's 2nd Law ($F_"net" = m a_y$ or $tau_"net" = I alpha$), canceling static equilibrium forces.
3. Show $F_"net" = -C y$ (where $C > 0$ is constant), read off $omega = sqrt(C / m_"eff")$, and write $T = 2 pi / omega$.
]
#v(6pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.4: Solid Cylinder Rolling Without Slipping on a Spring]
#v(3pt)
Prompt: A uniform solid cylinder of mass $M$ and radius $R$ ($I_"cm" = 1/2 M R^2$) rests on a rough horizontal surface with its axle connected to a horizontal spring of constant $k$. When displaced slightly by $x$ and released, the cylinder rolls without slipping. Derive its oscillation period $T$.
#v(4pt)
Solution (Method 1 — Torque & Force ODE):
1. Write translational and rotational equations when displaced by $+x$ (spring pulls left with $k x$; static friction $f_s$ acts right to oppose clockwise spin):
- Translation: $-k x + f_s = M a_"cm"$
- Rotation about CM ($alpha = a_"cm" / R$): $-f_s R = I_"cm" alpha = (1/2 M R^2)(a_"cm" / R) arrow.r.double f_s = -1/2 M a_"cm"$
2. Substitute $f_s$ into the force equation:
$ -k x - 1/2 M a_"cm" = M a_"cm" arrow.r.double 3/2 M (d^2 x)/(d t^2) = -k x arrow.r.double (d^2 x)/(d t^2) = -((2 k) / (3 M)) x $
3. Extract $omega$ and period $T$:
$ omega = sqrt((2 k) / (3 M)) arrow.r.double T = boxed(2 pi sqrt((3 M) / (2 k))) $
#v(4pt)
Solution (Method 2 — Differentiating Total Mechanical Energy $d E / d t = 0$):
$ E = 1/2 M v_"cm"^2 + 1/2 (1/2 M R^2)(v_"cm" / R)^2 + 1/2 k x^2 = 3/4 M v_"cm"^2 + 1/2 k x^2 = "const" $
Differentiate with respect to time $t$ ($d v_"cm" / d t = a_"cm"$, $d x / d t = v_"cm"$):
$ 3/2 M v_"cm" a_"cm" + k x v_"cm" = 0 arrow.r.double 3/2 M a_"cm" + k x = 0 arrow.r.double T = 2 pi sqrt((3 M) / (2 k)) $
]
)
#v(8pt)
#callout(
[Why Differentiating Energy ($d E / d t = 0$) Is an AP Superpower],
[
When a system has internal constraint forces like static friction (rolling without slipping) or a massive pulley, differentiating $E_"total" = "constant"$ with respect to time bypasses solving for $f_s$ or tension $T$ completely and yields the exact SHM differential equation in two lines!
]
)
#pagebreak()
// ============================================================================
// PAGE 7: SECTION 4 — ENERGY IN SHM & VELOCITY-POSITION EQUATIONS
// ============================================================================
#section-banner("4", "Energy Transformations in Simple Harmonic Motion", "Conservation of mechanical energy, speed as a function of position, and split-energy points.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Total Mechanical Energy ($E_"total" = "const"$)],
      [
        In an undamped oscillator, energy trades continuously between kinetic ($K$) and elastic potential ($U_s$):
        $ E_"total" = 1/2 m v^2 + 1/2 k x^2 = 1/2 k A^2 = 1/2 m v_"max"^2 $
        - *Time-Averaged Energy:* Over one full period $T$, $chevron.l K chevron.r = chevron.l U_s chevron.r = 1/4 k A^2 = 1/2 E_"total"$.
      ]
    )
  ],
  [
    #callout(
      [Instantaneous Speed at Position $x$],
      [
        Solving $1/2 m v^2 + 1/2 k x^2 = 1/2 k A^2$ for $v$ bypasses trigonometry completely:
        $ v(x) = plus.minus sqrt((k / m)(A^2 - x^2)) = plus.minus omega sqrt(A^2 - x^2) $
        - Sign ($+$ or $-$) depends on direction of travel past $x$.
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
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.5: Finding Amplitude & Speed Ratios from Energy Splits]
    #v(3pt)
    *Prompt:* A $0.40 "kg"$ block attached to an ideal horizontal spring ($k = 160 "N/m"$) oscillates with total mechanical energy $E_"total" = 3.20 "J"$.
    - *(a)* Calculate the oscillation amplitude $A$ and maximum speed $v_"max"$.
    - *(b)* Find the speed $v$ of the block when it is located at $x = 0.12 "m"$.
    - *(c)* At what position(s) $x$ is the kinetic energy equal to *three times* the elastic potential energy ($K = 3 U_s$)?
    #v(4pt)
    *Solution:*
    1. *(a) Set $1/2 k A^2 = E_"total"$ and $1/2 m v_"max"^2 = E_"total"$:*
       $ 1/2 (160 "N/m") A^2 = 3.20 "J" arrow.r.double A^2 = (6.40) / 160 = 0.040 arrow.r.double A = boxed(0.20 "m") $
       $ 1/2 (0.40 "kg") v_"max"^2 = 3.20 "J" arrow.r.double v_"max"^2 = (6.40) / 0.40 = 16.0 arrow.r.double v_"max" = boxed(4.0 "m/s") $
    2. *(b) Compute $v$ at $x = 0.12 "m"$ using $v = omega sqrt(A^2 - x^2)$ (where $omega = v_"max" \/ A = 20 "rad/s"$):*
       $ v = (20 "rad/s") sqrt(0.20^2 - 0.12^2) = 20 sqrt(0.0400 - 0.0144) = 20 sqrt(0.0256) = 20(0.16) = boxed(3.20 "m/s") $
    3. *(c) Substitute $K = 3 U_s$ into $K + U_s = E_"total"$:*
       $ 3 U_s + U_s = 4 U_s = E_"total" arrow.r.double U_s = 1/4 E_"total" arrow.r.double 1/2 k x^2 = 1/4 (1/2 k A^2) $
       $ x^2 = 1/4 A^2 arrow.r.double x = plus.minus A / 2 = boxed(plus.minus 0.10 "m") $
  ]
)

#v(6pt)
#callout(
  [Vertical Spring Energy Trap: Always Use $U_"eff" = 1/2 k (y')^2$ About Equilibrium],
  [
    When a mass hangs vertically on a spring, measuring $y'$ from the static equilibrium position ($y_"eq" = m g \/ k$) combines gravitational potential energy ($-m g y'$) and elastic potential energy ($1/2 k (y_"eq" + y')^2$) into a single parabola $U_"eff"(y') = 1/2 k (y')^2 + "const"$. Never add $m g y'$ separately once you measure $y'$ from equilibrium!
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION 4B — SERIES & PARALLEL SPRING COMBINATIONS
// ============================================================================
#section-banner("4B", "Series & Parallel Spring Combinations", "Deriving effective spring constants k_eff and spring-cutting scaling laws.")

#text(size: 9pt)[
  Multiple ideal springs attached to a single mass $m$ act identically to a single equivalent spring of stiffness $k_"eff"$, yielding $omega = sqrt(k_"eff" / m)$ and $T = 2 pi sqrt(m / k_"eff")$:
]
#v(4pt)

#table(
  columns: (1.6fr, 2.2fr, 2.2fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Configuration],
  text(fill: white, weight: "bold")[Effective Stiffness $k_"eff"$],
  text(fill: white, weight: "bold")[Physical Proof],

  [*Parallel Springs* \ (side-by-side or sandwiching mass $m$ between two walls)],
  [$k_"eff" = k_1 + k_2 + dots.c$ \ *(Stiffer: $k_"eff" > k_1, k_2$)*],
  [Both springs stretch/compress by the *same* $x$; restoring forces add: $F_"net" = -(k_1 + k_2) x$.],

  [*Series Springs* \ (connected end-to-end in a single chain)],
  [$1 / k_"eff" = 1 / k_1 + 1 / k_2 + dots.c$ \ For two springs: $k_"eff" = (k_1 k_2)/(k_1 + k_2)$],
  [Both springs carry the *same* tension $F$; stretches add: $x_"tot" = x_1 + x_2 = F(1/k_1 + 1/k_2)$.],

  [*Cutting a Uniform Spring* of length $L$ and constant $k$ into $N$ equal pieces],
  [$k_"piece" = N k$ \ *(Half a spring is twice as stiff!)*],
  [Under force $F$, each half stretches by $x \/ 2$, so $k_"half" = F / (x \/ 2) = 2 k$.]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.6: Block Sandwiched Between Two Opposing Springs]
    #v(3pt)
    *Prompt:* A $1.5 "kg"$ block rests on a frictionless horizontal track between two fixed walls, attached on its left to a spring of constant $k_1 = 200 "N/m"$ and on its right to a spring of constant $k_2 = 400 "N/m"$. Both springs are initially unstretched at $x = 0$. Find the oscillation period $T$ when the block is displaced slightly to the right and released.
    #v(4pt)
    *Solution:*
    1. *Determine the direction of both spring forces when displaced by $+x$ to the right:*
       - Left spring ($k_1$) is stretched by $+x$, pulling *left*: $F_1 = -k_1 x$.
       - Right spring ($k_2$) is compressed by $+x$, pushing *left*: $F_2 = -k_2 x$.
    2. *Sum forces ($F_"net" = -(k_1 + k_2) x$):*
       Even though the springs sit on opposite sides of the block, they act *in parallel* because both oppose the displacement simultaneously!
       $ k_"eff" = k_1 + k_2 = 200 + 400 = 600 "N/m" $
    3. *Compute the period $T = 2 pi sqrt(m / k_"eff")$:*
       $ T = 2 pi sqrt((1.5 "kg") / (600 "N/m")) = 2 pi sqrt(0.0025) = 2 pi (0.050) = boxed(0.10 pi "s" approx 0.314 "s") $
  ]
)

#v(6pt)
#callout(
  [Series vs. Parallel Memory Check],
  [
    Spring stiffness combinations behave *oppositely* to electrical resistors (and identically to capacitors): springs in *parallel* add directly ($k_"eff" = k_1 + k_2$), while springs in *series* add reciprocally ($1/k_"eff" = 1/k_1 + 1/k_2$).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: SECTION 4C — COLLISION-INDUCED SHM (BALLISTIC OSCILLATOR)
// ============================================================================
#section-banner("4C", "Collision-Induced SHM (Ballistic Oscillators)", "Handling sudden mass changes at equilibrium vs. at turning points.")

#text(size: 9pt)[
  When a projectile strikes or drops onto an oscillating mass-spring system, split the problem into an *instantaneous momentum step* followed by a *new SHM regime* with updated system mass $M_"new"$ and frequency $omega_"new" = sqrt(k / M_"new")$:
]
#v(4pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Case A: Hit at Equilibrium ($x = 0$)],
      [
        - Before impact: block moves at $v_1$.
        - During impact: conserve $p_x$ to find $v_"new"$ ($m v_0 + M v_1 = (m + M) v_"new"$).
        - Since $x = 0$ is still equilibrium, $v_"new"$ is the *new maximum speed*: $A_"new" = v_"new" \/ omega_"new"$.
      ]
    )
  ],
  [
    #callout(
      [Case B: Clay Dropped at Turning Point ($x = A$)],
      [
        - At $x = A$, block speed is *zero* ($v = 0$).
        - Dropping clay vertically onto it adds mass ($M arrow.r M + m$) with zero horizontal momentum!
        - Amplitude stays *identical* ($A_"new" = A$), while $T_"new" = 2 pi sqrt((M + m) / k)$ increases!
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
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.7: Clay Dropped on an Oscillating Block at $x = A \/ 2$]
    #v(3pt)
    *Prompt:* A $1.0 "kg"$ block attached to a horizontal spring ($k = 100 "N/m"$) oscillates on a frictionless table with amplitude $A_1 = 0.20 "m"$. At the exact instant the block passes through $x = +0.10 "m"$ moving to the right, a $3.0 "kg"$ lump of clay drops vertically onto the block and sticks to it. Find the new amplitude $A_2$ and new period $T_2$.
    #v(4pt)
    *Solution:*
    1. *Find the block's horizontal speed $v_1$ right before the clay lands at $x = 0.10 "m"$:*
       $ omega_1 = sqrt(k / m_1) = sqrt(100 / 1.0) = 10 "rad/s" $
       $ v_1 = omega_1 sqrt(A_1^2 - x^2) = 10 sqrt(0.20^2 - 0.10^2) = 10 sqrt(0.030) = sqrt(3.0) approx 1.732 "m/s" $
    2. *Conserve horizontal momentum during the vertical clay drop ($m_1 v_1 = (m_1 + m_2) v_2$):*
       $ (1.0)(sqrt(3.0)) = (1.0 + 3.0) v_2 arrow.r.double v_2 = sqrt(3.0) / 4.0 approx 0.433 "m/s" $
    3. *Compute new frequency $omega_2$, period $T_2$, and total post-impact energy at $x = 0.10 "m"$:*
       $ omega_2 = sqrt(k / (m_1 + m_2)) = sqrt(100 / 4.0) = 5.0 "rad/s", quad T_2 = (2 pi) / 5.0 = boxed(0.40 pi "s" approx 1.26 "s") $
       $ 1/2 k A_2^2 = 1/2 (m_1 + m_2) v_2^2 + 1/2 k x^2 arrow.r.double 1/2 (100) A_2^2 = 1/2 (4.0)(3.0 / 16) + 1/2 (100)(0.010) $
       $ 50 A_2^2 = 0.375 + 0.500 = 0.875 arrow.r.double A_2 = sqrt(0.875 / 50) = sqrt(0.0175) approx boxed(0.132 "m") $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 10: SECTION 5 — SIMPLE & PHYSICAL PENDULUMS (CALCULUS DERIVATIONS)
// ============================================================================
#section-banner("5", "Simple & Physical Pendulums (Small-Angle Calculus)", "Deriving T = 2 pi sqrt(I / (M g d)) and finding minimum-period pivot locations.")
#text(size: 9pt)[
Any rigid body of mass $M$ suspended from a frictionless horizontal pivot located a distance $d$ from its center of mass experiences a gravitational restoring torque $tau = -M g d sin theta$. For small angles ($theta lt.eq.slant 15^degree$, or $approx 0.26 "rad"$), $sin theta approx theta$:
]
#v(4pt)
#callout(
[Physical Pendulum Governing Equations],
[
$ tau = I alpha arrow.r.double -M g d theta = I (d^2 theta)/(d t^2) arrow.r.double (d^2 theta)/(d t^2) = -((M g d) / I) theta $
$ omega = sqrt((M g d) / I), quad T = 2 pi sqrt(I / (M g d)) = 2 pi sqrt((I_"cm" + M d^2) / (M g d)) $
- Radius of Gyration Check: Comparing $T = 2 pi sqrt(I / (M g d))$ to a simple pendulum $T = 2 pi sqrt(L_"eq" / g)$ defines the equivalent simple pendulum length $L_"eq" = I / (M d)$.
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.8: Compound Physical Pendulum (Solid Disk Welded to a Rod)]
#v(3pt)
Prompt: A uniform thin rod of mass $m = 1.0 "kg"$ and length $L = 0.60 "m"$ is pivoted at its top end ($x = 0$). A uniform solid disk of mass $M = 2.0 "kg"$ and radius $R = 0.15 "m"$ is rigidly welded to the bottom tip of the rod so its center sits at $x = L = 0.60 "m"$. Calculate the small-angle oscillation period $T$ of this compound pendulum. Use $g = 10 "m/s"^2$.
#v(4pt)
Solution:
1. Compute total rotational inertia $I_"total"$ about the top pivot ($x = 0$) using Parallel-Axis Theorem on the disk:
- Rod about top end: $I_"rod" = 1/3 m L^2 = 1/3 (1.0)(0.60)^2 = 0.120 "kg" dot "m"^2$.
- Disk about top pivot ($d_"disk" = L = 0.60 "m"$):
$ I_"disk" = I_"cm, disk" + M L^2 = 1/2 M R^2 + M L^2 = 1/2 (2.0)(0.15)^2 + (2.0)(0.60)^2 = 0.0225 + 0.720 = 0.7425 "kg" dot "m"^2 $
- Sum both: $I_"total" = 0.120 + 0.7425 = 0.8625 "kg" dot "m"^2$.
2. Compute total gravitational torque lever product $(M_"tot" g d_"cm") = sum m_i g x_i$ directly (no need to divide by $M_"tot"$ first!):
$ M_"tot" g d_"cm" = m g (L / 2) + M g L = (1.0)(10)(0.30) + (2.0)(10)(0.60) = 3.0 + 12.0 = 15.0 "N" dot "m" $
3. Substitute into $T = 2 pi sqrt(I_"total" / (M_"tot" g d_"cm"))$:
$ T = 2 pi sqrt((0.8625) / (15.0)) = 2 pi sqrt(0.0575) = 2 pi (0.2398) = boxed(1.51 "s") $
]
)
#v(6pt)
#callout(
[Time-Saving Shortcut for Compound Pendulums],
[
Notice in Step 2 above that $M_"tot" d_"cm" = sum m_i x_i$ directly by definition of the center of mass! You never need to compute $d_"cm"$ separately just to multiply it back by $M_"tot"$ inside $T = 2 pi sqrt(I_"total" / (g sum m_i x_i))$.
]
)
#pagebreak()
// ============================================================================
// PAGE 11: SECTION 5B — TORSIONAL PENDULUMS & EQUIVALENT GRAVITY FIELDS
// ============================================================================
#section-banner("5B", "Torsional Pendulums & Accelerating Reference Frames", "Exact large-angle torsional oscillators and effective gravity g_eff in elevators/carts.")
#grid(
columns: (1fr, 1fr),
gutter: 10pt,
[
#callout(
[Torsional Pendulum (No Small-Angle Limit!)],
[
A rigid body of rotational inertia $I$ suspended from a twisting wire exerts a restoring torque $tau = -kappa theta$:
$ (d^2 theta)/(d t^2) = -(kappa / I) theta arrow.r.double T = 2 pi sqrt(I / kappa) $
- Valid for large angles as long as the wire stays within its elastic limit!
- Used experimentally to measure $I$ of irregular objects.
]
)
],
[
#callout(
[Pendulums in Accelerating Frames ($g_"eff"$)],
[
Inside a vehicle or elevator accelerating with vector $arrow(a)"frame"$:
$ arrow(g)"eff" = arrow(g) - arrow(a)"frame" $
- Elevator accelerating up ($a$): $g"eff" = g + a$ ($T$ decreases).
- Elevator accelerating down ($a$): $g_"eff" = g - a$ ($T$ increases; free fall $a = g arrow.r T arrow.r infinity$).
- Cart accelerating horizontally ($a_x$): $g_"eff" = sqrt(g^2 + a_x^2)$.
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
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.9: Determining Unknown Rotational Inertia with a Torsion Wire]
#v(3pt)
Prompt: A uniform calibration disk of mass $M_d = 2.0 "kg"$ and radius $R = 0.20 "m"$ ($I_d = 1/2 M_d R^2$) is suspended horizontally from a vertical torsion wire and oscillates with period $T_1 = 1.20 "s"$. When an irregular machine part is placed concentrically on top of the disk, the combined oscillation period increases to $T_2 = 2.00 "s"$. Find the torsion constant $kappa$ of the wire and the rotational inertia $I_"part"$ of the machine part.
#v(4pt)
Solution:
1. Compute $I_d$ of the calibration disk and solve for $kappa$ from $T_1 = 2 pi sqrt(I_d / kappa)$:
$ I_d = 1/2 (2.0 "kg")(0.20 "m")^2 = 0.040 "kg" dot "m"^2 $
$ kappa = (4 pi^2 I_d) / (T_1^2) = (4 pi^2 (0.040)) / (1.20^2) = (1.579) / (1.44) = boxed(1.10 "N" dot "m/rad") $
2. Use the ratio $(T_2 / T_1)^2 = (I_d + I_"part") / I_d$ to find $I_"part"$ rapidly:
$ (2.00 / 1.20)^2 = (0.040 + I_"part") / 0.040 arrow.r.double (5 / 3)^2 = 25 / 9 = 1 + (I_"part") / 0.040 $
$ I_"part" = 0.040 (25 / 9 - 1) = 0.040 (16 / 9) = boxed(0.0711 "kg" dot "m"^2) $
]
)
#v(6pt)
#callout(
[Ratio Method Advantage],
[
Notice in Step 2 that squaring $T prop sqrt(I)$ gives $(T_2 / T_1)^2 = I_2 / I_1$, allowing you to find $I_"part"$ even without computing $kappa$ or $pi^2$!
]
)
#pagebreak()
// ============================================================================
// PAGE 12: SECTION 5C — BUOYANCY, U-TUBE & TUNNEL-THROUGH-EARTH SHM
// ============================================================================
#section-banner("5C", "Classic AP Calculus SHM Derivations", "Three favorite non-spring AP Physics C setups: floating cylinders, U-tubes, and gravity tunnels.")
#table(
columns: (1.5fr, 2.5fr, 2.0fr),
inset: 7pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Physical Setup],
text(fill: white, weight: "bold")[Restoring Force Derivation ($F_"net" = -C y$)],
text(fill: white, weight: "bold")[Angular Freq. & Period],
[Floating Cylinder \ (mass $M$, cross-section $A$, fluid density $rho$)],
[Pushing down by $y$ displaces extra fluid volume $Delta V = A y$, increasing upward buoyant force by $Delta F_B = rho (A y) g arrow.r.double F_"net" = -(rho A g) y$.],
[$omega = sqrt{(rho A g) / M}$ \ $T = 2 pi sqrt{M / (rho A g)}$],
[Liquid U-Tube \ (total liquid column length $L$, density $rho$, area $A$)],
[Depressing left side by $y$ raises right side by $y$, creating height difference $2 y$ of weight $Delta W = rho (A \cdot 2 y) g arrow.r.double F_"net" = -(2 rho A g) y$ on mass $M = rho A L$.],
[$omega = sqrt{(2 g) / L}$ \ $T = 2 pi sqrt{L / (2 g)}$],
[Gravity Tunnel Through Earth \ (radius $R$, surface gravity $g_0$)],
[By Newton's Shell Theorem, interior gravity at radius $r$ is $g(r) = (g_0 / R) r arrow.r.double F_r = -(m g_0 / R) r$.],
[$omega = sqrt{g_0 / R}$ \ $T = 2 pi sqrt{R / g_0} approx 84.3 "min"$]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 6.10: Bobbing Cylindrical Buoy in Seawater]
#v(3pt)
Prompt: A uniform cylindrical spar buoy of mass $M = 200 "kg"$ and cross-sectional area $A = 0.25 "m"^2$ floats upright in seawater of density $rho = 1,000 "kg/m"^3$. A wave pushes the buoy downward by $y_0 = 0.30 "m"$ from equilibrium and releases it from rest. Neglecting water viscosity, find the oscillation period $T$ and the buoy's maximum vertical speed $v_"max"$. Use $g = 10 "m/s"^2$.
#v(4pt)
Solution:
1. Identify the effective spring constant $k_"eff" = rho A g$:
$ k_"eff" = (1,000 "kg/m"^3)(0.25 "m"^2)(10 "m/s"^2) = 2,500 "N/m" $
2. Compute angular frequency $omega$ and period $T$:
$ omega = sqrt{(k_"eff") / M} = sqrt{(2,500) / (200)} = sqrt{12.5} approx 3.54 "rad/s" $
$ T = (2 pi) / omega = (2 pi) / (3.54) = boxed(1.78 "s") $
3. Compute maximum vertical speed $v_"max" = A_"amp" omega$ (with amplitude $y_0 = 0.30 "m"$):
$ v_"max" = (0.30 "m")(3.54 "rad/s") = boxed(1.06 "m/s") $
]
)
#pagebreak()
// ============================================================================
// PAGE 13: SECTION 5D — PHASE GRAPHS & DAMPED / DRIVEN OSCILLATIONS
// ============================================================================
#section-banner("5D", "SHM Phase Graphs & Damped / Driven Oscillations", "Reading phase shifts between x(t), v(t), and a(t), plus underdamped decay.")
#table(
columns: (1.5fr, 2.2fr, 2.3fr),
inset: 7pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Curve / Regime],
text(fill: white, weight: "bold")[Mathematical Equation],
text(fill: white, weight: "bold")[Graph & Phase Relationship],
[Position $x(t)$],
[$x(t) = A cos(omega t + phi)$],
[Reference sinusoid bounded between $+A$ and $-A$.],
[Velocity $v(t)$],
[$v(t) = -A omega sin(omega t + phi) = A omega cos(omega t + phi + pi/2)$],
[Leads $x(t)$ by $pi / 2$ rad ($90^degree$): $v(t)$ peaks when $x(t) = 0$; $v(t) = 0$ when $x(t) = plus.minus A$.],
[Acceleration $a(t)$],
[$a(t) = -A omega^2 cos(omega t + phi) = A omega^2 cos(omega t + phi + pi)$],
[$pi$ rad ($180^degree$) out of phase with $x(t)$: Exact mirror flip scaled by $omega^2$.],
[Linearly Damped SHM \ ($F_"drag" = -b v$)],
[$m frac{d^2 x}{d t^2} + b frac{d x}{d t} + k x = 0$ \ $x(t) = A_0 e^{-(b / 2m) t} cos(omega' t + phi)$],
[Underdamped frequency $omega' = sqrt{omega_0^2 - (b / 2m)^2} < omega_0$; amplitude decays exponentially with time constant $tau = 2 m / b$.],
[Driven Resonance],
[$F_"drive"(t) = F_0 cos(omega_d t)$],
[Steady-state amplitude peaks sharply when driving frequency matches natural frequency ($omega_d approx omega_0$).]
)
#v(8pt)
#callout(
[Quick Graph-Reading Trick for Determining $omega$ and $phi$ on AP Exams],
[
1. Read Period $T$ directly as the horizontal time between two consecutive peaks on $x(t)$, then compute $omega = 2 pi / T$.
2. Read Amplitude $A$ directly as half the peak-to-peak vertical height of $x(t)$.
3. Find $phi$ from $t = 0$:
- Starts at $+A$: $phi = 0$ ($x = A cos omega t$).
- Starts at $0$ going up ($v_0 > 0$): $phi = -pi/2$ ($x = A sin omega t$).
- Starts at $-A$: $phi = pi$ ($x = -A cos omega t$).
- Starts at $0$ going down ($v_0 < 0$): $phi = +pi/2$ ($x = -A sin omega t$).
]
)
#v(6pt)
#callout(
[Critical Damping Condition ($b_"crit" = 2 sqrt{k m}$)],
[
When $b = 2 sqrt{k m}$ ($omega' = 0$), the system returns to equilibrium in the shortest possible time without overshooting or oscillating—the exact design goal of automotive shock absorbers.
]
)
#pagebreak()
// ============================================================================
// PAGE 14: SECTION 6 — TOP 7 SCORE KILLERS IN SHM
// ============================================================================
#section-banner("6", "Top 7 Score Killers in Simple Harmonic Motion", "Eliminate the highest-frequency algebra, sign, and conceptual traps on AP Physics C.")

#table(
  columns: (0.4fr, 1.8fr, 1.8fr, 2.0fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[\#],
  text(fill: white, weight: "bold")[The Common Mistake],
  text(fill: white, weight: "bold")[Why It Fails],
  text(fill: white, weight: "bold")[The First-Principles Fix],

  [*1*],
  [Using $L$ instead of $d_"cm"$ in a physical pendulum],
  [$T = 2 pi sqrt(L / g)$ treats all mass as concentrated at the bottom tip.],
  [Always use $T = 2 pi sqrt(I / (M g d_"cm"))$, where $I$ is about the *pivot* ($I_"cm" + M d_"cm"^2$).],

  [*2*],
  [Forgetting rotational inertia $I_"cm"$ of rolling cylinders],
  [Treating a rolling disk attached to a spring as a sliding block misses $1/2 I_"cm" omega_"rot"^2$.],
  [Include rolling kinetic energy or static friction torque: $M_"eff" = M + I_"cm" / R^2$.],

  [*3*],
  [Changing period $T$ when amplitude $A$ or gravity $g$ changes],
  [Confusing spring dependence ($m, k$) with pendulum dependence ($L, g$).],
  [Spring $T = 2 pi sqrt(m / k)$ ignores $A$ and $g$. Pendulum $T = 2 pi sqrt(L / g)$ ignores $A$ and $m$.],

  [*4*],
  [Adding $m g y'$ separately after shifting to vertical spring equilibrium],
  [Double-counts gravity once $y'$ is measured from $y_"eq" = m g / k$.],
  [Measure $y'$ from static equilibrium and use $U_"eff" = 1/2 k (y')^2$ and $F_"net" = -k y'$.],

  [*5*],
  [Wrong phase quadrant for $phi$ when $v_0 != 0$],
  [$arctan(-v_0 / (omega x_0))$ returns values only in $(-pi/2, pi/2)$, missing Quadrants II & III.],
  [Check signs of both $x_0 = A cos phi$ and $v_0 = -A omega sin phi$ before locking in $phi$.],

  [*6*],
  [Leaving calculator in Degree mode inside $cos(omega t + phi)$],
  [Angular frequency $omega$ is in $"rad/s"$, so $omega t + phi$ is strictly in radians.],
  [Switch calculator to *RAD* before evaluating any trigonometric kinematics.],

  [*7*],
  [Conserving mechanical energy during an inelastic bullet/clay hit],
  [Inelastic collisions dissipate mechanical energy into heat/deformation.],
  [1. Conserve $p$ *during* impact.\ 2. Conserve $E$ *after* impact with $M_"new" = M + m$.]
)

#v(8pt)
#callout(
  [5-Minute Pre-Exam SHM Diagnostic Checklist],
  [
    - *[ ] ODE Signature Check:* Can I isolate $(d^2 q)/(d t^2) = -("positive constants") dot q$ and read off $omega = sqrt("constants")$ in under 60 seconds?
    - *[ ] Energy-Speed Shortcut:* Do I immediately reach for $v(x) = plus.minus omega sqrt(A^2 - x^2)$ whenever time $t$ is not mentioned?
    - *[ ] Parallel-Axis Reflex:* For any off-center rigid body pendulum, do I automatically write $I_"pivot" = I_"cm" + M d^2$ before substituting into $T = 2 pi sqrt(I_"pivot" / (M g d))$?
    - *[ ] Split-Energy Milestones:* Have I memorized that $K = U_s$ occurs at $x = plus.minus A / sqrt(2)$, while $K = 3 U_s$ occurs at $x = plus.minus A / 2$?
    - *[ ] Collision Two-Step:* When mass sticks to an oscillating block, do I separate the instantaneous momentum step from the post-collision $omega_"new" = sqrt(k / M_"new")$ step?
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 15: AP-STYLE FRQ 1 (STUDENT WORKSPACE)
// ============================================================================
#section-banner("6B", "Timed AP-Style FRQ 1: Ballistic Oscillator & Two-Block Slip", "Suggested Time: 15 Minutes • 15 Points • Calculator Permitted")

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *Prompt:* A block $B$ of mass $M = 1.95 "kg"$ rests at equilibrium ($x = 0$) on a frictionless horizontal surface, attached to a horizontal ideal spring of spring constant $k = 80 "N/m"$ whose left end is fixed to a rigid wall. A clay dart of mass $m = 0.050 "kg"$ traveling horizontally to the right with speed $v_0 = 40 "m/s"$ strikes block $B$ at $t = 0$ and embeds into it instantaneously. Use $g = 10 "m/s"^2$.

    - *(a)* *(3 pts)* Calculate the speed $v_"max"$ of the combined dart-block system immediately after the collision.
    - *(b)* *(4 pts)* Determine the angular frequency $omega$, period $T$, and oscillation amplitude $A$ of the system after the impact.
    - *(c)* *(3 pts)* Write an explicit equation for the position $x(t)$ of the combined system as a function of time $t$ for $t >= 0$, taking $+x$ to the right.
    - *(d)* *(2 pts)* Calculate the speed of the combined system when it passes through position $x = +0.10 "m"$.
    - *(e)* *(3 pts)* Later, while the system is momentarily at rest at its right turning point ($x = +A$), a small block $C$ of mass $m_C = 0.50 "kg"$ is gently placed on top of block $B$. The coefficient of static friction between block $C$ and block $B$ is $mu_s = 0.25$. Determine whether block $C$ will slip on block $B$ during the subsequent oscillation. Justify your answer quantitatively.
  ]
)

#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 8.5pt)[STUDENT WORKSPACE — Show all algebraic steps, substitutions, and SI units clearly.]
#v(4pt)
#block(
  width: 100%,
  height: 4.35in,
  stroke: 0.75pt + border-gray,
  radius: 4pt,
  inset: 8pt,
  [
    #text(fill: rgb("#94A3B8"), size: 8.5pt)[
      *(a)* \ #v(0.55in)
      *(b)* \ #v(0.75in)
      *(c)* \ #v(0.55in)
      *(d)* \ #v(0.55in)
      *(e)*
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 16: AP-STYLE FRQ 1 SCORING RUBRIC
// ============================================================================
#section-banner("6B", "FRQ 1 Official-Style Scoring Rubric (15 Points)", "Point-by-point grading breakdown and common partial-credit deductions.")

#table(
  columns: (0.6fr, 3.8fr, 0.8fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Scoring Criteria & Complete Solution],
  text(fill: white, weight: "bold")[Points],

  [*(a)*],
  [
    *Conservation of horizontal linear momentum during instantaneous impact:* \
    - For a valid statement of momentum conservation: $m v_0 = (m + M) v_"max"$ *(1 pt)* \
    - For correct substitution of masses ($m + M = 0.050 + 1.95 = 2.00 "kg"$): *(1 pt)* \
    $ v_"max" = ((0.050 "kg")(40 "m/s")) / (2.00 "kg") = boxed(1.00 "m/s") $ *(1 pt)*
  ],
  [*3 pts*],

  [*(b)*],
  [
    *Post-collision SHM parameters with $M_"tot" = 2.00 "kg"$:* \
    - For angular frequency: $omega = sqrt(k / (m + M)) = sqrt(80 / 2.00) = sqrt(40) approx boxed(6.32 "rad/s")$ *(1 pt)* \
    - For period: $T = (2 pi) / omega = (2 pi) / 6.325 = boxed(0.993 "s")$ *(1 pt)* \
    - For relating $v_"max" = A omega$ (or $1/2 M_"tot" v_"max"^2 = 1/2 k A^2$): *(1 pt)* \
    - For amplitude: $A = v_"max" / omega = 1.00 / sqrt(40) = sqrt(0.025) approx boxed(0.158 "m")$ *(1 pt)*
  ],
  [*4 pts*],

  [*(c)*],
  [
    *Position function matching $x(0) = 0$ and $v(0) = +1.00 "m/s"$:* \
    - For sinusoidal form with correct amplitude $0.158 "m"$ and $omega = 6.32 "rad/s"$: *(1 pt)* \
    - For correct phase matching initial conditions ($x(0) = 0$, moving $+x$): *(1 pt)* \
    - Complete equation: $boxed(x(t) = 0.158 sin(6.32 t) "m")$ *(or $0.158 cos(6.32 t - pi/2)$)* *(1 pt)*
  ],
  [*3 pts*],

  [*(d)*],
  [
    *Speed at $x = +0.10 "m"$:* \
    - Using $v = omega sqrt(A^2 - x^2)$ (or energy conservation): *(1 pt)* \
    - Substituting $A^2 = 0.025 "m"^2$ and $x = 0.10 "m"$: \
      $ v = sqrt(40) sqrt(0.025 - 0.010) = sqrt(40 times 0.015) = sqrt(0.60) = boxed(0.775 "m/s") $ *(1 pt)*
  ],
  [*2 pts*],

  [*(e)*],
  [
    *Static friction slip check at turning point $x = +A = 0.158 "m"$:* \
    - For computing new system mass $M_"new" = 2.00 + 0.50 = 2.50 "kg"$ and $omega_"new"^2 = k / M_"new" = 80 / 2.50 = 32 "s"^(-2)$: *(1 pt)* \
    - For computing maximum acceleration at turning point ($A$ unchanged since placed at rest): \
      $a_"max" = A omega_"new"^2 = (0.158 "m")(32 "s"^(-2)) = 5.06 "m/s"^2$ *(1 pt)* \
    - Comparing $a_"max"$ to max static friction acceleration $a_"limit" = mu_s g = (0.25)(10) = 2.50 "m/s"^2$: \
      Since $a_"max" = 5.06 "m/s"^2 > 2.50 "m/s"^2$, *yes, block $C$ will slip*! *(1 pt)*
  ],
  [*3 pts*]
)

#v(8pt)
#callout(
  [AP Grader Note on Part (e) Amplitude Conservation],
  [
    Because block $C$ is added at the turning point ($v = 0$), no momentum is lost and elastic potential energy $1/2 k A^2$ is unchanged, so amplitude $A = 0.158 "m"$ remains identical while angular frequency drops from $6.32 "rad/s"$ to $5.66 "rad/s"$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 17: AP-STYLE FRQ 2 (STUDENT WORKSPACE)
// ============================================================================
#section-banner("6C", "Timed AP-Style FRQ 2: Compound Physical Pendulum & Calculus ODE", "Suggested Time: 15 Minutes • 15 Points • Symbolic & Numerical")

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
Prompt: A compound physical pendulum consists of a uniform thin rod of length $L = 0.80 "m"$ and mass $M = 1.50 "kg"$ with a uniform solid sphere of mass $m = 3.00 "kg"$ and radius $R = 0.10 "m"$ rigidly attached to its bottom end. The rod is suspended from a frictionless horizontal axle passing through its top end ($O$), and the center of the sphere is located at distance $L + R = 0.90 "m"$ below pivot $O$. Use $g = 10 "m/s"^2$.
- (a) (3 pts) Calculate the distance $d_"cm"$ from the top pivot $O$ to the center of mass of the combined rod-sphere system.
- (b) (4 pts) Derive the total rotational inertia $I_O$ of the combined system about pivot $O$ symbolically in terms of $M, m, L, R$, and then compute its numerical value. (For a thin rod about its end, $I_"rod" = 1/3 M L^2$; for a solid sphere about its center, $I_"sphere" = 2/5 m R^2$.)
- (c) (3 pts) Write the rotational differential equation of motion for the pendulum when displaced by a small angle $theta$ from the vertical, and simplify it to standard SHM form.
- (d) (3 pts) Calculate the small-angle oscillation period $T$ of the compound pendulum.
- (e) (2 pts) Suppose the sphere is detached and replaced by a hollow spherical shell ($I_"shell" = 2/3 m R^2$) of the exact same mass $m$ and radius $R$. Indicate whether the new oscillation period $T_"new"$ is greater than, less than, or equal to the period found in part (d). Justify your reasoning without redoing the full calculation.
]
)
#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 8.5pt)[STUDENT WORKSPACE — Show all symbolic derivations before plugging in numbers.]
#v(4pt)
#block(
width: 100%,
height: 4.35in,
stroke: 0.75pt + border-gray,
radius: 4pt,
inset: 8pt,
[
#text(fill: rgb("#94A3B8"), size: 8.5pt)[
(a) \ #v(0.55in)
(b) \ #v(0.75in)
(c) \ #v(0.55in)
(d) \ #v(0.55in)
(e)
]
]
)
#pagebreak()
// ============================================================================
// PAGE 18: AP-STYLE FRQ 2 SCORING RUBRIC
// ============================================================================
#section-banner("6C", "FRQ 2 Official-Style Scoring Rubric (15 Points)", "Symbolic rotational inertia, Parallel-Axis Theorem, and small-angle linearization.")
#table(
columns: (0.6fr, 3.8fr, 0.8fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[Scoring Criteria & Complete Solution],
text(fill: white, weight: "bold")[Points],
[(a)],
[
Center of mass position measured downward from pivot $O$: 
- For setting up weighted average with rod CM at $L/2 = 0.40 "m"$ and sphere CM at $L + R = 0.90 "m"$: (1 pt) 
$ d_"cm" = (M (L/2) + m (L + R)) / (M + m) $ (1 pt) 
- Substituting values: 
$ d_"cm" = ((1.50)(0.40) + (3.00)(0.90)) / (1.50 + 3.00) = (0.60 + 2.70) / 4.50 = 3.30 / 4.50 = boxed(0.733 "m") $ (1 pt)
],
[3 pts],
[(b)],
[
Total rotational inertia $I_O$ about pivot $O$: 
- For applying the Parallel-Axis Theorem to the solid sphere ($d_"sphere" = L + R$): 
$ I_"sphere, O" = 2/5 m R^2 + m (L + R)^2 $ (1 pt) 
- For complete symbolic expression: 
$ I_O = 1/3 M L^2 + 2/5 m R^2 + m (L + R)^2 $ (1 pt) 
- For numerical substitution: 
$ I_O = 1/3 (1.50)(0.80)^2 + 2/5 (3.00)(0.10)^2 + (3.00)(0.90)^2 $ (1 pt) 
$ I_O = 0.320 + 0.012 + 2.430 = boxed(2.762 "kg" dot "m"^2) $ (1 pt)
],
[4 pts],
[(c)],
[
Small-angle differential equation of motion: 
- For Newton's 2nd Law for rotation: $tau_"net" = I_O alpha arrow.r.double -(M + m) g d_"cm" sin theta = I_O (d^2 theta)/(d t^2)$ (1 pt) 
- For applying small-angle approximation $sin theta approx theta$: (1 pt) 
- Simplified SHM differential equation: 
$ boxed((d^2 theta)/(d t^2) = -(((M + m) g d_"cm") / I_O) theta) quad "or" quad (d^2 theta)/(d t^2) = -(11.95 "s"^(-2)) theta $ (1 pt)
],
[3 pts],
[(d)],
[
Small-angle oscillation period $T$: 
- For identifying $omega = sqrt(((M + m) g d_"cm") / I_O)$ and $T = 2 pi / omega$: (1 pt) 
- Computing $(M + m) g d_"cm" = (4.50 "kg")(10 "m/s"^2)(0.7333 "m") = 33.0 "N" dot "m"$: (1 pt) 
- Final period: 
$ T = 2 pi sqrt((2.762) / (33.0)) = 2 pi sqrt(0.0837) = 2 pi (0.2893) = boxed(1.82 "s") $ (1 pt)
],
[3 pts],
[(e)],
[
Comparison with hollow spherical shell ($I_"shell" = 2/3 m R^2$): 
- Selecting Greater than (1 pt) 
- Justification: Because $2/3 m R^2 > 2/5 m R^2$, replacing the solid sphere with a hollow shell increases total rotational inertia $I_O$ while keeping total mass $(M + m)$ and center-of-mass distance $d_"cm"$ unchanged. Since $T = 2 pi sqrt(I_O / ((M + m) g d_"cm"))$, a larger $I_O$ yields a larger period $T_"new"$. (1 pt)
],
[2 pts]
)
#pagebreak()
// ============================================================================
// PAGE 19: AP-STYLE FRQ 3 & FRQ 4 (STUDENT WORKSPACES)
// ============================================================================
#section-banner("6D", "Timed AP-Style FRQs 3 & 4: Rolling Cylinder & Potential Well", "Suggested Time: 15 Minutes Each • 15 Points Each")
#block(
width: 100%,
fill: rgb("#F8FAFC"),
stroke: 0.75pt + border-gray,
inset: 8.5pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 9.5pt)[FRQ 3: Rolling Solid Cylinder Attached to Parallel Springs (15 Points)]
#v(2pt)
A uniform solid cylinder of mass $M = 4.0 "kg"$ and radius $R = 0.20 "m"$ ($I_"cm" = 1/2 M R^2$) rests on a rough horizontal surface. Its central axle is connected to two ideal horizontal springs of constants $k_1 = 120 "N/m"$ and $k_2 = 180 "N/m"$ anchored to opposite walls, such that both springs are unstretched at $x = 0$. The cylinder is pulled to $x_0 = +0.15 "m"$ and released from rest, rolling without slipping.
- (a) (4 pts) Derive the differential equation of motion for the cylinder's center of mass position $x(t)$ in terms of $M, k_1, k_2$.
- (b) (4 pts) Calculate the angular frequency $omega$, period $T$, and maximum translational speed $v_"max"$ of the cylinder.
- (c) (4 pts) Calculate the magnitude and direction of the static friction force $f_s$ acting on the cylinder at the instant of release ($x = +0.15 "m"$).
- (d) (3 pts) Determine the minimum coefficient of static friction $mu_"s, min"$ required so that the cylinder rolls without slipping throughout the entire oscillation. Use $g = 10 "m/s"^2$.
]
)
#v(5pt)
#block(
width: 100%,
height: 1.85in,
stroke: 0.75pt + border-gray,
radius: 4pt,
inset: 7pt,
[#text(fill: rgb("#94A3B8"), size: 8pt)[FRQ 3 Workspace:]]
)
#v(8pt)
#block(
width: 100%,
fill: rgb("#F8FAFC"),
stroke: 0.75pt + border-gray,
inset: 8.5pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 9.5pt)[FRQ 4: Calculus Potential Energy Well & Small-Oscillation Linearization (15 Points)]
#v(2pt)
A particle of mass $m = 0.50 "kg"$ moves along the $x$-axis under the influence of a conservative force with potential energy function $U(x) = U_0 (a^2 / x^2 - (2 a) / x)$ for $x > 0$, where $U_0 = 16 "J"$ and $a = 0.50 "m"$.
- (a) (3 pts) Derive the force function $F(x)$ acting on the particle.
- (b) (3 pts) Find the stable equilibrium position $x_"eq"$ of the particle and the minimum potential energy $U(x_"eq")$.
- (c) (5 pts) Using a Taylor expansion (or second derivative $k_"eff" = U''(x_"eq")$), show that for small displacements $Delta x = x - x_"eq"$, the particle undergoes Simple Harmonic Motion, and calculate its small-oscillation period $T$.
- (d) (4 pts) The particle is released from rest at $x_1 = 0.40 "m"$. Determine its speed as it passes through $x_"eq"$, and state whether its actual period is greater than, less than, or equal to the small-oscillation period in part (c).
]
)
#v(5pt)
#block(
width: 100%,
height: 1.85in,
stroke: 0.75pt + border-gray,
radius: 4pt,
inset: 7pt,
[#text(fill: rgb("#94A3B8"), size: 8pt)[FRQ 4 Workspace:]]
)
#pagebreak()
// ============================================================================
// PAGE 20: FRQ 3 & FRQ 4 SCORING RUBRICS (MASTER KEY)
// ============================================================================
#section-banner("6E", "FRQs 3 & 4 Official-Style Scoring Rubrics", "Complete calculus derivations and numerical answers for final self-grading.")
#text(weight: "bold", fill: navy, size: 9.5pt)[FRQ 3 Scoring Rubric (15 Points Total)]
#v(3pt)
#table(
columns: (0.6fr, 3.8fr, 0.8fr),
inset: 5.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[Scoring Criteria & Complete Solution],
text(fill: white, weight: "bold")[Points],
[(a)],
[
- Parallel restoring force: $F_"springs" = -(k_1 + k_2) x$ (1 pt) 
- Translation & rolling torque: $-(k_1 + k_2) x + f_s = M a_"cm"$ and $-f_s R = (1/2 M R^2)(a_"cm" / R) arrow.r.double f_s = -1/2 M a_"cm"$ (2 pts) 
- Combined ODE: $3/2 M (d^2 x)/(d t^2) = -(k_1 + k_2) x arrow.r.double boxed((d^2 x)/(d t^2) = -((2(k_1 + k_2)) / (3 M)) x)$ (1 pt)
],
[4 pts],
[(b)],
[
- $k_"eff" = 120 + 180 = 300 "N/m"$; $omega = sqrt((2(300)) / (3(4.0))) = sqrt(50) = boxed(7.07 "rad/s")$ (2 pts) 
- $T = (2 pi) / sqrt(50) = boxed(0.889 "s")$; $v_"max" = A omega = (0.15)(7.07) = boxed(1.06 "m/s")$ (2 pts)
],
[4 pts],
[(c)],
[
- At $x = +0.15 "m"$, $a_"cm" = -omega^2 x = -(50)(0.15) = -7.50 "m/s"^2$ (2 pts) 
- $f_s = -1/2 M a_"cm" = -1/2 (4.0)(-7.50) = boxed(+15.0 "N (to the right, " +x ")")$ (2 pts)
],
[4 pts],
[(d)],
[
- $f_"s, max" = mu_"s, min" M g arrow.r.double 15.0 = mu_"s, min" (4.0)(10) arrow.r.double mu_"s, min" = 15.0 / 40 = boxed(0.375)$ (3 pts)
],
[3 pts]
)
#v(8pt)
#text(weight: "bold", fill: navy, size: 9.5pt)[FRQ 4 Scoring Rubric (15 Points Total)]
#v(3pt)
#table(
columns: (0.6fr, 3.8fr, 0.8fr),
inset: 5.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { accent-blue } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[Scoring Criteria & Complete Solution],
text(fill: white, weight: "bold")[Points],
[(a)],
[
- $F(x) = -(d U)/(d x) = -U_0 (-(2 a^2) / x^3 + (2 a) / x^2) = boxed(((2 U_0 a) / x^2) (a / x - 1))$ (3 pts)
],
[3 pts],
[(b)],
[
- Set $F(x_"eq") = 0 arrow.r.double a / x_"eq" = 1 arrow.r.double boxed(x_"eq" = a = 0.50 "m")$ (2 pts) 
- $U(0.50) = 16 (1 - 2) = boxed(-16.0 "J")$ (1 pt)
],
[3 pts],
[(c)],
[
- $k_"eff" = U''(a) = U_0 ((6 a^2) / a^4 - (4 a) / a^3) = (2 U_0) / a^2 = (2(16)) / (0.50)^2 = 128 "N/m"$ (3 pts) 
- $m (d^2 (Delta x))/(d t^2) = -k_"eff" Delta x arrow.r.double omega = sqrt(128 / 0.50) = 16 "rad/s" arrow.r.double T = (2 pi) / 16 = boxed(0.393 "s")$ (2 pts)
],
[5 pts],
[(d)],
[
- $U(0.40) = 16 (0.25 / 0.16 - 1.0 / 0.40) = 16 (1.5625 - 2.50) = -15.0 "J"$; $Delta K = (-15.0) - (-16.0) = 1.0 "J"$ (2 pts) 
- $1/2 (0.50) v^2 = 1.0 arrow.r.double v = boxed(2.0 "m/s")$; Actual period is greater because the well softens ($U$ flattens) for $x > a$. (2 pts)
],
[4 pts]
)