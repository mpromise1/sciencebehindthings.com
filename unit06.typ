#import "template.typ": *

#show: unit-doc.with(
  unit-num: "06",
  title: "Simple Harmonic Motion (SHM)",
  subtitle: "Differential Equations, Energy Transformations, and Physical/Torsional Pendulums"
)

= Differential Equation & Kinematics of SHM

Simple Harmonic Motion occurs whenever a system experiences a linear restoring force (or torque) directly proportional to its displacement from stable equilibrium and directed back toward that equilibrium.

== Defining Differential Equation

#formula-box("SHM Governing Differential Equation & General Solution")[
  *Linear & Angular Forms:*
  $ (d^2 x) / (d t^2) = -omega^2 x, quad (d^2 theta) / (d t^2) = -omega^2 theta $
  *Time-Domain Kinematic Equations:*
  $ x(t) = A cos(omega t + phi) $
  $ v(t) = (d x) / (d t) = -A omega sin(omega t + phi), quad v_("max") = A omega $
  $ a(t) = (d^2 x) / (d t^2) = -A omega^2 cos(omega t + phi) = -omega^2 x(t), quad a_("max") = A omega^2 $
]

- *Amplitude ($A$):* Maximum displacement from equilibrium ($x = 0$), determined solely by initial conditions ($x_0, v_0$).
- *Angular Frequency ($omega$):* Measured in $"rad/s"$, determined strictly by physical system parameters (e.g., $k, m, L, I$) and *independent* of amplitude $A$.
- *Period ($T$) & Frequency ($f$):*
  $ T = (2 pi) / omega = 1 / f, quad f = omega / (2 pi) $
- *Phase Constant ($phi$):* Determined by initial position $x_0 = A cos phi$ and initial velocity $v_0 = -A omega sin phi$, giving $tan phi = -v_0 / (omega x_0)$.

#ap-tip[
  Whenever an AP Physics C free-response question asks you to *"write, but do not solve, a differential equation"* or *"show that the motion is simple harmonic,"* manipulate Newton's Second Law ($F_("net") = m a$ or $tau_("net") = I alpha$) into the exact form $(d^2 x) / (d t^2) = -("constants") dot x$. Immediately identify $omega = sqrt("constants")$ and $T = (2 pi) / omega$.
]

#pagebreak()

= Energy & Mass-Spring Oscillators

In the absence of friction or damping, total mechanical energy in SHM remains constant, continuously oscillating between kinetic energy ($K$) and elastic potential energy ($U_s$).

== Conservation of Energy in SHM

#formula-box("Energy Equations & Speed as a Function of Position")[
  *Total Mechanical Energy:*
  $ E_("total") = K(t) + U_s(t) = 1 / 2 m v^2 + 1 / 2 k x^2 = 1 / 2 k A^2 = 1 / 2 m v_("max")^2 $
  *Instantaneous Speed at Position $x$:*
  $ v(x) = plus.minus omega sqrt(A^2 - x^2) $
]

- At maximum displacement ($x = plus.minus A$): $K = 0$ and $U_s = E_("total") = 1 / 2 k A^2$.
- At equilibrium ($x = 0$): $U_s = 0$ and $K = E_("total") = 1 / 2 m v_("max")^2$.
- When $x = plus.minus A / sqrt(2)$: Energy splits equally ($K = U_s = 1 / 2 E_("total")$).

== Horizontal vs. Vertical Mass-Spring Systems

For an ideal spring obeying Hooke's Law ($F_s = -k x$), attaching a mass $m$ yields $-k x = m (d^2 x) / (d t^2)$, giving:

$ omega = sqrt(k / m), quad T = 2 pi sqrt(m / k) $

- *Vertical Spring Equilibrium Shift:* Hanging a mass $m$ vertically stretches the spring by a static equilibrium distance $Delta y_0 = (m g) / k$. Measuring displacement $y'$ from this *new* equilibrium position cancels gravity out of the net restoring force ($F_("net") = -k y'$), leaving the period $T = 2 pi sqrt(m / k)$ completely unchanged.

#side-note("Imperial Intuition Note: Spring Constants & Suspension Frequency")[
  In SI units, spring stiffness $k$ is measured in $"N/m"$ (e.g., a $400 "kg"$ quarter-car corner on a $k = 36,000 "N/m"$ coil spring oscillates at $f approx 1.51 "Hz"$). In US automotive engineering, spring rates are specified in $"lbf/in"$ ($1 "lbf/in" approx 175.13 "N/m"$). Always convert spring rates to $"N/m"$ and masses to $"kg"$ before substituting into $T = 2 pi sqrt(m / k)$.
]

#pagebreak()

= Pendulum Systems (Small-Angle Calculus)

For rotational oscillators undergoing small angular displacements ($theta lt.eq.slant 15 degree$), the small-angle approximation ($sin theta approx theta$ in radians) linearizes the restoring torque into SHM.

== Comparison of Pendulum Archetypes

#table(
  columns: (1.2fr, 1.5fr, 1.3fr, 1.3fr),
  inset: 8pt,
  align: left,
  fill: (col, row) => if row == 0 { rgb("#1e3a8a") } else if calc.odd(row) { rgb("#f8fafc") } else { white },
  stroke: 0.5pt + rgb("#cbd5e1"),
  [#text(fill: white, weight: "bold")[Oscillator Type]],
  [#text(fill: white, weight: "bold")[Restoring Torque & ODE]],
  [#text(fill: white, weight: "bold")[Angular Freq. ($omega$)]],
  [#text(fill: white, weight: "bold")[Period ($T$)]],

  [*Simple Pendulum* \ (Point mass $m$, length $L$)],
  [$tau = -m g L sin theta approx -m g L theta$ \ $(d^2 theta) / (d t^2) = -g / L theta$],
  [$omega = sqrt(g / L)$],
  [$T = 2 pi sqrt(L / g)$],

  [*Physical Pendulum* \ (Rigid body $I$, pivot-to-CM $d$)],
  [$tau = -M g d sin theta approx -M g d theta$ \ $(d^2 theta) / (d t^2) = -(M g d) / I theta$],
  [$omega = sqrt((M g d) / I)$],
  [$T = 2 pi sqrt(I / (M g d))$],

  [*Torsional Pendulum* \ (Torsion constant $kappa$)],
  [$tau = -kappa theta$ (exact for all angles) \ $(d^2 theta) / (d t^2) = -kappa / I theta$],
  [$omega = sqrt(kappa / I)$],
  [$T = 2 pi sqrt(I / kappa)$],
)

#v(6pt)

== Worked Calculus Derivation: Uniform Rod Physical Pendulum
*Problem:* A uniform thin rod of mass $M$ and length $L$ is pivoted about a frictionless horizontal pin located a distance $d = L / 3$ from its center of mass. Derive its small-angle oscillation period $T$.

*Solution:*
1. *Compute Rotational Inertia ($I$) about the pivot using the Parallel-Axis Theorem:*
   $ I = I_("cm") + M d^2 = 1 / 12 M L^2 + M (L / 3)^2 = M L^2 (1 / 12 + 1 / 9) = 7 / 36 M L^2 $
2. *Apply Rotational Second Law ($sum tau = I alpha$) for small $theta$ ($sin theta approx theta$):*
   $ -M g (L / 3) theta = (7 / 36 M L^2) (d^2 theta) / (d t^2) arrow.r.double (d^2 theta) / (d t^2) = -((1 / 3) M g L) / ((7 / 36) M L^2) theta = -((12 g) / (7 L)) theta $
3. *Extract $omega$ and Period $T$:*
   $ omega = sqrt((12 g) / (7 L)) arrow.r.double T = (2 pi) / omega = 2 pi sqrt((7 L) / (12 g)) $

#pagebreak()

#set par(leading: 0.52em)
#show heading.where(level: 2): set block(above: 7pt, below: 3pt)
#set block(spacing: 6pt)

= AP Calculus FRQ Practice & Scoring Guide

== FRQ 1: Inelastic Collision into a Spring Oscillator
*Prompt:* A block of mass $M = 1.50 "kg"$ rests on a frictionless horizontal surface attached to an ideal spring of constant $k = 200 "N/m"$. A clay lump of mass $m = 0.50 "kg"$ traveling horizontally at $v_0 = 8.0 "m/s"$ strikes and sticks to the block at $t = 0$.
- *(a)* Calculate the speed $v_("max")$ of the combined block-clay system immediately after impact.
- *(b)* Determine the amplitude $A$ and period $T$ of the resulting simple harmonic motion.
- *(c)* Write the position function $x(t)$ taking $x = 0$ at equilibrium and the initial impact direction as $+x$.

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
  *(a) Impact Speed (2 Points):* Conserve linear momentum during the instantaneous collision:
  $ m v_0 = (m + M) v_("max") arrow.r.double v_("max") = ((0.50 "kg")(8.0 "m/s")) / (0.50 "kg" + 1.50 "kg") = 2.0 "m/s" $
  *(b) Amplitude & Period (3 Points):* Use post-impact energy ($1/2 (m+M) v_("max")^2 = 1/2 k A^2$) and system mass $M_("tot") = 2.00 "kg"$:
  $ omega = sqrt(k / (m + M)) = sqrt(200 / 2.00) = 10 "rad/s", quad A = v_("max") / omega = (2.0) / 10 = 0.20 "m", quad T = (2 pi) / omega = (2 pi) / 10 approx 0.628 "s" $
  *(c) Position Function (2 Points):* Since $x(0) = 0$ and $v(0) = +v_("max")$, use sine (or cosine with $phi = -pi / 2$):
  $ x(t) = 0.20 sin(10 t) "meters" $
]

== FRQ 2: Physical Pendulum Pivot Optimization
*Prompt:* A uniform meterstick ($L = 1.00 "m"$, mass $M$) oscillates as a physical pendulum about a pivot located a distance $d$ from its center of mass ($I_("cm") = 1/12 M L^2$).
- *(a)* Derive an expression for the period $T(d)$ in terms of $L$, $d$, and $g$.
- *(b)* Use calculus ($d T / d d = 0$) to find the pivot distance $d_("min")$ that minimizes the oscillation period.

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
  *(a) Period as a Function of $d$ (3 Points):* Substitute $I = 1/12 M L^2 + M d^2$ into $T = 2 pi sqrt(I / (M g d))$:
  $ T(d) = 2 pi sqrt((1/12 M L^2 + M d^2) / (M g d)) = 2 pi sqrt((L^2 / 12 + d^2) / (g d)) = 2 pi sqrt(1 / g (L^2 / (12 d) + d)) $
  *(b) Calculus Minimization (3 Points):* Minimize the radicand $f(d) = L^2 / (12 d) + d$ by setting $f'(d) = 0$:
  $ (d f) / (d d) = -L^2 / (12 d^2) + 1 = 0 arrow.r.double d^2 = L^2 / 12 arrow.r.double d_("min") = L / sqrt(12) = (1.00 "m") / (2 sqrt(3)) approx 0.289 "m" $
]

#ap-tip[
  Notice in FRQ 1(b) that $A = v_("max") / omega$ is much faster than solving $1/2 k A^2 = 1/2 m v_("max")^2$ from scratch once you already know $omega$. Always compute $omega$ first!
]
