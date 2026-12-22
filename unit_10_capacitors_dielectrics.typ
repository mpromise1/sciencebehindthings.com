// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — UNIT 10 MASTERY VAULT
// Unit 10: Conductors, Capacitors & Dielectrics (20 Pages Total)
// Chunk 1A (Pages 1–3): Cover, Decision Matrix & Hidden-Clue Decoder
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Unit 10* #h(1fr) *Conductors, Capacitors & Dielectrics*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 10 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 10 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 10: CONDUCTORS, CAPACITORS & DIELECTRICS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Capacitance Geometry Derivations, Networks, Energy Density & Dielectrics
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[14–17%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP E&M Exam Weight] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[High-yield bridge between Gauss's Law and DC/RC circuits]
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
        #text(size: 8pt, fill: rgb("#475569"))[3 geometry proofs, split dielectrics & energy integrals]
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
  UNIT 10 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Capacitor Setup Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between battery-connected ($Delta V = "const"$) vs. isolated ($Q = "const"$) conditions.],
  [*Pages 4–6*], [*Section 1 — Capacitance Derivations & Capacitor Networks:* Deriving $C = Q / Delta V$ for parallel plates, coaxial cylinders, and concentric spheres; series/parallel reduction.],
  [*Pages 7–10*], [*Section 2 — Stored Electrostatic Energy, Field Energy Density & Dielectrics:* $U_C$, $u_E = 1/2 epsilon_0 E^2$, induced dielectric charge $sigma_"ind"$, and split series/parallel dielectrics.],
  [*Pages 11–12*], [*Top 7 Unit 10 Score Killers & Pre-Exam Diagnostic Checklist:* Avoiding the battery-state trap, sign errors in $Delta U$, and series-vs-parallel dielectric splits.],
  [*Pages 13–20*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level derivation and experimental lab practice with complete grading keys.]
)

#v(1fr)
#callout(
  "The 3-Step Universal Capacitance Derivation Recipe (Guaranteed FRQ Points)",
  [
    Whenever an AP FRQ asks you to *derive the capacitance $C$* of any conductor geometry from first principles:
    1. *Assume $+Q$ and $-Q$* on the two conductors and use *Gauss's Law* to find $E(r)$ in the gap between them.
    2. *Integrate $E(r)$* across the gap to find the positive potential difference $Delta V = |integral_(-)^(+) arrow(E) dot d arrow(r)|$.
    3. *Divide $C = Q / Delta V$* — notice that $Q$ always cancels out, leaving $C$ purely in terms of geometry and $epsilon_0$!
  ]
)

#pagebreak()
// ============================================================================
// PAGE 2: THE MASTER CAPACITANCE SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Capacitance Setup Decision Matrix", "How to lock in the conserved quantity and right energy formula in the first 30 seconds.")

#text(size: 9.2pt)[
  Nearly every multi-part capacitor FRQ tests whether you recognize which physical quantity stays constant during a mechanical change (pulling plates apart or sliding in a dielectric). Use this decision matrix first:
]
#v(4pt)

#table(
  columns: (1.7fr, 1.5fr, 2.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Physical Condition],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Held Constant],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Best Energy Formula & Scaling Rules],
  ),

  [*Connected to a Battery* (Ideal EMF $V_0$)],
  [Voltage $Delta V = V_0$],
  [Use $U = 1/2 C V_0^2$. Charge adjusts via $Q = C V_0$; for parallel plates, $E = V_0 / d$ depends *only* on plate spacing $d$ (unchanged by dielectric insertion!).],

  [*Disconnected / Isolated* (Charged then unplugged)],
  [Charge $Q = Q_0$],
  [Use $U = Q_0^2 / (2 C)$. Voltage adjusts via $Delta V = Q_0 / C$; inserting a dielectric $kappa$ divides $Delta V$, $E$, and $U$ all by factor $kappa$.],

  [*Capacitors in Series* (Single unbranched path)],
  [Charge $Q_1 = Q_2 = Q_"eq"$],
  [$1 / C_"eq" = 1 / C_1 + 1 / C_2 + dots$ and $Delta V_"tot" = Delta V_1 + Delta V_2$. Smaller capacitance holds *larger* voltage ($Delta V prop 1 / C$).],

  [*Capacitors in Parallel* (Shared top & bottom nodes)],
  [Voltage $Delta V_1 = Delta V_2 = Delta V$],
  [$C_"eq" = C_1 + C_2 + dots$ and $Q_"tot" = Q_1 + Q_2$. Larger capacitance holds *more* charge ($Q prop C$).],

  [*Charged Capacitors Reconnected Together* (No battery)],
  [Total Charge $Q_1 + Q_2 = Q_"tot"$],
  [Charge redistributes until voltages equalize ($V_1' = V_2' arrow.r.double Q_1' / C_1 = Q_2' / C_2$); total stored energy $U_"final" < U_"initial"$ (dissipated in wires).]
)

#v(8pt)

#callout(
  "Why Battery-Connected vs. Disconnected Reverses the Sign of Delta U",
  [
    Suppose you insert a dielectric slab ($kappa > 1$, so $C_"new" = kappa C_0 > C_0$):
    - *If Isolated ($Q = Q_0$ fixed):* $U_"new" = Q_0^2 / (2 kappa C_0) = U_0 / kappa < U_0$. Stored energy *decreases* because the fringe field pulls the dielectric inward ($W_"ext" < 0$).
    - *If Battery-Connected ($Delta V = V_0$ fixed):* $U_"new" = 1/2 (kappa C_0) V_0^2 = kappa U_0 > U_0$. Stored energy *increases* because the battery pumps extra charge $Delta Q = (kappa - 1) C_0 V_0$ onto the plates!
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()

// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 10 Hidden-Clue Word-Problem Translations", "Convert College Board capacitor, dielectric, and energy phrasing into exact equations.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Neglect edge effects / fringing fields"*], [Treat electric field between parallel plates as strictly uniform ($E = sigma / epsilon_0$) inside and zero outside.],

  [*"Dielectric slab of constant $kappa$ fills the gap"*], [Replace $epsilon_0 arrow.r kappa epsilon_0$ everywhere; capacitance multiplies by $kappa$ ($C = kappa C_0$).],

  [*"Dielectric fills left half of plate area ($A/2$)"*], [Split into two capacitors in *parallel* (same $Delta V$, areas $A/2$): $C_"eq" = C_"air"(A/2) + C_"diel"(A/2)$.],

  [*"Dielectric fills top half of plate gap ($d/2$)"*], [Split into two capacitors in *series* (same $Q$, thicknesses $d/2$): $1 / C_"eq" = 1 / C_"air"(d/2) + 1 / C_"diel"(d/2)$.],

  [*"Thin conducting metal slab inserted between plates"*], [Inside metal $E = 0$, reducing effective air gap from $d$ to $d - t$ ($C = epsilon_0 A / (d - t)$); equivalent to $kappa arrow.r infinity$.],

  [*"Electrostatic energy density at point $P$"*], [$u_E = 1/2 kappa epsilon_0 E^2$ (in $"J/m"^3$); integrate $U = integral u_E d V$ over the volume containing the field.],

  [*"Induced bound charge on dielectric surface"*], [$sigma_"ind" = sigma_"free" (1 - 1 / kappa)$ and $Q_"ind" = Q_"free" (1 - 1 / kappa)$ (always smaller than free plate charge!).],

  [*"Force required to pull plates apart slowly"*], [Use virtual work $F_"ext" = +d U / d x$ (when $Q$ is constant) or $F_"ext" = -d U / d x + V_0 (d Q / d x)$ (when $V_0$ is constant).],

  [*"Dielectric breakdown occurs at field $E_"max"$"*], [Maximum safe operating voltage is $Delta V_"max" = E_"max" d$ (for uniform parallel plates).],

  [*"Isolated spherical conductor of radius $R$"*], [Second conductor is at $r = infinity$ ($V(infinity) = 0$): $C = Q / V(R) = Q / (k Q / R) = 4 pi epsilon_0 R$.]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: CAPACITANCE GEOMETRY DERIVATIONS
// ============================================================================
#section-banner("SECTION 1 • PART A", "First-Principles Capacitance Derivations (C = Q / Delta V)", "Executing the 3-step Gauss + Path Integral proof for all three AP E&M geometries.")

#text(size: 9.3pt)[
  Capacitance $C$ is defined as the ratio of charge magnitude $Q$ on either conductor to the potential difference magnitude $Delta V$ between them ($C = Q / Delta V$, measured in *Farads*: $1 "F" = 1 "C/V"$). It depends *strictly on geometry and dielectric material*, never on $Q$ or $Delta V$.
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 1.1: Parallel-Plate Capacitor (Plate Area $A$, Separation $d$)]
    #v(3pt)
    1. *Field in gap (Gauss pillbox):* With $+Q$ and $-Q$ on the plates ($sigma = Q / A$), $E = sigma / epsilon_0 = Q / (epsilon_0 A)$ uniform across the gap.
    2. *Potential difference:* $Delta V = integral_0^d E d x = E d = (Q d) / (epsilon_0 A)$.
    3. *Capacitance ratio:*
       $ C_"parallel" = Q / (Delta V) = Q / ((Q d) / (epsilon_0 A)) = boxed((epsilon_0 A) / d) $
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 1.2: Coaxial Cylindrical Capacitor (Length $L$, Inner Radius $a$, Outer Radius $b$)]
    #v(3pt)
    1. *Field in annular gap ($a < r < b$):* Cylindrical Gaussian surface of radius $r$ and length $L$ gives $E (2 pi r L) = Q / epsilon_0 arrow.r.double E(r) = Q / (2 pi epsilon_0 L r)$.
    2. *Potential difference:* Integrate radially from outer plate ($r = b$) to inner plate ($r = a$):
       $ Delta V = V(a) - V(b) = -integral_b^a Q / (2 pi epsilon_0 L r) d r = Q / (2 pi epsilon_0 L) ln(b / a) $
    3. *Capacitance & capacitance per unit length:*
       $ C_"cyl" = Q / (Delta V) = boxed((2 pi epsilon_0 L) / ln(b / a)), quad quad C / L = boxed((2 pi epsilon_0) / ln(b / a)) $
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 1.3: Concentric Spherical Capacitor (Inner Radius $a$, Outer Radius $b$)]
    #v(3pt)
    1. *Field in spherical gap ($a < r < b$):* Spherical Gaussian surface gives $E (4 pi r^2) = Q / epsilon_0 arrow.r.double E(r) = Q / (4 pi epsilon_0 r^2)$.
    2. *Potential difference:*
       $ Delta V = -integral_b^a Q / (4 pi epsilon_0 r^2) d r = Q / (4 pi epsilon_0) (1 / a - 1 / b) = (Q (b - a)) / (4 pi epsilon_0 a b) $
    3. *Capacitance ratio:*
       $ C_"sph" = Q / (Delta V) = boxed(4 pi epsilon_0 ((a b) / (b - a))) quad ("as " b arrow.r infinity, C arrow.r 4 pi epsilon_0 a) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: SERIES & PARALLEL CAPACITOR NETWORKS
// ============================================================================
#section-banner("SECTION 1 • PART B", "Series, Parallel & Multi-Branch Capacitor Networks", "Step-by-step circuit reduction, charge splitting, and voltage division.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Series Combination (Shared Charge $Q$)]
        #v(3pt)
        - Top plate of $C_1$ gets $+Q$, bottom plate gets $-Q$, inducing $+Q$ on top plate of $C_2$ and $-Q$ on bottom plate:
          $ Q_1 = Q_2 = Q_"total" $
        - Voltages add across the chain:
          $ Delta V_"total" = Delta V_1 + Delta V_2 = Q / C_1 + Q / C_2 $
        - Equivalent capacitance ($C_"eq"$ is *smaller* than the smallest individual capacitor):
          $ 1 / C_"eq" = sum_(i=1)^N 1 / C_i quad ("2-cap shortcut: " C_"eq" = (C_1 C_2) / (C_1 + C_2)) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Parallel Combination (Shared Voltage $Delta V$)]
        #v(3pt)
        - All top plates connect directly to the same node and all bottom plates to the same return node:
          $ Delta V_1 = Delta V_2 = Delta V_"total" $
        - Total charge stored on the upper node equals the sum of individual charges:
          $ Q_"total" = Q_1 + Q_2 = C_1 Delta V + C_2 Delta V $
        - Equivalent capacitance ($C_"eq"$ is *larger* than the largest individual capacitor):
          $ C_"eq" = sum_(i=1)^N C_i $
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.4: Ladder Network Reduction & Individual Charge/Voltage Breakdown]
    #v(3pt)
    *Problem:* A $24 "V"$ battery is connected across a network where $C_1 = 6.0 mu"F"$ is in series with a parallel branch containing $C_2 = 2.0 mu"F"$ and $C_3 = 4.0 mu"F"$. Find *(a)* $C_"eq"$, *(b)* the charge $Q_i$ and voltage $Delta V_i$ on every capacitor, and *(c)* the total energy stored.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) Reduce inside-out:* Parallel branch $C_(23) = C_2 + C_3 = 2.0 + 4.0 = 6.0 mu"F"$. Now $C_1 = 6.0 mu"F"$ is in series with $C_(23) = 6.0 mu"F"$:
      $ 1 / C_"eq" = 1 / 6.0 + 1 / 6.0 = 2 / 6.0 arrow.r.double boxed(C_"eq" = 3.0 mu"F") $
    - *(b) Expand outside-in:*
      - Total charge supplied by battery: $Q_"tot" = C_"eq" V_0 = (3.0 mu"F")(24 "V") = 72 mu"C"$.
      - Since $C_1$ is in series with the battery: $boxed(Q_1 = 72 mu"C")$ and $boxed(Delta V_1 = (72 mu"C") / (6.0 mu"F") = 12 "V")$.
      - Remaining voltage across parallel branch: $boxed(Delta V_2 = Delta V_3 = 24 "V" - 12 "V" = 12 "V")$.
      - Individual charges: $boxed(Q_2 = (2.0 mu"F")(12 "V") = 24 mu"C")$ and $boxed(Q_3 = (4.0 mu"F")(12 "V") = 48 mu"C")$ ($24 + 48 = 72 mu"C"$ check!).
    - *(c) Total stored energy:* $U_"tot" = 1/2 C_"eq" V_0^2 = 1/2 (3.0 times 10^(-6))(24)^2 = boxed(8.64 times 10^(-4) "J")$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: STORED ELECTROSTATIC ENERGY & FIELD ENERGY DENSITY
// ============================================================================
#section-banner("SECTION 2 • PART A", "Stored Electrostatic Energy U_C & Field Energy Density u_E", "Deriving U = Q^2 / (2 C) by integration and locating energy inside the electric field.")

#text(size: 9.3pt)[
  *1. Charging Work Integral:*
  Transferring a small charge increment $d q$ across instantaneous plate voltage $Delta V(q) = q / C$ requires differential work $d W = Delta V(q) d q = (q / C) d q$. Integrating from $q = 0$ to $q = Q$:
  $ U_C = integral_0^Q q / C d q = boxed(Q^2 / (2 C) = 1/2 Q Delta V = 1/2 C Delta V^2) $

  *2. Volumetric Electric Field Energy Density ($u_E$):*
  Substituting $C = (kappa epsilon_0 A) / d$ and $Delta V = E d$ into $U_C = 1/2 C Delta V^2$ for a parallel-plate capacitor of gap volume $V_"vol" = A d$:
  $ U_C = 1/2 ((kappa epsilon_0 A) / d) (E d)^2 = (1/2 kappa epsilon_0 E^2) (A d) arrow.r.double u_E = U_C / V_"vol" = boxed(1/2 kappa epsilon_0 E^2) quad ("in J/m"^3) $
  *Universal Field Law:* For *any* non-uniform electric field $E(r)$, total stored energy equals the volume integral $U_E = integral 1/2 kappa epsilon_0 E(r)^2 d V$.
]

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Integrating Field Energy Density of a Cylindrical Capacitor]
    #v(3pt)
    *Problem:* A coaxial cylindrical capacitor of length $L$, inner radius $a$, and outer radius $b$ holds $+Q$ on the inner cylinder and $-Q$ on the outer shell (air gap, $kappa = 1$). Between the cylinders ($a < r < b$), the electric field is $E(r) = Q / (2 pi epsilon_0 L r)$. Verify $U_C = Q^2 / (2 C)$ by integrating $u_E = 1/2 epsilon_0 E(r)^2$ over cylindrical shells of volume $d V = 2 pi r L d r$.
    #v(3pt)
    *Step-by-Step Calculus Proof:*
    1. *Set up volume integral from $r = a$ to $r = b$:*
       $ U_E = integral_a^b 1/2 epsilon_0 (Q / (2 pi epsilon_0 L r))^2 (2 pi r L d r) = Q^2 / (4 pi epsilon_0 L) integral_a^b (d r) / r $
    2. *Evaluate definite integral:*
       $ U_E = (Q^2 ln(b / a)) / (4 pi epsilon_0 L) = Q^2 / (2 [(2 pi epsilon_0 L) / ln(b / a)]) = boxed(Q^2 / (2 C_"cyl")) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: DIELECTRICS, POLARIZATION & SPLIT CONFIGURATIONS
// ============================================================================
#section-banner("SECTION 2 • PART B", "Dielectrics, Induced Bound Charge & Split Slab Networks", "Microscopic dipole alignment, Gauss's Law in dielectrics, and series/parallel dielectric splits.")

#text(size: 9.3pt)[
  *1. Microscopic Mechanism & Induced Surface Charge:*
  When an insulating dielectric of *dielectric constant* $kappa > 1$ is placed in an external field $arrow(E)_0$, molecular dipoles align with $arrow(E)_0$, creating an opposing internal polarization field $arrow(E)_"ind"$ that reduces the net field inside the material by factor $kappa$:
  $ E_"net" = E_0 - E_"ind" = E_0 / kappa arrow.r.double sigma_"ind" = sigma_"free" (1 - 1 / kappa), quad Q_"ind" = Q_"free" (1 - 1 / kappa) $

  *2. Gauss's Law With Dielectrics:*
  Replace $epsilon_0$ with $kappa epsilon_0$ (or include both free and bound charges):
  $ integral.cont kappa arrow(E) dot d arrow(A) = Q_"free, enc" / epsilon_0 $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Side-by-Side Split (Parallel Dielectrics)]
        #v(3pt)
        Left half (area $A_1$) filled with $kappa_1$, right half (area $A_2$) filled with $kappa_2$ across full gap $d$:
        - Both halves share the *exact same voltage* $Delta V$:
          $ C_"eq" = C_1 + C_2 = (kappa_1 epsilon_0 A_1) / d + (kappa_2 epsilon_0 A_2) / d $
        - For equal halves ($A_1 = A_2 = A / 2$):
          $ C_"eq" = boxed((epsilon_0 A) / d ((kappa_1 + kappa_2) / 2)) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Stacked Layer Split (Series Dielectrics)]
        #v(3pt)
        Top layer (thickness $d_1$, $kappa_1$) stacked above bottom layer (thickness $d_2$, $kappa_2$) across full area $A$:
        - Both layers carry the *exact same free charge* $Q$:
          $ 1 / C_"eq" = 1 / C_1 + 1 / C_2 = d_1 / (kappa_1 epsilon_0 A) + d_2 / (kappa_2 epsilon_0 A) $
        - For equal halves ($d_1 = d_2 = d / 2$):
          $ C_"eq" = boxed((epsilon_0 A) / d ((2 kappa_1 kappa_2) / (kappa_1 + kappa_2))) $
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Dielectric Insertion While Isolated vs. Connected]
    #v(3pt)
    *Problem:* An air-filled parallel-plate capacitor ($C_0 = 4.0 mu"F"$, spacing $d = 2.0 "mm"$) is charged by a $100 "V"$ battery. A dielectric slab ($kappa = 5.0$) is then slid in to fill the gap completely. Compare the final charge $Q_f$, voltage $Delta V_f$, electric field $E_f$, and stored energy $U_f$ if:
    - *Case A (Battery Disconnected First — $Q_0 = C_0 V_0 = 400 mu"C"$ Fixed):*
      $ C_f = 5.0 (4.0 mu"F") = 20 mu"F", quad Q_f = boxed(400 mu"C"), quad Delta V_f = 400 / 20 = boxed(20 "V") $
      $ E_f = (20 "V") / (0.0020 "m") = boxed(1.0 times 10^4 "V/m"), quad U_f = Q_0^2 / (2 C_f) = (400 times 10^(-6))^2 / (2 (20 times 10^(-6))) = boxed(4.0 times 10^(-3) "J") $
    - *Case B (Battery Remains Connected — $Delta V_0 = 100 "V"$ Fixed):*
      $ C_f = boxed(20 mu"F"), quad Delta V_f = boxed(100 "V"), quad Q_f = (20 mu"F")(100 "V") = boxed(2000 mu"C") $
      $ E_f = (100 "V") / (0.0020 "m") = boxed(5.0 times 10^4 "V/m"), quad U_f = 1/2 C_f V_0^2 = 1/2 (20 times 10^(-6))(100)^2 = boxed(0.10 "J") $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 8: TOP 7 UNIT 10 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 10 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency capacitor, dielectric, and energy mistakes before May.")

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
  [Assuming $C$ depends on $Q$ or $Delta V$ because $C = Q / Delta V$],
  [Doubling $Delta V$ doubles $Q$, leaving the ratio $C = Q / Delta V$ unchanged.],
  [Capacitance depends *only* on geometry ($A, d, a, b, L$) and dielectric $kappa$.],

  [*2*],
  [Using $U = 1/2 C V^2$ when a battery is *disconnected*],
  [When isolated, $V$ changes while $Q$ stays fixed—hiding the true scaling of $U$.],
  [Use $U = Q^2 / (2 C)$ when isolated ($Q$ fixed) and $U = 1/2 C V^2$ when connected ($V$ fixed).],

  [*3*],
  [Assuming electric field $E$ drops by $kappa$ when a battery *stays connected*],
  [With $Delta V = V_0$ fixed, $E = V_0 / d$ stays unchanged; the battery adds extra charge instead.],
  [$E$ drops by $kappa$ *only* when isolated ($Q$ fixed); with battery connected, $E = V_0 / d$.],

  [*4*],
  [Adding series capacitances directly ($C_"eq" = C_1 + C_2$)],
  [Confuses resistor rules with capacitor rules; series capacitors *reduce* total capacitance.],
  [Series capacitors add reciprocally ($1 / C_"eq" = 1 / C_1 + 1 / C_2$); parallel add directly.],

  [*5*],
  [Treating a *layered* dielectric slab ($d/2$ thick) as parallel instead of series],
  [Stacking layers along the field direction forces equal flux/charge through both layers.],
  [Layered thickness splits ($d_1, d_2$) are in *series*; side-by-side area splits ($A_1, A_2$) are in *parallel*.],

  [*6*],
  [Setting induced dielectric charge equal to free charge ($Q_"ind" = Q_"free"$)],
  [That holds *only* for a metallic conductor ($kappa arrow.r infinity$), never an insulator.],
  [Use $Q_"ind" = Q_"free" (1 - 1 / kappa) < Q_"free"$.],

  [*7*],
  [Using $E = sigma / (2 epsilon_0)$ instead of $E = sigma / epsilon_0$ inside a capacitor],
    [Both $+sigma$ and $-sigma$ plates contribute $sigma / (2 epsilon_0)$ in the *same* direction between plates.],
  [Inside a parallel-plate capacitor gap, fields add to $E = sigma / epsilon_0$.]
)

#v(8pt)
#callout(
  "Unit 10 Pre-Exam Diagnostic Checklist",
  [
    - *[ ] Battery State Identified First:* Circle *CONNECTED ($Delta V = "const"$)* or *DISCONNECTED ($Q = "const"$)* before writing any energy or field scaling equation.
    - *[ ] Split-Slab Orientation Checked:* Side-by-side area split = *Parallel*; stacked thickness split = *Series*.
    - *[ ] Limit Check:* Verify $kappa = 1$ reduces your dielectric capacitance formula back to the vacuum formula $C_0$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TIMED AP FREE-RESPONSE QUESTION 1 (CYLINDRICAL DIELECTRIC CAPACITOR)
// ============================================================================
#section-banner("UNIT 10 • FRQ 1", "Coaxial Cylindrical Capacitor With Dual Concentric Dielectrics", "Suggested Time: 15 Minutes • 15 Points • Gauss's Law & Series Cylindrical Shells")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A long coaxial cable of length $L$ consists of an inner solid conducting cylinder of radius $a$ carrying charge $+Q$ and a concentric outer conducting cylindrical shell of inner radius $c$ carrying charge $-Q$. The annular space between $a$ and $c$ is filled with two concentric cylindrical dielectric layers: an inner layer ($a < r < b$) of dielectric constant $kappa_1$, and an outer layer ($b < r < c$) of dielectric constant $kappa_2$. Neglect end effects.

    - *(a)* *(4 pts)* Using Gauss's Law for dielectrics ($integral.cont kappa arrow(E) dot d arrow(A) = Q_"free, enc" / epsilon_0$), derive the electric field magnitude $E(r)$ in both regions: *(i)* $a < r < b$ and *(ii)* $b < r < c$.
    - *(b)* *(4 pts)* Derive an expression for the potential difference $Delta V = V(a) - V(c)$ between the inner and outer conductors.
    - *(c)* *(4 pts)* Derive the total capacitance $C$ of the cable and show that it matches two cylindrical capacitors in *series*.
    - *(d)* *(3 pts)* Calculate the total electrostatic energy $U$ stored in the cable in terms of $Q, L, a, b, c, kappa_1, kappa_2$, and $epsilon_0$.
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
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 2 (SPLIT DIELECTRIC SLAB & FORCE)
// ============================================================================
#section-banner("UNIT 10 • FRQ 2", "Partially Inserted Dielectric Slab & Electrostatic Pulling Force", "Suggested Time: 15 Minutes • 15 Points • Virtual Work & Battery-Connected Scaling")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A parallel-plate capacitor consists of two square conducting plates of side length $L$ separated by small gap $d$. A solid dielectric slab of thickness $d$, width $L$, length $L$, and dielectric constant $kappa$ is inserted partially into the gap by distance $x$ ($0 <= x <= L$).

    - *(a)* *(4 pts)* Treating the partially filled capacitor as two capacitors in parallel, derive the equivalent capacitance $C(x)$ as a function of insertion distance $x$.
    - *(b)* *(4 pts)* Suppose the capacitor is charged to initial charge $Q_0$ and *disconnected* from the battery before the slab is inserted to position $x$. Derive the stored energy $U(x)$ and calculate the magnitude and direction of the electrostatic force $F_"elec"$ exerted on the slab (using $F_"elec" = -d U / d x$).
    - *(c)* *(4 pts)* Suppose instead the capacitor remains *connected* to a constant-voltage battery $V_0$ while the slab is at position $x$. Derive the new stored energy $U_"batt"(x)$ and calculate the charge $Q(x)$ on the plates.
    - *(d)* *(3 pts)* Using energy balance ($d U_"batt" + F_"elec" d x = V_0 d Q$), prove that the electrostatic force $F_"elec"$ pulling the slab inward when connected to $V_0$ equals $+1/2 V_0^2 (d C)/(d x)$.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 3 (CAPACITOR CHARGE REDISTRIBUTION)
// ============================================================================
#section-banner("UNIT 10 • FRQ 3", "Capacitor Switching, Charge Redistribution & Energy Dissipation", "Suggested Time: 15 Minutes • 15 Points • Multi-Switch Circuit Conservation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* An uncharged air-filled parallel-plate capacitor $C_1 = 6.0 mu"F"$ is connected to a $20.0 "V"$ battery via switch $S_1$ (while switch $S_2$ to an uncharged capacitor $C_2 = 3.0 mu"F"$ is open). After $C_1$ is fully charged, $S_1$ is opened, disconnecting the battery.

    - *(a)* *(3 pts)* Calculate the initial charge $Q_0$ and initial stored energy $U_0$ on $C_1$.
    - *(b)* *(4 pts)* Switch $S_2$ is now closed, connecting the positive plate of $C_1$ to the top plate of $C_2$ and the negative plate of $C_1$ to the bottom plate of $C_2$. Calculate the final equilibrium charges $Q_1, Q_2$ and common voltage $Delta V_f$.
    - *(c)* *(4 pts)* Calculate the total final stored energy $U_f$ in the $C_1$-$C_2$ system and explain physically where the missing energy $Delta U = U_f - U_0$ went.
    - *(d)* *(4 pts)* While $S_2$ remains closed (and $S_1$ open), a dielectric slab ($kappa = 4.0$) is inserted completely into $C_2$. Calculate the new common voltage $Delta V_"new"$ and new charges $Q_1', Q_2'$.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 4 (EXPERIMENTAL DIELECTRIC LAB)
// ============================================================================
#section-banner("UNIT 10 • FRQ 4", "Experimental Design: Determining Dielectric Constant kappa", "Suggested Time: 15 Minutes • 15 Points • Lab Procedure & Data Linearization")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A student builds a variable-spacing parallel-plate capacitor using two circular aluminum disks of radius $R = 0.10 "m"$ separated by polycarbonate spacer sheets of known thickness $d$ ($d = 1.0, 2.0, 3.0, 4.0, 5.0 "mm"$), completely filling the gap. Using a digital capacitance meter, the student measures $C$ versus $d$.

    - *(a)* *(3 pts)* Write the theoretical equation relating measured capacitance $C$ to plate radius $R$, dielectric thickness $d$, vacuum permittivity $epsilon_0$, and dielectric constant $kappa$.
    - *(b)* *(4 pts)* Identify what quantities the student should plot on the vertical ($Y$) and horizontal ($X$) axes to produce a straight line whose slope yields $kappa$, and write an explicit formula for the theoretical slope $m_"slope"$.
    - *(c)* *(4 pts)* A best-fit line to the linearized data has slope $m_"slope" = 9.48 times 10^(-13) "F" dot "m"$. Using $R = 0.10 "m"$ and $epsilon_0 = 8.85 times 10^(-12) "C"^2 / ("N" dot "m"^2)$, calculate the experimental dielectric constant $kappa$.
    - *(d)* *(4 pts)* Suppose small air gaps remain between the aluminum plates and the polycarbonate spacers due to surface roughness. Would the experimentally measured value of $kappa$ be *greater than*, *less than*, or *equal to* the true dielectric constant of polycarbonate? Justify using series capacitance principles.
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
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 10 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Gauss's Law ($kappa E (2 pi r L) = Q / epsilon_0$): *(i)* $E(a < r < b) = boxed(Q / (2 pi kappa_1 epsilon_0 L r))$ *(2 pts)*; *(ii)* $E(b < r < c) = boxed(Q / (2 pi kappa_2 epsilon_0 L r))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Integrating across both layers: $Delta V = integral_a^b E_1 d r + integral_b^c E_2 d r = boxed((Q / (2 pi epsilon_0 L)) [ln(b/a)/kappa_1 + ln(c/b)/kappa_2])$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $C = Q / Delta V = boxed((2 pi epsilon_0 L) / [ln(b/a)/kappa_1 + ln(c/b)/kappa_2])$, which matches $1/C = 1/C_1 + 1/C_2$ for two series cylindrical shells. *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Stored energy: $U = Q^2 / (2 C) = boxed((Q^2 / (4 pi epsilon_0 L)) [ln(b/a)/kappa_1 + ln(c/b)/kappa_2])$ *(3 pts)*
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
    - Parallel sum ($A_"diel" = L x$, $A_"air" = L(L - x)$): $C(x) = (kappa epsilon_0 L x)/d + (epsilon_0 L (L - x))/d = boxed((epsilon_0 L / d)[L + (kappa - 1)x])$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Isolated energy $U(x) = Q_0^2 / (2 C(x))$ *(2 pts)*; force $F_"elec" = -d U / d x = +(Q_0^2 / (2 C(x)^2)) (d C / d x) = boxed(+(Q_0^2 d (kappa - 1)) / (2 epsilon_0 L [L + (kappa - 1)x]^2))$ (pulled *inward* toward $+x$). *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Connected energy $U_"batt"(x) = boxed(1/2 C(x) V_0^2)$ *(2 pts)*; plate charge $Q(x) = C(x) V_0 = boxed((epsilon_0 L V_0 / d)[L + (kappa - 1)x])$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Substituting $d U_"batt" = 1/2 V_0^2 d C$ and $V_0 d Q = V_0^2 d C$ into $F_"elec" d x = V_0 d Q - d U_"batt"$ yields $F_"elec" d x = 1/2 V_0^2 d C arrow.r.double boxed(F_"elec" = +1/2 V_0^2 (d C / d x))$. *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 11
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 10 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - $Q_0 = C_1 V_0 = (6.0 mu"F")(20.0 "V") = boxed(120 mu"C")$ *(1.5 pts)*; $U_0 = 1/2 C_1 V_0^2 = 1/2 (6.0 times 10^(-6))(20.0)^2 = boxed(1.20 times 10^(-3) "J")$ *(1.5 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Parallel $C_"eq" = 6.0 + 3.0 = 9.0 mu"F" arrow.r.double Delta V_f = Q_0 / C_"eq" = 120 / 9.0 = boxed(13.3 "V")$ *(2 pts)*; $Q_1 = (6.0)(13.33) = boxed(80.0 mu"C")$, $Q_2 = (3.0)(13.33) = boxed(40.0 mu"C")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $U_f = Q_0^2 / (2 C_"eq") = (120 times 10^(-6))^2 / (2 (9.0 times 10^(-6))) = boxed(8.00 times 10^(-4) "J")$ *(2 pts)*; the missing $4.00 times 10^(-4) "J"$ was dissipated as *thermal energy (Joule heating) in the connecting wires* and electromagnetic radiation during transient current flow. *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - New $C_2' = 4.0 (3.0 mu"F") = 12.0 mu"F" arrow.r.double C_"eq"' = 6.0 + 12.0 = 18.0 mu"F"$; $Delta V_"new" = 120 / 18.0 = boxed(6.67 "V")$ *(2 pts)*; $Q_1' = (6.0)(6.67) = boxed(40.0 mu"C")$, $Q_2' = (12.0)(6.67) = boxed(80.0 mu"C")$ *(2 pts)*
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
- Substituting disk area $A = pi R^2$: $C = boxed((kappa epsilon_0 pi R^2) / d)$ (3 pts)
],
[3 pts],
[(b)],
[
- Plot $Y = C$ versus $X = 1 / d$ (or $Y = 1 / C$ vs. $X = d$) (2 pts); for $C$ vs. $1/d$, theoretical slope is $m_"slope" = boxed(kappa epsilon_0 pi R^2)$ (2 pts)
],
[4 pts],
[(c)],
[
- $kappa = m_"slope" / (epsilon_0 pi R^2) = (9.48 times 10^(-13)) / ((8.85 times 10^(-12)) pi (0.10)^2) = (9.48 times 10^(-13)) / (2.780 times 10^(-13)) = boxed(3.41)$ (4 pts)
],
[4 pts],
[(d)],
[
- Less than the true value (1 pt). An air gap ($kappa_"air" = 1$) acts as a second capacitor in series with the dielectric ($1 / C_"meas" = 1 / C_"diel" + 1 / C_"air"$), lowering $C_"meas"$ and thus lowering the measured slope and calculated $kappa$ (3 pts).
],
[4 pts]
)
#v(6pt)
#callout(
"Unit 10 Complete (60 Rubric Points) • Bridge to Unit 11: Electric Circuits & RC Differential Equations",
[
In Unit 10, you mastered static charge storage and equilibrium capacitor networks. In Unit 11: Electric Circuits, we set charges in steady and transient motion—combining Ohm's Law, Kirchhoff's Loop/Junction Rules, internal battery resistance, and first-order RC charging/discharging differential equations ($q(t) = C epsilon (1 - e^(-t / (R C)))$)!
]
)