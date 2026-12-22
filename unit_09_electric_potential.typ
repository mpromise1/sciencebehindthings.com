// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — UNIT 09 MASTERY VAULT
// Unit 09: Electric Potential & Potential Energy (20 Pages Total)
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Unit 09* #h(1fr) *Electric Potential & Potential Energy*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 09 • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 6.5pt)

// --- Color Palette & Helpers ---
#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let accent-blue  = rgb("#1D4ED8")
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
      #text(font: "Inter", weight: "bold", fill: primary-navy, size: 9.2pt)[#title]
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: UNIT 09 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 09: ELECTRIC POTENTIAL & POTENTIAL ENERGY
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Scalar Superposition, Line Integrals of E, Conductors & Gradients
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.9em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[Scalar Power] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Zero Vector Components] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Integrate scalar voltage V(r) first, then take -dV/dr]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[20 Pages] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Calculus-First System] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Path integrals, spherical shells & equipotential maps]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[4 FRQs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[60 Rubric Points] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Timed 15-minute workspaces + AP Reader rubrics]
      ]
    )
  ]
)

#v(1.0em)
#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy, tracking: 0.5pt)[
  UNIT 09 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
]
#v(0.35em)

#table(
  columns: (1.2fr, 4.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Pages],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Module & Core Learning Objectives],
  ),
  [*Pages 2–3*], [*Electric Potential Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between scalar $k d q / r$ sums and $-integral arrow(E) dot d arrow(r)$ path integrals.],
  [*Pages 4–6*], [*Section 1 — Electrostatic Potential Energy & Conservation of Energy:* Pairwise system assembly energy $U = sum k q_i q_j / r_(i j)$, work by external vs. field agents, and particle speed.],
  [*Pages 7–9*], [*Section 2 — Electric Potential V of Discrete & Continuous Charges:* Scalar superposition for rings, disks, arcs, and rods without vector trig.],
  [*Pages 10–11*], [*Section 3 — Potential Difference via Field Integration, Equipotentials & Gradients:* Multi-region spherical/cylindrical voltage, charge sharing between spheres, and $E_x = -partial V / partial x$.],
  [*Page 11*], [*Top 7 Unit 09 Score Killers & Pre-Exam Diagnostic Checklist:* Eliminating sign errors in $V(r)$, double-counting pairs, and infinite-wire reference traps.],
  [*Pages 12–17*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level derivation and lab practice with complete grading keys.]
)

#v(1fr)
#callout(
  "The Four-Corner Electrostatics Square (Memorize These Links!)",
  [
    - *Force $arrow.l.r.double$ Field:* $arrow(F)_e = q arrow(E)$ (Vectors, measured in $"N"$ and $"N/C"$)
    - *Potential Energy $arrow.l.r.double$ Potential:* $U_e = q V$ and $Delta U_e = q Delta V$ (Scalars, measured in $"J"$ and $"V" = "J/C"$)
    - *Field $arrow.r$ Potential:* $Delta V = V_B - V_A = -integral_A^B arrow(E) dot d arrow(r)$
    - *Potential $arrow.r$ Field:* $E_x = -(partial V)/(partial x), quad E_y = -(partial V)/(partial y), quad E_z = -(partial V)/(partial z)$
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER ELECTRIC POTENTIAL SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Electric Potential Setup Decision Matrix", "How to select the fastest scalar integration or path method in the first 30 seconds.")

#text(size: 9.2pt)[
  Because electric potential $V$ is a *scalar* (no $hat(i), hat(j), hat(k)$ components!), finding $V$ first and partialerentiating ($E_x = -d V / d x$) is often far faster than integrating vector fields directly. Use this matrix to pick your method:
]
#v(4pt)

#table(
  columns: (1.7fr, 1.7fr, 2.6fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[What the Problem Gives],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Method],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Equation & Sign Protocol],
  ),

  [*Discrete Point Charges* ($q_1, q_2, dots, q_N$)],
  [Algebraic Scalar Sum ($V = sum k q_i / r_i$)],
  [Keep explicit $+$ and $-$ signs of every charge $q_i$; distances $r_i > 0$ are always positive scalars.],

  [*Finite Rod, Ring, Disk, or Arc* (Known $d q$, reference $V(infinity) = 0$)],
  [Direct Scalar Integration ($V = integral k d q / r$)],
  [Write $d q = lambda d l$ or $sigma d A$, express distance $r$ to point $P$, and integrate directly (no $cos theta$ needed!).],

  [*Known Electric Field $arrow(E)(r)$* (Spheres, Cylinders, Parallel Plates)],
  [Line Integral of Field ($Delta V = -integral_A^B arrow(E) dot d arrow(r)$)],
  [Integrate from reference point ($r = infinity$ for spheres, $r = R$ for infinite cylinders) inward across each boundary.],

  [*Known Potential Function $V(x, y, z)$* (Asks for $arrow(E)$ or $arrow(F)$)],
  [Negative Spatial Derivative ($E_x = -partial V / partial x$)],
  [Take partial derivatives with respect to $x, y, z$ and multiply by $-1$; field points from high $V$ toward low $V$.],

  [*Moving Charge $q$ Between Two Points* (Asks for speed $v_f$ or work $W$)],
  [Conservation of Mechanical Energy],
  [$K_i + q V_i = K_f + q V_f arrow.r.double Delta K = -q Delta V$. Positive charges accelerate toward lower $V$; negative charges toward higher $V$.]
)

#v(8pt)

#callout(
  "Critical Reference-Point Rule: Spheres vs. Infinite Cylinders & Sheets",
  [
    - *Finite Objects & Spheres:* Set $V(infinity) = 0$. Then $V(r) = -integral_infinity^r E(r') d r'$.
    - *Infinite Lines, Cylinders & Sheets:* Because charge extends to infinity, setting $V(infinity) = 0$ makes $ln(infinity)$ diverge! For infinite cylinders or sheets, *never* use $V(infinity) = 0$; instead, compute potential partialerence $Delta V = V(r_2) - V(r_1) = -integral_(r_1)^(r_2) E(r') d r'$ between two finite radii (or use a grounded reference $V(R) = 0$).
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()

// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 09 Hidden-Clue Word-Problem Translations", "Decode College Board potential, equipotential, and energy phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Work done by the electric field" ($W_"field"$)*], [$W_"field" = -Delta U_e = -q Delta V = q (V_i - V_f)$ (note the minus sign!).],

  [*"Work done by an external agent" (slowly, $Delta K = 0$)*], [$W_"ext" = +Delta U_e = +q Delta V = q (V_f - V_i)$ (opposite sign of field work!).],

  [*"Total electrostatic potential energy of a system"*], [Sum over *unique pairs only* ($i < j$): $U_"sys" = sum_(i < j) (k q_i q_j) / r_(i j)$ (3 pairs for 3 charges; 6 pairs for 4 charges).],

  [*"Accelerated from rest through potential partialerence $Delta V$"*], [$1/2 m v^2 = |q Delta V| arrow.r.double v = sqrt((2 |q Delta V|) / m)$ (and $1 "eV" = 1.60 times 10^(-19) "J"$).],

  [*"Distance of closest approach" (head-on scattering)*], [Particle stops instantaneously ($v_f = 0, K_f = 0$): $K_i + U_i = U_f(r_"min")$.],

  [*"Conducting sphere / shell in equilibrium"*], [Entire conductor (interior *and* surface) is a single equipotential volume ($V = "constant"$ throughout).],

  [*"Two charged conductors connected by a long wire"*], [Charge flows until both reach the *same electric potential* ($V_1 = V_2 arrow.r.double Q_1 / R_1 = Q_2 / R_2$) while $Q_1 + Q_2 = Q_"tot"$.],

  [*"Grounded conductor / connected to Earth"*], [Conductor potential is fixed at $V = 0$ (Earth acts as an infinite charge reservoir).],

  [*"Equipotential surface / contour line"*], [$V = "constant"$ along the surface; $arrow(E)$ is strictly *perpendicular* to equipotentials and points toward decreasing $V$.],

  [*"Closely spaced equipotential lines"*], [$|Delta V / Delta r|$ is large $arrow.r.double$ electric field magnitude $|arrow(E)|$ is strongest where equipotentials are closest together.]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: ELECTROSTATIC POTENTIAL ENERGY & ASSEMBLY WORK
// ============================================================================
#section-banner("SECTION 1 • PART A", "Electrostatic Potential Energy & System Assembly Work", "Pairwise potential energy U_e, work by external vs. field forces, and electron-volts.")

#text(size: 9.3pt)[
  *1. Two-Charge Potential Energy ($U(infinity) = 0$):*
  Because the electrostatic force is conservative, the change in potential energy when moving charge $q_2$ from $A$ to $B$ in the field of $q_1$ is $Delta U_e = -W_"field"$. Setting $U_e(infinity) = 0$:
  $ U_e(r) = (k q_1 q_2) / r = 1 / (4 pi epsilon_0) (q_1 q_2) / r $
  - *Like charges ($q_1 q_2 > 0$):* $U_e > 0$ (repulsive; external agent must do positive work to push them together).
  - *Opposite charges ($q_1 q_2 < 0$):* $U_e < 0$ (attractive; bound system requires positive external work to separate to $infinity$).

  *2. Multi-Charge System Assembly Energy:*
  For $N$ point charges, the total potential energy equals the work an external agent must do to bring the charges in from infinity one by one—summing over all $(N(N-1))/2$ *unique pairs*:
  $ U_"sys" = sum_(i < j) (k q_i q_j) / r_(i j) $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Assembling a Three-Charge Right Triangle]
    #v(3pt)
    *Problem:* Three point charges are assembled from infinity to form a $3"-"4"-"5$ right triangle with legs $a = 0.30 "m"$ and $b = 0.40 "m"$ (hypotenuse $c = 0.50 "m"$): $q_1 = +2.0 mu"C"$ at the right-angle corner, $q_2 = +3.0 mu"C"$ at distance $0.30 "m"$, and $q_3 = -4.0 mu"C"$ at distance $0.40 "m"$. Calculate the total electrostatic potential energy $U_"sys"$ of the configuration.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Identify all 3 unique pairs ($1"-"2$, $1"-"3$, $2"-"3$):*
       - Pair $1"-"2$ ($r_(12) = 0.30 "m"$): $U_(12) = ((9.0 times 10^9)(+2.0 times 10^(-6))(+3.0 times 10^(-6))) / 0.30 = +0.180 "J"$
       - Pair $1"-"3$ ($r_(13) = 0.40 "m"$): $U_(13) = ((9.0 times 10^9)(+2.0 times 10^(-6))(-4.0 times 10^(-6))) / 0.40 = -0.180 "J"$
       - Pair $2"-"3$ ($r_(23) = 0.50 "m"$): $U_(23) = ((9.0 times 10^9)(+3.0 times 10^(-6))(-4.0 times 10^(-6))) / 0.50 = -0.216 "J"$
    2. *Sum algebraically:*
       $ U_"sys" = U_(12) + U_(13) + U_(23) = +0.180 - 0.180 - 0.216 = boxed(-0.216 "J") $
       *(Because $U_"sys" < 0$, the net configuration is bound and would require $+0.216 "J"$ of external work to disassemble completely to infinity.)*
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: CONSERVATION OF ENERGY & SCATTERING DYNAMICS
// ============================================================================
#section-banner("SECTION 1 • PART B", "Electrostatic Energy Conservation & Closest Approach", "Solving speed, escape, and head-on Coulomb scattering problems without calculus.")

#callout(
  "Energy Conservation Protocol for Moving Charges",
  [
    Whenever a charged particle moves solely under electrostatic forces (and gravity/springs if present), mechanical energy is conserved:
    $ K_i + U_(e, i) = K_f + U_(e, f) arrow.r.double 1/2 m v_i^2 + q V_i = 1/2 m v_f^2 + q V_f $
    - *Electron-Volt Shortcut ($1 "eV" = 1.60 times 10^(-19) "J"$):* A particle of charge $|q| = n e$ accelerated across $Delta V$ volts gains kinetic energy $Delta K = n |Delta V| "eV"$.
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Alpha-Particle Closest Approach & Two-Body Recoil]
    #v(3pt)
    *Part A (Fixed Target):* An alpha particle ($m_alpha = 6.64 times 10^(-27) "kg"$, $q_alpha = +2 e$) is fired from very far away ($r_i approx infinity$) at initial speed $v_0 = 2.0 times 10^7 "m/s"$ directly toward a stationary heavy gold nucleus ($Q_"Au" = +79 e$). Find the distance of closest approach $r_"min"$.
    - *Energy Balance ($K_i + 0 = 0 + U_f$):* At $r_"min"$, the alpha particle comes momentarily to rest ($v_f = 0$):
$ 1/2 m_alpha v_0^2 = (k (2 e)(79 e)) / r_"min" arrow.r.double r_"min" = (2 k (158 e^2)) / (m_alpha v_0^2) $
$ r_"min" = (2 (8.99 times 10^9)(158)(1.60 times 10^(-19))^2) / ((6.64 times 10^(-27))(2.0 times 10^7)^2) = boxed(2.74 times 10^(-14) "m") $
#v(4pt)
Part B (Free Target — Momentum + Energy Synthesis): Suppose instead the target nucleus of mass $M$ is free to recoil on a frictionless track! At the instant of closest approach, both particles move with the same velocity $v_"cm"$ (zero relative velocity).
1. Conserve Momentum: $m_alpha v_0 = (m_alpha + M) v_"cm" arrow.r.double v_"cm" = (m_alpha / (m_alpha + M)) v_0$.
2. Conserve Energy: $1/2 m_alpha v_0^2 = 1/2 (m_alpha + M) v_"cm"^2 + (k q_alpha Q) / r_"min"'$.
3. Solve for $r_"min"'$: Only the center-of-mass relative kinetic energy converts into potential energy:
$ 1/2 ((m_alpha M) / (m_alpha + M)) v_0^2 = (k q_alpha Q) / r_"min"' arrow.r.double r_"min"' = (1 + m_alpha / M) r_"min" $
]
)
#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: ELECTRIC POTENTIAL V OF DISCRETE & CONTINUOUS CHARGES
// ============================================================================
#section-banner("SECTION 2 • PART A", "Electric Potential V: Scalar Superposition & Continuous Rings/Disks", "Computing V(r) directly via V = integral (k dq / r) without vector trigonometry.")
#text(size: 9.3pt)[
1. Electric Potential Definition:
Electric potential $V$ is electrostatic potential energy per unit positive test charge ($V = U_e / q_0$, units: $1 "Volt" = 1 "J/C"$). For point charges and continuous distributions with $V(infinity) = 0$:
$ V = sum_(i=1)^N (k q_i) / r_i quad ("discrete"), quad quad V = integral (k d q) / r quad ("continuous") $
]
#v(4pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Potential on the Axis of a Charged Ring & Uniform Disk]
#v(3pt)
Part A (Uniform Ring of Radius $a$, Charge $+Q$): Every element $d q$ on the ring is at the exact same distance $r = sqrt(x^2 + a^2)$ from axial point $P = (x, 0, 0)$:
$ V_"ring"(x) = integral (k d q) / sqrt(x^2 + a^2) = k / sqrt(x^2 + a^2) integral d q = boxed((k Q) / sqrt(x^2 + a^2)) $
(Notice how $E_x = -(d V)/(d x) = -k Q (-1/2)(x^2 + a^2)^(-3/2)(2 x) = (k Q x) / (x^2 + a^2)^(3/2)$ recovers Unit 08's vector result in one derivative!)
#v(4pt)
Part B (Uniform Disk of Radius $R$, Surface Density $+sigma$): Slice into concentric rings of radius $r'$ and charge $d q = sigma (2 pi r' d r')$:
$ V_"disk"(x) = integral_0^R (k (sigma 2 pi r' d r')) / sqrt(x^2 + r'^2) = sigma / (2 epsilon_0) [sqrt(x^2 + r'^2)]_0^R = boxed(sigma / (2 epsilon_0) (sqrt(x^2 + R^2) - |x|)) $
]
)
#v(6pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Potential at the Center of a Non-Uniform Semicircular Arc]
#v(3pt)
Problem: A semicircular wire of radius $R$ ($0 <= theta <= pi$) carries linear charge density $lambda(theta) = lambda_0 sin theta$. Find the electric potential $V$ at the center of curvature $(0, 0)$.
- Solution: Every arc element $d l = R d theta$ is at distance $r = R$ from the center:
$ V = integral_0^pi (k (lambda_0 sin theta R d theta)) / R = k lambda_0 [-cos theta]_0^pi = k lambda_0 (1 - (-1)) = boxed(2 k lambda_0) $
]
)
#pagebreak()
// ============================================================================
// PAGE 7: SECTION 2 — PART B: LINE INTEGRALS OF E ACROSS SPHERES
// ============================================================================
#section-banner("SECTION 2 • PART B", "Potential Difference via Path Integration: Delta V = -integral E . dr", "Integrating known electric fields across spherical and cylindrical shells without sign errors.")

#text(size: 9.3pt)[
  Whenever $arrow(E)$ is already known from Gauss's Law, compute potential partialerence by integrating along a radial path from reference point $A$ to point $B$:
  $ Delta V = V_B - V_A = -integral_A^B arrow(E) dot d arrow(r) $
]

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.3: Potential Inside & Outside a Uniform Insulating Sphere]
    #v(3pt)
    *Problem:* A solid insulating sphere of radius $R$ carries uniform total charge $+Q$. Using $V(infinity) = 0$, derive $V(r)$ for *(a)* $r >= R$ and *(b)* $0 <= r < R$, and find the potential $V(0)$ at the center.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) Outside ($r >= R$):* Integrate $E_"out"(r') = (k Q) / r'^2$ from $infinity$ to $r$:
      $ V(r) - V(infinity) = -integral_infinity^r (k Q) / r'^2 d r' = -k Q [-1 / r']_infinity^r = boxed((k Q) / r) $
      At the surface ($r = R$), $V(R) = (k Q) / R$.
    - *(b) Inside ($0 <= r < R$):* Split the integral at the boundary $r = R$ where $E(r')$ changes formula ($E_"in"(r') = (k Q r') / R^3$):
      $ V(r) - V(R) = -integral_R^r (k Q r') / R^3 d r' = -(k Q) / R^3 [r'^2 / 2]_R^r = (k Q) / (2 R^3) (R^2 - r^2) $
      Add $V(R) = (k Q) / R$ to both sides:
      $ V(r) = (k Q) / R + (k Q) / (2 R) - (k Q r^2) / (2 R^3) = boxed((k Q) / (2 R) (3 - r^2 / R^2)) $
    - *Center Potential ($r = 0$):* $V(0) = boxed((3 k Q) / (2 R)) = 1.5 V(R)$ (1.5 times the surface voltage!).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION 2 — PART C: CYLINDRICAL & PLANAR POTENTIAL DIFFERENCES
// ============================================================================
#section-banner("SECTION 2 • PART C", "Cylindrical Coaxial Cables & Parallel-Plate Voltage", "Handling logarithmic potentials for infinite cylinders and uniform-field capacitors.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8.5pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Coaxial Cylinders ($a < r < b$)]
        #v(3pt)
        For an inner wire/cylinder of radius $a$ ($+lambda$) and outer grounded cylinder of radius $b$ ($-lambda$), $E(r) = lambda / (2 pi epsilon_0 r)$ radially outward:
        $ Delta V = V(a) - V(b) = -integral_b^a  (lambda)/(2 pi epsilon_0 r) d r $
        $ Delta V = boxed((lambda) / (2 pi epsilon_0) ln(b / a)) $
        *(Always positive when inner conductor has $+lambda$!)*
      ]
    )
  ],
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8.5pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Uniform Electric Field ($E = E_0$)]
        #v(3pt)
        Between parallel plates separated by distance $d$ with uniform field $E_0 = sigma / epsilon_0$:
        $ Delta V = -arrow(E) dot Delta arrow(r) = -E_0 Delta x $
        Magnitude across plate gap $d$:
        $ |Delta V| = E_0 d arrow.l.r.double E_0 =  (|Delta V|)/(d) $
        *(Moving *with* $arrow(E)$ decreases $V$; moving *against* $arrow(E)$ increases $V$.)*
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.4: Non-Uniform Spherical Shell Potential Profile]
    #v(3pt)
    *Problem:* A thin spherical shell of radius $R$ carries total charge $+Q$. Find $V(r)$ for *(a)* $r <= R$ and *(b)* $r < R$.
    - *(a) Outside ($r <= R$):* $E(r) = (k Q) / r^2 arrow.r.double V(r) = boxed((k Q) / r)$.
    - *(b) Inside ($r < R$):* Inside a hollow shell, $E(r) = 0$ everywhere! Integrating from $R$ to $r < R$ gives $V(r) - V(R) = -integral_R^r (0) d r' = 0 arrow.r.double boxed(V(r) = (k Q) / R)$ (constant, non-zero voltage throughout the hollow interior!).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: SECTION 3 — PART A: EQUIPOTENTIAL SURFACES & CONDUCTOR CHARGE SHARING
// ============================================================================
#section-banner("SECTION 3 • PART A", "Equipotential Surfaces, Conductors & Charge Sharing", "Why connected conductors equalize voltage rather than charge, and reading contour maps.")

#callout(
  "Three Rules of Equipotential Surfaces & Conductors",
  [
    1. *Zero Work Along an Equipotential:* Moving any charge $q$ along a path where $V =  "constant"$ requires zero electrostatic work ($W = -q Delta V = 0$).
    2. *Perpendicular to Field Lines:* Because $W = integral q arrow(E) dot d arrow(r) = 0$ for any displacement tangent to an equipotential surface, $arrow(E)$ is *always perpendicular* to equipotential surfaces and points toward *decreasing* $V$.
    3. *Conductors Are Equipotential Volumes:* Since $arrow(E) = 0$ inside a conductor in equilibrium, $V_B - V_A = -integral_A^B (0) dot d arrow(r) = 0 arrow.r.double V$ is constant everywhere inside and on the surface of a conductor.
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Two Conducting Spheres Connected by a Long Thin Wire]
    #v(3pt)
    *Problem:* Conducting sphere $1$ (radius $R_1 = 0.10  " m"$) carries initial charge $Q_0 = +6.0   mu "C"$, while distant conducting sphere $2$ (radius $R_2 = 0.20  " m"$) is initially uncharged. A very long, thin conducting wire connects the two spheres until electrostatic equilibrium is reached. Find the final charges $Q_1, Q_2$ and the surface electric field ratio $E_1 / E_2$.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Charge Conservation & Equal Potential:* Together, the connected spheres form a single equipotential conductor ($V_1 = V_2$):
       $ Q_1 + Q_2 = Q_0 quad  "and" quad  (k Q_1)/(R_1) =  (k Q_2)/(R_2) arrow.r.double Q_2 = ( (R_2)/(R_1)) Q_1 = 2 Q_1 $
    2. *Solve for $Q_1$ and $Q_2$:*
       $ Q_1 + 2 Q_1 = 6.0 mu"C" arrow.r.double boxed(Q_1 = +2.0 mu"C"), quad boxed(Q_2 = +4.0 mu"C") $
    3. *Surface Electric Field Ratio (Sharp-Point / Lightning-Rod Effect):*
       $  (E_1)/(E_2) =  (k Q_1 / R_1^2)/(k Q_2 / R_2^2) =  (V_1 / R_1)/(V_2 / R_2) =  (R_2)/(R_1) = boxed(2.0) $
       *(The smaller sphere has twice the surface field! Charge concentrates sharpest on smaller radii of curvature.)*
  ]
)

#pagebreak()
// ============================================================================
// PAGE 10: SECTION 3 — PART B: EXTRACTING ELECTRIC FIELD FROM POTENTIAL V(x,y,z)
// ============================================================================
#section-banner("SECTION 3 • PART B", "Gradient Extraction: Computing Electric Field from V(x, y, z)", "Taking partial derivatives E_x = -partial V / partial x and interpreting 1D/3D potential graphs.")

#text(size: 9.3pt)[
  *1. Negative Spatial Gradient:*
  Because $d V = -arrow(E) dot d arrow(r) = -(E_x d x + E_y d y + E_z d z)$, each Cartesian component of the electric field equals the negative partial derivative of $V(x, y, z)$ with respect to that coordinate (holding the other two coordinates constant):
  $ E_x = -(partial V)/(partial x), quad E_y = -(partial V)/(partial y), quad E_z = -(partial V)/(partial z) arrow.r.double arrow(E) = -((partial V)/(partial x) hat(i) + (partial V)/(partial y) hat(j) + (partial V)/(partial z) hat(k)) $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.2: 3D Scalar Potential Field & Force on a Test Charge]
    #v(3pt)
    *Problem:* In a certain region of space, the electric potential is given in volts by $V(x, y, z) = 3 x^2 y - 4 y z^2 + 5 x$, where $x, y, z$ are in meters.
    - *(a)* Derive the electric field vector function $arrow(E)(x, y, z)$.
    - *(b)* Calculate the magnitude and direction of the electrostatic force $arrow(F)_e$ acting on a proton ($q = +1.60 times 10^(-19) "C"$) located at point $P = (1.0, 2.0, -1.0) "m"$.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) Partial Derivatives:*
      - $E_x = -(partial V)/(partial x) = -(6 x y + 5) = -6 x y - 5$
      - $E_y = -(partial V)/(partial y) = -(3 x^2 - 4 z^2) = -3 x^2 + 4 z^2$
      - $E_z = -(partial V)/(partial z) = -(-8 y z) = +8 y z$
      Thus, $arrow(E)(x, y, z) = boxed((-6 x y - 5) hat(i) + (-3 x^2 + 4 z^2) hat(j) + (8 y z) hat(k) "V/m")$.
    - *(b) Evaluate at $P = (1.0, 2.0, -1.0) "m"$:*
      - $E_x = -6(1.0)(2.0) - 5 = -17.0 "V/m"$
      - $E_y = -3(1.0)^2 + 4(-1.0)^2 = +1.0 "V/m"$
      - $E_z = 8(2.0)(-1.0) = -16.0 "V/m"$
      - $|arrow(E)| = sqrt((-17.0)^2 + (1.0)^2 + (-16.0)^2) = sqrt(289 + 1 + 256) = sqrt(546) = 23.37 "V/m"$.
      - Force on proton: $arrow(F)_e = q arrow(E) = boxed((-2.72 hat(i) + 0.16 hat(j) - 2.56 hat(k)) times 10^(-18) "N")$, magnitude $boxed(3.74 times 10^(-18) "N")$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 11: READING V(x) VS. E(x) GRAPHS & TOP 7 UNIT 09 SCORE KILLERS
// ============================================================================
#section-banner("EXAM READINESS", "Graph Calculus & Top 7 Unit 09 Score Killers", "Translating V(x) slope to E(x) and eliminating the highest-frequency Unit 09 mistakes.")

#callout(
  "Graphing Calculus Bridge: V(x) vs. E_x(x)",
  [
    - *Slope of $V(x)$ graph = $-E_x(x)$:* Where $V(x)$ is flat ($d V / d x = 0$), $E_x = 0$. Where $V(x)$ slopes *downward* ($d V / d x < 0$), $E_x > 0$ (points in $+x$).
    - *Area under $E_x(x)$ graph = $-Delta V$:* Integrating $E_x(x)$ from $x_1$ to $x_2$ gives $V(x_1) - V(x_2)$.
  ]
)

#v(6pt)

#table(
  columns: (0.4fr, 1.8fr, 1.8fr, 2.0fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
    fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[\#],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The Common Mistake],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Why It Fails],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[The First-Principles Fix],
  ),

  [*1*],
  [Dropping minus signs of negative charges when computing $V = sum k q_i / r_i$],
  [$V$ is a scalar; omitting minus signs treats $-q$ as $+q$.],
  [Always plug explicit $+$ and $-$ signs of $q_i$ into $V = sum k q_i / r_i$.],

  [*2*],
  [Assuming $E = 0$ implies $V = 0$ (or vice versa)],
  [Inside a hollow charged shell, $E = 0$, yet $V = k Q / R != 0$!],
  [Remember $E$ depends on the *derivative* $d V / d r$; constant $V$ gives $E = 0$.],

  [*3*],
  [Setting $V(infinity) = 0$ for an infinite line or infinite cylinder],
  [$V(r) = -integral_infinity^r (lambda / (2 pi epsilon_0 r')) d r'$ diverges to $infinity$.],
  [Compute $Delta V = V(b) - V(a) = -integral_a^b E(r) d r$ between two finite radii.],

  [*4*],
  [Double-counting pairs in $U_"sys" = sum_(i < j) k q_i q_j / r_(i j)$],
  [Counting both $(1,2)$ and $(2,1)$ doubles the true assembly energy.],
  [Count strictly unique pairs: $N(N-1)/2$ terms (3 for a triangle, 6 for a square).],

  [*5*],
  [Confusing $W_"field" = -q Delta V$ with $W_"ext" = +q Delta V$],
  [Switches the sign of work when moving a charge slowly between potentials.],
  [External agent lifting charge against field does $+q Delta V$; field does $-q Delta V$.],

  [*6*],
  [Assuming two connected conductors share *charge* equally ($Q_1 = Q_2$)],
  [Charge flows until *electric potential* equalizes ($V_1 = V_2$), not charge.],
  [Set $k Q_1 / R_1 = k Q_2 / R_2$ alongside $Q_1 + Q_2 = Q_"tot"$.],

  [*7*],
  [Forgetting the minus sign in $E_x = -partial V / partial x$],
  [Points the electric field *uphill* toward higher potential instead of downhill.],
  [Always multiply partial derivatives of $V$ by $-1$.]
)

#pagebreak()
// ============================================================================
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 1 (RING & DISK POTENTIAL + KINEMATICS)
// ============================================================================
#section-banner("UNIT 09 • FRQ 1", "Continuous Potential Integration: Charged Disk & Axial Particle", "Suggested Time: 15 Minutes • 15 Points • Scalar Integration & Energy Conservation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A thin, non-conducting circular disk of radius $R$ lies in the $y z$-plane centered at the origin $(0, 0, 0)$ and carries a non-uniform surface charge density $sigma(r') = sigma_0 (r' / R)$, where $sigma_0 > 0$ and $r'$ is the radial distance from the center ($0 <= r' <= R$). Express all answers in terms of $sigma_0, R, x, m, q_0, epsilon_0$, and fundamental constants.

    - *(a)* *(3 pts)* Derive an expression for the total charge $Q_"tot"$ on the disk.
    - *(b)* *(5 pts)* By slicing the disk into concentric rings of radius $r'$ and thickness $d r'$, derive the electric potential $V(x)$ at a point $P = (x, 0, 0)$ on the positive $x$-axis ($x > 0$).
    - *(c)* *(4 pts)* Using $E_x(x) = -d V / d x$, derive the electric field component $E_x(x)$ at point $P = (x, 0, 0)$ and verify its value at the center $x arrow.r 0^+$.
    - *(d)* *(3 pts)* A small bead of mass $m$ and positive charge $+q_0$ is placed on the $+x$-axis at $x_0 = R$ and released from rest. Derive its speed $v_"final"$ when it is very far from the disk ($x arrow.r infinity$).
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
      STUDENT CALCULATION WORKSPACE — FRQ 1
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 13: TIMED AP FREE-RESPONSE QUESTION 2 (SPHERICAL SHELLS & PATH INTEGRAL)
// ============================================================================
#section-banner("UNIT 09 • FRQ 2", "Path Integration & Concentric Conducting Shells", "Suggested Time: 15 Minutes • 15 Points • Multi-Region Potential Profile")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A solid insulating sphere of radius $a$ carries uniform volume charge density $+rho_0$ ($rho_0 > 0$). It is surrounded concentrically by a thin, uncharged conducting spherical shell of radius $b$ ($b > a$). Assume $V(infinity) = 0$. Express all answers in terms of $rho_0, a, b, r, epsilon_0$, and fundamental constants.

    - *(a)* *(3 pts)* Express the total charge $Q$ of the inner insulating sphere in terms of $rho_0$ and $a$, and write the electric field $E(r)$ in all three regions: $r < a$, $a < r < b$, and $r > b$.
    - *(b)* *(5 pts)* Using $Delta V = -integral arrow(E) dot d arrow(r)$, derive the electric potential $V(r)$ in all three regions: *(i)* $r >= b$, *(ii)* $a <= r < b$, and *(iii)* $0 <= r < a$.
    - *(c)* *(4 pts)* Suppose the outer conducting shell at $r = b$ is now *grounded* by connecting a thin wire from $r = b$ to Earth ($V(b) = 0$). Determine the new potential $V_"new"(0)$ at the center of the insulating sphere.
    - *(d)* *(3 pts)* Sketch $V(r)$ versus $r$ from $r = 0$ to $r = 3 b$ for the original ungrounded system, clearly marking $V(0)$, $V(a)$, and $V(b)$.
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
      STUDENT CALCULATION WORKSPACE — FRQ 2
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 14: TIMED AP FREE-RESPONSE QUESTION 3 (COAXIAL CYLINDER & ELECTRON BEAM)
// ============================================================================
#section-banner("UNIT 09 • FRQ 3", "Coaxial Cylindrical Potential & Radial Electron Deflection", "Suggested Time: 15 Minutes • 15 Points • Logarithmic Potential & Energy Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A long coaxial electrostatic analyzer consists of an inner solid conducting cylinder of radius $a = 0.010 "m"$ carrying positive linear charge density $+lambda$ and a concentric outer grounded conducting cylindrical shell of inner radius $b = 0.050 "m"$ ($V(b) = 0$). Between the cylinders ($a < r < b$), the radial electric field is $E(r) = lambda / (2 pi epsilon_0 r)$. Use $e = 1.60 times 10^(-19) "C"$, electron mass $m_e = 9.11 times 10^(-31) "kg"$, and $epsilon_0 = 8.85 times 10^(-12) "C"^2 / ("N" dot "m"^2)$.

    - *(a)* *(4 pts)* Using $Delta V = -integral arrow(E) dot d arrow(r)$ with $V(b) = 0$, derive an expression for the electric potential $V(r)$ at any radial distance $r$ in the region $a <= r <= b$ in terms of $lambda, b, r$, and $epsilon_0$.
    - *(b)* *(3 pts)* If the potential of the inner cylinder is maintained at $V(a) = +450 "V"$, calculate the linear charge density $lambda$ on the inner cylinder.
    - *(c)* *(4 pts)* An electron is released from rest just inside the outer grounded shell at $r_i = b = 0.050 "m"$ and accelerates radially inward toward the inner cylinder. Calculate the electron's impact speed $v_"hit"$ when it strikes the surface of the inner cylinder at $r_f = a$.
    - *(d)* *(4 pts)* Suppose instead the electron is injected tangentially at radius $r_0 = 0.030 "m"$ with the exact speed $v_"orb"$ needed to maintain a uniform circular orbit around the inner cylinder. Derive $v_"orb"$ in terms of $e, lambda, m_e$, and $epsilon_0$ (notice whether $v_"orb"$ depends on $r_0$!).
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
      STUDENT CALCULATION WORKSPACE — FRQ 3
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 15: TIMED AP FREE-RESPONSE QUESTION 4 (EQUIPOTENTIAL MAPPING LAB)
// ============================================================================
#section-banner("UNIT 09 • FRQ 4", "Experimental Lab: Equipotential Mapping & Gradient Analysis", "Suggested Time: 15 Minutes • 15 Points • Data Analysis & Experimental Design")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A student maps electric potential $V(x)$ along the $x$-axis on a conductive carbon-paper sheet connected to a $12.0 "V"$ DC power supply, recording the following measurements with a digital voltmeter:

    #align(center)[
      #table(
        columns: 7,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*Position $x$ (cm)*], [0.0], [2.0], [4.0], [6.0], [8.0], [10.0],
        [*Potential $V$ (V)*], [12.0], [11.2], [8.8], [4.8], [1.6], [0.0],
      )
    ]

    - *(a)* *(3 pts)* Describe a complete, step-by-step experimental procedure using a voltmeter, conductive paper, metal electrodes, and a ruler to map the $6.0 "V"$ equipotential contour line across the 2D sheet.
    - *(b)* *(4 pts)* Using finite partialerences ($Delta V / Delta x$), estimate the electric field component $E_x$ at the midpoint $x = 5.0 "cm"$ (between $x = 4.0 "cm"$ and $x = 6.0 "cm"$), including correct sign and SI units ($ "V/m"$).
    - *(c)* *(4 pts)* Identify the $2.0 "cm"$ interval where the electric field magnitude $|E_x|$ is greatest, and explain how this appears visually on a 2D equipotential contour map drawn at $1.0 "V"$ intervals.
    - *(d)* *(4 pts)* A small positively charged oil droplet ($q = +3.20 times 10^(-19) "C"$, $m = 4.0 times 10^(-15) "kg"$) is released from rest at $x = 2.0 "cm"$ on a frictionless horizontal surface with this exact potential profile. Calculate its speed when it passes $x = 8.0 "cm"$.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.5in,
  stroke: 0.75pt + rgb("#94A3B8"),
  radius: 4pt,
  inset: 9pt,
  [
    #text(font: "Inter", weight: "bold", size: 8pt, fill: rgb("#94A3B8"), tracking: 0.8pt)[
      STUDENT CALCULATION WORKSPACE — FRQ 4
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 16: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 09 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 1 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
      fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Ring area element $d A = 2 pi r' d r' arrow.r.double d q = (sigma_0 / R) (2 pi r'^2) d r'$ *(1 pt)* \
    - Integrating from $0$ to $R$: $Q_"tot" = integral_0^R (2 pi sigma_0 / R) r'^2 d r' = boxed((2 pi sigma_0 R^2) / 3)$ *(2 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Potential from one ring at distance $r = sqrt(x^2 + r'^2)$: $d V = (d q) / (4 pi epsilon_0 sqrt(x^2 + r'^2)) = (sigma_0 / (2 epsilon_0 R)) (r'^2 d r') / sqrt(x^2 + r'^2)$ *(2 pts)* \
    - Using standard integral $integral (u^2 d u)/sqrt(x^2 + u^2) = 1/2 u sqrt(x^2 + u^2) - 1/2 x^2 ln(u + sqrt(x^2 + u^2))$ from $0$ to $R$: \
      $V(x) = boxed((sigma_0 / (4 epsilon_0 R)) [R sqrt(x^2 + R^2) - x^2 ln((R + sqrt(x^2 + R^2)) / x)])$ *(3 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
    - Differentiating $E_x(x) = -d V / d x$ (or integrating $d E_x$ directly): \
      $E_x(x) = boxed((sigma_0 / (2 epsilon_0 R)) [x ln((R + sqrt(x^2 + R^2)) / x) - (R x) / sqrt(x^2 + R^2)])$ *(3 pts)* \
    - Limit as $x arrow.r 0^+$: since $x ln(1/x) arrow.r 0$, $E_x(0^+) = boxed(0)$ (matches symmetry at center of disk!). *(1 pt)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Energy conservation ($0 + q_0 V(R) = 1/2 m v_"final"^2 + 0$): \
      $V(R) = (sigma_0 R / (4 epsilon_0)) [sqrt(2) - ln(1 + sqrt(2))] arrow.r.double v_"final" = boxed(sqrt((q_0 sigma_0 R) / (2 m epsilon_0) [sqrt(2) - ln(1 + sqrt(2))]))$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 2 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
    fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Total core charge: $Q = rho_0 (4/3 pi a^3) = boxed((4 pi rho_0 a^3) / 3)$ *(1 pt)* \
    - Fields: $E(r < a) = boxed((rho_0 r) / (3 epsilon_0))$, $E(a < r < b) = boxed((rho_0 a^3) / (3 epsilon_0 r^2))$, $E(r > b) = boxed((rho_0 a^3) / (3 epsilon_0 r^2))$ (shell has zero net charge, so outer field is unchanged). *(2 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - *(i)* For $r >= b$: $V(r) = -integral_infinity^r E(r') d r' = boxed((rho_0 a^3) / (3 epsilon_0 r))$ *(1.5 pts)* \
    - *(ii)* For $a <= r < b$: since $E(r)$ has the exact same $1/r^2$ form across $r = b$, $V(r) = boxed((rho_0 a^3) / (3 epsilon_0 r))$ *(1.5 pts)* \
    - *(iii)* For $0 <= r < a$: $V(r) = V(a) - integral_a^r (rho_0 r')/(3 epsilon_0) d r' = (rho_0 a^2)/(3 epsilon_0) + (rho_0)/(6 epsilon_0)(a^2 - r^2) = boxed((rho_0 / (6 epsilon_0))(3 a^2 - r^2))$ *(2 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
    - Grounding $r = b$ drains $+Q$ from the outer surface so $E(r > b) = 0$ and $V(b) = 0$ (shifts all interior potentials down by $V_"old"(b) = (rho_0 a^3)/(3 epsilon_0 b)$): \
      $V_"new"(0) = V_"old"(0) - V_"old"(b) = boxed((rho_0 a^2) / (6 epsilon_0) (3 - (2 a) / b))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Inverted parabola from $V(0) = (rho_0 a^2)/(2 epsilon_0)$ down to $V(a) = (rho_0 a^2)/(3 epsilon_0)$, followed by smooth continuous $1/r$ decay through $V(b) = (rho_0 a^3)/(3 epsilon_0 b)$ toward $0$ (no flat step at $r = b$ because shell thickness is zero). *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 17: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & SUMMARY
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 09 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 3 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
      fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Path integral from $b$ to $r$: $V(r) - V(b) = -integral_b^r (lambda / (2 pi epsilon_0 r')) d r' = boxed((lambda / (2 pi epsilon_0)) ln(b / r))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Solving for $lambda$: $lambda = (2 pi epsilon_0 V(a)) / ln(b / a) = (2 pi (8.85 times 10^(-12))(450)) / ln(0.050 / 0.010) = (2.502 times 10^(-8)) / 1.609 = boxed(1.55 times 10^(-8) "C/m")$ *(3 pts)*
  ],
  [*3 pts*],
  [*(c)*],
  [
    - Energy conservation ($1/2 m_e v_"hit"^2 = e [V(a) - V(b)] = e (450 "V")$): \
      $v_"hit" = sqrt((2 (1.60 times 10^(-19))(450)) / (9.11 times 10^(-31))) = sqrt(1.581 times 10^(14)) = boxed(1.26 times 10^7 "m/s")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Centripetal force balance ($e E(r_0) = m_e v_"orb"^2 / r_0$): \
      $e (lambda / (2 pi epsilon_0 r_0)) = (m_e v_"orb"^2) / r_0 arrow.r.double v_"orb" = boxed(sqrt((e lambda) / (2 pi epsilon_0 m_e)))$ ($r_0$ cancels completely — orbital speed is independent of radius!). *(4 pts)*
  ],
  [*4 pts*]
)

#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 4 Scoring Rubric (15 Points Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
    fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Connect negative (black/COM) voltmeter lead to the $0 "V"$ reference electrode. Move the positive (red) probe across the conductive sheet until the meter reads $6.0 "V"$, mark $(x, y)$ coordinates with a ruler at 6–8 points, and connect them with a smooth curve. *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Finite partialerence across $x = 4.0 "cm"$ ($0.040 "m"$) to $x = 6.0 "cm"$ ($0.060 "m"$): \
      $E_x approx -(Delta V) / (Delta x) = -(4.8 "V" - 8.8 "V") / (0.060 "m" - 0.040 "m") = -(-4.0) / 0.020 = boxed(+200 "V/m")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Magnitude $|E_x|$ is greatest between *$x = 4.0 "cm"$ and $x = 6.0 "cm"$* ($|Delta V| = 4.0 "V"$ over $2.0 "cm"$, $|E_x| = 200 "V/m"$). Visually, the $1.0 "V"$ equipotential contour lines are *spaced closest together* in this region. *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Conservation of energy ($1/2 m v^2 = q [V(2.0 "cm") - V(8.0 "cm")] = q (11.2 "V" - 1.6 "V") = q (9.6 "V")$): \
      $v = sqrt((2 (3.20 times 10^(-19))(9.6)) / (4.0 times 10^(-15))) = sqrt(1.536 times 10^(-3)) = boxed(0.0392 "m/s")$ *(4 pts)*
  ],
  [*4 pts*]
)

#v(6pt)
#callout(
  "Unit 09 Complete (60 Rubric Points) • Bridge to Unit 10: Conductors, Capacitors & Dielectrics",
  [
    In Unit 09, you mastered computing potential partialerences $Delta V$ across spheres, parallel plates, and coaxial cylinders. In *Unit 10: Conductors, Capacitors & Dielectrics*, you will use the ratio $C = Q / Delta V$ to derive capacitance formulas, analyze series/parallel networks, compute electrostatic energy density $u_E = 1/2 epsilon_0 E^2$, and model dielectric insertion with and without a connected battery!
  ]
)