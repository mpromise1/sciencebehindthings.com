// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — MASTER COVER & SURVIVAL KIT
// File: 00_EM_Master_Cover_And_Survival_Kit.typ
// Chunk 1A (Pages 1–3): Master Vault Cover & 2-Page Tear-Out Formula Sheets
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.55in, bottom: 0.55in, left: 0.62in, right: 0.62in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Master Reference* #h(1fr) *Science Behind Things*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9.2pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.52em, justify: false)
#set block(spacing: 6pt)

#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")

#let section-banner(tag, title, subtitle) = {
  block(
    width: 100%,
    fill: primary-navy,
    inset: (x: 12pt, y: 7.5pt),
    radius: 4pt,
    breakable: false,
    [
      #text(font: "Inter", fill: rgb("#FBBF24"), size: 8.5pt, weight: "bold", tracking: 0.8pt)[#tag]
      #v(-2pt)
      #text(font: "Inter", fill: white, size: 12.5pt, weight: "bold")[#title]
      #if subtitle != "" [
        #v(-2pt)
        #text(fill: rgb("#E2E8F0"), size: 8.2pt)[#subtitle]
      ]
    ]
  )
  v(4pt)
}

// ============================================================================
// PAGE 1: MASTER VAULT COVER PAGE (UNITS 08–14)
// ============================================================================
#v(1.0em)
#text(font: "Inter", weight: "bold", size: 10.5pt, fill: accent-gold, tracking: 1.8pt)[
  SCIENCE BEHIND THINGS  |  COMPLETE 7-UNIT CURRICULUM VAULT
]
#v(0.3em)
#text(font: "Inter", weight: "black", size: 30pt, fill: primary-navy, hyphenate: false)[
  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "New Computer Modern", style: "italic", size: 13pt, fill: rgb("#475569"))[
  The First-Principles Calculus Mastery System: Units 08–14, Tear-Out Formula Sheets & 28 Graded FRQs
]
#v(0.7em)
#line(length: 100%, stroke: 1.8pt + primary-navy)
#v(1.0em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[
      #text(size: 18pt, weight: "bold", fill: accent-gold)[7 Units] \
      #text(size: 8.5pt, weight: "bold", fill: primary-navy)[100% AP CED Aligned] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#475569"))[Gauss, Potential, Capacitors, Circuits, Biot-Savart, Faraday & Maxwell]
    ])
  ],
  [
    #block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[
      #text(size: 18pt, weight: "bold", fill: accent-gold)[28 FRQs] \
      #text(size: 8.5pt, weight: "bold", fill: primary-navy)[420 Rubric Points] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#475569"))[Timed 15-minute workspaces + official-style AP grading keys]
    ])
  ],
  [
    #block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[
      #text(size: 18pt, weight: "bold", fill: accent-gold)[Calculus] \
      #text(size: 8.5pt, weight: "bold", fill: primary-navy)[First-Principles Proofs] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#475569"))[Step-by-step derivations, decision matrices & score-killer fixes]
    ])
  ]
)

#v(1.0em)
#table(
  columns: (1.1fr, 3.6fr, 1.3fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Unit],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Curriculum Title & Core Calculus Derivations],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exam Weight],
  ),
  [*Unit 08*], [*Electric Charges, Fields & Gauss's Law:* Coulomb integrals (rods, rings, disks) & spherical/cylindrical Gauss proofs.], [*18–23%*],
  [*Unit 09*], [*Electric Potential & Potential Energy:* Scalar potential superposition, line integrals of $arrow(E)$, & gradient extraction $E_x = -partial V / partial x$.], [*14–17%*],
  [*Unit 10*], [*Conductors, Capacitors & Dielectrics:* Geometry capacitance proofs ($C = Q / Delta V$), energy density $u_E$, & split dielectrics.], [*14–17%*],
  [*Unit 11*], [*Electric Circuits & RC Differential Equations:* Resistivity integrals, Kirchhoff multi-loop networks, & RC charging/discharging ODEs.], [*17–23%*],
  [*Unit 12*], [*Magnetic Fields, Biot-Savart & Ampere's Law:* Lorentz cross products, cyclotron orbits, Biot-Savart integrals, & Ampere symmetry proofs.], [*17–23%*],
  [*Unit 13*], [*Electromagnetic Induction & Inductors:* Faraday's Law, Lenz's Law, sliding-rail motional EMF ODEs, & RL growth/decay transients.], [*14–20%*],
  [*Unit 14*], [*LC/RLC Oscillations & Maxwell's Equations:* Second-order harmonic ODEs ($omega_0 = 1 / sqrt(L C)$), displacement current $I_D$, & EM waves.], [*Capstone*]
)

#v(1fr)
#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 3.5pt + accent-gold, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
  inset: 9pt,
  radius: (right: 4pt),
  [
    *How to Use This Vault for a Guaranteed 5 on the AP Physics C: E&M Exam:* \
    1. Study each unit's *Setup Decision Matrix* and *Top 10 Hidden-Clue Translations* before memorizing formulas. \
    2. Complete all 4 timed 15-minute FRQs per unit under strict exam conditions, then self-grade point-by-point using the Reader Rubrics.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 2: TEAR-OUT E&M MASTER FORMULA SHEET — PART 1 (ELECTROSTATICS & CAPACITORS)
// ============================================================================
#section-banner("TEAR-OUT FORMULA SHEET • PART 1", "Electrostatics, Gauss's Law, Electric Potential & Capacitors", "Complete AP Physics C: E&M equation reference for Units 08, 09, and 10.")

#table(
  columns: (1.5fr, 2.2fr, 2.3fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Topic],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Core Equation],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Key Conditions & Units],
  ),

  [*Fundamental Constants*],
  [$epsilon_0 = 8.85 times 10^(-12) "C"^2 / ("N" dot "m"^2)$ \ $k = 1 / (4 pi epsilon_0) = 8.99 times 10^9 "N" dot "m"^2 / "C"^2$],
  [Elementary charge $e = 1.60 times 10^(-19) "C"$ \ $1 "eV" = 1.60 times 10^(-19) "J"$],

  [*Coulomb's Law & Field*],
  [$arrow(F)_e = q arrow(E) = (k q_1 q_2) / r^2 hat(r)$ \ $arrow(E) = integral (k d q) / r^2 hat(r)$],
  [Linear: $d q = lambda d l$; Surface: $d q = sigma d A$; Volume: $d q = rho d V$],

  [*Common Field Results*],
  [Ring axis: $E_x = (k Q x) / (x^2 + a^2)^(3/2)$ \ Disk axis: $E_x = (sigma / (2 epsilon_0))(1 - x / sqrt(x^2 + R^2))$],
  [Infinite line: $E = lambda / (2 pi epsilon_0 r)$ \ Infinite sheet: $E = sigma / (2 epsilon_0)$],

  [*Gauss's Law*],
  [$Phi_E = integral.cont arrow(E) dot d arrow(A) = Q_"enc" / epsilon_0$],
  [Uniform sphere ($r < R$): $E = (k Q r) / R^3$ \ Conductor surface: $E = sigma / epsilon_0$, $E_"metal" = 0$],

  [*Potential & Energy*],
  [$Delta V = V_B - V_A = -integral_A^B arrow(E) dot d arrow(r)$ \ $V = sum (k q_i) / r_i = integral (k d q) / r$],
  [$U_e = q V = (k q_1 q_2) / r$; $U_"sys" = sum_(i < j) (k q_i q_j) / r_(i j)$ \ $E_x = -(partial V)/(partial x), E_y = -(partial V)/(partial y), E_z = -(partial V)/(partial z)$],

  [*Capacitance Geometries*],
  [Parallel plate: $C = (kappa epsilon_0 A) / d$ \ Coaxial cylinder: $C = (2 pi kappa epsilon_0 L) / ln(b / a)$],
  [Spherical shell: $C = 4 pi kappa epsilon_0 ((a b) / (b - a))$ \ Isolated sphere: $C = 4 pi epsilon_0 R$],

  [*Capacitor Networks & Energy*],
  [Series: $1 / C_"eq" = sum 1 / C_i$ (same $Q$) \ Parallel: $C_"eq" = sum C_i$ (same $Delta V$)],
  [$U_C = Q^2 / (2 C) = 1/2 Q Delta V = 1/2 C Delta V^2$ \ Field energy density: $u_E = 1/2 kappa epsilon_0 E^2$]
)

#pagebreak()

// ============================================================================
// PAGE 3: TEAR-OUT E&M MASTER FORMULA SHEET — PART 2 (CIRCUITS, MAGNETISM & MAXWELL)
// ============================================================================
#section-banner("TEAR-OUT FORMULA SHEET • PART 2", "Circuits, Magnetostatics, Induction & Maxwell's Equations", "Complete AP Physics C: E&M equation reference for Units 11, 12, 13, and 14.")

#table(
  columns: (1.5fr, 2.2fr, 2.3fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Topic],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Core Equation],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Key Conditions & Units],
  ),

  [*Current, Ohm & Power*],
  [$I = (d q)/(d t) = n q v_d A$, $arrow(J) = sigma arrow(E) = arrow(E) / rho$ \ $R = integral_0^L (rho(x) d x) / A(x)$],
  [Terminal voltage: $Delta V_"term" = epsilon - I r$ \ Power: $P = I Delta V = I^2 R = (Delta V)^2 / R$],

  [*RC Circuit Transients*],
  [Charging: $q(t) = C epsilon (1 - e^(-t / (R C)))$ \ Discharging: $q(t) = Q_0 e^(-t / (R C))$],
  [Time constant: $tau_C = R C$ \ $t = 0^+$ uncharged: short; $t arrow.r infinity$: open],

  [*Lorentz Force & Torque*],
  [$arrow(F)_B = q (arrow(v) times arrow(B))$, $d arrow(F)_B = I (d arrow(l) times arrow(B))$ \ $arrow(tau) = arrow(mu) times arrow(B)$, $arrow(mu) = N I arrow(A)$],
  [Cyclotron radius: $R = (m v) / (|q| B)$ \ Period: $T = (2 pi m) / (|q| B)$ (independent of $v$)],

  [*Biot-Savart & Ampere*],
  [$d arrow(B) = (mu_0 I) / (4 pi) (d arrow(l) times hat(r)) / r^2$ \ $integral.cont arrow(B) dot d arrow(l) = mu_0 I_"enc"$],
  [Wire: $B = (mu_0 I) / (2 pi r)$; Ring axis: $B_x = (mu_0 I a^2) / (2 (x^2 + a^2)^(3/2))$ \ Solenoid: $B = mu_0 n I$; Toroid: $B = (mu_0 N I) / (2 pi r)$],

  [*Faraday & Inductors*],
  [$epsilon = -N (d Phi_B)/(d t)$, $integral.cont arrow(E) dot d arrow(l) = -(d Phi_B)/(d t)$ \ $L = (N Phi_B) / I$, $epsilon_L = -L (d i)/(d t)$],
  [Motional EMF: $|epsilon| = B L v$ \ Inductor energy: $U_L = 1/2 L I^2$, $u_B = B^2 / (2 mu_0)$],

  [*RL & LC/RLC ODEs*],
  [RL growth: $i(t) = (epsilon / R)(1 - e^(-t / tau_L))$ \ LC harmonic: $L (d^2 q)/(d t^2) + q / C = 0$],
  [RL time constant: $tau_L = L / R$ \ LC frequency: $omega_0 = 1 / sqrt(L C)$, $R_"crit" = 2 sqrt(L / C)$],

  [*Maxwell's Equations*],
  [$I_D = epsilon_0 (d Phi_E)/(d t)$ \ $integral.cont arrow(B) dot d arrow(l) = mu_0 I_C + mu_0 epsilon_0 (d Phi_E)/(d t)$],
  [$mu_0 = 4 pi times 10^(-7) "T" dot "m/A"$ \ EM wave speed: $c = 1 / sqrt(mu_0 epsilon_0) = 3.00 times 10^8 "m/s"$]
)

#pagebreak()
// ============================================================================
// PAGE 4: FREE SURVIVAL KIT — TOP 10 AP PHYSICS C: E&M SCORE KILLERS
// ============================================================================
#section-banner("FREE EXAM SURVIVAL KIT", "Top 10 AP Physics C: E&M Score Killers (Units 08–14)", "Eliminate the highest-frequency electrostatics, circuit, magnetism, and induction mistakes.")

#table(
  columns: (0.4fr, 1.8fr, 1.8fr, 2.0fr),
  inset: 5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[\#],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[The Common Mistake],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Why It Fails],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[The First-Principles Fix],
  ),

  [*1*], [Using Gauss's Law for a finite rod, ring, or circular disk], [Edge fringing breaks spherical/cylindrical symmetry.], [Use Coulomb integration $d arrow(E) = (k d q / r^2) hat(r)$ for finite shapes.],
  [*2*], [Assuming $E = 0$ implies $V = 0$ inside a hollow charged shell], [$E$ depends on $-d V / d r$; constant $V = k Q / R != 0$ gives $E = 0$.], [Compute $V(r) = -integral E d r$ across each boundary separately.],
  [*3*], [Using $U = 1/2 C V^2$ when a battery is *disconnected*], [When isolated, $Q$ is fixed while $V$ changes ($U = Q^2 / (2 C)$).], [Circle *CONNECTED ($V$ fixed)* or *ISOLATED ($Q$ fixed)* first.],
  [*4*], [Treating a *layered* dielectric ($d/2$ thick) as parallel], [Stacking along the field forces equal charge through both layers.], [Thickness splits ($d_1, d_2$) = *Series*; area splits ($A_1, A_2$) = *Parallel*.],
  [*5*], [Confusing capacitor vs. inductor behavior at $t = 0^+$], [Uncharged $C$ is a *short* ($V_C = 0$); unenergized $L$ is an *open break* ($I_L = 0$).], [At $t = 0^+$: $C$ = wire, $L$ = break. At $t arrow.r infinity$: $C$ = break, $L$ = wire.],
  [*6*], [Writing RL time constant as $tau = R L$ instead of $tau = L / R$], [$R L$ does not have units of seconds.], [RC time constant: $tau_C = R C$; RL time constant: $tau_L = L / R$.],
  [*7*], [Forgetting to flip the Right-Hand Rule for an *electron* ($q = -e$)], [$arrow(F)_B = q (arrow(v) times arrow(B))$ reverses sign whenever $q < 0$.], [Find $arrow(v) times arrow(B)$ with right hand, then flip $180^degree$ for $e^-$.],
  [*8*], [Using Ampere's Law for a finite wire segment or single ring], [Lack of symmetry means $B$ is not constant along any closed path.], [Use Biot-Savart integration for finite wires, arcs, and single loops.],
  [*9*], [Assuming $arrow(E)_"ind"$ is zero outside a changing solenoid], [$integral.cont arrow(E) dot d arrow(l) = -d Phi_B / d t$ depends on flux *enclosed* inside $r < R$.], [Outside ($r > R$), $E(r) = (R^2 / (2 r)) |d B / d t| != 0$.],
  [*10*], [Confusing $f_0$ (Hz) with $omega_0$ (rad/s) in LC oscillations], [$1 / sqrt(L C)$ yields rad/s, off by factor $2 pi$ from Hz.], [Always divide by $2 pi$: $f_0 = 1 / (2 pi sqrt(L C))$.]
)

#pagebreak()

// ============================================================================
// PAGE 5: FREE SURVIVAL KIT — TIMED 15-MINUTE DIAGNOSTIC E&M FRQ
// ============================================================================
#section-banner("DIAGNOSTIC EXAM FRQ", "Timed 15-Minute AP E&M Synthesis FRQ (15 Points)", "Test your mastery across Gauss's Law, Potential Path Integrals, and Capacitance.")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A concentric spherical capacitor consists of a solid inner conducting sphere of radius $a$ carrying charge $+Q$ and a thin outer conducting spherical shell of radius $b$ ($b > a$) carrying charge $-Q$. The space between $a < r < b$ is filled with a non-uniform dielectric whose dielectric constant varies radially as $kappa(r) = kappa_0 (r / a)$, where $kappa_0 > 1$. Assume $V(infinity) = 0$.

    - *(a)* *(4 pts)* Using Gauss's Law for dielectrics ($integral kappa(r) arrow(E) dot d arrow(A) = Q_"free, enc" / epsilon_0$), derive the electric field magnitude $E(r)$ in the region $a < r < b$.
    - *(b)* *(4 pts)* Using $Delta V = -integral arrow(E) dot d arrow(r)$, derive the potential difference $Delta V = V(a) - V(b)$ between the inner and outer conductors.
    - *(c)* *(4 pts)* Derive the capacitance $C$ of this spherical capacitor and verify that as $kappa_0 = 1$ with constant $kappa$, it matches standard spherical capacitance.
    - *(d)* *(3 pts)* Derive the total electrostatic energy $U$ stored in the capacitor in terms of $Q, a, b, kappa_0$, and $epsilon_0$.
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
      STUDENT CALCULATION WORKSPACE — DIAGNOSTIC E&M FRQ
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 6: DIAGNOSTIC FRQ OFFICIAL-STYLE RUBRIC & VAULT UPGRADE OFFER
// ============================================================================
#section-banner("READER RUBRIC & NEXT STEPS", "Diagnostic FRQ Scoring Rubric & Full Vault Upgrade", "Self-grade your 15-minute diagnostic and unlock all 7 E&M units.")

#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*],
  [
    - Gauss's Law: $kappa_0 (r / a) E(r) (4 pi r^2) = Q / epsilon_0 arrow.r.double E(r) = #box(stroke: 0.75pt, inset: 3pt)[$(Q a) / (4 pi kappa_0 epsilon_0 r^3)$]$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Path integral: $Delta V = -integral_b^a ((Q a) / (4 pi kappa_0 epsilon_0 r^3)) d r = (Q a) / (4 pi kappa_0 epsilon_0) [-1 / (2 r^2)]_b^a = #box(stroke: 0.75pt, inset: 3pt)[$(Q a) / (8 pi kappa_0 epsilon_0) (1 / a^2 - 1 / b^2)$]$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $C = Q / Delta V = #box(stroke: 0.75pt, inset: 3pt)[$(8 pi kappa_0 epsilon_0 a b^2) / (b^2 - a^2)$]$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Stored energy: $U = Q^2 / (2 C) = #box(stroke: 0.75pt, inset: 3pt)[$(Q^2 (b^2 - a^2)) / (16 pi kappa_0 epsilon_0 a b^2)$]$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(12pt)

#block(
  width: 100%,
  fill: primary-navy,
  inset: 14pt,
  radius: 6pt,
  [
    #text(font: "Inter", weight: "bold", size: 10pt, fill: rgb("#FBBF24"), tracking: 1.0pt)[
      UNLOCK ALL 7 UNITS + 28 GRADED FRQs (420 RUBRIC POINTS)
    ]
    #v(4pt)
    #text(font: "Inter", weight: "bold", size: 15pt, fill: white)[
      Ready to Master Every Unit of AP Physics C: E&M?
    ]
    #v(4pt)
    #text(size: 9.2pt, fill: rgb("#E2E8F0"))[
                  Get instant access to all 7 complete calculus-first unit vaults (*Units 08–14*), step-by-step decision matrices, lab linearization guides, and 28 timed AP-style FRQs with full Reader rubrics at #link("https://payhip.com")[*payhip.com*].
    ]
    #v(6pt)
    #text(font: "Inter", weight: "bold", size: 10.5pt, fill: rgb("#38BDF8"))[
      Use VIP Survival Kit Code:  EMVAULT15  for 15% Off Any E&M Vault Tier!
    ]
  ]
)