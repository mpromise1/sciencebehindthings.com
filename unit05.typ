#import "template.typ": *

#show: unit-doc.with(
  unit-num: "05",
  title: "Torque & Rotational Dynamics",
  subtitle: "Rotational Kinematics, Moment of Inertia Calculus, Rolling Motion & Angular Momentum"
)

= Rotational Kinematics & Moment of Inertia

Rigid-body rotation mirrors linear kinematics by mapping translational variables ($x, v, a, m$) to angular equivalents ($theta, omega, alpha, I$) about a fixed axis.

== Calculus Relationships & Rotational Analogues

#formula-box("Rotational Kinematics (Constant & Variable Angular Acceleration)")[
  *Calculus Definitions:*
  $ omega = (d theta) / (d t), quad alpha = (d omega) / (d t) = (d^2 theta) / (d t^2) = omega (d omega) / (d theta) $

  *Constant Angular Acceleration ($alpha = "const"$):*
  $ omega_f = omega_i + alpha t, quad Delta theta = omega_i t + 1 / 2 alpha t^2, quad omega_f^2 = omega_i^2 + 2 alpha Delta theta $

  *Tangential-Angular Bridge (at radius $r$ from axis):*
  $ s = r theta, quad v_t = r omega, quad a_t = r alpha, quad a_c = v_t^2 / r = r omega^2 $
]

== Moment of Inertia ($I$) & Parallel-Axis Theorem

Moment of inertia measures rotational resistance to angular acceleration and depends on how mass is distributed relative to the chosen axis of rotation:

#formula-box("Moment of Inertia Definitions")[
  *Discrete System:* $ I = sum_(i=1)^N m_i r_i^2 $
  *Continuous Rigid Body:* $ I = integral r^2 \, d m $
  *Parallel-Axis Theorem:* $ I = I_("cm") + M d^2 $
  *(where $d$ is the perpendicular distance between the center-of-mass axis and a parallel axis)*
]

#table(
  columns: (1.8fr, 1.4fr, 1.4fr),
  inset: 7pt,
  align: left,
  fill: (col, row) => if row == 0 { rgb("#1e3a8a") } else if calc.odd(row) { rgb("#f8fafc") } else { white },
  stroke: 0.5pt + rgb("#cbd5e1"),
  [#text(fill: white, weight: "bold")[Common Rigid Body]],
  [#text(fill: white, weight: "bold")[Axis Location]],
  [#text(fill: white, weight: "bold")[Moment of Inertia ($I$)]],

  [Thin Hoop / Cylindrical Shell], [Central symmetry axis], [$M R^2$],
  [Solid Cylinder / Uniform Disk], [Central symmetry axis], [$1 / 2 M R^2$],
  [Thin Uniform Rod (length $L$)], [Center, perpendicular to rod], [$1 / 12 M L^2$],
  [Thin Uniform Rod (length $L$)], [One end, perpendicular to rod], [$1 / 3 M L^2$],
  [Solid Uniform Sphere], [Diameter through center], [$2 / 5 M R^2$],
  [Thin Hollow Spherical Shell], [Diameter through center], [$2 / 3 M R^2$],
)

#ap-tip[
  Never memorize end-pivoted rod or off-center disk formulas separately—derive them in 5 seconds using $I = I_("cm") + M d^2$. For a rod pivoted at its end ($d = L / 2$): $I = 1 / 12 M L^2 + M (L / 2)^2 = 1 / 3 M L^2$.
]

#pagebreak()

= Torque, Rotational Dynamics & Work-Energy

A force $arrow(F)$ applied at position vector $arrow(r)$ relative to a pivot produces a torque $arrow(tau)$ that drives angular acceleration.

== Newton's Second Law for Rotation

#formula-box("Torque & Rotational Dynamics")[
  $ arrow(tau) = arrow(r) times arrow(F) arrow.r.double tau = r F sin phi = r_perp F = r F_perp $
  $ sum tau_("ext") = I alpha = (d L) / (d t) $
  *Rotational Kinetic Energy, Work & Power:*
  $ K_("rot") = 1 / 2 I omega^2, quad W_("rot") = integral_(theta_1)^(theta_2) tau \, d theta, quad P_("rot") = tau omega $
]

#side-note("Imperial Intuition Note: Torque & Power")[
  In SI units, torque is measured in *Newton-meters* ($"N" dot "m"$). In US Customary engineering, torque is measured in *pound-feet* ($"lbf" dot "ft"$, where $1 "lbf" dot "ft" approx 1.356 "N" dot "m"$), and rotational power obeys $"HP" = (tau_("lbf" dot "ft") dot "RPM") / 5252$. Always convert to $"N" dot "m"$, $"rad/s"$, and Watts before solving AP calculus integrals.
]

== Rolling Without Slipping

When an object of radius $R$ rolls smoothly without slipping on a stationary surface, static friction ($f_s$) prevents sliding at the point of contact without dissipating mechanical energy:

#formula-box("No-Slip Kinematic & Energy Constraints")[
  *Kinematic Coupling:*
  $ x_("cm") = R theta, quad v_("cm") = R omega, quad a_("cm") = R alpha $
  *Total Kinetic Energy:*
  $ K_("total") = K_("trans") + K_("rot") = 1 / 2 M v_("cm")^2 + 1 / 2 I_("cm") omega^2 = 1 / 2 M v_("cm")^2 (1 + I_("cm") / (M R^2)) $
]

#ap-tip[
  On an incline of angle $theta$, a rolling object's linear acceleration depends *only* on its shape factor $c = I_("cm") / (M R^2)$: $a_("cm") = (g sin theta) / (1 + c)$. A solid cylinder ($c = 1/2$) always beats a thin hoop ($c = 1$) down the ramp regardless of mass or radius.
]

#pagebreak()

== Worked Examples: Coupled Translation & Rotation

=== Example 1: Pulley with Non-Negligible Mass
*Problem:* A block of mass $m = 2.0 "kg"$ hangs from a light string wrapped around a solid cylindrical pulley of mass $M = 4.0 "kg"$ and radius $R = 0.25 "m"$ ($I = 1 / 2 M R^2$). Find the downward acceleration $a$ of the block and tension $T$ when released from rest.

#formula-box("Step-by-Step Dynamics Solution")[
  1. *Block (Linear $sum F_y = m a$):*
     $ m g - T = m a arrow.r.double T = m(g - a) $
  2. *Pulley (Rotational $sum tau = I alpha$ with $alpha = a / R$):*
     $ T R = (1 / 2 M R^2) (a / R) arrow.r.double T = 1 / 2 M a $
  3. *Solve simultaneously (using $g = 9.8 "m/s"^2$):*
     $ m(g - a) = 1 / 2 M a arrow.r.double a = (m g) / (m + 1 / 2 M) = ((2.0)(9.8)) / (2.0 + 2.0) = 4.9 "m/s"^2 $
     $ T = 1 / 2 (4.0 "kg")(4.9 "m/s"^2) = 9.8 "N" $
]

#v(6pt)

=== Example 2: Solid Sphere Rolling Down an Incline
*Problem:* A solid sphere ($I_("cm") = 2 / 5 M R^2$) of mass $M = 3.0 "kg"$ and radius $R = 0.10 "m"$ starts from rest at height $h = 1.4 "m"$ on a rough incline and rolls without slipping. Find its translational speed $v_("cm")$ at the bottom.

#formula-box("Step-by-Step Energy Solution")[
  1. *Apply Conservation of Mechanical Energy ($U_(g,i) = K_("trans") + K_("rot")$):*
     $ M g h = 1 / 2 M v_("cm")^2 + 1 / 2 (2 / 5 M R^2) (v_("cm") / R)^2 = 1 / 2 M v_("cm")^2 (1 + 2 / 5) = 7 / 10 M v_("cm")^2 $
  2. *Solve for $v_("cm")$ (notice $M$ and $R$ cancel out):*
     $ v_("cm") = sqrt((10 / 7) g h) = sqrt((10 / 7)(9.8 "m/s"^2)(1.4 "m")) = sqrt(19.6) approx 4.43 "m/s" $
]

#pagebreak()

= Angular Momentum & Conservation Laws

Angular momentum quantifies rotational inertia in motion for both point particles moving past a reference origin and rotating rigid bodies.

== Point Particles vs. Rigid Bodies

#formula-box("Angular Momentum & Rotational Impulse")[
  *Point Particle (relative to origin $O$):*
  $ arrow(L) = arrow(r) times arrow(p) = m (arrow(r) times arrow(v)) arrow.r.double L = r m v sin phi = m v r_perp $

  *Rigid Body Rotating About a Symmetry Axis:*
  $ arrow(L) = I arrow(omega) $

  *Angular Impulse-Momentum Theorem:*
  $ arrow(J)_("ang") = integral_(t_1)^(t_2) arrow(tau)_("net") \, d t = Delta arrow(L) = I arrow(omega)_f - I arrow(omega)_i $
]

== Conservation of Angular Momentum

When the net external torque acting on a system about a chosen pivot is zero ($sum arrow(tau)_("ext") = 0$), total angular momentum is strictly conserved:

$ sum arrow(L)_i = sum arrow(L)_f quad arrow.r.double quad I_i omega_i = I_f omega_f $

#table(
  columns: (1.5fr, 1.3fr, 1.8fr),
  inset: 7pt,
  align: left,
  fill: (col, row) => if row == 0 { rgb("#1e3a8a") } else if calc.odd(row) { rgb("#f8fafc") } else { white },
  stroke: 0.5pt + rgb("#cbd5e1"),
  [#text(fill: white, weight: "bold")[System Scenario]],
  [#text(fill: white, weight: "bold")[Conserved Quantities]],
  [#text(fill: white, weight: "bold")[Governing Conservation Setup]],

  [*Spinning Skater / Turntable* \ (internal radial mass shift)],
  [$L$ conserved \ ($K_("rot")$ changes)],
  [$I_i omega_i = I_f omega_f$ \ Pulling mass inward decreases $I$, increasing $omega$ and $K_("rot")$],

  [*Dart Hitting Pivoted Rod* \ (inelastic rotational impact)],
  [$L$ conserved about pivot \ ($p$ and $K$ NOT conserved)],
  [$m v_0 d = (I_("rod") + m d^2) omega_f$ \ Pivot exerts external reaction impulse ($Delta p != 0$), but $tau_("pivot") = 0$],

  [*Elliptical Planetary Orbit* \ (central gravitational force)],
  [$L$ and $E_("mech")$ conserved],
  [$m r_p v_p = m r_a v_a$ (Kepler's 2nd Law) \ Gravity points directly at focus ($r times F_g = 0 arrow.r.double tau = 0$)],
)

#v(6pt)

#ap-tip[
  In any collision involving a fixed pivot (like a bullet striking a hinged rod), *never* use conservation of linear momentum—the hinge exerts an unknown external reaction force during impact. Place your origin at the hinge so the hinge force has zero moment arm ($r_perp = 0$), guaranteeing $sum tau_("ext") = 0$ and conserving $L$.
]

#pagebreak()

// Tighten spacing on the FRQ page only so all boxes fit cleanly on Page 6
#set par(leading: 0.52em)
#show heading.where(level: 2): set block(above: 7pt, below: 3pt)
#set block(spacing: 6pt)

= AP Calculus FRQ Practice & Scoring Guide

#set par(leading: 0.55em)
#show heading.where(level: 2): set block(above: 8pt, below: 4pt)

= AP Calculus FRQ Practice & Scoring Guide

== FRQ 1: Moment of Inertia Integration (Non-Uniform Rod)
*Prompt:* A thin rod of length $L = 3.0 "m"$ lies along the $x$-axis from $x = 0$ to $x = L$. Its linear mass density is given by $lambda(x) = beta x$, where $beta = 0.40 "kg/m"^2$.
- *(a)* Derive the rod's total mass $M$ in terms of $beta$ and $L$, and calculate its value.
- *(b)* Derive the rod's moment of inertia $I_0$ about a perpendicular axis through $x = 0$ in terms of $M$ and $L$, and compute its numerical value.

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
  *(a) Total Mass Integration (3 Points):* Set $d m = lambda(x) \, d x = beta x \, d x$:
  $ M = integral_0^L beta x \, d x = beta [ x^2 / 2 ]_0^L = 1 / 2 beta L^2 = 1 / 2 (0.40 "kg/m"^2)(3.0 "m")^2 = 1.80 "kg" $
  *(b) Moment of Inertia Integration (4 Points):* Integrate $I_0 = integral r^2 \, d m$ with $r = x$:
  $ I_0 = integral_0^L x^2 (beta x \, d x) = beta integral_0^L x^3 \, d x = beta [ x^4 / 4 ]_0^L = 1 / 4 beta L^4 = 1 / 2 (1 / 2 beta L^2) L^2 = 1 / 2 M L^2 $
  $ I_0 = 1 / 2 (1.80 "kg")(3.0 "m")^2 = 8.10 "kg" dot "m"^2 $
]

== FRQ 2: Inelastic Rotational Impact & Angular Swing
*Prompt:* A uniform thin rod of mass $M = 1.5 "kg"$ and length $L = 2.0 "m"$ ($I_("end") = 1 / 3 M L^2$) hangs vertically at rest from a frictionless pivot at its top end. A lump of clay of mass $m = 0.50 "kg"$ traveling horizontally at $v_0 = 8.0 "m/s"$ strikes and sticks to the bottom tip of the rod ($r = L$).
- *(a)* Calculate the angular speed $omega_f$ of the rod-clay system immediately after the collision.
- *(b)* Determine the maximum angle $theta_("max")$ from the vertical reached by the rod as it swings upward.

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
  *(a) Phase 1 — Angular Momentum Conservation About Pivot (4 Points):*
$ I_("sys") = 1 / 3 M L^2 + m L^2 = 1 / 3 (1.5)(2.0)^2 + (0.50)(2.0)^2 = 2.0 + 2.0 = 4.0 "kg" dot "m"^2 $
$ L_i = L_f arrow.r.double m v_0 L = I_("sys") omega_f arrow.r.double omega_f = ((0.50)(8.0)(2.0)) / (4.0) = 2.0 "rad/s" $
(b) Phase 2 — Post-Impact Mechanical Energy Conservation (3 Points):
Center of mass of rod rises $Delta y_("rod") = (L / 2)(1 - cos theta_("max"))$, clay rises $Delta y_("clay") = L(1 - cos theta_("max"))$:
$ 1 / 2 I_("sys") omega_f^2 = M g (L / 2)(1 - cos theta_("max")) + m g L(1 - cos theta_("max")) $
$ 1 / 2 (4.0)(2.0)^2 = [ (1.5)(9.8)(1.0) + (0.50)(9.8)(2.0) ](1 - cos theta_("max")) arrow.r.double 8.0 = 24.5 (1 - cos theta_("max")) $
$ cos theta_("max") = 1 - 8.0 / 24.5 = 0.6735 arrow.r.double theta_("max") = arccos(0.6735) = 47.7 degree $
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
#text(size: 9pt)[Notice how FRQ 2 splits into two distinct regimes: angular momentum ($L$) is conserved only during the instantaneous impact, while mechanical energy ($K + U_g$) is conserved only during the smooth upward swing afterward.]
]
