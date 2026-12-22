// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — UNIT 08 MASTERY VAULT
// Unit 08: Electric Charges, Fields & Gauss's Law (20 Pages Total)
// Chunk 1 (Pages 1–6): Cover, Decision Matrix, Clue Decoder & Coulomb Integrals
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Unit 08* #h(1fr) *Electric Charges, Fields & Gauss's Law*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 08 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 08 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 08: ELECTRIC CHARGES, FIELDS & GAUSS'S LAW
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Coulomb Superposition, Continuous Charge Integrals & Symmetry Flux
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[26–34%] 
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP E&M Exam Weight] 
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Largest single unit on the College Board E&M Exam]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[20 Pages] 
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Calculus-First System] 
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Decision matrices, line/disk integrals & Gauss proofs]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[4 FRQs] 
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[60 Rubric Pintegral.conts] 
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Timed 15-minute workspaces + AP Reader rubrics]
      ]
    )
  ]
)

#v(1.0em)
#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy, tracking: 0.5pt)[
  UNIT 08 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Electrostatics Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between pintegral.cont-charge vector sums, Coulomb integrals, and Gauss's Law on sight.],
  [*Pages 4–6*], [*Section 1 — Coulomb's Law & Continuous Charge Distributions:* Vector superposition, linear/surface/volume densities ($lambda, sigma, rho$), finite rods, arcs, rings, and disks.],
  [*Pages 7–10*], [*Section 2 — Electric Fields, Charged Particle Motion & Dipoles:* Field line topology, projectile deflection in uniform fields, and electric dipole torque/potential energy.],
  [*Pages 11–14*], [*Section 3 — Electric Flux, Gauss's Law & Conductors:* Surface flux integrals, spherical/cylindrical/planar Gaussian surfaces, and electrostatic shielding.],
  [*Page 15*], [*Top 7 Unit 08 Score Killers & Pre-Exam Diagnostic Checklist:* Eliminating symmetry violations, missing $cos theta$ projections, and non-uniform density errors.],
  [*Pages 16–20*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 pintegral.conts of exam-level derivation and lab practice with complete grading keys.]
)

#v(1fr)
#callout(
  "Core Fundamental Constants (Memorize for Instant Speed)",
  [
    - *Coulomb Constant:* $k = 1 / (4 pi epsilon_0) = 8.99 times 10^9 "N" dot "m"^2 / "C"^2 approx 9.0 times 10^9 "N" dot "m"^2 / "C"^2$
    - *Vacuum Permittivity:* $epsilon_0 = 8.85 times 10^(-12) "C"^2 / ("N" dot "m"^2)$
    - *Elementary Charge:* $e = 1.60 times 10^(-19) "C"$ ($q_"proton" = +e$, $q_"electron" = -e$)
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER ELECTROSTATICS DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Electrostatics Setup Decision Matrix", "How to select the exact right mathematical method in the first 30 seconds of any Unit 08 problem.")

#text(size: 9.2pt)[
  Every electric field calculation in AP Physics C: E&M falls into one of *four distinct mathematical categories*. Use this decision matrix before writing your first integral:
]
#v(4pt)

#table(
  columns: (1.7fr, 1.7fr, 2.6fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Charge Geometry],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Method],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Equation & Execution Rule],
  ),

  [*2 to 4 Discrete Pintegral.cont Charges*],
  [Component-by-Component Vector Superposition],
  [Compute magnitude $E_i = k |q_i| / r_i^2$ for each charge, determine direction from sign ($+$ pushes away, $-$ pulls toward), and sum $E_x = sum E_(i x)$, $E_y = sum E_(i y)$.],

  [*Finite Rod, Curved Arc, Ring, or Disk* (Low Symmetry)],
  [Direct Coulomb Integration ($d arrow(E)$)],
  [Write $d q = lambda d l$ (or $sigma d A$), set up $d E = (k d q) / r^2$, cancel symmetric perpendicular components *before* integrating, and integrate over the charge >=ometry.],

  [*Infinite Line/Cylinder, Infinite Sheet/Slab, or Sphere* (High Symmetry)],
  [Gauss's Law ($integral.cont arrow(E) dot d arrow(A) = Q_"enc" / epsilon_0$)],
  [Choose a Gaussian surface where $E$ is constant and parallel to $d arrow(A)$ on active faces; compute $Q_"enc" = integral rho(r) d V$ if density varies radially.],

  [*Conducting Shell, Cavity, or Solid Metal Object in Equilibrium*],
  [Electrostatic Conductor Rules + Gauss's Law],
  [Inside the conducting material itself, $arrow(E)_"inside" = 0$ identically; all excess charge resides on surfaces, and induced charge on a cavity wall equals $-q_"cavity"$.]
)

#v(8pt)

#callout(
  "Why You Cannot Use Gauss's Law for a Finite Rod or Disk",
  [
    Students frequently try to apply Gauss's Law to a *finite line of charge* or a *circular disk of radius $R$*. That fails because near the edges, the electric field lines curve outward—so $E$ is neither constant in magnitude nor perpendicular to a cylinder or pillbox! Use *Gauss's Law* *only* when the problem specifies:
    1. *Spherical symmetry* (pintegral.cont charge, spherical shell, or spherically symmetric ball $rho(r)$),
    2. *Cylindrical symmetry* (infinitely long wire, cylinder, or coaxial cable), or
    3. *Planar symmetry* (infinitely wide sheet or slab).
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()

// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 08 Hidden-Clue Word-Problem Translations", "Convert College Board electrostatics phrasing directly into boundary conditions and integrals.")
#table(
columns: (2.2fr, 3.8fr),
inset: 6pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
),
["Insulating / non-conducting sphere of uniform density"], [Charge is frozen throughout the volume: $rho = Q / (4/3 pi R^3)$, so $Q_"enc"(r) = Q (r / R)^3$ for $r < R$.],
["Non-uniform charge density $rho(r) = rho_0 (r / R)^n$"], [Integrate spherical shells ($d V = 4 pi r^2 d r$): $Q_"enc"(r) = integral_0^r rho(r') (4 pi r'^2) d r'$.],
["Conducting sphere / shell in electrostatic equilibrium"], [$E = 0$ everywhere inside the metal; all charge sits on outer/inner surfaces; $E$ is perpendicular to surface.],
["Pintegral.cont charge $+q$ inside a hollow neutral conductor"], [Induced charge $-q$ collects on the inner cavity wall (so $E = 0$ inside the metal), and $+q$ appears on the outer surface.],
["Grounded conducting shell"], [Electric potential $V = 0$ on the shell, allowing charge to flow to/from Earth until the outer surface charge adjusts.],
["Infinitely long charged wire / cylinder"], [Cylindrical Gaussian surface of radius $r$ and <=ngth $L$: $E (2 pi r L) = Q_"enc" / epsilon_0 arrow.r.double E = lambda / (2 pi epsilon_0 r)$.],
["Large / infinite non-conducting sheet of charge"], [Two-cap Gaussian pillbox of area $A$: $2 E A = sigma A / epsilon_0 arrow.r.double E = sigma / (2 epsilon_0)$ (independent of distance!).],
["Large / infinite conducting plate"], [Surface charge $sigma$ on each face (or $E = 0$ inside metal), giving single-cap flux $E A = sigma A / epsilon_0 arrow.r.double E = sigma / epsilon_0$.],
["Electric dipole in a uniform electric field"], [Net force is zero ($arrow(F)_"net" = 0$), torque is $tau = p E sin theta$, and potential energy is $U = -p E cos theta$.],
["Far from the charge distribution ($r >> L$ or $r >> R$)"], [Apply Taylor/binomial limit: a finite object of net charge $Q$ reduces to a pintegral.cont charge $E approx k Q / r^2$.]
)
#pagebreak()
// ============================================================================
// PAGE 4: SECTION 1 — COULOMB'S LAW & VECTOR SUPERPOSITION
// ============================================================================
#section-banner("SECTION 1 • PART A", "Coulomb's Law & Discrete Vector Superposition", "Mastering 2D electrostatic force and field component addition without sign errors.")
#text(size: 9.3pt)[
1. Coulomb's Law & Electric Field Definition:
The electrostatic force exerted by pintegral.cont charge $q_1$ on pintegral.cont charge $q_2$ separated by distance $r$ is:
$ arrow(F)(12) = (k q_1 q_2) / r^2 hat(r)(12) = 1 / (4 pi epsilon_0) (q_1 q_2) / r^2 hat(r)_(12) $
The electric field $arrow(E)$ at any pintegral.cont in space is defined as the electrostatic force per unit positive test charge $q_0$:
$ arrow(E) = arrow(F)e / q_0 = sum(i=1)^N (k q_i) / r_i^2 hat(r)_i $
]
#callout(
"Sign-Error Prevention Protocol for Discrete Superposition",
[
Never plug negative signs of $q_i$ into the scalar magnitude formula! Instead:
1. Calculate the positive magnitude $E_i = (k |q_i|) / r_i^2$ for every source charge.
2. Draw an arrow at the field pintegral.cont $P$: pintegral.conting radially away from positive charges ($q_i > 0$) and radially toward negative charges ($q_i < 0$).
3. Resolve each arrow into $E_(i x)$ and $E_(i y)$ using >=ometry, then sum components algebraically.
]
)
#v(6pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Zero-Field Equilibrium Pintegral.cont & 2D Triangle Superposition]
#v(3pt)
Part A: Charge $q_1 = +4.0 mu"C"$ is fixed at $x = 0$ and charge $q_2 = -9.0 mu"C"$ is fixed at $x = +1.0 "m"$. Find the exact coordinate $x$ along the $x$-axis where the net electric field is zero ($arrow(E)_"net" = 0$).
- Region Check: Between $0$ and $1.0 "m"$, $+q_1$ pushes right ($+x$) and $-q_2$ pulls right ($+x$), so they add. To the right of $x = 1.0 "m"$, the larger $-9.0 mu"C"$ charge is always closer and always dominates. Thus, the zero pintegral.cont must lie to the <=ft of $q_1$ at $x = -d$ ($d > 0$).
- Magnitude Balance:
$ (k (4.0 mu"C")) / d^2 = (k (9.0 mu"C")) / (d + 1.0)^2 arrow.r.double 2 / d = 3 / (d + 1.0) arrow.r.double 3 d = 2 d + 2.0 arrow.r.double d = 2.0 "m" $
Thus, the net electric field vanishes at $boxed(x = -2.0 "m")$.
#v(4pt)
Part B: Two identical charges $+Q$ are placed at $(0, +a)$ and $(0, -a)$ on the $y$-axis. Find $arrow(E)(x)$ at pintegral.cont $P = (x, 0)$ on the $+x$-axis, and find the value of $x > 0$ where $E_x$ is maximized.
- Symmetry & Components: Each charge is at distance $r = sqrt(x^2 + a^2)$. The $y$-components cancel ($E_y = 0$), while the $x$-components add with $cos theta = x / r$:
$ E_x(x) = 2 ((k Q) / (x^2 + a^2)) (x / sqrt(x^2 + a^2)) = boxed((2 k Q x) / (x^2 + a^2)^(3/2)) $
- Maximizing $E_x(x)$ via Calculus ($d E_x / d x = 0$):
$ (d E_x)/(d x) = 2 k Q [(x^2 + a^2)^(3/2) - x (3/2)(x^2 + a^2)^(1/2)(2 x)] / (x^2 + a^2)^3 = 0 $
$ (x^2 + a^2) - 3 x^2 = 0 arrow.r.double 2 x^2 = a^2 arrow.r.double boxed(x = a / sqrt(2)) $
]
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION 1 — PART B: CONTINUOUS LINE & CURVED ARC INTEGRALS
// ============================================================================
#section-banner("SECTION 1 • PART B", "Continuous Charge Distributions: Rods & Curved Arcs", "Setting up dq = lambda dl and integrating symmetric vector fields from first principles.")
#text(size: 9.3pt)[
For continuous charge distributions, replace discrete summation with integration over differential charge elements $d q$:
$ arrow(E) = integral (k d q) / r^2 hat(r), quad text("where ") d q = lambda d l text(" (1D), ") sigma d A text(" (2D), or ") rho d V text(" (3D)") $
]
#v(4pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Electric Field Along the Axis of a Finite Charged Rod]
#v(3pt)
Problem: A thin insulating rod of <=ngth $L$ lies along the $x$-axis from $x = 0$ to $x = L$ and carries a non-uniform linear charge density $lambda(x) = lambda_0 (x / L)$, where $lambda_0 > 0$. Derive the electric field at pintegral.cont $P = (L + d, 0)$ located a distance $d$ to the right of the rod's right end.
#v(3pt)
Step-by-Step Calculus Solution:
1. Define differential element: Pick a slice of width $d x$ at position $x in [0, L]$, carrying charge $d q = lambda(x) d x = (lambda_0 / L) x d x$.
2. Distance & direction: The distance from slice $x$ to pintegral.cont $P$ at $L + d$ is $r = (L + d) - x$. Since $lambda_0 > 0$, $d arrow(E)$ pintegral.conts in the $+hat(i)$ direction for every slice.
3. Set up and evaluate the definite integral:
$ E_x = integral_0^L (k (lambda_0 / L) x d x) / ((L + d - x)^2) $
Let $u = L + d - x arrow.r.double x = L + d - u$ and $d x = -d u$ (as $x: 0 arrow.r L$, $u: L + d arrow.r d$):
$ E_x = (k lambda_0) / L integral_d^(L+d) ((L + d - u) / u^2) d u = (k lambda_0) / L [-(L + d)/u - ln u]_d^(L+d) $
$ E_x = boxed((k lambda_0) / L [(L + d)/d - 1 - ln((L + d)/d)] hat(i)) = boxed((k lambda_0) / L [L / d - ln(1 + L / d)] hat(i)) $
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.3: Electric Field at the Center of a Uniformly Charged Semicircular Arc]
#v(3pt)
Problem: A thin wire of total positive charge $+Q$ is bent into a semicircle of radius $R$ lying in the upper half-plane ($y >= 0$), centered at the origin $(0, 0)$. Find the net electric field $arrow(E)$ at the origin.
#v(3pt)
Step-by-Step Calculus Solution:
1. Linear density & element: Arc <=ngth is $S = pi R$, so $lambda = Q / (pi R)$ and $d q = lambda R d theta = (Q / pi) d theta$ for $theta in [0, pi]$.
2. Symmetry & projection: Every element at angle $theta$ pushes radially inward toward $(0, 0)$ with magnitude $d E = (k d q) / R^2$. By <=ft-right symmetry, $E_x = 0$, while $d E_y = -d E sin theta$:
$ E_y = -integral_0^pi (k (Q / pi) d theta) / R^2 sin theta = -(k Q) / (pi R^2) [-cos theta]_0^pi = -(k Q) / (pi R^2) (1 - (-1)) = boxed(-(2 k Q) / (pi R^2) hat(j)) $
]
)
#pagebreak()
// ============================================================================
// PAGE 6: SECTION 1 — PART C: CHARGED RING & UNIFORM DISK INTEGRALS
// ============================================================================
#section-banner("SECTION 1 • PART C", "Charged Rings, Uniform Disks & The Infinite Sheet Limit", "How building a disk out of concentric rings bridges Coulomb's Law to Gauss's Law.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 1.4: Electric Field on the Axis of a Uniformly Charged Ring]
#v(3pt)
Geometry: A thin ring of radius $a$ and total charge $+Q$ lies in the $y z$-plane centered at the origin. Find $E_x(x)$ at distance $x$ along its central axis.
- Every element $d q$ around the ring is equidistant from pintegral.cont $P = (x, 0, 0)$ at distance $r = sqrt{x^2 + a^2}$.
- Perpendicular components cancel by axial symmetry; each element contributes $d E_x = ((k d q) / (x^2 + a^2)) cos theta$ where $cos theta = x / sqrt{x^2 + a^2}$ is constant around the ring:
$ E_x(x) = integral d E_x = (k x) / (x^2 + a^2)^(3/2) integral d q = boxed((k Q x) / (x^2 + a^2)^(3/2)) $
- Limiting Behavior: For $x >> a$, $(x^2 + a^2)^(3/2) approx x^3 arrow.r.double E_x approx k Q / x^2$ (pintegral.cont-charge limit).
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 1.5: Electric Field on the Axis of a Uniformly Charged Disk]
#v(3pt)
Geometry: A flat circular disk of radius $R$ carries uniform surface charge density $+sigma$ (in $"C/m"^2$). Slice the disk into concentric thin rings of radius $r'$ and radial thickness $d r'$.
1. Differential ring charge: Area of ring is $d A = 2 pi r' d r'$, so $d q = sigma (2 pi r' d r')$.
2. Apply Ring Formula ($a arrow.r r'$):
$ d E_x = (k x (sigma 2 pi r' d r')) / (x^2 + r'^2)^(3/2) = (sigma x) / (2 epsilon_0) (r' d r') / (x^2 + r'^2)^(3/2) $
3. Integrate from $r' = 0$ to $r' = R$ (using $u = x^2 + r'^2$, $d u = 2 r' d r'$):
$ E_x(x) = (sigma x) / (4 epsilon_0) integral_(x^2)^(x^2 + R^2) u^(-3/2) d u = (sigma x) / (4 epsilon_0) [-2 u^(-1/2)]_(x^2)^(x^2 + R^2) $
$ E_x(x) = boxed(sigma / (2 epsilon_0) [1 - x / sqrt{x^2 + R^2}]) quad ("for " x > 0) $
4. *Infinite Sheet Limit ($R arrow.r infinity$ or $x << R$):* As $R arrow.r infinity$, $x / sqrt(x^2 + R^2) arrow.r 0$, yielding the constant uniform field $E = sigma / (2 epsilon_0)$!
]
)
#pagebreak()
// ============================================================================
// PAGE 7: SECTION 2 — PART A: ELECTRIC FIELD LINES & CHARGED PARTICLE MOTION
// ============================================================================
#section-banner("SECTION 2 • PART A", "Electric Field Lines & Charged Particle Kinematics", "Field line rules and 2D projectile deflection of electrons and protons in uniform fields.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      "Four Strict Rules of Electric Field Lines",
      [
        1. *Start & End:* Field lines originate on positive charges ($+$) and terminate on negative charges ($-$) or at infinity.
        2. *Density = Strength:* The spacing between lines is inversely proportional to field magnitude ($|arrow(E)|$ is largest where lines are closest together).
        3. *Never Cross:* At any pintegral.cont in space, $arrow(E)$ pintegral.conts in a single unique direction (tangent to the field line), so two field lines can never intersect.
        4. *Number of Lines:* Proportional to charge magnitude ($N prop |q|$).
      ]
    )
  ],
  [
    #callout(
      "Charged Particle Dynamics in Uniform Fields",
      [
        - *Electrostatic Force:* $arrow(F)_e = q arrow(E)$
          - Positive charge ($q > 0$): accelerates *parallel* to $arrow(E)$.
          - Negative charge ($q < 0$): accelerates *opposite* to $arrow(E)$.
        - *Constant Acceleration ($arrow(E)$ uniform):*
          $ arrow(a) = (q arrow(E)) / m $
          *(Gravity $m g$ is negligible for electrons/protons compared to $q E$, unless explicitly included for macro-droplets like Millikan oil drops!)*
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Cathode-Ray Electron Deflection Between Parallel Plates]
    #v(3pt)
    *Problem:* An electron (mass $m_e$, charge $-e$) enters the region between two horizontal parallel plates of <=ngth $L$ with initial horizontal velocity $v_0 hat(i)$. Inside the plates, a uniform downward electric field $arrow(E) = -E_0 hat(j)$ exists; outside the plates, $arrow(E) = 0$. A viewing screen sits at distance $D$ beyond the right edge of the plates. Derive the total vertical deflection $y_"total"$ on the screen.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Upward acceleration inside plates ($0 <= x <= L$):* Since $q = -e$ and $arrow(E) = -E_0 hat(j)$, the force is upward ($+hat(j)$):
       $ a_y = (F_y) / m_e = ((-e)(-E_0)) / m_e = (e E_0) / m_e $
    2. *Transit time & exit state at $x = L$:* Horizontal speed remains constant ($v_x = v_0$), so transit time is $t_1 = L / v_0$:
       $ y_1 = 1/2 a_y t_1^2 = (e E_0 L^2) / (2 m_e v_0^2), quad v_(y, 1) = a_y t_1 = (e E_0 L) / (m_e v_0) $
    3. *Field-free drift to screen ($L < x <= L + D$):* Beyond the plates ($a_y = 0$), the electron coasts in a straight line for time $t_2 = D / v_0$, gaining extra vertical displacement $y_2 = v_(y, 1) t_2 = (e E_0 L D) / (m_e v_0^2)$:
       $ y_"total" = y_1 + y_2 = boxed((e E_0 L) / (m_e v_0^2) (L / 2 + D)) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION 2 — PART B: ELECTRIC DIPOLES IN UNIFORM & NON-UNIFORM FIELDS
// ============================================================================
#section-banner("SECTION 2 • PART B", "Electric Dipoles: Torque, Potential Energy & SHM", "Analyzing +q and -q pairs separated by distance d in uniform and gradient fields.")

#text(size: 9.3pt)[
  An *electric dipole* consists of two equal and opposite charges $+q$ and $-q$ separated by distance $d$. Its *electric dipole moment vector* $arrow(p)$ has magnitude $p = q d$ and pintegral.conts from the *negative* charge toward the *positive* charge ($-q arrow.r +q$).
]
#v(4pt)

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Dipole in a Uniform Electric Field $arrow(E)$]
        #v(3pt)
        - *Net Force:* $arrow(F)_"net" = +q arrow(E) + (-q arrow(E)) = boxed(0)$ (zero translational acceleration!).
        - *Restoring Torque:*
          $ arrow(tau) = arrow(p) times arrow(E) arrow.r.double tau = p E sin theta $
          where $theta$ is the angle between $arrow(p)$ and $arrow(E)$.
        - *Dipole Potential Energy (zero at $theta = 90^degree$):*
          $ U(theta) = -arrow(p) dot arrow(E) = -p E cos theta $
          - Stable equilibrium: $theta = 0^degree$ ($U_"min" = -p E$)
          - Unstable equilibrium: $theta = 180^degree$ ($U_"max" = +p E$)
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Small-Angle Dipole Oscillations & Non-Uniform Fields]
        #v(3pt)
        - *Torsional SHM ($theta << 1 "rad"$):* For rotational inertia $I$, restoring torque is $tau = -p E sin theta approx -p E theta$:
          $ I (d^2 theta)/(d t^2) = -p E theta arrow.r.double omega = sqrt((p E) / I), quad T = 2 pi sqrt(I / (p E)) $
        - *Net Force in a Non-Uniform Field:* If $arrow(E)(x)$ varies with position, $+q$ and $-q$ experience unequal forces, producing a net pull toward stronger fields:
          $ F_x = p (d E_x)/(d x) $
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Dipole Rotational Release & Maximum Angular Speed]
    #v(3pt)
    *Problem:* A rigid molecular dipole has dipole moment $p = 6.0 times 10^(-29) "C" dot "m"$ and rotational inertia $I = 3.0 times 10^(-45) "kg" dot "m"^2$. It is placed in a uniform electric field $E = 2.0 times 10^5 "N/C"$ at an initial angle $theta_0 = 60^degree$ and released from rest.
    - *(a)* Calculate the initial torque magnitude $tau_0$ immediately after release.
    - *(b)* Using conservation of energy, calculate the dipole's maximum angular speed $omega_"max"$ as it swings through $theta = 0^degree$.
    - *(c)* Calculate the small-angle oscillation period $T$ if displaced slightly from $theta = 0^degree$.
    #v(3pt)
    *Solution:*
    - *(a)* $tau_0 = p E sin 60^degree = (6.0 times 10^(-29))(2.0 times 10^5)(0.866) = boxed(1.04 times 10^(-23) "N" dot "m")$.
    - *(b)* Energy balance $U(60^degree) + 0 = U(0^degree) + 1/2 I omega_"max"^2 arrow.r.double -p E cos 60^degree = -p E cos 0^degree + 1/2 I omega_"max"^2$:
      $ 1/2 I omega_"max"^2 = p E (1 - 0.50) = 0.50 p E arrow.r.double omega_"max" = sqrt((p E) / I) = sqrt(((6.0 times 10^(-29))(2.0 times 10^5)) / (3.0 times 10^(-45))) = boxed(2.00 times 10^(10) "rad/s") $
    - *(c)* Period $T = (2 pi) / omega = (2 pi) / (2.00 times 10^(10)) = boxed(3.14 times 10^(-10) "s")$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: SECTION 3 — PART A: ELECTRIC FLUX & GAUSS'S LAW FUNDAMENTALS
// ============================================================================
#section-banner("SECTION 3 • PART A", "Electric Flux & Gauss's Law Fundamentals", "Computing open and closed surface flux integrals and connecting enclosed charge to field geometry.")

#text(size: 9.3pt)[
  *1. Electric Flux Definition:*
  The electric flux $Phi_E$ passing through a surface of area $A$ is the surface integral of the normal component of $arrow(E)$:
  $ Phi_E = integral_"surface" arrow(E) dot d arrow(A) = integral E cos theta d A $
  where $d arrow(A)$ points perpendicular to the surface (for a *closed* Gaussian surface, $d arrow(A)$ always points *radially outward*).
  - *Flat surface in a uniform field:* $Phi_E = E A cos theta$ (where $theta$ is the angle between $arrow(E)$ and the area normal $hat(n)$, *not* the surface plane!).
  - *Units:* $"N" dot "m"^2 / "C" = "V" dot "m"$.

  *2. Gauss's Law:*
  The total net electric flux through *any* closed hypothetical Gaussian surface equals the net charge $Q_"enc"$ enclosed inside that surface divided by $epsilon_0$:
  $ Phi_(E, "closed") = integral.cont arrow(E) dot d arrow(A) = Q_"enc" / epsilon_0 $
]

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Non-Uniform Electric Flux Through a Closed Cube]
    #v(3pt)
    *Problem:* A closed cube of side length $a = 0.20 "m"$ occupies the region $0 <= x, y, z <= a$ in a non-uniform electric field given by $arrow(E)(x) = (40 x^2 + 10) hat(i) + 25 hat(j) "N/C"$ (with $x$ in meters). Calculate the net electric flux $Phi_E$ through the cube and the net charge $Q_"enc"$ enclosed inside it.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Top & bottom faces ($y = a$ and $y = 0$):* $E_y = 25 "N/C"$ is constant, so $+25 a^2$ exits the top face ($+hat(j)$) and $-25 a^2$ enters the bottom face ($-hat(j)$), canceling to zero. Front/back faces ($z = a, 0$) have $E_z = 0 arrow.r.double Phi_z = 0$.
    2. *Left face ($x = 0$, outward normal $-hat(i)$):* $E_x(0) = 10 "N/C"$, so $Phi_"left" = -(10)(a^2) = -(10)(0.040) = -0.40 "N" dot "m"^2/"C"$.
    3. *Right face ($x = a = 0.20 "m"$, outward normal $+hat(i)$):* $E_x(0.20) = 40(0.040) + 10 = 11.6 "N/C"$, so $Phi_"right" = +(11.6)(0.040) = +0.464 "N" dot "m"^2/"C"$.
    4. *Net flux & enclosed charge:*
       $ Phi_"net" = -0.40 + 0.464 = boxed(+0.064 "N" dot "m"^2/"C"), quad Q_"enc" = epsilon_0 Phi_"net" = (8.85 times 10^(-12))(0.064) = boxed(5.66 times 10^(-13) "C") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 10: SECTION 3 — PART B: SPHERICAL SYMMETRY GAUSSIAN PROOFS
// ============================================================================
#section-banner("SECTION 3 • PART B", "Gauss's Law: Spherical Symmetry Proofs (Uniform & Non-Uniform)", "Deriving E(r) inside and outside insulating spheres, shells, and radial density balls.")

#text(size: 9.2pt)[
  For any spherically symmetric charge distribution, choose a concentric spherical Gaussian surface of radius $r$. Everywhere on this sphere, $arrow(E)$ is radial and constant in magnitude, so the left side of Gauss's Law simplifies immediately to:
  $ integral.cont arrow(E) dot d arrow(A) = E (4 pi r^2) = Q_"enc"(r) / epsilon_0 arrow.r.double E(r) = Q_"enc"(r) / (4 pi epsilon_0 r^2) = (k Q_"enc"(r)) / r^2 $
]
#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 3.2: Uniformly Charged Insulating Sphere (Radius $R$, Total Charge $+Q$)]
    #v(3pt)
    - *Inside ($r < R$):* Volume charge density is $rho = Q / (4/3 pi R^3)$, so enclosed charge scales with volume $(r / R)^3$:
      $ Q_"enc"(r) = rho (4/3 pi r^3) = Q (r / R)^3 arrow.r.double E_"in"(r) = (k Q (r / R)^3) / r^2 = boxed((k Q) / R^3 r = (rho r) / (3 epsilon_0)) quad ("linear in " r) $
    - *Outside ($r >= R$):* All charge is enclosed ($Q_"enc" = Q$):
      $ E_"out"(r) = boxed((k Q) / r^2 = Q / (4 pi epsilon_0 r^2)) quad ("identical to a point charge at " r = 0) $
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.3: Non-Uniform Spherical Charge Density $rho(r) = rho_0 (1 - r / R)$]
    #v(3pt)
    *Problem:* An insulating sphere of radius $R$ has radially varying volume charge density $rho(r) = rho_0 (1 - r / R)$ for $0 <= r <= R$, and $rho = 0$ for $r > R$. Derive $E(r)$ for *(a)* $r < R$ and *(b)* $r >= R$.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) Inside ($r < R$):* Integrate spherical shells of volume $d V = 4 pi r'^2 d r'$ from $0$ to $r$:
      $ Q_"enc"(r) = integral_0^r rho_0 (1 - r' / R) (4 pi r'^2) d r' = 4 pi rho_0 integral_0^r (r'^2 - r'^3 / R) d r' = 4 pi rho_0 (r^3 / 3 - r^4 / (4 R)) $
      Divide by $4 pi epsilon_0 r^2$:
      $ E_"in"(r) = Q_"enc"(r) / (4 pi epsilon_0 r^2) = boxed((rho_0 r) / epsilon_0 (1/3 - r / (4 R))) $
    - *(b) Outside ($r >= R$):* Total charge is $Q_"tot" = Q_"enc"(R) = 4 pi rho_0 R^3 (1/3 - 1/4) = 1/3 pi rho_0 R^3$:
      $ E_"out"(r) = Q_"tot" / (4 pi epsilon_0 r^2) = boxed((rho_0 R^3) / (12 epsilon_0 r^2)) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 11: SECTION 3 — PART C: CYLINDRICAL & PLANAR GAUSSIAN PROOFS
// ============================================================================
#section-banner("SECTION 3 • PART C", "Gauss's Law: Cylindrical & Planar Symmetry Proofs", "Coaxial cables, infinite charged cylinders, non-conducting sheets, and thick slabs.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Cylindrical Symmetry (Infinite Wire / Cylinder)]
        #v(3pt)
        Choose a coaxial cylindrical Gaussian surface of radius $r$ and length $L$:
        - End-cap flux is *zero* ($arrow(E) perp d arrow(A)$).
        - Curved wall flux is $Phi_E = E (2 pi r L)$.
        - *Infinite Line ($lambda = Q / L$):*
          $ E (2 pi r L) = (lambda L) / epsilon_0 arrow.r.double E(r) = boxed(lambda / (2 pi epsilon_0 r)) $
        - *Solid Insulating Cylinder (Radius $R$, uniform $rho$):*
          - Inside ($r < R$): $Q_"enc" = rho (pi r^2 L) arrow.r.double E_"in" = boxed((rho r) / (2 epsilon_0))$
          - Outside ($r >= R$): $Q_"enc" = rho (pi R^2 L) arrow.r.double E_"out" = boxed((rho R^2) / (2 epsilon_0 r))$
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Planar Symmetry (Infinite Sheet & Thick Slab)]
        #v(3pt)
        Choose a Gaussian pillbox of cap area $A$ piercing the sheet perpendicular to the plane:
        - Side-wall flux is *zero* ($arrow(E) perp d arrow(A)$).
        - *Single Thin Infinite Sheet ($sigma = Q / A$):*
          $ 2 E A = (sigma A) / epsilon_0 arrow.r.double E = boxed(sigma / (2 epsilon_0)) quad ("uniform everywhere!") $
        - *Opposite Parallel Sheets ($+sigma$ and $-sigma$):*
          - Between sheets: $E = sigma / (2 epsilon_0) + sigma / (2 epsilon_0) = boxed(sigma / epsilon_0)$
          - Outside sheets: $E = sigma / (2 epsilon_0) - sigma / (2 epsilon_0) = boxed(0)$
        - *Thick Insulating Slab (Thickness $2 d$, center $x = 0$):*
          - Inside ($|x| < d$): $2 E A = (rho (2 |x| A)) / epsilon_0 arrow.r.double E = boxed((rho |x|) / epsilon_0)$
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.4: Coaxial Cable With Non-Uniform Core Density]
    #v(3pt)
    *Problem:* A long coaxial cable has an inner insulating cylinder of radius $R_1$ with radial volume charge density $rho(r) = alpha r$ ($0 <= r <= R_1$) and a thin outer concentric cylindrical shell of radius $R_2$ ($R_2 > R_1$) carrying linear charge density $-lambda_0$. Derive $E(r)$ in all three regions: *(a)* $r < R_1$, *(b)* $R_1 < r < R_2$, and *(c)* $r > R_2$.
    #v(3pt)
    *Solution:*
    - *(a) $r < R_1$:* $Q_"enc" = integral_0^r (alpha r')(2 pi r' L) d r' = 2/3 pi alpha L r^3 arrow.r.double E (2 pi r L) = (2/3 pi alpha L r^3) / epsilon_0 arrow.r.double boxed(E(r) = (alpha r^2) / (3 epsilon_0))$.
    - *(b) $R_1 < r < R_2$:* Core encloses $Q_"core" = 2/3 pi alpha L R_1^3 arrow.r.double E (2 pi r L) = (2/3 pi alpha L R_1^3) / epsilon_0 arrow.r.double boxed(E(r) = (alpha R_1^3) / (3 epsilon_0 r))$.
    - *(c) $r > R_2$:* Total enclosed charge is $Q_"enc" = (2/3 pi alpha R_1^3 - lambda_0) L arrow.r.double boxed(E(r) = (2/3 pi alpha R_1^3 - lambda_0) / (2 pi epsilon_0 r))$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 12: SECTION 3 — PART D: CONDUCTORS IN ELECTROSTATIC EQUILIBRIUM
// ============================================================================
#section-banner("SECTION 3 • PART D", "Conductors in Electrostatic Equilibrium & Shielding", "Four non-negotiable properties of metals, induced cavity charges, and surface charge density.")

#callout(
  "Four Fundamental Laws of Conductors in Electrostatic Equilibrium",
  [
    1. *Zero Interior Field ($arrow(E)_"metal" = 0$):* Free electrons redistribute in picoseconds until the net electric field everywhere inside the conducting material is strictly zero.
2. Charge Resides Only on Surfaces: Because $arrow(E) = 0$ inside, any Gaussian surface drawn entirely within the metal encloses zero net charge ($Q_"enc" = 0$). Excess charge sits exclusively on inner/outer surfaces.
3. Field Just Outside Is Perpendicular ($E_"surface" = sigma / epsilon_0$): If $arrow(E)$ had a tangential component along the surface, surface electrons would accelerate (violating equilibrium). Applying a tiny pillbox across one surface face gives $E A = sigma A / epsilon_0 arrow.r.double E = sigma / epsilon_0$.
4. Cavity Shielding Rule: A Gaussian surface inside the metal surrounding a cavity encloses $Q_"enc" = 0 arrow.r.double q_"inner wall" = -q_"cavity"$.
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.5: Nested Conducting Shells & Induced Surface Charges]
#v(3pt)
Problem: A solid conducting sphere of radius $a$ carries net charge $+2 Q$. It is surrounded concentrically by a hollow conducting spherical shell of inner radius $b$ and outer radius $c$ ($a < b < c$) that carries net charge $-5 Q$.
- (a) Find the charge on each conducting surface: $q_a$ (radius $a$), $q_b$ (inner wall at $b$), and $q_c$ (outer wall at $c$).
- (b) Write the electric field $E(r)$ in all four radial regions ($r < a$, $a < r < b$, $b < r < c$, and $r > c$).
#v(3pt)
Solution:
- (a) Surface Charges:
- Solid inner conductor ($r < a$ has $E = 0$): all $+2 Q$ sits on its outer surface $arrow.r.double boxed(q_a = +2 Q)$.
- Draw a Gaussian sphere inside the outer shell's metal ($b < r < c$, where $E = 0$): $Q_"enc" = q_a + q_b = 0 arrow.r.double boxed(q_b = -2 Q)$.
- Outer shell net charge is $-5 Q = q_b + q_c arrow.r.double q_c = -5 Q - (-2 Q) = boxed(-3 Q)$.
- (b) Electric Field Across All Regions:
- $r < a$ (inside inner metal): $boxed(E = 0)$
- $a < r < b$ (gap between conductors, $Q_"enc" = +2 Q$): $boxed(E(r) = (2 k Q) / r^2)$ (radially outward)
- $b < r < c$ (inside outer metal): $boxed(E = 0)$
- $r > c$ (outside entire system, $Q_"enc" = +2 Q - 5 Q = -3 Q$): $boxed(E(r) = (3 k Q) / r^2)$ (radially inward)
]
)
#pagebreak()
// ============================================================================
// PAGE 13: TOP 7 UNIT 08 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 08 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency electrostatics and Gauss's Law mistakes before May.")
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
[1],
[Using Gauss's Law for a finite rod, ring, or circular disk],
[Edge fringing breaks symmetry; $E$ is not constant over any Gaussian surface.],
[Use Coulomb integration $d arrow(E) = (k d q / r^2) hat(r)$ for finite low-symmetry objects.],
[2],
[Forgetting the $2$ in $2 E A = sigma A / epsilon_0$ for an infinite non-conducting sheet],
[Field lines exit both front and back faces of a pillbox piercing a thin sheet.],
[Count both end caps ($2 E A$) for a single non-conducting sheet; use $1 E A$ for a conducting surface.],
[3],
[Writing $Q_"enc" = rho (4/3 pi r^3)$ when density $rho(r)$ is non-uniform],
[Multiplying by volume works only when $rho$ is constant everywhere.],
[Integrate concentric shells: $Q_"enc"(r) = integral_0^r rho(r')(4 pi r'^2) d r'$.],
[4],
[Plugging negative signs of $q$ into $E = k q / r^2$],
[Causes double-negative direction reversals when resolving vector components.],
[Compute positive magnitude $E = k |q| / r^2$ and assign direction visually from charge sign.],
[5],
[Measuring flux angle $theta$ from the surface plane instead of the normal],
[Swaps $cos theta$ and $sin theta$ in $Phi_E = E A cos theta$.],
[Always measure $theta$ between $arrow(E)$ and the perpendicular area normal vector $hat(n)$.],
[6],
[Forgetting that $E = 0$ inside a conductor applies only to the metal itself],
[Inside a hollow cavity containing $+q$, $E != 0$ (even though $E = 0$ in the metal wall).],
[Apply $E = 0$ strictly inside the conducting material; use Gauss's Law inside the cavity.],
[7],
[Confusing $E = sigma / (2 epsilon_0)$ (thin sheet) with $E = sigma / epsilon_0$ (conductor surface)],
[Misses by a factor of 2 on parallel-plate and conductor boundary questions.],
[Thin sheet: $sigma / (2 epsilon_0)$; single conductor surface or capacitor gap: $sigma / epsilon_0$.]
)
#v(8pt)
#callout(
"Unit 08 Pre-Exam Diagnostic Checklist",
[
- [ ] Symmetry Check First: Before writing Gauss's Law, verify spherical, infinite cylindrical, or infinite planar symmetry.
- [ ] Unit Check: Confirm $E$ has units of $"N/C"$ (or $"V/m"$) and flux $Phi_E$ has units of $"N" dot "m"^2 / "C"$.
- [ ] Limiting-Case Sanity Check: Check that your derived $E(r)$ for $r > R$ reduces to $k Q_"tot" / r^2$ (for spheres) or $lambda_"tot" / (2 pi epsilon_0 r)$ (for cylinders) far away!
]
)
#pagebreak()
// ============================================================================
// PAGE 14: TIMED AP FREE-RESPONSE QUESTION 1 (CONTINUOUS COULOMB INTEGRAL)
// ============================================================================
#section-banner("UNIT 08 • FRQ 1", "Continuous Charge Integration: Curved Quarter-Arc & Pintegral.cont Mass", "Suggested Time: 15 Minutes • 15 Pintegral.conts • Symbolic Calculus Derivation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A thin insulating wire bent into a quarter-circle of radius $R$ lies in the first quadrant ($x >= 0, y >= 0$) centered at the origin $(0, 0)$. The wire carries a non-uniform linear charge density $lambda(theta) = lambda_0 cos theta$, where $lambda_0 > 0$ and $theta$ is the angle measured counterclockwise from the $+x$-axis ($0 <= theta <= pi / 2$). Express all answers in terms of $k$ (or $epsilon_0$), $lambda_0, R, m, q_0$, and fundamental constants.

    - *(a)* *(3 pts)* Derive an expression for the total charge $Q_"tot"$ on the quarter-circle wire.
    - *(b)* *(5 pts)* Set up and evaluate definite integrals to determine both components $E_x$ and $E_y$ of the net electric field $arrow(E)$ at the origin $(0, 0)$.
    - *(c)* *(4 pts)* Find the magnitude $|arrow(E)|$ and direction angle $phi$ (measured below the $-x$-axis) of the net electric field at the origin.
    - *(d)* *(3 pts)* A small bead of mass $m$ and negative charge $-q_0$ ($q_0 > 0$) is placed at the origin and released from rest. Calculate the magnitude and direction of its initial acceleration $arrow(a)_0$.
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
// PAGE 15: TIMED AP FREE-RESPONSE QUESTION 2 (NON-UNIFORM SPHERICAL GAUSS)
// ============================================================================
#section-banner("UNIT 08 • FRQ 2", "Gauss's Law: Non-Uniform Core & Conducting Shell System", "Suggested Time: 15 Minutes • 15 Pintegral.conts • Multi-Region Derivation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A solid insulating sphere of radius $R$ carries a radially varying volume charge density $rho(r) = rho_0 (r / R)^2$ for $0 <= r <= R$, where $rho_0 > 0$. Surrounding this sphere concentrically is an uncharged, isolated conducting spherical shell of inner radius $2 R$ and outer radius $3 R$. Express all answers in terms of $rho_0, R, r, epsilon_0$, and fundamental constants.

    - *(a)* *(4 pts)* Derive the total charge $Q_"core"$ of the inner insulating sphere.
    - *(b)* *(4 pts)* Using Gauss's Law, derive the electric field magnitude $E(r)$ inside the insulating sphere ($0 < r < R$).
    - *(c)* *(4 pts)* Determine the induced charges $q_"inner"$ (at $r = 2 R$) and $q_"outer"$ (at $r = 3 R$) on the conducting shell, and write $E(r)$ in all three outer regions: $R < r < 2 R$, $2 R < r < 3 R$, and $r > 3 R$.
    - *(d)* *(3 pts)* Sketch a qualitative graph of $E(r)$ versus radial distance $r$ from $r = 0$ to $r = 4 R$, clearly labeling the functional dependence ($r^3, 1/r^2, 0$) in each region.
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
// PAGE 16: TIMED AP FREE-RESPONSE QUESTION 3 (CHARGED PARTICLE & DIPOLE)
// ============================================================================
#section-banner("UNIT 08 • FRQ 3", "Parallel-Plate Deflection & Dipole Oscillations", "Suggested Time: 15 Minutes • 15 Pintegral.conts • Dynamics & SHM Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Two large parallel horizontal conducting plates separated by distance $d = 0.040 "m"$ carry equal and opposite surface charge densities $+sigma$ (bottom plate) and $-sigma$ (top plate), where $sigma = 1.77 times 10^(-8) "C/m"^2$. Use $epsilon_0 = 8.85 times 10^(-12) "C"^2 / ("N" dot "m"^2)$, $e = 1.60 times 10^(-19) "C"$, and proton mass $m_p = 1.67 times 10^(-27) "kg"$.

    - *(a)* *(3 pts)* Using Gauss's Law, determine the magnitude and direction of the uniform electric field $arrow(E)$ between the plates.
    - *(b)* *(4 pts)* A proton is injected horizontally midway between the plates ($y_0 = d / 2 = 0.020 "m"$) at speed $v_0 = 4.0 times 10^5 "m/s"$. Determine whether the proton strikes the top plate before exiting the plates of horizontal <=ngth $L = 0.15 "m"$. Justify quantitatively.
    - *(c)* *(4 pts)* Next, a tiny rigid electric dipole of dipole moment $p = 5.0 times 10^(-28) "C" dot "m"$ and rotational inertia $I = 2.0 times 10^(-44) "kg" dot "m"^2$ is placed between the plates at an initial angle $theta_0 = 30^degree$ from the vertical and released from rest. Calculate its maximum angular speed $omega_"max"$.
    - *(d)* *(4 pts)* Derive the small-angle angular oscillation frequency $omega$ and period $T$ of the dipole between these plates.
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
// PAGE 17: TIMED AP FREE-RESPONSE QUESTION 4 (EXPERIMENTAL LINEARIZATION LAB)
// ============================================================================
#section-banner("UNIT 08 • FRQ 4", "Experimental Design: Determining Vacuum Permittivity epsilon_0", "Suggested Time: 15 Minutes • 15 Pintegral.conts • Lab Procedure & Data Linearization")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A student wants to determine the vacuum permittivity constant $epsilon_0$ experimentally using two identical, lightweight metallized spheres of mass $m = 0.0020 "kg"$ suspended from a common ceiling hook by two insulating silk threads of equal <=ngth $L = 1.00 "m"$. When given equal positive charges $+q$ (measured via a digital Coulombmeter), the two spheres repel symmetrically so each thread makes an equilibrium angle $theta$ with the vertical.

    - *(a)* *(3 pts)* Draw a clean Free-Body Diagram for the right-hand sphere (showing physical forces only, no components).
    - *(b)* *(4 pts)* Derive an algebraic relationship between charge $q$, thread <=ngth $L$, equilibrium angle $theta$, sphere mass $m$, gravitational acceleration $g$, and $epsilon_0$.
    - *(c)* *(4 pts)* Assuming small angles so that $sin theta approx tan theta approx theta$, rearrange your equation from part (b) into linear form $Y = m_"slope" X + b$ so that plotting $theta^3$ on the vertical axis versus $q^2$ on the horizontal axis yields a straight line. Identify the theoretical slope $m_"slope"$.
    - *(d)* *(4 pts)* A best-fit line to the student's $theta^3$ vs. $q^2$ data yields a slope of $1.15 times 10^(12) "rad"^3 / "C"^2$. Using $m = 0.0020 "kg"$, $L = 1.00 "m"$, and $g = 9.8 "m/s"^2$, calculate the experimental value of $epsilon_0$ and its percent error relative to $8.85 times 10^(-12) "C"^2 / ("N" dot "m"^2)$.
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
      STUDENT CALCULATION WORKSPACE — FRQ 4
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 18: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 08 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader pintegral.cont allocations (30 Pintegral.conts).")

#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 1 Scoring Rubric (15 Pintegral.conts Total)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Pintegral.conts],
  ),
  [*(a)*],
  [
    - Arc element $d l = R d theta arrow.r.double d q = lambda_0 R cos theta d theta$ *(1 pt)* 
    - Integrating from $0$ to $pi / 2$: $Q_"tot" = integral_0^(pi / 2) lambda_0 R cos theta d theta = lambda_0 R [sin theta]_0^(pi / 2) = boxed(lambda_0 R)$ *(2 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Differential field $d E = (k d q) / R^2 = ((k lambda_0) / R) cos theta d theta$ pintegral.conting into 3rd quadrant ($-hat(i), -hat(j)$) *(1 pt)* 
    - $E_x = -integral_0^(pi / 2) ((k lambda_0) / R) cos^2 theta d theta = -((k lambda_0) / R) (pi / 4) = boxed(-(k pi lambda_0) / (4 R))$ *(2 pts)* 
    - $E_y = -integral_0^(pi / 2) ((k lambda_0) / R) cos theta sin theta d theta = -((k lambda_0) / R) [1/2 sin^2 theta]_0^(pi / 2) = boxed(-(k lambda_0) / (2 R))$ *(2 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
- Magnitude: $|arrow(E)| = sqrt(E_x^2 + E_y^2) = ((k lambda_0) / R) sqrt((pi / 4)^2 + (1 / 2)^2) = boxed(((k lambda_0) / (4 R)) sqrt(pi^2 + 4))$ (2 pts) 
- Angle below $-x$-axis: $phi = arctan(|E_y| / |E_x|) = arctan((1/2) / (pi/4)) = boxed(arctan(2 / pi) approx 32.5^degree)$ (2 pts)
],
[4 pts],
[(d)],
[
- Force on $-q_0$ pintegral.conts opposite to $arrow(E)$ (into 1st quadrant at $32.5^degree$ above $+x$-axis): 
$a_0 = (q_0 |arrow(E)|) / m = boxed(((k q_0 lambda_0) / (4 m R)) sqrt(pi^2 + 4))$ (3 pts)
],
[3 pts]
)
#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 2 Scoring Rubric (15 Pintegral.conts Total)]
#v(2pt)
#table(
columns: (0.45fr, 3.85fr, 0.7fr),
inset: 5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Pintegral.conts],
),
[(a)],
[
- Integrating spherical shells ($d V = 4 pi r^2 d r$): 
$Q_"core" = integral_0^R rho_0 (r / R)^2 (4 pi r^2) d r = (4 pi rho_0) / R^2 [r^5 / 5]0^R = boxed((4 pi rho_0 R^3) / 5)$ (4 pts)
],
[4 pts],
[(b)],
[
- Enclosed charge at radius $r < R$: $Q"enc"(r) = (4 pi rho_0 r^5) / (5 R^2)$ (2 pts) 
- Gauss's Law ($E (4 pi r^2) = Q_"enc"(r) / epsilon_0$): $E(r) = boxed((rho_0 r^3) / (5 epsilon_0 R^2))$ (2 pts)
],
[4 pts],
[(c)],
[
- Induced charges: $q_"inner" = -Q_"core" = boxed(-(4 pi rho_0 R^3) / 5)$, $q_"outer" = +Q_"core" = boxed(+(4 pi rho_0 R^3) / 5)$ (2 pts) 
- Fields: for $R < r < 2 R$ and $r > 3 R$: $E(r) = boxed((rho_0 R^3) / (5 epsilon_0 r^2))$; for $2 R < r < 3 R$ (inside metal): $E(r) = boxed(0)$ (2 pts)
],
[4 pts],
[(d)],
[
- Smooth cubic rise ($prop r^3$) from $0$ to $R$, $1/r^2$ decay from $R$ to $2 R$, flat zero line from $2 R$ to $3 R$, and resumed $1/r^2$ curve for $r > 3 R$. (3 pts)
],
[3 pts]
)
#pagebreak()
// ============================================================================
// PAGE 19: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4)
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 08 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader pintegral.cont allocations (30 Pintegral.conts).")
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 3 Scoring Rubric (15 Pintegral.conts Total)]
#v(2pt)
#table(
columns: (0.45fr, 3.85fr, 0.7fr),
inset: 5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Pintegral.conts],
),
[(a)],
[
- Field between opposite plates ($E = sigma / epsilon_0$): $E = (1.77 times 10^(-8)) / (8.85 times 10^(-12)) = boxed(2.00 times 10^3 "N/C upward")$ (3 pts)
],
[3 pts],
[(b)],
[
- Upward acceleration: $a_y = (e E) / m_p = ((1.60 times 10^(-19))(2.00 times 10^3)) / (1.67 times 10^(-27)) = 1.916 times 10^(11) "m/s"^2$ (1.5 pts) 
- Transit time across $L = 0.15 "m"$: $t = L / v_0 = 0.15 / (4.0 times 10^5) = 3.75 times 10^(-7) "s"$ (1 pt) 
- Vertical rise: $Delta y = 1/2 a_y t^2 = 1/2 (1.916 times 10^(11))(3.75 times 10^(-7))^2 = 0.0135 "m"$. Since $0.0135 "m" < 0.020 "m"$, the proton exits cleanly without hitting the top plate. (1.5 pts)
],
[4 pts],
[(c)],
[
- Energy conservation ($-p E cos 30^degree = -p E cos 0^degree + 1/2 I omega_"max"^2$): 
$1/2 I omega_"max"^2 = p E (1 - 0.8660) = (5.0 times 10^(-28))(2.00 times 10^3)(0.1340) = 1.340 times 10^(-25) "J"$ (2 pts) 
- $omega_"max" = sqrt((2(1.340 times 10^(-25))) / (2.0 times 10^(-44))) = sqrt(1.340 times 10^(19)) = boxed(3.66 times 10^9 "rad/s")$ (2 pts)
],
[4 pts],
[(d)],
[
- Small-angle frequency: $omega = sqrt((p E) / I) = sqrt(((5.0 times 10^(-28))(2.00 times 10^3)) / (2.0 times 10^(-44))) = sqrt(5.0 times 10^(19)) = boxed(7.07 times 10^9 "rad/s")$ (2 pts) 
- Period: $T = (2 pi) / omega = (2 pi) / (7.07 times 10^9) = boxed(8.89 times 10^(-10) "s")$ (2 pts)
],
[4 pts]
)
#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 4 Scoring Rubric (15 Pintegral.conts Total)]
#v(2pt)
#table(
columns: (0.45fr, 3.85fr, 0.7fr),
inset: 5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Pintegral.conts],
),
[(a)],
[
- Three physical forces on right sphere: downward gravity $m arrow(g)$, rightward electrostatic repulsion $arrow(F)e$, and tension $arrow(T)$ up-left along the thread (no component arrows). (3 pts)
],
[3 pts],
[(b)],
[
- Separation distance $r = 2 L sin theta$. Force balance: $T cos theta = m g$ and $T sin theta = F_e = q^2 / (4 pi epsilon_0 (2 L sin theta)^2)$ (2 pts) 
- Dividing gives $tan theta = q^2 / (16 pi epsilon_0 m g L^2 sin^2 theta) arrow.r.double boxed(q^2 = 16 pi epsilon_0 m g L^2 sin^2 theta tan theta)$ (2 pts)
],
[4 pts],
[(c)],
[
- Using $sin theta approx tan theta approx theta$: $q^2 approx 16 pi epsilon_0 m g L^2 theta^3 arrow.r.double boxed(theta^3 = (1 / (16 pi epsilon_0 m g L^2)) q^2)$, so slope $m"slope" = boxed(1 / (16 pi epsilon_0 m g L^2))$. (4 pts)
],
[4 pts],
[(d)],
[
- Solving for $epsilon_0$: 
$epsilon_0 = 1 / (16 pi m g L^2 m_"slope") = 1 / (16 pi (0.0020)(9.8)(1.00)^2 (1.15 times 10^(12))) = boxed(8.81 times 10^(-12) "C"^2 / ("N" dot "m"^2))$ (2.5 pts) 
- Percent error: $|8.81 - 8.85| / 8.85 times 100% = boxed(0.45%)$ (1.5 pts)
],
[4 pts]
)
#pagebreak()
// ============================================================================
// PAGE 20: UNIT 08 SELF-SCORING SUMMARY & NEXT-UNIT BRIDGE
// ============================================================================
#section-banner("UNIT 08 COMPLETE", "60-Pintegral.cont Mastery Diagnostic & Bridge to Unit 09", "Log your FRQ scores across all 4 problems before advancing to Electric Potential.")
#table(
columns: (1.5fr, 1.8fr, 1.1fr, 1.6fr),
inset: 7pt,
stroke: 0.6pt + border-gray,
align: (left, left, center, center),
fill: (_, y) => if y == 0 { primary-navy } else if y == 5 { rgb("#FEF3C7") } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Problem],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Core Skill Tested],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Your Score],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP 5 Target Pace],
),
[*FRQ 1 (Page 14)*], [Non-Uniform Quarter-Arc Integral], [\_\_\_ / 15], [12+ / 15],
[*FRQ 2 (Page 15)*], [Radial Density Gauss + Conducting Shell], [\_\_\_ / 15], [12+ / 15],
[*FRQ 3 (Page 16)*], [Parallel-Plate Projectile & Dipole SHM], [\_\_\_ / 15], [12+ / 15],
[*FRQ 4 (Page 17)*], [Experimental Linearization ($theta^3$ vs. $q^2$)], [\_\_\_ / 15], [12+ / 15],
[*UNIT 08 TOTAL*], [*All 4 Free-Response Archetypes*], [*\_\_\_ / 60*], [*48+ / 60*]
)
#v(10pt)
#callout(
"Bridge to Unit 09: Electric Potential & Potential Energy",
[
In Unit 08, you mastered computing vector electric fields $arrow(E)$ via Coulomb integrals and Gauss's Law. In Unit 09: Electric Potential, you will integrate those exact fields ($Delta V = -integral arrow(E) dot d arrow(r)$) to compute scalar voltage $V(r)$ across spheres, rings, disks, and coaxial shells—and extract $arrow(E)$ back via the negative gradient $E_x = -d V / d x$!
]
)
#v(1fr)
#align(center)[
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[Science Behind Things • Promise Media and Education, LLC] 
#text(size: 8pt, fill: rgb("#64748B"))[Unit 08 Complete • AP Physics C: Electricity & Magnetism Mastery Vault]
]