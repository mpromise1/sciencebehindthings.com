// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — UNIT 12 MASTERY VAULT
// Unit 12: Magnetic Fields & Forces (Lorentz Force, Biot-Savart & Ampere)
// Chunk 1A (Pages 1–2): Cover Page & Master Magnetostatics Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Unit 12* #h(1fr) *Magnetic Fields, Biot-Savart & Ampere's Law*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 12 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 12 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 12: MAGNETIC FIELDS, BIOT-SAVART & AMPERE'S LAW
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Lorentz Cross Products, Biot-Savart Integrals & Circulation Symmetry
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[17–23%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP E&M Exam Weight] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Core vector cross-product & symmetry proof unit]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[3D Vectors] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Right-Hand Rule Mastery] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Determinant cross products, cyclotron orbits & dipoles]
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
  UNIT 12 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Magnetostatics Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between Biot-Savart integrals and Ampere's Law on sight.],
  [*Pages 4–5*], [*Section 1 — Lorentz Force, Cyclotron Orbits & Current-Carrying Wires:* $arrow(F)_B = q arrow(v) times arrow(B)$, mass spectrometers, Hall effect, and magnetic dipole torque.],
  [*Pages 6–8*], [*Section 2 — Biot-Savart Law & Inter-Wire Forces:* Deriving $arrow(B)$ for finite wires, circular arcs, and on-axis current loops; parallel wire forces.],
  [*Pages 9–11*], [*Section 3 — Ampere's Law Symmetry Proofs & Top 7 Score Killers:* Infinite wires, non-uniform current cylinders $J(r)$, ideal solenoids, and toroids.],
  [*Pages 12–16*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level derivation and lab practice with complete grading keys.]
)

#v(1fr)
#callout(
  "Core Magnetostatics Constants & Magnetic Work Rule",
  [
    - *Permeability of Free Space:* $mu_0 = 4 pi times 10^(-7) "T" dot "m/A"$ (so $mu_0 / (4 pi) = 10^(-7) "T" dot "m/A"$)
    - *Zero Magnetic Work Theorem:* Because $arrow(F)_B = q (arrow(v) times arrow(B))$ is *always perpendicular* to velocity $arrow(v)$, a static magnetic field does *zero work* ($W_B = 0$) and *never changes a particle's kinetic energy or speed* ($Delta K = 0$)!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER MAGNETOSTATICS SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Magnetostatics Setup Decision Matrix", "How to choose between Biot-Savart integration and Ampere's Law in the first 30 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Current Geometry],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Method],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Equation & Execution Rule],
  ),

  [*Finite Straight Segment, Circular Arc, or Off-Plane Ring Axis*],
  [Biot-Savart Law ($d arrow(B) = (mu_0 I) / (4 pi) (d arrow(l) times hat(r)) / r^2$)],
  [Use Right-Hand Rule for direction of $d arrow(B)$, resolve $sin theta$ or $cos theta$ cross-product geometry, and integrate over wire length $l$.],

  [*Infinitely Long Straight Wire or Cylinder* (Uniform or radial $J(r)$)],
  [Ampere's Law ($integral.cont arrow(B) dot d arrow(l) = mu_0 I_"enc"$)],
  [Draw a concentric circular Amperian loop of radius $r$: $B (2 pi r) = mu_0 I_"enc"(r)$, where $I_"enc" = integral_0^r J(r')(2 pi r') d r'$.],

  [*Long Ideal Solenoid* ($L >> R$, $n = N / L$ turns per meter)],
  [Ampere's Law (Rectangular Loop)],
  [Straddle one wall of length $L$: $B L = mu_0 (n L I) arrow.r.double B = mu_0 n I$ inside (uniform), $B approx 0$ outside.],

  [*Toroid* ($N$ total turns, inner radius $a$, outer radius $b$)],
  [Ampere's Law (Circular Loop)],
  [Inside core ($a < r < b$): $B (2 pi r) = mu_0 N I arrow.r.double B(r) = (mu_0 N I) / (2 pi r)$ (varies as $1/r$!); $B = 0$ for $r < a$ and $r > b$.],

  [*Infinite Current Sheet* (Surface current density $K$ in $"A/m"$)],
  [Ampere's Law (Rectangular Straddle Loop)],
  [Straddle sheet with width $w$: $2 B w = mu_0 (K w) arrow.r.double B = 1/2 mu_0 K$ (uniform on both sides).]
)

#v(8pt)

#callout(
  "Why Ampere's Law Fails for a Finite Wire or Circular Loop",
  [
    Just like Gauss's Law in electrostatics, *Ampere's Law* requires high symmetry where $arrow(B)$ is constant in magnitude and tangent (or perpendicular) along every segment of your closed Amperian loop. Never use Ampere's Law for a *finite wire segment*, *curved arc*, or *single circular loop*—those always require the *Biot-Savart Law*.
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 12 Hidden-Clue Word-Problem Translations", "Decode College Board magnetic force, cross-product, and Ampere phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Particle moves undeflected through crossed $arrow(E)$ and $arrow(B)$ fields"*], [Lorentz forces balance ($q E = q v B$), giving exact selector speed $v = E / B$ (independent of $q$ and $m$!).],

  [*"Charged particle enters uniform $arrow(B)$ perpendicular to $arrow(v)$"*], [Uniform circular cyclotron orbit: $q v B = (m v^2) / R arrow.r.double R = (m v) / (q B)$ and frequency $f = (q B) / (2 pi m)$.],

  [*"Charged particle enters uniform $arrow(B)$ at angle $theta != 90^degree$"*], [Helical path: $v_perp = v sin theta$ drives circle of radius $R = (m v sin theta)/(q B)$; $v_parallel = v cos theta$ drifts along $arrow(B)$.],

  [*"Magnetic force on a curved wire in uniform $arrow(B)$"*], [Replace curved wire with straight displacement vector $arrow(L)_"eff"$ from start to end: $arrow(F)_B = I (arrow(L)_"eff" times arrow(B))$.],

  [*"Closed current loop in a uniform magnetic field"*], [Net translational force is zero ($arrow(F)_"net" = 0$); magnetic torque is $arrow(tau) = arrow(mu) times arrow(B)$ where $mu = N I A$.],

  [*"Two parallel wires carrying currents in same / opposite directions"*], [Same direction currents *attract*; opposite direction currents *repel* with force per unit length $F / L = (mu_0 I_1 I_2) / (2 pi d)$.],

  [*"Non-uniform current density $J(r) = J_0 (r / R)^n$"*], [Integrate concentric rings ($d A = 2 pi r d r$): $I_"enc"(r) = integral_0^r J(r') (2 pi r') d r'$.],

  [*"Long ideal solenoid with $n$ turns per unit length"*], [Interior field $B = mu_0 n I$ is uniform and independent of cross-sectional radius; exterior field $B approx 0$.],

  [*"Hall voltage $Delta V_H$ across a conducting strip of thickness $t$"*], [Transverse electric force balances magnetic force ($q E_H = q v_d B$): $Delta V_H = v_d B w = (I B) / (n q t)$.],

  [*"Work done by a static magnetic field on a moving charge"*], [$W_B = 0$ identically ($arrow(F)_B perp arrow(v)$ at every instant, so speed $v$ stays constant).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: LORENTZ FORCE, CYCLOTRON & VELOCITY SELECTOR
// ============================================================================
#section-banner("SECTION 1 • PART A", "Lorentz Force, Cyclotron Orbits & Velocity Selectors", "Cross-product determinants, circular orbit period independence, and mass spectrometers.")

#text(size: 9.3pt)[
  *1. Full Electromagnetic Lorentz Force:*
  A particle of charge $q$ moving at velocity $arrow(v)$ through electric field $arrow(E)$ and magnetic field $arrow(B)$ experiences:
  $ arrow(F)_"net" = q arrow(E) + q (arrow(v) times arrow(B)) $
  - *Magnitude of Magnetic Force:* $F_B = |q| v B sin theta$ (zero if $arrow(v) parallel arrow(B)$ or $v = 0$).
  - *Negative Charge Flip:* For an electron ($q = -e$), $arrow(F)_B$ points *opposite* to the Right-Hand Rule direction of $arrow(v) times arrow(B)$.

  *2. Cyclotron Motion & Mass Spectrometer:*
  When $arrow(v) perp arrow(B)$ ($E = 0$), magnetic force provides centripetal acceleration ($|q| v B = (m v^2) / R$):
  $ R = boxed((m v) / (|q| B)), quad T = (2 pi R) / v = boxed((2 pi m) / (|q| B)), quad omega = (2 pi) / T = boxed((|q| B) / m) $
  *(Notice that cyclotron period $T$ and angular frequency $omega$ are completely independent of speed $v$ and radius $R$!)*
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: 3D Cross-Product Determinant & Bainbridge Mass Spectrometer]
    #v(3pt)
    *Part A (3D Vector Cross Product):* A proton ($q = +1.60 times 10^(-19) "C"$) moves with velocity $arrow(v) = (3.0 hat(i) - 2.0 hat(j)) times 10^5 "m/s"$ in a uniform magnetic field $arrow(B) = (0.40 hat(j) + 0.50 hat(k)) "T"$. Find $arrow(F)_B$.
    - *Compute $arrow(v) times arrow(B)$ via unit vectors ($hat(i) times hat(j) = hat(k)$, $hat(i) times hat(k) = -hat(j)$, $hat(j) times hat(k) = hat(i)$):*
      $ arrow(v) times arrow(B) = [(3.0)(0.40)(hat(i) times hat(j)) + (3.0)(0.50)(hat(i) times hat(k)) + (-2.0)(0.50)(hat(j) times hat(k))] times 10^5 = (-1.00 hat(i) - 1.50 hat(j) + 1.20 hat(k)) times 10^5 "m" dot "T/s" $
    - *Multiply by $q = +1.60 times 10^(-19) "C"$:* $arrow(F)_B = boxed((-1.60 hat(i) - 2.40 hat(j) + 1.92 hat(k)) times 10^(-14) "N")$.
    #v(4pt)
    *Part B (Mass Spectrometer Isotope Separation):* Singly ionized ions ($q = +e$) pass straight through a velocity selector ($E = 4.0 times 10^4 "V/m"$, $B_1 = 0.20 "T"$) and enter a deflection chamber ($B_2 = 0.50 "T"$), striking a detector plate at diameter $D = 2 R = 0.100 "m"$ ($R = 0.050 "m"$). Find the ion mass $m$.
    - *Step 1 (Selector speed):* $v = E / B_1 = (4.0 times 10^4) / 0.20 = 2.0 times 10^5 "m/s"$.
    - *Step 2 (Chamber radius):* $m = (e B_2 R) / v = ((1.60 times 10^(-19))(0.50)(0.050)) / (2.0 times 10^5) = boxed(2.00 times 10^(-26) "kg")$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: CURRENT-CARRYING WIRES & MAGNETIC DIPOLE TORQUE
// ============================================================================
#section-banner("SECTION 1 • PART B", "Magnetic Force on Conductors & Dipole Torque", "Integrating dF = I (dl x B) and analyzing current loops in uniform magnetic fields.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Force on Current-Carrying Wires]
        #v(3pt)
        - *Differential segment:* $d arrow(F)_B = I (d arrow(l) times arrow(B))$
        - *Straight wire in uniform $arrow(B)$:*
          $ arrow(F)_B = I (arrow(L) times arrow(B)) arrow.r.double F_B = I L B sin theta $
        - *Curved wire in uniform $arrow(B)$:* Integrate $d arrow(l)$ from start to end:
          $ arrow(F)_B = I (integral_"start"^"end" d arrow(l)) times arrow(B) = I (arrow(L)_"chord" times arrow(B)) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Magnetic Dipole Moment & Torque]
        #v(3pt)
        - *Magnetic dipole moment ($N$ turns, area $A$):*
                    $ arrow(mu) = N I arrow(A) quad ("curl fingers with " I arrow.r "thumb" = arrow(mu)) $
        - *Torque in uniform $arrow(B)$:*
          $ arrow(tau) = arrow(mu) times arrow(B) arrow.r.double tau = N I A B sin theta $
        - *Magnetic potential energy:* $U_B = -arrow(mu) dot arrow(B) = -mu B cos theta$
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Sliding Conducting Rail in a Uniform Magnetic Field]
    #v(3pt)
    *Problem:* A horizontal metal rod of mass $m = 0.050 "kg"$ and length $L = 0.40 "m"$ rests on two parallel frictionless rails in a uniform vertical upward magnetic field $B = 0.25 "T"$ ($+hat(k)$). A battery drives constant current $I = 5.0 "A"$ through the rod along $+hat(j)$. Find the rod's acceleration and speed after sliding distance $d = 1.5 "m"$ from rest.
    - *Force & Acceleration:* $arrow(F)_B = I (L hat(j) times B hat(k)) = I L B hat(i) = (5.0)(0.40)(0.25) hat(i) = 0.50 "N" (+hat(i))$, so $a = F_B / m = 0.50 / 0.050 = boxed(10.0 "m/s"^2)$.
    - *Speed after $d = 1.5 "m"$:* $v = sqrt(2 a d) = sqrt(2 (10.0)(1.5)) = boxed(5.48 "m/s")$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: BIOT-SAVART LAW FOR STRAIGHT WIRES & ARCS
// ============================================================================
#section-banner("SECTION 2 • PART A", "The Biot-Savart Law: Straight Wire Segments & Circular Arcs", "Setting up dB = (mu_0 I / 4 pi) (dl x r_hat) / r^2 and integrating wire geometries from first principles.")

#text(size: 9.3pt)[
  *1. The Biot-Savart Law:*
  Every differential current element $I d arrow(l)$ creates a magnetic field contribution $d arrow(B)$ at displacement $arrow(r) = r hat(r)$:
  $ d arrow(B) = (mu_0 I) / (4 pi) (d arrow(l) times hat(r)) / r^2 arrow.r.double d B = (mu_0 I) / (4 pi) (d l sin theta) / r^2 $
  *(Direction: Right-Hand Rule — point thumb along $d arrow(l)$, fingers curl in direction of $d arrow(B)$ around the wire.)*
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 2.1: Magnetic Field of a Finite Straight Wire & Infinite Wire Limit]
    #v(3pt)
    *Geometry:* A straight wire along the $x$-axis from $x = -a$ to $x = +b$ carries current $I$ in the $+hat(i)$ direction. Find $arrow(B)$ at point $P = (0, R, 0)$ located perpendicular distance $R$ above the origin.
    1. *Express $r$ and $sin theta$ in terms of $x$ and $R$:* For element $d x$ at $x$, distance is $r = sqrt(x^2 + R^2)$ and angle $theta$ between $d arrow(l) = d x hat(i)$ and $hat(r)$ satisfies $sin theta = R / sqrt(x^2 + R^2)$. Every element produces $d arrow(B)$ out of the page ($+hat(k)$).
    2. *Integrate from $x = -a$ to $x = +b$* (using standard integral $integral d x / (x^2 + R^2)^(3/2) = x / (R^2 sqrt(x^2 + R^2))$):
       $ B_z = (mu_0 I R) / (4 pi) integral_(-a)^b (d x) / (x^2 + R^2)^(3/2) = (mu_0 I R) / (4 pi) [x / (R^2 sqrt(x^2 + R^2))]_(-a)^b = boxed((mu_0 I) / (4 pi R) (b / sqrt(b^2 + R^2) + a / sqrt(a^2 + R^2))) $
    3. *Special Limits:*
       - *Symmetric finite wire ($a = b = L / 2$):* $B = (mu_0 I L) / (2 pi R sqrt(L^2 + 4 R^2))$.
       - *Infinitely long wire ($a, b arrow.r infinity$):* Both fractions approach $1$, yielding $B = (mu_0 I) / (4 pi R) (1 + 1) = boxed((mu_0 I) / (2 pi R))$!
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 2.2: Magnetic Field at the Center of a Circular Current Arc]
    #v(3pt)
    *Geometry:* A circular wire arc of radius $R$ subtending central angle $phi$ (in radians) carries steady current $I$.
    - Along the arc, $d arrow(l)$ is tangent to the circle and $hat(r)$ points radially inward, so $theta = 90^degree$ ($sin 90^degree = 1$) and $r = R$ everywhere.
    - Integrating $d l = R d phi'$ from $0$ to $phi$:
            $ B_"center" = integral_0^phi (mu_0 I (R d phi') sin 90^degree) / (4 pi R^2) = boxed((mu_0 I phi) / (4 pi R)) quad ("full circle " phi = 2 pi arrow.r B = (mu_0 I) / (2 R)) $
    - *(Note: Straight wire segments whose lines of action pass directly through point $P$ have $theta = 0^degree$ or $180^degree$, contributing $B = 0$!)*
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: ON-AXIS CURRENT LOOP & PARALLEL WIRE FORCES
// ============================================================================
#section-banner("SECTION 2 • PART B", "On-Axis Circular Loop & Forces Between Parallel Wires", "Deriving B_x(x) along a ring axis and quantifying attraction/repulsion between conductors.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 2.3: Magnetic Field on the Central Axis of a Circular Current Loop]
    #v(3pt)
    *Geometry:* A circular loop of radius $a$ lies in the $y z$-plane centered at the origin and carries current $I$. Find $B_x(x)$ at distance $x$ along the $+x$-axis.
    1. *Perpendicularity & Distance:* Around the loop, $d arrow(l)$ is tangent to the ring and $arrow(r)$ lies in a plane containing the $x$-axis, so $d arrow(l) perp hat(r)$ ($sin 90^degree = 1$) and $r = sqrt(x^2 + a^2)$.
    2. *Axial Symmetry Projection:* Transverse components ($d B_y, d B_z$) cancel around the ring; each element contributes $d B_x = d B cos alpha$, where $cos alpha = a / sqrt(x^2 + a^2)$ is constant:
       $ B_x(x) = integral ((mu_0 I d l) / (4 pi (x^2 + a^2))) (a / sqrt(x^2 + a^2)) = (mu_0 I a) / (4 pi (x^2 + a^2)^(3/2)) (2 pi a) = boxed((mu_0 I a^2) / (2 (x^2 + a^2)^(3/2))) $
    3. *Far-Field Magnetic Dipole Limit ($x >> a$):* Using magnetic moment $mu = I (pi a^2)$, $B_x(x) approx (mu_0 mu) / (2 pi x^3)$.
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.4: Magnetic Force Between Parallel Conductors & Coplanar Loop]
    #v(3pt)
    *Part A (Two Long Parallel Wires):* Wire 1 carries $I_1$ and Wire 2 (at distance $d$) carries $I_2$.
    - Wire 1 creates field $B_1 = (mu_0 I_1) / (2 pi d)$ at Wire 2. The force on length $L$ of Wire 2 is:
      $ F_B / L = I_2 B_1 = boxed((mu_0 I_1 I_2) / (2 pi d)) quad ("parallel currents ATTRACT; antiparallel currents REPEL") $
    #v(4pt)
    *Part B (Rectangular Loop Near a Long Straight Wire):* A long straight wire carries $I_1 = 20 "A"$. A rectangular loop of width $w = 0.10 "m"$ and length $L = 0.30 "m"$ carries $I_2 = 5.0 "A"$ clockwise, with its near side parallel to the wire at distance $c = 0.020 "m"$ (current parallel to $I_1$) and far side at $c + w = 0.120 "m"$ (current antiparallel to $I_1$). Find the net magnetic force on the loop.
    - Top and bottom sides ($w$) experience equal and opposite vertical forces that cancel.
    - Near side is attracted ($+F_"near"$); far side is repelled ($-F_"far"$):
      $ F_"net" = (mu_0 I_1 I_2 L) / (2 pi) (1 / c - 1 / (c + w)) = ((4 pi times 10^(-7))(20)(5.0)(0.30)) / (2 pi) (1 / 0.020 - 1 / 0.120) $
      $ F_"net" = (6.0 times 10^(-6))(50 - 8.33) = boxed(2.50 times 10^(-4) "N toward the straight wire") $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 8: SECTION 3 — PART A: AMPERE'S LAW SYMMETRY PROOFS (CYLINDERS & SOLENOIDS)
// ============================================================================
#section-banner("SECTION 3 • PART A", "Ampere's Law Symmetry Proofs: Cylinders, Solenoids & Toroids", "Evaluating line integrals integral.cont B . dl = mu_0 I_enc across high-symmetry current distributions.")

#text(size: 9.3pt)[
  *1. Ampere's Law Statement:*
  The line integral (circulation) of $arrow(B)$ around *any* closed Amperian path equals $mu_0$ times the net steady current $I_"enc"$ piercing the surface bounded by that loop:
  $ integral.cont arrow(B) dot d arrow(l) = mu_0 I_"enc" $
  *(Sign Rule: Curl the fingers of your right hand around the Amperian loop in the integration direction of $d arrow(l)$; currents pointing in your thumb's direction are $+$, and opposite are $-$.)*
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Thick Cylindrical Conductor With Non-Uniform Current Density $J(r)$]
    #v(3pt)
    *Problem:* A long straight solid cylindrical wire of radius $R$ carries total current $I_0$ distributed non-uniformly with radial current density $J(r) = J_0 (r / R)$ for $0 <= r <= R$. Derive $B(r)$ *(a)* inside ($r < R$) and *(b)* outside ($r >= R$) in terms of $I_0, R, r$, and $mu_0$.
    #v(3pt)
    *Step-by-Step Solution:*
    - *Relate $J_0$ to total current $I_0$:* Integrate concentric rings ($d A = 2 pi r d r$) from $0$ to $R$:
      $ I_0 = integral_0^R J_0 (r / R) (2 pi r d r) = (2 pi J_0) / R [r^3 / 3]_0^R = (2 pi J_0 R^2) / 3 arrow.r.double J_0 = (3 I_0) / (2 pi R^2) $
    - *(a) Inside ($r < R$):* Enclosed current inside Amperian circle of radius $r$ is:
      $ I_"enc"(r) = integral_0^r J_0 (r' / R)(2 pi r' d r') = (2 pi J_0 r^3) / (3 R) = I_0 (r / R)^3 $
      Apply Ampere's Law ($B (2 pi r) = mu_0 I_"enc"(r)$):
      $ B_"in"(r) = (mu_0 I_0 (r / R)^3) / (2 pi r) = boxed((mu_0 I_0 r^2) / (2 pi R^3)) $
    - *(b) Outside ($r >= R$):* All current $I_0$ is enclosed: $B_"out"(r) = boxed((mu_0 I_0) / (2 pi r))$.
  ]
)

#v(6pt)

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Ideal Solenoid ($n = N / L$ turns/m)]
        #v(3pt)
        Rectangular Amperian loop of length $L$ straddling one wall ($B_"out" = 0$, side legs $perp arrow(B)$):
        $ B L + 0 + 0 + 0 = mu_0 (n L I) arrow.r.double boxed(B = mu_0 n I) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Toroid ($N$ total turns, $a < r < b$)]
        #v(3pt)
        Circular Amperian loop of radius $r$ threading the inner core encloses $N$ wires carrying $I$:
        $ B (2 pi r) = mu_0 N I arrow.r.double boxed(B(r) = (mu_0 N I) / (2 pi r)) $
      ]
    )
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TOP 7 UNIT 12 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 12 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency cross-product, Biot-Savart, and Ampere's Law mistakes.")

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
  [Forgetting to reverse the Right-Hand Rule for an *electron* ($q = -e$)],
  [$arrow(F)_B = q (arrow(v) times arrow(B))$ flips sign whenever $q < 0$.],
  [Find $arrow(v) times arrow(B)$ with your right hand, then point your left hand (or flip $180^degree$) for $q < 0$.],

  [*2*],
  [Assuming a magnetic field changes a particle's *speed* or *kinetic energy*],
  [Because $arrow(F)_B perp arrow(v)$, magnetic work is always zero ($W_B = 0$).],
  [Only an *electric* field $arrow(E)$ can change speed; $arrow(B)$ only curves direction.],

  [*3*],
  [Using Ampere's Law for a finite wire segment or single circular ring],
  [Lack of symmetry means $B$ is not constant along any closed Amperian path.],
  [Use Biot-Savart integration for finite wires, arcs, and single rings.],

  [*4*],
  [Writing $I_"enc" = J (pi r^2)$ when current density $J(r)$ is *non-uniform*],
  [Multiplying by $pi r^2$ works *only* when $J$ is constant across the wire.],
  [Integrate concentric rings: $I_"enc"(r) = integral_0^r J(r')(2 pi r') d r'$.],

  [*5*],
  [Using total turns $N$ instead of turn density $n = N / L$ in $B = mu_0 n I$],
  [Solenoid field depends on turns *per unit length*, whereas toroid uses total $N / (2 pi r)$.],
  [Solenoid: $B = mu_0 (N / L) I$; Toroid: $B(r) = (mu_0 N I) / (2 pi r)$.],

  [*6*],
  [Thinking parallel wires with currents in the *same* direction repel],
  [Opposite of like charges: parallel currents *attract*, antiparallel currents *repel*.],
  [Verify with RHR: Wire 1's $arrow(B)$ at Wire 2 crossed with $arrow(I)_2$ points toward Wire 1.],

  [*7*],
  [Measuring dipole torque angle $theta$ from the *loop plane* instead of area normal $arrow(mu)$],
    [Swaps $sin theta$ and $cos theta$ in $tau = mu B sin theta$.],
  [Always measure $theta$ between the area normal vector $arrow(mu)$ and $arrow(B)$.]
)

#v(8pt)
#callout(
  "Unit 12 Pre-Exam Diagnostic Checklist",
  [
    - *[ ] Charge Sign Check:* Did you flip the magnetic force direction for negative charges ($e^-, mu^-$)?
    - *[ ] Symmetry Check:* Did you verify infinite cylindrical, solenoid, or toroid symmetry before applying Ampere's Law?
    - *[ ] Limit Check:* For a thick wire of radius $R$, check that $B_"in"(R) = B_"out"(R)$ continuously at the surface!
  ]
)

#pagebreak()
// ============================================================================
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 1 (BIOT-SAVART LOOP & ARC SYSTEM)
// ============================================================================
#section-banner("UNIT 12 • FRQ 1", "Biot-Savart Law: Hairpin Wire Loop & Straight Segments", "Suggested Time: 15 Minutes • 15 Points • Vector Superposition & Calculus Integration")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A long insulating wire carries steady current $I$ along two very long straight parallel rays separated by distance $2 R$, joined smoothly at the right end by a semicircular arc of radius $R$ centered at the origin $O = (0, 0)$ (forming a "hairpin" U-shape). The top straight ray lies along $y = +R$ for $-infinity < x <= 0$ (current moving in $+hat(i)$), the semicircle curves clockwise from $(0, +R)$ to $(0, -R)$, and the bottom straight ray lies along $y = -R$ for $-infinity < x <= 0$ (current moving in $-hat(i)$).

    - *(a)* *(4 pts)* Using the Biot-Savart Law, determine the magnitude and direction of the magnetic field contribution $arrow(B)_"top"$ at the origin $O$ due solely to the top semi-infinite straight ray ($-infinity < x <= 0, y = +R$).
    - *(b)* *(4 pts)* Using the Biot-Savart Law, derive the magnitude and direction of the magnetic field contribution $arrow(B)_"arc"$ at the origin $O$ due solely to the semicircular arc of radius $R$.
    - *(c)* *(4 pts)* Determine the total net magnetic field vector $arrow(B)_"net"$ at the origin $O$ due to all three segments combined.
    - *(d)* *(3 pts)* An electron (charge $-e$, mass $m_e$) passes instantaneously through the origin $O$ moving in the $+hat(j)$ direction at speed $v_0$. Derive the magnitude and direction of the magnetic force $arrow(F)_B$ acting on the electron at that instant.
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
      STUDENT CALCULATION WORKSPACE — FRQ 1
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 2 (AMPERE'S LAW COAXIAL CABLE)
// ============================================================================
#section-banner("UNIT 12 • FRQ 2", "Ampere's Law: Coaxial Cable With Non-Uniform Core Current", "Suggested Time: 15 Minutes • 15 Points • Multi-Region Magnetic Field Derivation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A long coaxial transmission line consists of a solid inner cylindrical conductor of radius $R_1$ carrying total current $I_0$ out of the page ($+hat(k)$) with non-uniform current density $J(r) = J_0 (1 - r / R_1)$ for $0 <= r <= R_1$. Surrounding it concentrically is a thin hollow cylindrical conducting sheath of radius $R_2$ ($R_2 > R_1$) carrying an equal total return current $I_0$ *into* the page ($-hat(k)$).

    - *(a)* *(4 pts)* Express the constant $J_0$ in terms of $I_0$ and $R_1$.
    - *(b)* *(5 pts)* Using Ampere's Law, derive the magnetic field magnitude $B(r)$ inside the inner conductor ($0 < r < R_1$) in terms of $mu_0, I_0, R_1$, and $r$.
    - *(c)* *(3 pts)* Determine $B(r)$ in both outer regions: *(i)* $R_1 < r < R_2$ and *(ii)* $r > R_2$.
    - *(d)* *(3 pts)* Sketch a qualitative graph of $B(r)$ versus $r$ from $r = 0$ to $r = 2 R_2$, labeling key values at $r = 0, R_1, R_2$.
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
      STUDENT CALCULATION WORKSPACE — FRQ 2
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 3 (VELOCITY SELECTOR & CYCLOTRON)
// ============================================================================
#section-banner("UNIT 12 • FRQ 3", "Bainbridge Mass Spectrometer & Crossed-Field Dynamics", "Suggested Time: 15 Minutes • 15 Points • Lorentz Force & Circular Orbit Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Doubly ionized magnesium ions ($q = +2 e$, mass $m$) are accelerated from rest through a potential difference $Delta V_0$ and enter a velocity selector containing a uniform downward electric field $arrow(E) = -E_0 hat(j)$ and a uniform magnetic field $arrow(B)_1$ pointing into the page ($-hat(k)$).

    - *(a)* *(3 pts)* Derive the speed $v_0$ of the ions entering the selector in terms of $e, Delta V_0$, and $m$.
    - *(b)* *(4 pts)* Find the exact magnitude $B_1$ required so that the ions pass straight through the velocity selector without deflection, expressed in terms of $E_0, e, Delta V_0$, and $m$.
    - *(c)* *(4 pts)* Upon exiting the selector, the ions enter a semicircular deflection chamber containing only a uniform magnetic field $arrow(B)_2 = -B_2 hat(k)$ (into the page). Determine whether the ions curve *upward* ($+hat(j)$) or *downward* ($-hat(j)$), and derive the semicircular orbit radius $R$ in terms of $m, Delta V_0, e$, and $B_2$.
    - *(d)* *(4 pts)* Derive the total time $t_"flight"$ the ions spend inside the semicircular magnetic chamber before striking the detector plate.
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
      STUDENT CALCULATION WORKSPACE — FRQ 3
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 13: TIMED AP FREE-RESPONSE QUESTION 4 (MAGNETIC CURRENT-BALANCE LAB)
// ============================================================================
#section-banner("UNIT 12 • FRQ 4", "Experimental Design: Determining mu_0 via a Magnetic Current Balance", "Suggested Time: 15 Minutes • 15 Points • Lab Procedure & Force Linearization")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A student determines the magnetic permeability constant $mu_0$ using a current balance consisting of two long, straight parallel horizontal wires of active length $L = 0.50 "m"$ separated by vertical distance $d = 0.015 "m"$. The lower wire is fixed on a digital mass scale (zeroed when $I = 0$), and the upper wire is clamped rigidly above it. Both wires carry the same series current $I$ in *opposite* directions so the lower wire is pushed downward onto the scale, yielding apparent mass readings $Delta m$:

    #align(center)[
      #table(
        columns: 6,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*Current $I$ (A)*], [2.0], [4.0], [6.0], [8.0], [10.0],
        [*Scale Reading $Delta m$ (g)*], [0.027], [0.109], [0.245], [0.435], [0.680],
      )
    ]

    - *(a)* *(3 pts)* Explain why the two wires must carry currents in *opposite* directions to increase the digital scale reading, and write the equation relating downward magnetic force $F_B$ to $Delta m$ and $g$.
    - *(b)* *(4 pts)* Identify what quantities to plot on the vertical ($Y$) and horizontal ($X$) axes to obtain a straight line whose slope yields $mu_0$, and write an explicit formula for the theoretical slope $m_"slope"$.
    - *(c)* *(4 pts)* Using the data point at $I = 10.0 "A"$ ($Delta m = 0.680 "g" = 6.80 times 10^(-4) "kg"$) with $L = 0.50 "m"$, $d = 0.015 "m"$, and $g = 9.80 "m/s"^2$, calculate the experimental value of $mu_0$ and its percent error relative to $4 pi times 10^(-7) "T" dot "m/A"$.
    - *(d)* *(4 pts)* Explain how Earth's horizontal magnetic field component $B_"Earth"$ could introduce a systematic offset into the data, and describe how repeating the trial with both currents reversed eliminates this error.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.3in,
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
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 12 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Half-infinite wire ($a = infinity, b = 0$ in finite wire formula) points *into the page* ($-hat(k)$): $arrow(B)_"top" = boxed(-(mu_0 I) / (4 pi R) hat(k))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Semicircle ($phi = pi$) with clockwise current also points *into the page* ($-hat(k)$): $arrow(B)_"arc" = boxed(-(mu_0 I) / (4 R) hat(k))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Bottom ray contributes an equal $-(mu_0 I)/(4 pi R) hat(k)$ into the page: $arrow(B)_"net" = boxed(-(mu_0 I) / (4 R) (1 + 2 / pi) hat(k))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - For $arrow(v) = +v_0 hat(j)$ and $arrow(B) = -B_"net" hat(k)$, $arrow(v) times arrow(B)$ points $-hat(i)$; flipping sign for negative electron ($q = -e$) gives $+hat(i)$ (to the right): $arrow(F)_B = boxed(+(e v_0 mu_0 I) / (4 R) (1 + 2 / pi) hat(i))$ *(3 pts)*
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
    - Integrating rings: $I_0 = integral_0^(R_1) J_0 (1 - r / R_1)(2 pi r d r) = 2 pi J_0 R_1^2 (1/2 - 1/3) = (pi J_0 R_1^2) / 3 arrow.r.double boxed(J_0 = (3 I_0) / (pi R_1^2))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $I_"enc"(r) = 2 pi J_0 (r^2 / 2 - r^3 / (3 R_1)) = I_0 (3 r^2 / R_1^2 - 2 r^3 / R_1^3)$ *(3 pts)*; $B(r) = (mu_0 I_"enc"(r)) / (2 pi r) = boxed((mu_0 I_0 r) / (2 pi R_1^2) (3 - (2 r) / R_1))$ *(2 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
    - *(i)* $R_1 < r < R_2$: $I_"enc" = +I_0 arrow.r.double boxed(B(r) = (mu_0 I_0) / (2 pi r))$ *(1.5 pts)*; *(ii)* $r > R_2$: $I_"enc" = +I_0 - I_0 = 0 arrow.r.double boxed(B(r) = 0)$ *(1.5 pts)*
  ],
  [*3 pts*],
  [*(d)*],
  [
    - Smooth rise from $B(0) = 0$ to peak at $r = 3/4 R_1$, continuous at $B(R_1) = (mu_0 I_0)/(2 pi R_1)$, $1/r$ decay to $r = R_2$, and sharp drop to $B = 0$ for $r > R_2$. *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 15: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 13
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 12 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Energy conservation ($1/2 m v_0^2 = (2 e) Delta V_0$): $v_0 = boxed(sqrt((4 e Delta V_0) / m))$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Force balance ($2 e E_0 = 2 e v_0 B_1 arrow.r.double B_1 = E_0 / v_0$): $B_1 = boxed(E_0 sqrt(m / (4 e Delta V_0)))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - With $arrow(v) = +v_0 hat(i)$ and $arrow(B)_2 = -B_2 hat(k)$, $arrow(v) times arrow(B)_2 = +v_0 B_2 hat(j)$ — ions curve *upward* ($+hat(j)$) *(1.5 pts)*. Radius $R = (m v_0) / (2 e B_2) = boxed((1 / B_2) sqrt((m Delta V_0) / e))$ *(2.5 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Semicircle is half a cyclotron period ($t_"flight" = T / 2 = (pi R) / v_0$): $t_"flight" = boxed((pi m) / (2 e B_2))$ (independent of accelerating voltage $Delta V_0$!). *(4 pts)*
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
    - Opposite (antiparallel) currents *repel*, pushing the lower wire downward onto the scale so $F_B = (Delta m) g$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Since $(Delta m) g = (mu_0 L / (2 pi d)) I^2$, plot *$Y = Delta m$* (or $F_B$) vs. *$X = I^2$*; slope $m_"slope" = boxed((mu_0 L) / (2 pi d g))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $mu_0 = (2 pi d (Delta m) g) / (L I^2) = (2 pi (0.015)(6.80 times 10^(-4))(9.80)) / ((0.50)(10.0)^2) = boxed(1.256 times 10^(-6) "T" dot "m/A")$ ($0.0\%$ error vs. $1.257 times 10^(-6)$!). *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $B_"Earth"$ exerts an extra vertical force $plus.minus I L B_"Earth"$ proportional to $I$. Reversing both currents keeps the mutual repulsion downward ($+F_B$) while reversing the Earth force ($minus.plus I L B_"Earth"$); averaging the two trials cancels $B_"Earth"$ completely! *(4 pts)*
  ],
  [*4 pts*]
)

#v(6pt)
#callout(
  "Unit 12 Complete (60 Rubric Points) • Bridge to Unit 13: Electromagnetic Induction",
  [
    In Unit 12, steady currents created static magnetic fields. In *Unit 13: Electromagnetic Induction*, changing magnetic flux ($Phi_B = integral arrow(B) dot d arrow(A)$) induces electromotive forces via *Faraday's Law* ($epsilon = -d Phi_B / d t$) and *Lenz's Law* — powering motional EMF rails, generators, eddy-current braking, and *RL inductor differential equations*!
  ]
)
