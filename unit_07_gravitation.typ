// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 7: GRAVITATION MASTERY VAULT
// Pages 1–6: Cover, Decision Matrix, Hidden Clue Decoder & Fields / Shell Theorem
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Unit 7 Mastery Vault* #h(1fr) *Gravitation & Orbital Mechanics*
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
    text(fill: accent-blue, weight: "bold", size: 9pt)[AP PHYSICS C: MECHANICS • UNIT 7 VAULT]
  )
  #v(14pt)
  #text(size: 27pt, weight: "bold", fill: navy)[
    Gravitation & Orbital Mechanics:\
    The First-Principles Mastery Vault
  ]
  #v(8pt)
  #text(size: 11.5pt, fill: slate-muted)[
    Newton's Law of Universal Gravitation, Gauss's Law & Shell Theorem,\
    Gravitational Potential Energy, Circular Orbits, and Kepler's Laws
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
    - *Section 1 (Page 2): Gravitation Force vs. Energy vs. Angular Momentum Matrix* — Choosing between $F_g = G M m \/ r^2$, $U_g = -G M m \/ r$, and $L = m r v sin theta$.
    - *Section 2 (Pages 3–4): Hidden Clue Word-Problem Decoder* — Translating AP exam cues ("geosynchronous," "escape speed," "hollow shell," "elliptical perigee/apogee") into exact equations.
    - *Section 3 (Pages 5–6): Gravitational Fields ($arrow(g)$), Continuous Mass Integrals & Shell Theorem* — Deriving $g(r)$ inside and outside spheres, shells, and rings.
    - *Section 4 (Pages 7–9): Gravitational Potential Energy ($U_g = -G M m \/ r$) & Escape Velocity* — Integrating $U_g = -integral F_g d r$, launch altitudes, and multi-body potential energy.
    - *Section 5 (Pages 10–13): Circular Orbits, Kepler's Three Laws & Elliptical Transfers* — Orbital speed, total mechanical energy $E = -G M m \/ (2 r)$, vis-viva equation, and Hohmann transfers.
    - *Section 6 (Pages 14–20): Top 7 Score Killers & 4 AP-Style FRQs with Rubrics* — Timed exam workspaces paired with official-style point-by-point grading rubrics.
  ]
)

#v(12pt)

#callout(
  [How to Use This Vault Effectively],
  [
    Gravitation is the capstone unit of AP Physics C: Mechanics because it synthesizes *Newton's 2nd Law* ($F_g = m a_c$), *Work-Energy Conservation* ($U_g = -G M m \/ r$), and *Angular Momentum Conservation* ($r_1 v_1 = r_2 v_2$). Every problem reduces to three core decisions: (1) whether $r$ is measured from the *center* of the massive body, (2) whether mechanical energy $E$ is conserved, and (3) whether central-force angular momentum $L$ is conserved. All calculations use standard *SI units* ($"N"$, $"m"$, $"kg"$, $"s"$), with US Customary equivalents ($"miles"$, $"mph"$) noted for real-world orbital scale.
  ]
)

#v(1fr)
#align(center)[
  #text(size: 9pt, weight: "bold", fill: navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8pt, fill: slate-muted)[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: SECTION 1 — GRAVITATION MASTER DECISION MATRIX
// ============================================================================
#section-banner("1", "Gravitation Force vs. Energy vs. Angular Momentum Matrix", "Select the exact conservation law or force equation for any orbital or planetary problem.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Step 1: Choose Force ($F_g = G M m \/ r^2$) When...],
      [
        Use Newton's 2nd Law ($sum F_r = m a_c = m v^2 \/ r$) whenever:
        - A satellite moves in a *circular orbit* at constant radius $r$ and speed $v$.
        - You need local gravitational field strength $g(r) = G M \/ r^2$, apparent weight, or orbital period $T$.
      ]
    )
  ],
  [
    #callout(
      [Step 2: Choose Energy or Angular Momentum When...],
      [
        - *Use Energy ($K_1 + U_1 = K_2 + U_2$):* Whenever radial distance $r$ changes (vertical launches, escape speed, falling from rest, elliptical speed changes).
        - *Use Angular Momentum ($m r_1 v_1 = m r_2 v_2$):* Whenever an object moves along a non-circular or *elliptical* orbit between periapsis ($r_"min"$) and apoapsis ($r_"max"$).
      ]
    )
  ]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Universal Gravitation & Circular Orbit Reference Table]
#v(4pt)

#table(
  columns: (1.5fr, 2.2fr, 2.3fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Physical Quantity],
  text(fill: white, weight: "bold")[Governing Formula],
  text(fill: white, weight: "bold")[Key Scaling & Exam Notes],

  [*Gravitational Force*],
  [$arrow(F)_g = -(G M m) / r^2 hat(r)$],
  [Always attractive; $G = 6.67 times 10^(-11) "N" dot "m"^2 \/ "kg"^2$; $r$ is *center-to-center* distance.],

  [*Gravitational Field*],
  [$arrow(g)(r) = arrow(F)_g / m = -(G M) / r^2 hat(r)$],
  [Independent of test mass $m$; equals free-fall acceleration $g_0 = G M \/ R^2$ at surface $r = R$.],

  [*Gravitational Potential Energy*],
  [$U_g(r) = -(G M m) / r$ \ (Zero reference at $r arrow.r infinity$)],
  [Always *negative* for bound systems; $U_g = m g y$ is valid *only* when $Delta r << R$.],

  [*Circular Orbit Speed*],
  [$v_"orb" = sqrt((G M) / r)$],
  [Independent of satellite mass $m$; higher orbits move *slower* ($v_"orb" prop r^(-1/2)$).],

  [*Circular Orbit Period* (Kepler 3rd)],
  [$T^2 = ((4 pi^2) / (G M)) r^3 arrow.r.double T = 2 pi sqrt(r^3 / (G M))$],
  [$T^2 prop r^3$ for circular orbits; replace $r$ with semi-major axis $a$ for ellipses.],

  [*Circular Orbit Mechanical Energy*],
  [$E_"circ" = K + U_g = (G M m)/(2 r) - (G M m)/r = -(G M m)/(2 r)$],
  [Notice $K = 1/2 |U_g| = -E_"circ"$! Total energy is negative for every bound orbit.],

  [*Escape Speed* (from radius $r$)],
  [$v_"esc" = sqrt((2 G M) / r) = sqrt(2) v_"orb"$],
  [Derived from $K + U_g = 0$ at $r arrow.r infinity$; completely independent of launch angle or mass $m$.]
)

#v(8pt)
#callout(
  [AP Grader Rule: Never Use $U_g = m g h$ When Altitude $h$ Is Comparable to Planetary Radius $R$],
  [
    Because $g(r) = G M \/ r^2$ weakens rapidly with altitude, $Delta U_g = m g h$ overestimates the energy required to lift a payload to orbital altitudes. Always use $Delta U_g = G M m (1 / R - 1 / r)$ whenever $h$ is given as a fraction or multiple of $R$ (e.g., $h = R$ or $h = 2 R$).
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 3: SECTION 2 — HIDDEN CLUE WORD-PROBLEM DECODER
// ============================================================================
#section-banner("2", "Hidden Clue Word-Problem Decoder", "Translate AP Physics C orbital and planetary phrasing directly into exact equations.")

#text(size: 9pt, fill: slate-muted)[
  AP Physics C gravitation prompts hide radius definitions, zero-energy conditions, and center-of-mass symmetries inside standard astronomical phrasing. Decode every clue before writing equations.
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
["Orbiting at an altitude $h$ above the surface"],
[Orbital radius is planetary radius plus altitude],
[Substitute $r = R + h$ into $v_"orb"$, $T$, and $U_g$ (never use $r = h$ alone!).],
["Geostationary / geosynchronous satellite"],
[Orbital period matches planet's rotational period ($T = 24 "hr" = 86,400 "s"$ for Earth)],
[Set $2 pi sqrt(r^3 / (G M)) = T_"planet"$ and solve for unique radius $r$ ($approx 26,200 "mi"$ from Earth's center).],
["Just escapes the planet's gravitational pull"],
[Reaches $r arrow.r infinity$ with zero residual kinetic energy ($K_infinity = 0, U_infinity = 0$)],
[$E_"total" = 1/2 m v_"esc"^2 - (G M m)/r = 0 arrow.r.double v_"esc" = sqrt((2 G M)/r)$],
["Released from rest very far away ($r arrow.r infinity$)"],
[Initial mechanical energy is zero ($K_i = 0, U_i = 0$)],
[$1/2 m v^2 - (G M m)/r = 0 arrow.r.double v(r) = sqrt((2 G M)/r)$ (hits surface at $v_"esc"$!)],
["Inside a uniform hollow spherical shell" ($r < R$)],
[Gravitational forces from all shell elements cancel completely],
[$g(r) = 0$ everywhere inside; $U_g(r) = -(G M_"shell" m)/R = "constant"$ inside.],
["Inside a uniform solid sphere" ($r < R$)],
[Only enclosed mass $M_"enc" = M (r / R)^3$ pulls inward (Shell Theorem)],
[$g(r) = ((G M) / R^3) r$ (linear in $r$, produces SHM if dropped through a tunnel!).],
["Binary star system orbiting their common center of mass"],
[Both stars share the same orbital period $T$ and angular speed $omega$, separated by $d = r_1 + r_2$],
[$m_1 r_1 = m_2 r_2$ and $(G m_1 m_2) / d^2 = m_1 omega^2 r_1 = m_2 omega^2 r_2$],
["Elliptical orbit between periapsis $r_p$ and apoapsis $r_a$"],
[Velocity is perpendicular to $arrow(r)$ at both apsides ($sin 90^degree = 1$)],
[1. $r_p v_p = r_a v_a$ ($L$ conserved)\ 2. $1/2 m v_p^2 - (G M m)/r_p = 1/2 m v_a^2 - (G M m)/r_a$ ($E$ conserved)],
["Express your answer in terms of surface gravity $g_0$ and radius $R$"],
[Eliminate $G M$ using $g_0 = G M / R^2$],
[Substitute $G M = g_0 R^2$ (e.g., $v_"esc" = sqrt(2 g_0 R)$, $v_"orb" = R sqrt(g_0 / r)$).]
)
#v(8pt)
#callout(
[Units & Scale Sanity Check: SI Metric vs. Imperial Orbital Intuition],
[
Always compute in SI units: $G = 6.67 times 10^(-11) "m"^3 / ("kg" dot "s"^2)$, distances in $"m"$, speeds in $"m/s"$, and energies in $"J"$. For physical intuition on Earth ($R_E approx 6.37 times 10^6 "m" approx 3,960 "mi"$, $g_0 approx 9.81 "m/s"^2$): Low Earth Orbit ($h approx 250 "mi"$) requires $v_"orb" approx 7.7 "km/s"$ ($approx 17,200 "mph"$) with period $T approx 90 "min"$, while Earth's surface escape speed is $v_"esc" approx 11.2 "km/s"$ ($approx 25,000 "mph"$).
]
)
#pagebreak()
// ============================================================================
// PAGE 4: WORKED TRANSLATION EXAMPLES (ALTITUDE & BINARY STARS)
// ============================================================================
#section-banner("2B", "Worked Translation Examples", "Mastering surface-gravity substitutions (G M = g_0 R^2) and binary star center-of-mass orbits.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Example 7.1: Satellite Launched to Altitude $h = 2 R$ (Using $G M = g_0 R^2$)]
#v(3pt)
Prompt: A planet of radius $R$ has surface gravitational acceleration $g_0$. A probe of mass $m$ is launched vertically from the surface and later placed into a circular orbit at altitude $h = 2 R$ above the surface. Express all answers in terms of $m, R, g_0$, and fundamental constants.
- (a) Determine the orbital radius $r$ and circular orbital speed $v_"orb"$ at altitude $h = 2 R$.
- (b) Find the total mechanical energy $E_"orb"$ of the probe in this circular orbit.
- (c) Calculate the minimum total launch energy $Delta E_"launch"$ required from the planet's surface (neglecting planetary rotation) to place the probe into this orbit.
#v(4pt)
Solution:
1. (a) Add altitude $h = 2 R$ to planetary radius $R$, then substitute $G M = g_0 R^2$:
$ r = R + h = R + 2 R = boxed(3 R) $
$ v_"orb" = sqrt((G M) / r) = sqrt((g_0 R^2) / (3 R)) = boxed(sqrt((g_0 R) / 3)) $
2. (b) Use $E_"orb" = -(G M m) / (2 r)$ with $r = 3 R$ and $G M = g_0 R^2$:
$ E_"orb" = -(g_0 R^2 m) / (2 (3 R)) = boxed(-1/6 m g_0 R) $
3. (c) Subtract initial surface potential energy $E_"surface" = -(G M m) / R = -m g_0 R$ from $E_"orb"$:
$ Delta E_"launch" = E_"orb" - E_"surface" = -1/6 m g_0 R - (-m g_0 R) = boxed(5/6 m g_0 R) $
(Notice how much larger $5/6 m g_0 R$ is than $1/2 m g_0 R$ needed just to reach $r arrow.r infinity$ without orbital speed—wait: escaping takes $1.0 m g_0 R$, so orbiting at $r = 3 R$ takes $5/6$ of full escape energy!)
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Example 7.2: Asymmetric Binary Star System]
#v(3pt)
Prompt: Two stars of masses $M_1 = 3 M$ and $M_2 = M$ are separated by a constant center-to-center distance $d$ and revolve in circular orbits around their common center of mass. Derive expressions for:
- (a) The orbital radii $r_1$ and $r_2$ of each star measured from the center of mass.
- (b) The common orbital period $T$ of the binary system in terms of $G, M$, and $d$.
#v(4pt)
Solution:
1. (a) Locate the center of mass ($M_1 r_1 = M_2 r_2$ with $r_1 + r_2 = d$):
$ 3 M r_1 = M (d - r_1) arrow.r.double 4 r_1 = d arrow.r.double r_1 = boxed(d / 4), quad r_2 = d - d / 4 = boxed((3 d) / 4) $
2. (b) Set gravitational attraction $F_g = (G M_1 M_2) / d^2$ equal to centripetal force $M_1 omega^2 r_1$ on Star 1:
$ (G (3 M)(M)) / d^2 = (3 M) omega^2 (d / 4) arrow.r.double omega^2 = (4 G M) / d^3 arrow.r.double omega = sqrt((4 G M) / d^3) $
$ T = (2 pi) / omega = 2 pi sqrt(d^3 / (4 G M)) = boxed(pi sqrt(d^3 / (G M))) $
]
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION 3 — NEWTON'S SHELL THEOREM & INTERIOR GRAVITY
// ============================================================================
#section-banner("3", "Newton's Shell Theorem & Interior Gravitational Fields", "Deriving g(r) inside solid planets, hollow shells, and non-uniform density spheres.")
#text(size: 9pt)[
By Gauss's Law for Gravitation ($integral.cont arrow(g) dot d arrow(A) = -4 pi G M_"enc"$), the gravitational field at radius $r$ inside or outside any spherically symmetric mass distribution depends only on the mass $M_"enc"(r)$ enclosed within sphere of radius $r$:
]
#v(4pt)
#callout(
[Universal Spherical Gravity Formula (Valid Inside & Outside)],
[
$ g(r) = (G M_"enc"(r)) / r^2 $
- Outside any sphere or shell ($r >= R$): $M_"enc" = M_"total" arrow.r.double g(r) = (G M_"total") / r^2$ (acts as a point mass at center).
- Inside a hollow spherical shell ($r < R$): $M_"enc" = 0 arrow.r.double g(r) = 0$.
- Inside a uniform solid sphere ($r < R$): $M_"enc" = M (r / R)^3 arrow.r.double g(r) = ((G M) / R^3) r = g_0 (r / R)$.
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.3: Non-Uniform Planet with Radial Density $rho(r) = rho_0 (1 - r / R)$]
#v(3pt)
Prompt: A spherical planet of radius $R$ has a radially varying mass density given by $rho(r) = rho_0 (1 - r / R)$ for $0 <= r <= R$, where $rho_0$ is the central density.
- (a) Integrate spherical shells ($d M = rho(r) dot 4 pi r^2 d r$) to find the enclosed mass $M_"enc"(r)$ for $r <= R$, and determine the planet's total mass $M_"total"$ at $r = R$.
- (b) Derive the gravitational field $g(r)$ inside the planet ($0 < r <= R$) in terms of $G, rho_0, R$, and $r$.
- (c) At what radius $r_"max"$ inside the planet does the gravitational field reach its maximum value?
#v(4pt)
Solution:
1. (a) Integrate $d M = 4 pi r^2 rho(r) d r$ from $0$ to $r$:
$ M_"enc"(r) = integral_0^r 4 pi rho_0 (r'^2 - (r'^3) / R) d r' = 4 pi rho_0 [ (r^3) / 3 - (r^4) / (4 R) ] = boxed(pi rho_0 r^3 (4/3 - r / R)) $
At $r = R$: $M_"total" = pi rho_0 R^3 (4/3 - 1) = boxed(1/3 pi rho_0 R^3)$.
2. (b) Substitute $M_"enc"(r)$ into $g(r) = (G M_"enc"(r)) / r^2$:
$ g(r) = (G pi rho_0 r^3 (4/3 - r / R)) / r^2 = boxed(pi G rho_0 r (4/3 - r / R)) $
3. (c) Set $(d g) / (d r) = 0$ to maximize $g(r)$:
$ (d g) / (d r) = pi G rho_0 (4/3 - (2 r) / R) = 0 arrow.r.double (2 r) / R = 4/3 arrow.r.double r_"max" = boxed(2/3 R) $
]
)
#pagebreak()
// ============================================================================
// PAGE 6: SECTION 3B — CONTINUOUS MASS DISTRIBUTIONS (RING & ROD)
// ============================================================================
#section-banner("3B", "Gravitational Field & Potential of Non-Spherical Objects", "Exact calculus integration for rings, rods, and arcs.")
#text(size: 9pt)[
When mass is distributed along a ring or rod rather than a sphere, Newton's Shell Theorem does not apply. Integrate $d arrow(g) = -(G d m) / r^2 hat(r)$ component-by-component using symmetry:
]
#v(4pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.4: Point Mass Oscillating Along the Axis of a Uniform Ring]
#v(3pt)
Prompt: A uniform thin ring of total mass $M$ and radius $R$ lies in the $y z$-plane centered at the origin. A small bead of mass $m$ is placed on the $x$-axis at coordinate $x$.
- (a) Derive the gravitational potential $V_g(x)$ and potential energy $U_g(x)$ of the bead as a function of $x$.
- (b) Differentiate $U_g(x)$ ($F_x = -d U_g / d x$) to find the net gravitational force $F_x(x)$ on the bead.
- (c) Show that for small displacements ($|x| << R$), the bead executes Simple Harmonic Motion about $x = 0$, and find its oscillation period $T$.
#v(4pt)
Solution:
1. (a) Every mass element $d m$ on the ring is at the exact same distance $r = sqrt(R^2 + x^2)$ from point $x$:
Because potential energy is a scalar, integrate $d U_g = -(G m d m) / sqrt(R^2 + x^2)$ directly:
$ U_g(x) = -(G m) / sqrt(R^2 + x^2) integral d m = boxed(-(G M m) / sqrt(R^2 + x^2)) $
2. (b) Compute $F_x(x) = -(d U_g) / (d x)$ using the Chain Rule:
$ F_x(x) = -d / (d x) [ -G M m (R^2 + x^2)^(-1/2) ] = G M m (-1/2)(R^2 + x^2)^(-3/2)(2 x) = boxed(-(G M m x) / (R^2 + x^2)^(3/2)) $
3. (c) Apply the small-displacement limit $|x| << R$ ($R^2 + x^2 approx R^2$):
$ F_x(x) approx -((G M m) / R^3) x arrow.r.double m (d^2 x)/(d t^2) = -((G M m) / R^3) x arrow.r.double omega = sqrt((G M) / R^3) $
$ T = (2 pi) / omega = boxed(2 pi sqrt(R^3 / (G M))) $
]
)
#v(8pt)
#callout(
[Scalar Potential Shortcut ($U_g$ First, Then $F = -d U_g / d x$)],
[
Whenever a symmetric mass distribution places all elements $d m$ at equal distance $r$ from the test point (such as along the axis of a ring or circular arc), always integrate the scalar potential energy $U_g = -integral (G m d m) / r$ first, then differentiate $F_x = -d U_g / d x$ to avoid vector component trigonometry!
]
)
#pagebreak()
// ============================================================================
// PAGE 7: SECTION 4 — GRAVITATIONAL POTENTIAL ENERGY & ESCAPE VELOCITY
// ============================================================================
#section-banner("4", "Gravitational Potential Energy & Escape Velocity", "Integrating U_g = -G M m / r from infinity, launch ceilings, and multi-body systems.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [First-Principles Derivation of $U_g(r)$],
      [
        Taking $U_g(infinity) = 0$, the potential energy at radius $r$ equals the negative work done by gravity moving $m$ from $infinity$ to $r$:
        $ U_g(r) = -integral_infinity^r (-(G M m) / r'^2) d r' = boxed(-(G M m) / r) $
        - Always *negative* for bound objects ($E < 0$).
      ]
    )
  ],
  [
    #callout(
      [Escape Speed ($v_"esc"$) & Zero-Energy Threshold],
      [
        An object escapes to $r arrow.r infinity$ with $v_infinity = 0$ iff its total mechanical energy is zero ($E = 0$):
        $ 1/2 m v_"esc"^2 - (G M m) / r = 0 arrow.r.double v_"esc" = boxed(sqrt((2 G M) / r)) $
        - Note: $v_"esc" = sqrt(2) v_"orb" approx 1.414 v_"orb"$.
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
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.5: Vertical Launch Reaching Maximum Altitude $h = 3 R$]
    #v(3pt)
    *Prompt:* A rocket of mass $m$ is launched vertically upward from the surface of a non-rotating airless planet of mass $M$ and radius $R$. It reaches a maximum altitude of $h = 3 R$ above the planet's surface before falling back. Find the required launch speed $v_0$ in terms of $G, M$, and $R$ (and also in terms of $v_"esc"$).
    #v(4pt)
    *Solution:*
    1. *Identify initial and final radii ($r_i = R$, $r_f = R + h = 4 R$):*
       - At launch ($r_i = R$): $K_i = 1/2 m v_0^2$, $U_i = -(G M m) / R$.
       - At maximum altitude ($r_f = 4 R$): $v_f = 0 arrow.r.double K_f = 0$, $U_f = -(G M m) / (4 R)$.
    2. *Apply Conservation of Mechanical Energy ($K_i + U_i = K_f + U_f$):*
       $ 1/2 m v_0^2 - (G M m) / R = 0 - (G M m) / (4 R) $
    3. *Cancel $m$ and isolate $1/2 v_0^2$:*
       $ 1/2 v_0^2 = (G M) / R - (G M) / (4 R) = (3 G M) / (4 R) arrow.r.double v_0^2 = (3 G M) / (2 R) $
       $ v_0 = boxed(sqrt((3 G M) / (2 R))) = boxed((sqrt(3) / 2) v_"esc") approx 0.866 v_"esc" $
  ]
)

#v(6pt)
#callout(
  [Multi-Body Gravitational Potential Energy ($U_"total"$)],
  [
    For three or more masses ($m_1, m_2, m_3$), sum the scalar potential energy over *every unique pair* (do not double-count pairs!):
    $ U_"total" = U_(12) + U_(13) + U_(23) = -G ( (m_1 m_2) / r_(12) + (m_1 m_3) / r_(13) + (m_2 m_3) / r_(23) ) $
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION 4B — GRAVITATIONAL POTENTIAL V_g & TUNNEL DROP SPEED
// ============================================================================
#section-banner("4B", "Gravitational Potential V_g & Interior Sphere Potential", "Using scalar gravitational potential V_g = U_g / m for multi-mass configurations and interior drops.")

#text(size: 9pt)[
Just as electric potential is $V = U_e \/ q$, *gravitational potential* $V_g$ (units: $"J/kg"$ or $"m"^2 / "s"^2$) is potential energy per unit test mass ($V_g = U_g \/ m$):
]
#v(4pt)

#table(
  columns: (1.8fr, 2.2fr, 2.0fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Region / Object],
  text(fill: white, weight: "bold")[Gravitational Potential $V_g(r)$],
  text(fill: white, weight: "bold")[Notes & Reference ($V_g(infinity) = 0$)],

  [*Point Mass or Exterior of Sphere* ($r >= R$)],
  [$V_g(r) = -(G M) / r$],
  [Related to field via $g_r = -(d V_g) / (d r) = -(G M) / r^2$.],

  [*Interior of Hollow Shell* ($r < R$)],
  [$V_g(r) = -(G M) / R = "constant"$],
  [Zero field ($g = 0$) means potential is flat inside!],

  [*Interior of Uniform Solid Sphere* ($r < R$)],
  [$V_g(r) = -((G M) / (2 R^3)) (3 R^2 - r^2)$],
  [At the exact center ($r = 0$): $V_g(0) = -(3 G M) / (2 R) = 1.5 V_g(R)$!]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.6: Asteroid Dropped into a Tunnel Through a Uniform Planet]
    #v(3pt)
    *Prompt:* A smooth, evacuated tunnel is drilled straight through the center of a uniform spherical planet of mass $M$ and radius $R$. A small probe of mass $m$ is released from rest at the planet's surface ($r = R$) and falls straight down the tunnel. Derive its speed $v_"center"$ as it passes through the exact center ($r = 0$) using two independent methods.
    #v(4pt)
    *Solution (Method 1 — Gravitational Potential $V_g(0) = -(3 G M) / (2 R)$):*
    1. *Apply Conservation of Mechanical Energy between $r = R$ and $r = 0$ ($K_i + m V_g(R) = K_f + m V_g(0)$):*
       $ 0 + m (-(G M) / R) = 1/2 m v_"center"^2 + m (-(3 G M) / (2 R)) $
    2. *Solve for $v_"center"$:*
       $ 1/2 v_"center"^2 = (3 G M) / (2 R) - (G M) / R = (G M) / (2 R) arrow.r.double v_"center" = boxed(sqrt((G M) / R)) = v_"orb, surface" $
    #v(4pt)
    *Solution (Method 2 — SHM Analogy from Unit 6):*
    - Inside the tunnel, $F_r = -((G M m) / R^3) r = -k_"eff" r$ with $k_"eff" = (G M m) / R^3$ and amplitude $A = R$:
      $ v_"max" = A omega = R sqrt(k_"eff" / m) = R sqrt((G M) / R^3) = boxed(sqrt((G M) / R)) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: SECTION 4C — BINDING ENERGY & HEAD-ON COLLISION OF TWO PLANETS
// ============================================================================
#section-banner("4C", "Gravitational Binding Energy & Two-Body Collisions", "Solving mutually attracting isolated masses using momentum + energy conservation.")

#text(size: 9pt)[
When *two* isolated masses $M_1$ and $M_2$ move freely under their mutual gravity (neither is bolted down!), *both* linear momentum ($arrow(p)_"total" = "const"$) and mechanical energy ($K_1 + K_2 + U_g = "const"$) are conserved simultaneously:
]
#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.7: Two Isolated Spheres Released from Rest]
    #v(3pt)
    *Prompt:* Two uniform spherical asteroids of masses $M_1 = M$ (radius $R$) and $M_2 = 3 M$ (radius $2 R$) are initially at rest in deep space with their centers separated by a distance $d_i = 12 R$. Released from rest, they accelerate toward each other and collide. Find the speed $v_1$ of asteroid $M_1$ and the speed $v_2$ of asteroid $M_2$ at the instant their surfaces touch.
    #v(4pt)
    *Solution:*
    1. *Identify final center-to-center distance $d_f$ when surfaces touch:*
       $ d_f = R_1 + R_2 = R + 2 R = 3 R $
    2. *Apply Conservation of Linear Momentum ($p_i = 0 arrow.r.double p_f = 0$):*
       $ M_1 v_1 = M_2 v_2 arrow.r.double M v_1 = (3 M) v_2 arrow.r.double v_1 = 3 v_2 $
    3. *Apply Conservation of Mechanical Energy ($U_i = K_1 + K_2 + U_f$):*
       $ -(G M (3 M)) / (12 R) = 1/2 M v_1^2 + 1/2 (3 M) v_2^2 - (G M (3 M)) / (3 R) $
    4. *Substitute $v_1 = 3 v_2$ and simplify:*
       $ -(G M^2) / (4 R) = 1/2 M (9 v_2^2) + 3/2 M v_2^2 - (G M^2) / R = 6 M v_2^2 - (G M^2) / R $
       $ 6 v_2^2 = (3 G M) / (4 R) arrow.r.double v_2^2 = (G M) / (8 R) arrow.r.double v_2 = boxed(sqrt((G M) / (8 R))), quad v_1 = 3 v_2 = boxed(3 sqrt((G M) / (8 R))) $
  ]
)

#v(8pt)
#callout(
  [Common Trap: Never Treat Either Mass as Stationary in Two-Body Collisions],
  [
    If $M_1$ and $M_2$ have comparable masses, both move toward their stationary center of mass! Setting $1/2 M_1 v_1^2 = Delta U$ ignores the kinetic energy $1/2 M_2 v_2^2$ of the second body and overestimates $v_1$. Always pair $M_1 v_1 = M_2 v_2$ with energy conservation.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 10: SECTION 5 — CIRCULAR ORBITS & KEPLER'S THREE LAWS
// ============================================================================
#section-banner("5", "Circular Orbits & Kepler's Three Laws", "First-principles proofs of Kepler's laws from central forces and angular momentum.")

#table(
  columns: (1.3fr, 2.3fr, 2.4fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Kepler's Law],
  text(fill: white, weight: "bold")[Mathematical Statement],
  text(fill: white, weight: "bold")[Newtonian First-Principles Proof],

  [*1st Law* \ (Law of Orbits)],
  [Bound planets/satellites move in *elliptical orbits* with the central mass $M$ at *one focus*.],
  [Follows from solving the inverse-square force equation $F_r = -G M m \/ r^2$ in polar coordinates.],

  [*2nd Law* \ (Law of Areas)],
  [A radius vector from $M$ to $m$ sweeps out *equal areas in equal times*: $(d A) / (d t) = L / (2 m) = "const"$.],
  [Gravity is purely radial ($arrow(tau) = arrow(r) times arrow(F)_g = 0$), so angular momentum $L = m r v_perp$ is strictly conserved!],

  [*3rd Law* \ (Law of Periods)],
  [$T^2 = ((4 pi^2) / (G M)) a^3$ \ (where $a = (r_p + r_a) / 2$ is semi-major axis)],
  [For circular orbits ($a = r$): $(G M m) / r^2 = m ((2 pi r) / T)^2 / r arrow.r.double T^2 = ((4 pi^2) / (G M)) r^3$.]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.8: Scaling Ratios with Kepler's 3rd Law & Orbital Energy]
    #v(3pt)
Prompt: Satellite $A$ and Satellite $B$ of equal mass $m$ move in circular orbits around Earth. Satellite $A$ orbits at radius $r_A = R$, while Satellite $B$ orbits at radius $r_B = 4 R$. Determine the exact ratios:
- (a) Period ratio $T_B / T_A$
- (b) Orbital speed ratio $v_B / v_A$
- (c) Kinetic energy ratio $K_B / K_A$ and total mechanical energy ratio $E_B / E_A$
#v(4pt)
Solution:
1. (a) Apply Kepler's 3rd Law ($T prop r^(3/2)$):
$ T_B / T_A = (r_B / r_A)^(3/2) = (4 R / R)^(3/2) = 4^(3/2) = (sqrt(4))^3 = boxed(8) $
2. (b) Apply circular speed scaling ($v_"orb" = sqrt(G M / r) prop r^(-1/2)$):
$ v_B / v_A = (r_B / r_A)^(-1/2) = (4)^(-1/2) = boxed(1/2) $
3. (c) Apply $K = (G M m) / (2 r) prop r^(-1)$ and $E = -(G M m) / (2 r) prop r^(-1)$:
$ K_B / K_A = r_A / r_B = boxed(1/4), quad E_B / E_A = (-G M m / (2 r_B)) / (-G M m / (2 r_A)) = r_A / r_B = boxed(1/4) $
(Note: Because $E_B = 1/4 E_A$ and both are negative, $E_B > E_A$—higher orbits have MORE total energy even though they move slower!)
]
)
#pagebreak()
// ============================================================================
// PAGE 11: SECTION 5B — ELLIPTICAL ORBITS & VIS-VIVA EQUATION
// ============================================================================
#section-banner("5B", "Elliptical Orbits, Apsides & The Vis-Viva Equation", "Solving periapsis/apoapsis velocities and semi-major axis energy relations.")
#text(size: 9pt)[
For any elliptical orbit with periapsis (closest approach) $r_p$ and apoapsis (farthest distance) $r_a$, the semi-major axis is $a = (r_p + r_a) / 2$:
]
#v(4pt)
#callout(
[Master Elliptical Orbit Equations (AP Physics C Essentials)],
[
1. Angular Momentum Conservation at Apsides ($theta = 90^degree$ at both $r_p$ and $r_a$):
$ L = m r_p v_p = m r_a v_a arrow.r.double v_p / v_a = r_a / r_p $
2. Total Mechanical Energy Depends ONLY on Semi-Major Axis $a$:
$ E_"ellipse" = -(G M m) / (2 a) = -(G M m) / (r_p + r_a) $
3. Vis-Viva Speed Equation (Instantaneous Speed at Any Radius $r$):
$ 1/2 m v^2 - (G M m) / r = -(G M m) / (2 a) arrow.r.double v(r) = sqrt(G M (2 / r - 1 / a)) $
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.9: Comet in an Eccentric Orbit Around the Sun]
#v(3pt)
Prompt: A comet of mass $m$ orbits the Sun (mass $M$) in an ellipse whose perihelion distance is $r_p = R$ and aphelion distance is $r_a = 9 R$. Express all answers in terms of $G, M, m$, and $R$.
- (a) Find the semi-major axis $a$ and orbital period $T$ of the comet.
- (b) Find the speed $v_p$ at perihelion and speed $v_a$ at aphelion.
#v(4pt)
Solution:
1. (a) Compute semi-major axis $a = (r_p + r_a) / 2$ and apply Kepler's 3rd Law ($T = 2 pi sqrt(a^3 / (G M))$):
$ a = (R + 9 R) / 2 = boxed(5 R), quad T = 2 pi sqrt(((5 R)^3) / (G M)) = boxed(2 pi sqrt((125 R^3) / (G M))) $
2. (b) Use the Vis-Viva equation $v = sqrt(G M (2 / r - 1 / a))$ at $r_p = R$ and $r_a = 9 R$:
$ v_p = sqrt(G M (2 / R - 1 / (5 R))) = sqrt(G M (9 / (5 R))) = boxed(3 sqrt((G M) / (5 R))) $
$ v_a = sqrt(G M (2 / (9 R) - 1 / (5 R))) = sqrt(G M (1 / (45 R))) = boxed(1/3 sqrt((G M) / (5 R))) $
(Angular momentum check: $r_p v_p = R dot 3 sqrt(G M / (5 R))$ and $r_a v_a = (9 R) dot 1/3 sqrt(G M / (5 R)) = 3 R sqrt(G M / (5 R))$—exact match!)
]
)
#pagebreak()
// ============================================================================
// PAGE 12: SECTION 5C — ORBITAL TRANSFERS (HOHMANN ELLIPSE)
// ============================================================================
#section-banner("5C", "Orbital Maneuvers & Hohmann Transfer Orbits", "Calculating thruster Delta-v impulses to transfer between circular orbits.")
#text(size: 9pt)[
Raising a spacecraft from a lower circular orbit ($r_1$) to a higher circular orbit ($r_2$) requires two tangential prograde thruster burns along a Hohmann transfer ellipse with periapsis $r_p = r_1$, apoapsis $r_a = r_2$, and semi-major axis $a_"trans" = (r_1 + r_2) / 2$:
]
#v(4pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 7.10: Two-Burn Transfer from $r_1 = R$ to $r_2 = 3 R$]
#v(3pt)
Prompt: A spacecraft of mass $m$ is initially in a circular orbit of radius $r_1 = R$ around a planet of mass $M$. Its thrusters fire briefly to place it onto an elliptical transfer orbit whose apogee touches a higher circular orbit of radius $r_2 = 3 R$. At apogee, a second brief burn circularizes the orbit at $r_2 = 3 R$. Express speeds in terms of $v_1 = sqrt(G M / R)$.
- (a) Calculate the speed boost $Delta v_1$ required at perigee ($r_1 = R$) to enter the transfer ellipse.
- (b) Calculate the speed boost $Delta v_2$ required at apogee ($r_2 = 3 R$) to circularize the orbit.
- (c) Find the time $t_"transfer"$ required to travel from perigee to apogee along the transfer ellipse.
#v(4pt)
Solution:
1. (a) Compute semi-major axis $a_"trans" = (R + 3 R) / 2 = 2 R$, find perigee transfer speed $v_p$, and subtract $v_1$:
$ v_p = sqrt(G M (2 / R - 1 / (2 R))) = sqrt((3 G M) / (2 R)) = sqrt(3/2) v_1 $
$ Delta v_1 = v_p - v_1 = boxed((sqrt(3/2) - 1) sqrt((G M) / R)) approx 0.225 v_1 $
2. (b) Find apogee transfer speed $v_a$ and final circular speed $v_2 = sqrt(G M / (3 R)) = (1 / sqrt(3)) v_1$:
$ v_a = sqrt(G M (2 / (3 R) - 1 / (2 R))) = sqrt((G M) / (6 R)) = (1 / sqrt(6)) v_1 $
$ Delta v_2 = v_2 - v_a = boxed((1 / sqrt(3) - 1 / sqrt(6)) sqrt((G M) / R)) approx 0.169 v_1 $
3. (c) Transfer time is half of the transfer ellipse period ($t_"transfer" = 1/2 T_"trans"$):
$ t_"transfer" = 1/2 (2 pi sqrt((a_"trans"^3) / (G M))) = pi sqrt(((2 R)^3) / (G M)) = boxed(pi sqrt((8 R^3) / (G M))) $
]
)
#v(6pt)
#callout(
[Why Both Burns Are Forward (Prograde) Thruster Firings],
[
At perigee ($r_1$), the spacecraft must speed up ($Delta v_1 > 0$) to climb outward to $r_2$. By the time it reaches apogee ($r_2$), it has slowed down so much ($v_a < v_2$) that it must fire forward again ($Delta v_2 > 0$) to avoid falling back down to $r_1$!
]
)
#pagebreak()
// ============================================================================
// PAGE 13: SECTION 5D — ENERGY GRAPHS, ESCAPE TRAJECTORIES & LAGRANGE POINTS
// ============================================================================
#section-banner("5D", "Orbital Energy Classification & Effective Potential Graphs", "Classifying bound vs. unbound trajectories from E and understanding circular stability.")
#table(
columns: (1.4fr, 1.4fr, 1.4fr, 1.8fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Trajectory Type],
text(fill: white, weight: "bold")[Total Energy $E$],
text(fill: white, weight: "bold")[Eccentricity $e$],
text(fill: white, weight: "bold")[Physical Behavior ($r arrow.r infinity$)],
[Circular Orbit],
[$E = -(G M m) / (2 r) < 0$],
[$e = 0$],
[Bound; constant radius $r$ and constant speed $v_"orb"$.],
[Elliptical Orbit],
[$E = -(G M m) / (2 a) < 0$],
[$0 < e < 1$],
[Bound; oscillates between $r_p = a(1 - e)$ and $r_a = a(1 + e)$.],
[Parabolic Escape],
[$E = 0$],
[$e = 1$],
[Marginally unbound; launched at exact $v_"esc"$, approaches $v_infinity = 0$.],
[Hyperbolic Flyby],
[$E > 0$],
[$e > 1$],
[Unbound; launched with $v_0 > v_"esc"$, escapes with residual speed $v_infinity = sqrt(2 E / m)$.]
)
#v(8pt)
#callout(
[Effective Potential Energy $U_"eff"(r)$ & Why Circular Orbits Are Stable],
[
Using angular momentum conservation ($v_theta = L / (m r)$), the radial kinetic energy equation becomes $1/2 m v_r^2 + U_"eff"(r) = E$, where the effective potential energy is:
$ U_"eff"(r) = -(G M m) / r + L^2 / (2 m r^2) $
- Setting $(d U_"eff") / (d r) = 0$ yields $r_"circ" = L^2 / (G M m^2)$, proving that a circular orbit sits at the local minimum of $U_"eff"(r)$!
- A small radial nudge causes the satellite to oscillate radially around $r_"circ"$ in a slightly eccentric ellipse (orbital radial SHM!).
]
)
#v(6pt)
#callout(
[Collinear Lagrange Point $L_1$ Setup (Sun-Planet Synchronous Orbit)],
[
A small satellite placed at $L_1$ between a star ($M$) and a planet ($m$, orbital radius $R$, angular speed $omega = sqrt(G M / R^3)$) at distance $x$ sunward of the planet orbits the Sun with the exact same period as the planet when the net inward gravitational pull equals $m_"sat" omega^2 (R - x)$:
$ (G M) / (R - x)^2 - (G m) / x^2 = omega^2 (R - x) = (G M) / R^3 (R - x) $
]
)
#pagebreak()
// ============================================================================
// PAGE 14: SECTION 6 — TOP 7 SCORE KILLERS IN GRAVITATION
// ============================================================================
#section-banner("6", "Top 7 Score Killers in Gravitation & Orbital Mechanics", "Eliminate the highest-frequency radius, sign, and conservation mistakes on AP Physics C.")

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
  [Using altitude $h$ instead of $r = R + h$ in $F_g$, $U_g$, or $T$],
  [Newton's laws measure $r$ from the *center* of the planet, not the surface.],
  [Always write $r = R + h$ immediately when altitude $h$ is given.],

  [*2*],
  [Using $Delta U_g = m g h$ for large altitudes ($h approx R$)],
  [Assumes uniform $g$, which severely overestimates potential energy change.],
  [Use $U_g(r) = -(G M m) / r$ whenever altitude is non-negligible compared to $R$.],

  [*3*],
  [Dropping the minus sign in $U_g = -(G M m) / r$ or $E_"circ" = -(G M m) / (2 r)$],
  [Makes bound orbits appear to have positive energy (unbound escape!).],
  [Keep the negative sign explicit: $U_g < 0$ everywhere for $r < infinity$.],

  [*4*],
  [Thinking a higher circular orbit moves faster ($v_"orb" prop r$)],
  [Confuses rigid-body rotation ($v = omega r$) with gravitational orbits.],
  [In gravity, $v_"orb" = sqrt(G M / r) prop r^(-1/2)$: higher orbits move *slower*!],

  [*5*],
  [Assuming kinetic energy $K$ is conserved during an elliptical orbit],
  [As $r$ changes between $r_p$ and $r_a$, $U_g$ and $K$ trade continuously.],
  [Conserve *total energy* ($K + U_g$) and *angular momentum* ($r_p v_p = r_a v_a$).],

  [*6*],
  [Using $v_1 sin theta_1 = v_2 sin theta_2$ instead of $r_1 v_1 sin theta_1 = r_2 v_2 sin theta_2$],
  [Forgets the lever arm $r$ in angular momentum $L = m r v sin theta$.],
  [Always include radius $r$: $r_p v_p = r_a v_a$ at apsides ($sin 90^degree = 1$).],

  [*7*],
  [Using full planetary mass $M$ inside a uniform planet ($r < R$)],
  [Only the spherical mass *inside* radius $r$ exerts net inward gravity.],
  [Use $M_"enc" = M (r / R)^3$, giving linear field $g(r) = (G M / R^3) r$.]
)

#v(8pt)
#callout(
  [5-Minute Pre-Exam Gravitation Diagnostic Checklist],
  [
    - *[ ] Center-to-Center Reflex:* Did I convert every altitude $h$ to $r = R + h$ and every diameter $d$ to radius $r = d / 2$?
    - *[ ] Surface Gravity Substitution:* When $M$ and $G$ aren't given, do I immediately replace $G M$ with $g_0 R^2$?
    - *[ ] Circular Orbit Energy Ratio:* Do I remember that for any circular orbit, $K = -E_"total" = 1/2 |U_g|$?
    - *[ ] Elliptical Two-Equation System:* When asked for speeds at periapsis and apoapsis, do I write $r_p v_p = r_a v_a$ alongside $1/2 m v_p^2 - G M m / r_p = 1/2 m v_a^2 - G M m / r_a$?
    - *[ ] Shell Theorem Split:* Inside a hollow shell ($r < R$), $g = 0$ and $V_g = -G M / R$; inside a uniform solid sphere ($r < R$), $g(r) = g_0 (r / R)$.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 15: AP-STYLE FRQ 1 (STUDENT WORKSPACE)
// ============================================================================
#section-banner("6B", "Timed AP-Style FRQ 1: Elliptical Transfer & Satellite Capture", "Suggested Time: 15 Minutes • 15 Points • Symbolic Derivation")

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *Prompt:* A scientific probe of mass $m$ is initially in a low circular orbit of radius $r_1 = 2 R$ around a spherical planet of mass $M$ and radius $R$. At point $P$, its onboard engine fires instantaneously in the forward direction of motion, increasing its speed so that it enters an elliptical transfer orbit whose apogee $A$ is at distance $r_2 = 6 R$ from the center of the planet. Express all answers in terms of $G, M, m, R$, and fundamental constants.

    - *(a)* *(2 pts)* Derive the initial speed $v_1$ of the probe in the circular orbit of radius $r_1 = 2 R$.
    - *(b)* *(4 pts)* Determine the speed $v_p$ of the probe immediately after the engine burn at point $P$ (perigee of the transfer orbit) and the speed $v_a$ when it reaches apogee $A$ ($r_2 = 6 R$).
    - *(c)* *(3 pts)* Calculate the work $W_"engine"$ done by the onboard engine during the instantaneous burn at point $P$.
    - *(d)* *(3 pts)* Determine the time $t_"PA"$ required for the probe to travel along the elliptical transfer path from perigee $P$ to apogee $A$.
    - *(e)* *(3 pts)* Suppose instead that at point $P$, the engine had boosted the probe's speed to $v_"esc" = sqrt((G M) / R)$. Describe the shape of the resulting trajectory and find the probe's speed when it is very far from the planet ($r arrow.r infinity$).
  ]
)

#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 8.5pt)[STUDENT WORKSPACE — Show all conservation equations and algebraic steps clearly.]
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
#section-banner("6B", "FRQ 1 Official-Style Scoring Rubric (15 Points)", "Point-by-point grading breakdown for elliptical mechanics and Kepler's 3rd Law.")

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
    *Circular orbital speed at $r_1 = 2 R$:* \
    - Setting gravitational force equal to centripetal force: $(G M m) / (2 R)^2 = (m v_1^2) / (2 R)$ *(1 pt)* \
    - Solving for $v_1$: $v_1 = boxed(sqrt((G M) / (2 R)))$ *(1 pt)*
  ],
  [*2 pts*],

  [*(b)*],
  [
    *Perigee speed $v_p$ ($r_1 = 2 R$) and apogee speed $v_a$ ($r_2 = 6 R$):* \
    - Conservation of angular momentum: $m (2 R) v_p = m (6 R) v_a arrow.r.double v_p = 3 v_a$ *(1 pt)* \
    - Conservation of mechanical energy along ellipse: \
      $1/2 m v_p^2 - (G M m) / (2 R) = 1/2 m v_a^2 - (G M m) / (6 R)$ *(1 pt)* \
    - Substituting $v_p = 3 v_a$: $1/2 (9 v_a^2 - v_a^2) = G M (1 / (2 R) - 1 / (6 R)) = (G M) / (3 R) arrow.r.double 4 v_a^2 = (G M) / (3 R)$ \
      $ v_a = boxed(sqrt((G M) / (12 R))), quad v_p = 3 v_a = boxed(sqrt((3 G M) / (4 R))) $ *(2 pts — 1 pt each)*
  ],
  [*4 pts*],

  [*(c)*],
  [
    *Work done by engine during instantaneous burn at $r_1 = 2 R$ ($Delta U_g = 0$):* \
    - Applying Work-Energy Theorem ($W_"engine" = Delta K = 1/2 m v_p^2 - 1/2 m v_1^2$): *(1 pt)* \
    - Substituting $v_p^2 = (3 G M) / (4 R)$ and $v_1^2 = (G M) / (2 R)$: *(1 pt)* \
      $ W_"engine" = 1/2 m ( (3 G M) / (4 R) - (2 G M) / (4 R) ) = boxed((G M m) / (8 R)) $ *(1 pt)*
  ],
  [*3 pts*],

  [*(d)*],
  [
    *Half-period travel time $t_"PA"$ along transfer ellipse:* \
    - Computing semi-major axis: $a = (r_1 + r_2) / 2 = (2 R + 6 R) / 2 = 4 R$ *(1 pt)* \
    - Applying Kepler's 3rd Law for full period $T = 2 pi sqrt(a^3 / (G M)) = 2 pi sqrt((64 R^3) / (G M))$: *(1 pt)* \
    - Taking half-period ($t_"PA" = T / 2$): \
      $ t_"PA" = pi sqrt((64 R^3) / (G M)) = boxed(8 pi sqrt(R^3 / (G M))) $ *(1 pt)*
  ],
  [*3 pts*],

  [*(e)*],
  [
    *Parabolic escape trajectory ($v_"esc" = sqrt((G M) / R)$ at $r_1 = 2 R$):* \
    - Identifying the trajectory shape as *parabolic* (or marginal escape trajectory) *(1 pt)* \
    - Computing total energy at $r_1 = 2 R$: $E = 1/2 m ((G M) / R) - (G M m) / (2 R) = 0$ *(1 pt)* \
    - Concluding that at $r arrow.r infinity$ ($U_infinity = 0$), residual speed is $boxed(v_infinity = 0)$ *(1 pt)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 17: AP-STYLE FRQ 2 (STUDENT WORKSPACE)
// ============================================================================
#section-banner("6C", "Timed AP-Style FRQ 2: Non-Uniform Spherical Planet & Shell Theorem", "Suggested Time: 15 Minutes • 15 Points • Integral Calculus")

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *Prompt:* A spherical asteroid of radius $R$ has a non-uniform mass density given by $rho(r) = rho_0 (r / R)^2$ for $0 <= r <= R$, where $rho_0$ is a positive constant. Outside the asteroid ($r > R$), the density is zero. Express all answers in terms of $G, rho_0, R, m$, and fundamental constants.

    - *(a)* *(4 pts)* Using integral calculus, derive an expression for the mass $M_"enc"(r)$ enclosed within a concentric sphere of radius $r <= R$, and verify that the total mass of the asteroid is $M = 4/5 pi rho_0 R^3$.
    - *(b)* *(3 pts)* Determine the magnitude of the gravitational field $g(r)$ both inside ($0 < r <= R$) and outside ($r >= R$) the asteroid.
    - *(c)* *(4 pts)* Taking the gravitational potential to be zero at infinity ($V_g(infinity) = 0$), derive the gravitational potential $V_g(r)$ inside the asteroid ($0 <= r <= R$) by integrating $V_g(r) - V_g(R) = integral_R^r g(r') d r'$.
- (d) (4 pts) A small pebble of mass $m$ is released from rest at the surface ($r = R$) and falls through a narrow radial shaft drilled to the center ($r = 0$). Calculate its speed $v_"center"$ when it reaches $r = 0$.
]
)
#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 8.5pt)[STUDENT WORKSPACE — Show all integral setups and limits clearly.]
#v(4pt)
#block(
width: 100%,
height: 4.35in,
stroke: 0.75pt + border-gray,
radius: 4pt,
inset: 8pt,
[
#text(fill: rgb("#94A3B8"), size: 8.5pt)[
(a) \ #v(0.75in)
(b) \ #v(0.65in)
(c) \ #v(0.85in)
(d)
]
]
)
#pagebreak()
// ============================================================================
// PAGE 18: AP-STYLE FRQ 2 SCORING RUBRIC
// ============================================================================
#section-banner("6C", "FRQ 2 Official-Style Scoring Rubric (15 Points)", "Spherical shell integration, Gauss's Law for gravity, and potential integration.")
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
Spherical volume integration for $M_"enc"(r)$: 
- Differential mass element of thin spherical shell: $d M = rho(r') (4 pi r'^2 d r')$ (1 pt) 
- Setting up definite integral from $0$ to $r$: 
$ M_"enc"(r) = integral_0^r rho_0 (r'^2 / R^2) (4 pi r'^2) d r' = (4 pi rho_0) / R^2 integral_0^r r'^4 d r' $ (1 pt) 
- Evaluating integral: $M_"enc"(r) = boxed((4 pi rho_0 r^5) / (5 R^2))$ (1 pt) 
- Evaluating at $r = R$: $M = (4 pi rho_0 R^5) / (5 R^2) = 4/5 pi rho_0 R^3$ (verified) (1 pt)
],
[4 pts],
[(b)],
[
Gravitational field $g(r)$ inside and outside: 
- Inside ($0 < r <= R$): $g_"in"(r) = (G M_"enc"(r)) / r^2 = (G (4 pi rho_0 r^5 / (5 R^2))) / r^2 = boxed((4 pi G rho_0 r^3) / (5 R^2))$ (2 pts) 
- Outside ($r >= R$): $g_"out"(r) = (G M) / r^2 = boxed((4 pi G rho_0 R^3) / (5 r^2))$ (1 pt)
],
[3 pts],
[(c)],
[
Gravitational potential $V_g(r)$ inside ($0 <= r <= R$): 
- Boundary value at surface $r = R$: $V_g(R) = -(G M) / R = -(4 pi G rho_0 R^2) / 5$ (1 pt) 
- Integrating inward ($arrow(g) = -g_"in"(r) hat(r) arrow.r.double d V_g = +g_"in"(r) d r$): 
$ V_g(r) - V_g(R) = integral_R^r (4 pi G rho_0 r'^3) / (5 R^2) d r' = (pi G rho_0) / (5 R^2) (r^4 - R^4) $ (2 pts) 
- Combining terms: 
$ V_g(r) = -(4 pi G rho_0 R^2) / 5 + (pi G rho_0 r^4) / (5 R^2) - (pi G rho_0 R^2) / 5 = boxed((pi G rho_0) / 5 (r^4 / R^2 - 5 R^2)) $ (1 pt)
],
[4 pts],
[(d)],
[
Speed of pebble reaching center ($r = 0$): 
- Conservation of mechanical energy ($0 + m V_g(R) = 1/2 m v_"center"^2 + m V_g(0)$): (1 pt) 
- Evaluating $V_g(0) = -pi G rho_0 R^2$ and $V_g(R) = -4/5 pi G rho_0 R^2$: (1 pt) 
- Solving for $v_"center"$: 
$ 1/2 m v_"center"^2 = m (V_g(R) - V_g(0)) = m (pi G rho_0 R^2) / 5 arrow.r.double v_"center" = boxed(R sqrt((2 pi G rho_0) / 5)) $ (2 pts)
],
[4 pts]
)
#pagebreak()
// ============================================================================
// PAGE 19: AP-STYLE FRQ 3 & FRQ 4 (STUDENT WORKSPACES)
// ============================================================================
#section-banner("6D", "Timed AP-Style FRQs 3 & 4: Binary Stars & Hollow Shell", "Suggested Time: 15 Minutes Each • 15 Points Each")
#block(
width: 100%,
fill: rgb("#F8FAFC"),
stroke: 0.75pt + border-gray,
inset: 8.5pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 9.5pt)[FRQ 3: Asymmetric Binary Star System & Rotational Energy (15 Points)]
#v(2pt)
Two stars of masses $M_1 = 2 M$ and $M_2 = 6 M$ revolve in circular orbits around their fixed common center of mass, separated by a constant center-to-center distance $D$. Express all answers in terms of $G, M, D$, and fundamental constants.
- (a) (3 pts) Find the orbital radius $r_1$ of Star 1 and orbital radius $r_2$ of Star 2 measured from the center of mass.
- (b) (4 pts) Derive the common orbital period $T$ of the two stars.
- (c) (4 pts) Calculate the individual orbital speeds $v_1$ and $v_2$, and find the ratio of their kinetic energies $K_1 / K_2$.
- (d) (4 pts) Calculate the total mechanical energy $E_"total"$ of the binary star system.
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
#text(weight: "bold", fill: accent-blue, size: 9.5pt)[FRQ 4: Hollow Spherical Shell with Small Entry Port (15 Points)]
#v(2pt)
A uniform thin hollow spherical shell of mass $M$ and radius $R$ sits isolated in deep space. A tiny frictionless hole is drilled through its wall. A small probe of mass $m$ ($m << M$) is released from rest at a distance $r_0 = 3 R$ from the center of the shell, aligned with the hole.
- (a) (3 pts) Calculate the speed $v_"surface"$ of the probe just as it reaches the outer surface of the shell ($r = R$).
- (b) (4 pts) Describe the motion of the probe as it travels across the hollow interior from one side of the shell to the opposite inner wall ($r = R$ to $r = 0$ to $r = R$), and find the time $t_"cross"$ it spends inside the shell.
- (c) (4 pts) Sketch or describe qualitatively the gravitational field $g(r)$ and gravitational potential $V_g(r)$ from $r = 0$ to $r = 3 R$.
- (d) (4 pts) Suppose the probe is instead placed at rest at $r = 3 R$ and given a tangential speed $v_t$ so that it grazes the outer surface of the shell ($r_p = R$) without entering the hole. Find $v_t$ in terms of $G, M$, and $R$.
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
#section-banner("6E", "FRQs 3 & 4 Official-Style Scoring Rubrics", "Complete derivations and numerical/symbolic answers for self-grading.")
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
- Center of mass condition: $M_1 r_1 = M_2 r_2 arrow.r.double (2 M) r_1 = (6 M)(D - r_1) arrow.r.double 8 r_1 = 6 D$ (1 pt) 
- $r_1 = boxed((3 D) / 4)$ and $r_2 = D - (3 D) / 4 = boxed(D / 4)$ (2 pts)
],
[3 pts],
[(b)],
[
- Centripetal force on Star 1: $(G (2 M)(6 M)) / D^2 = (2 M) omega^2 ((3 D) / 4) arrow.r.double (12 G M^2) / D^2 = 3/2 M omega^2 D$ (2 pts) 
- $omega^2 = (8 G M) / D^3 arrow.r.double T = (2 pi) / omega = 2 pi sqrt(D^3 / (8 G M)) = boxed(pi sqrt(D^3 / (2 G M)))$ (2 pts)
],
[4 pts],
[(c)],
[
- $v_1 = omega r_1 = sqrt((8 G M) / D^3) ((3 D) / 4) = boxed(3 sqrt((G M) / (2 D)))$, $v_2 = omega r_2 = boxed(sqrt((G M) / (2 D)))$ (2 pts) 
- $K_1 / K_2 = (1/2 (2 M) v_1^2) / (1/2 (6 M) v_2^2) = (2 / 6)(3)^2 = 18 / 6 = boxed(3)$ (2 pts)
],
[4 pts],
[(d)],
[
- $K_"tot" = K_1 + K_2 = 1/2 (2 M)((9 G M) / (2 D)) + 1/2 (6 M)((G M) / (2 D)) = (9 G M^2) / (2 D) + (3 G M^2) / (2 D) = (6 G M^2) / D$ (2 pts) 
- $U_g = -(G (2 M)(6 M)) / D = -(12 G M^2) / D arrow.r.double E_"total" = K_"tot" + U_g = boxed(-(6 G M^2) / D)$ (2 pts)
],
[4 pts]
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
- Conservation of energy: $0 - (G M m) / (3 R) = 1/2 m v_"surface"^2 - (G M m) / R$ (2 pts) 
- $1/2 v_"surface"^2 = (2 G M) / (3 R) arrow.r.double v_"surface" = boxed(2 sqrt((G M) / (3 R)))$ (1 pt)
],
[3 pts],
[(b)],
[
- Inside a hollow shell, $g = 0$ everywhere, so the probe moves at constant velocity $v_"surface"$ across diameter $2 R$ (2 pts) 
- $t_"cross" = (2 R) / v_"surface" = (2 R) / (2 sqrt((G M) / (3 R))) = boxed(sqrt((3 R^3) / (G M)))$ (2 pts)
],
[4 pts],
[(c)],
[
- Field $g(r)$: $g(r) = 0$ for $0 <= r < R$; jumps discontinuously to $G M / R^2$ at $r = R$, then decays as $1 / r^2$ to $G M / (9 R^2)$ at $r = 3 R$ (2 pts) 
- Potential $V_g(r)$: Constant negative plateau $V_g(r) = -G M / R$ for $0 <= r <= R$, then rises continuously as $-G M / r$ to $-G M / (3 R)$ at $r = 3 R$ (2 pts)
],
[4 pts],
[(d)],
[
- Angular momentum & energy at $r_a = 3 R$ and $r_p = R$: $(3 R) v_t = R v_p arrow.r.double v_p = 3 v_t$ (2 pts) 
- $1/2 m v_t^2 - (G M m) / (3 R) = 1/2 m (9 v_t^2) - (G M m) / R arrow.r.double 4 v_t^2 = (2 G M) / (3 R) arrow.r.double v_t = boxed(sqrt((G M) / (6 R)))$ (2 pts)
],
[4 pts]
)