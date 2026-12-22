#import "template.typ": *

#show: unit-doc.with(
  unit-num: "07",
  title: "Gravitation & Orbital Mechanics",
  subtitle: "Universal Gravitation, Shell Theorem, Orbital Energy, and Kepler's Laws"
)

= Universal Gravitation & Gravitational Fields

Every pair of point masses attracts each other with a central, conservative gravitational force directed along the line joining their centers.

== Newton's Law of Universal Gravitation

#formula-box("Universal Gravitation & Gravitational Field Vector")[
  *Gravitational Force Between Two Masses:*
  $ arrow(F)_g = -(G M m) / r^2 hat(r), quad G = 6.67 times 10^(-11) "N" dot "m"^2 / "kg"^2 $
  *Gravitational Field Strength ($arrow(g) = arrow(F)_g / m$):*
  $ g(r) = (G M) / r^2 quad ("units: N/kg or m/s"^2) $
]

== Newton's Shell Theorem (Spherical Mass Distributions)
For a spherically symmetric body of total mass $M$ and radius $R$:
1. *Outside the Sphere ($r gt.eq.slant R$):* The body exerts the exact same gravitational force on an external mass $m$ as if all of mass $M$ were concentrated at a point at its center: $g(r) = (G M) / r^2$.
2. *Inside a Hollow Spherical Shell ($r < R$):* The net gravitational force on any mass inside a uniform hollow shell is *identically zero* ($g(r) = 0$).
3. *Inside a Uniform Solid Sphere ($r < R$):* Only the enclosed mass $M_("enc") = M (r^3 / R^3)$ within radius $r$ contributes to gravity, producing a linear restoring field:
   $ g(r) = (G M_("enc")) / r^2 = (G M) / R^3 r quad (r < R) $

#ap-tip[
  Because $F_g(r) = -((G M m) / R^3) r$ inside a uniform solid sphere obeys Hooke's Law ($F = -k_"eff" r$), an object dropped into a frictionless tunnel drilled straight through Earth's center undergoes *Simple Harmonic Motion* with angular frequency $omega = sqrt((G M) / R^3) = sqrt(g_0 / R)$ and period $T approx 84.3 "minutes"$.
]

#pagebreak()

= Gravitational Potential Energy & Circular Orbits

Because gravity varies as $1 / r^2$, we define the zero point of gravitational potential energy at infinite separation ($U_g(infinity) = 0$).

== Gravitational Potential Energy & Escape Speed

#formula-box("Gravitational Potential Energy & Escape Velocity")[
  *Calculus Definition ($Delta U_g = -integral arrow(F)_g dot d arrow(r)$):*
  $ U_g(r) = -integral_infinity^r (-(G M m) / r'^2) d r' = -(G M m) / r $
  *Escape Speed from Radius $r$ (setting $E_("total") = K + U_g = 0$ at $r arrow.r infinity$):*
  $ 1 / 2 m v_("esc")^2 - (G M m) / r = 0 arrow.r.double v_("esc") = sqrt((2 G M) / r) $
]

== Circular Orbit Dynamics & Total Energy
For a satellite of mass $m$ in a circular orbit of radius $r$ around a much larger central mass $M$ ($M gt.double m$), gravity provides the required centripetal force:

$ (G M m) / r^2 = (m v_("orb")^2) / r arrow.r.double v_("orb") = sqrt((G M) / r) = v_("esc") / sqrt(2) $

Substituting $v_("orb")^2 = (G M) / r$ into kinetic energy yields the fundamental circular-orbit energy identities:

$ K = 1 / 2 m v_("orb")^2 = +(G M m) / (2 r), quad U_g = -(G M m) / r, quad E_("total") = K + U_g = -(G M m) / (2 r) = -K $

#side-note("Imperial Intuition Note: Orbital Velocity & G-Forces")[
  Low Earth Orbit (LEO) at altitude $h approx 400 "km"$ ($r approx 6.77 times 10^6 "m"$) requires $v_("orb") approx 7,670 "m/s"$ (roughly $17,150 "mph"$ or $"Mach " 22.5$), while Earth's surface escape speed is $v_("esc") approx 11,186 "m/s"$ ($25,020 "mph"$). Always convert altitudes in miles or kilometers into meters measured from the *center* of the planet ($r = R_("planet") + h$) before applying orbital formulas.
]

#pagebreak()

= Kepler's Laws & Elliptical Orbits

Kepler's three empirical laws follow directly from Newton's inverse-square law of gravitation and conservation of angular momentum.

== Kepler's Three Laws of Planetary Motion

1. *First Law (Law of Orbits):* Every planet or satellite moves in an elliptical orbit with the central body ($M$) located at one focus.
   - Semi-major axis: $a = (r_p + r_a) / 2$, where $r_p$ is *perihelion/perigee* (closest approach) and $r_a$ is *aphelion/apogee* (farthest distance).
2. *Second Law (Law of Areas):* A radius vector joining the central body to the orbiting mass sweeps out equal areas in equal time intervals ($d A / d t = L / (2 m) = "constant"$). Because gravity exerts zero torque about the central focus ($arrow(tau) = arrow(r) times arrow(F)_g = 0$), *angular momentum is strictly conserved*:
   $ L_p = L_a arrow.r.double m v_p r_p = m v_a r_a arrow.r.double v_p / v_a = r_a / r_p $
3. *Third Law (Law of Periods):* The square of the orbital period $T$ is directly proportional to the cube of the semi-major axis $a$:
   $ T^2 = ((4 pi^2) / (G M)) a^3 $

== Elliptical Orbit Energy & Conservation Equations

#formula-box("General Elliptical Orbit Governing Equations")[
  *Total Mechanical Energy (depends solely on semi-major axis $a$):*
  $ E_("total") = -(G M m) / (2 a) $
  *Conservation Between Periapsis ($r_p, v_p$) and Apoapsis ($r_a, v_a$):*
  $ E = 1 / 2 m v_p^2 - (G M m) / r_p = 1 / 2 m v_a^2 - (G M m) / r_a = -(G M m) / (r_p + r_a) $
  $ r_p v_p = r_a v_a $
]

#ap-tip[
  To solve for both $v_p$ and $v_a$ in an elliptical orbit when given $r_p$ and $r_a$, always pair *conservation of angular momentum* ($v_a = v_p (r_p / r_a)$) with *conservation of mechanical energy* ($1/2 v_p^2 - (G M)/r_p = 1/2 v_a^2 - (G M)/r_a$).
]

#pagebreak()

#set par(leading: 0.52em)
#show heading.where(level: 2): set block(above: 7pt, below: 3pt)
#set block(spacing: 6pt)

= AP Calculus FRQ Practice & Scoring Guide

== FRQ 1: Elliptical Transfer Orbit & Apogee Speed
*Prompt:* A spacecraft of mass $m = 1,200 "kg"$ orbits a planet of mass $M = 6.0 times 10^(24) "kg"$ in an elliptical orbit with perigee distance $r_p = 8.0 times 10^6 "m"$ and apogee distance $r_a = 2.4 times 10^7 "m"$.
- *(a)* Determine the semi-major axis $a$ and total mechanical energy $E_("total")$ of the spacecraft.
- *(b)* Derive and compute the spacecraft's speed $v_p$ at perigee and $v_a$ at apogee.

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
  *(a) Semi-Major Axis & Total Energy (3 Points):*
  $ a = (r_p + r_a) / 2 = (8.0 times 10^6 + 2.4 times 10^7) / 2 = 1.6 times 10^7 "m" $
  $ E_("total") = -(G M m) / (2 a) = -((6.67 times 10^(-11))(6.0 times 10^(24))(1,200)) / (2 (1.6 times 10^7)) = -1.50 times 10^(10) "J" $
  *(b) Perigee & Apogee Speeds (4 Points):* Use $E_("total") = 1/2 m v_p^2 - (G M m) / r_p$ (with $G M = 4.00 times 10^(14) "m"^3/"s"^2$):
  $ 1 / 2 v_p^2 = (G M) / r_p - (G M) / (2 a) = (4.00 times 10^(14)) / (8.0 times 10^6) - (4.00 times 10^(14)) / (3.2 times 10^7) = 3.75 times 10^7 "J/kg" arrow.r.double v_p = 8,660 "m/s" $
  $ v_a = v_p (r_p / r_a) = (8,660 "m/s") ((8.0 times 10^6) / (2.4 times 10^7)) = 2,887 "m/s" $
]

== FRQ 2: Interior Gravitational Field via Shell Theorem
*Prompt:* A spherical asteroid of radius $R$ has a non-uniform volumetric mass density given by $rho(r) = rho_0 (1 - r / R)$ for $r lt.eq.slant R$, and $rho(r) = 0$ for $r > R$.
- *(a)* Derive an expression for the gravitational field $g(r)$ inside the asteroid ($r < R$) in terms of $G$, $rho_0$, $R$, and $r$.
- *(b)* Find the radius $r_("max")$ where the gravitational field reaches its maximum value.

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
  *(a) Interior Field Integration (4 Points):* Integrate spherical shells ($d V = 4 pi r'^2 d r'$) from $0$ to $r$:
  $ M_("enc")(r) = integral_0^r rho_0 (1 - r' / R) (4 pi r'^2 d r') = 4 pi rho_0 [ r'^3 / 3 - r'^4 / (4 R) ]_0^r = 4 pi rho_0 r^3 (1 / 3 - r / (4 R)) $
  $ g(r) = (G M_("enc")(r)) / r^2 = 4 pi G rho_0 (r / 3 - r^2 / (4 R)) $
  *(b) Maximum Field Location (2 Points):* Differentiate $g(r)$ with respect to $r$ and set $d g / d r = 0$:
  $ (d g) / (d r) = 4 pi G rho_0 (1 / 3 - r / (2 R)) = 0 arrow.r.double r_("max") = 2 / 3 R $
]

#ap-tip[
  In FRQ 2(a), always build $M_("enc")(r)$ using concentric thin shells of volume $d V = 4 pi r'^2 d r'$ whenever density $rho(r)$ varies radially—never multiply $rho(r)$ by $4/3 pi r^3$ directly!
]
