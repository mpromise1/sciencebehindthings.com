// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — UNIT 14 MASTERY VAULT
// Unit 14: LC/RLC Oscillations & Maxwell's Equations (Capstone Unit)
// Chunk 1A (Pages 1–2): Cover Page & Master LC/RLC & Maxwell Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Unit 14* #h(1fr) *LC/RLC Oscillations & Maxwell's Equations*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 14 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 14 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 14: LC/RLC OSCILLATIONS & MAXWELL'S EQUATIONS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  Capstone Mastery Vault: Harmonic Electromagnetic Oscillators, Displacement Current & Unification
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[Capstone] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Unifies Units 08–13] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Connects Gauss, Faraday, Ampere & 2nd-order ODEs]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[SHM Analogy] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Mass-Spring to LC/RLC] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Exact mapping: L -> m, 1/C -> k, R -> b, q -> x]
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
  UNIT 14 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*LC/RLC & Maxwell Decision Matrix + 10-Phrase Decoder:* Instant mechanical-to-electromagnetic analogy map and displacement current rules.],
  [*Pages 4–5*], [*Section 1 — Ideal LC Oscillations & Energy Conservation:* Deriving $d^2 q / d t^2 + (1 / (L C)) q = 0$, angular frequency $omega_0 = 1 / sqrt(L C)$, and peak current $I_"max" = omega_0 Q_0$.],
  [*Pages 6–8*], [*Section 2 — Damped RLC Circuits & Displacement Current:* Underdamped/critically damped/overdamped ODEs, $I_D = epsilon_0 d Phi_E / d t$, and magnetic field inside a charging capacitor.],
  [*Pages 9–11*], [*Section 3 — All Four Maxwell's Equations & Top 7 Score Killers:* Differential/integral synthesis, electromagnetic wave speed $c = 1 / sqrt(mu_0 epsilon_0)$, and exam traps.],
  [*Pages 12–16*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of capstone derivation and experimental resonance practice + complete grading keys.]
)

#v(1fr)
#callout(
  "The Exact Mechanics-to-Electromagnetism Analogy Map (Instant Intuition)",
  [
    Every LC and RLC circuit equation is mathematically identical to a Mechanics mass-spring-damper system:
    - *Charge $q(t)$* $arrow.l.r.double$ *Position $x(t)$*  |  *Current $i(t) = d q / d t$* $arrow.l.r.double$ *Velocity $v(t) = d x / d t$*
    - *Inductance $L$* $arrow.l.r.double$ *Mass $m$*  |  *Inverse Capacitance $1 / C$* $arrow.l.r.double$ *Spring Constant $k$*  |  *Resistance $R$* $arrow.l.r.double$ *Damping $b$*
    - *Natural Frequency:* $omega_0 = sqrt(1 / (L C))$ ($arrow.l.r.double sqrt(k / m)$)  |  *Energy:* $1/2 L i^2 + q^2 / (2 C)$ ($arrow.l.r.double 1/2 m v^2 + 1/2 k x^2$)
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER LC/RLC & MAXWELL SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master LC/RLC & Maxwell Setup Decision Matrix", "How to select the exact differential equation or Maxwell law in the first 30 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Physical Scenario],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Primary Law],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Equation & Execution Rule],
  ),

  [*Ideal LC Loop ($R = 0$)* (Charged $C$ connected to $L$)],
  [2nd-Order Harmonic ODE + Energy Balance],
  [$L (d^2 q)/(d t^2) + q / C = 0 arrow.r.double q(t) = Q_0 cos(omega_0 t + phi)$, $omega_0 = 1 / sqrt(L C)$, $1/2 L i^2 + q^2 / (2 C) = Q_0^2 / (2 C)$.],

  [*Series RLC Loop ($R > 0$)* (Asks for damping regime or ODE)],
  [Damped 2nd-Order ODE],
  [$L (d^2 q)/(d t^2) + R (d q)/(d t) + q / C = 0$; critical damping occurs at $R_"crit" = 2 sqrt(L / C)$.],

  [*Inside a Charging Parallel-Plate Capacitor Gap* (Asks for $B(r)$)],
  [Ampere-Maxwell Law ($I_C = 0$, $I_D != 0$)],
  [$integral.cont arrow(B) dot d arrow(l) = mu_0 epsilon_0 (d Phi_E)/(d t) arrow.r.double B(r) = (mu_0 I_D r) / (2 pi R^2)$ for $r < R$ (grows linearly with $r$!).],

  [*Outside a Charging Capacitor Gap* ($r >= R$)],
  [Ampere-Maxwell Law ($I_D = I_"wire"$)],
  [Displacement current equals conduction current ($I_D = I$), giving $B(r) = (mu_0 I) / (2 pi r)$.],

  [*Electromagnetic Wave Propagation in Vacuum*],
  [Maxwell Wave Synthesis],
  [$c = 1 / sqrt(mu_0 epsilon_0) = 3.00 times 10^8 "m/s"$, $E_0 / B_0 = c$, and $arrow(E) perp arrow(B) perp arrow(c)$.]
)

#v(8pt)

#callout(
  "Why Maxwell Added Displacement Current (I_D = epsilon_0 d Phi_E / dt)",
  [
        Consider a circular Amperian loop of radius $r$ around a wire charging a capacitor. A flat surface bounded by the loop is pierced by conduction current $I_C$, whereas a cup-shaped surface bulging *between* the capacitor plates has *zero conduction current* ($I_C = 0$) but passes changing electric flux $Phi_E = Q / epsilon_0$! Maxwell resolved this contradiction by defining *displacement current* $I_D = epsilon_0 (d Phi_E)/(d t)$, ensuring $I_C + I_D$ is continuous everywhere.
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 14 Hidden-Clue Word-Problem Translations", "Decode College Board LC oscillation, damping, and Maxwell displacement phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Charged capacitor connected to ideal inductor at $t = 0$"*], [Maximum charge at $t = 0$: $q(t) = Q_0 cos(omega_0 t)$ and $i(t) = -omega_0 Q_0 sin(omega_0 t)$ with $omega_0 = 1 / sqrt(L C)$.],

  [*"Quarter-period ($t = T / 4$) after LC switch closes"*], [Capacitor is completely discharged ($q = 0, U_C = 0$); current reaches maximum ($I_"max" = omega_0 Q_0, U_L = U_"tot"$).],

  [*"Half-period ($t = T / 2$) after LC switch closes"*], [Current is zero ($i = 0$); capacitor is fully recharged with *opposite* polarity ($q = -Q_0$).],

  [*"Instant when electric and magnetic energies are equal ($U_C = U_L$)"*], [$q^2 / (2 C) = 1/2 (Q_0^2 / (2 C)) arrow.r.double |q| = Q_0 / sqrt(2)$ and $|i| = I_"max" / sqrt(2)$ (occurs at $t = T / 8$).],

  [*"LC circuit with BOTH initial charge $Q_0$ and initial current $I_0$"*], [Total conserved energy is $U_"tot" = Q_0^2 / (2 C) + 1/2 L I_0^2$, so peak charge is $Q_"max" = sqrt(Q_0^2 + L C I_0^2)$.],

  [*"Small resistance $R$ added to LC circuit (underdamped)"*], [Amplitude decays exponentially ($Q(t) = Q_0 e^(-(R t) / (2 L))$); damped frequency is $omega_d = sqrt(1 / (L C) - (R / (2 L))^2)$.],

  [*"Critically damped RLC circuit"*], [Fastest return to zero without oscillation: $R_"crit" = 2 sqrt(L / C)$ (discriminant $(R / (2 L))^2 - 1 / (L C) = 0$).],

  [*"Total displacement current between circular capacitor plates"*], [Equals conduction current in the connecting wires ($I_D = epsilon_0 d Phi_E / d t = d Q / d t = I_C$).],

  [*"Magnetic field inside a charging capacitor at radius $r < R$"*], [Only fraction $(r / R)^2$ of displacement current is enclosed: $B(r) = (mu_0 I_D r) / (2 pi R^2)$.],

  [*"Magnetic monopoles do not exist"*], [Gauss's Law for Magnetism: $integral.cont arrow(B) dot d arrow(A) = 0$ (magnetic field lines always form closed loops).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: IDEAL LC OSCILLATIONS & HARMONIC ODE PROOF
// ============================================================================
#section-banner("SECTION 1 • PART A", "Ideal LC Oscillations: Second-Order Differential Equation", "Deriving q(t), i(t), and angular frequency omega_0 = 1 / sqrt(LC) from Kirchhoff's Loop Rule.")

#text(size: 9.3pt)[
  *1. LC Circuit Differential Equation:*
  Consider an ideal inductor $L$ connected directly across a capacitor $C$ ($R = 0$). Applying Kirchhoff's Loop Rule ($V_C + V_L = 0$) with $i = d q / d t$:
  $ q / C + L (d i)/(d t) = 0 arrow.r.double L (d^2 q)/(d t^2) + q / C = 0 arrow.r.double (d^2 q)/(d t^2) + (1 / (L C)) q = 0 $
  This is the exact simple harmonic motion (SHM) differential equation $d^2 x / d t^2 + omega_0^2 x = 0$ with:
  $ omega_0 = boxed(1 / sqrt(L C)), quad f_0 = boxed(1 / (2 pi sqrt(L C))), quad T = boxed(2 pi sqrt(L C)) $

  *2. General Sinusoidal Solutions ($q(0) = Q_0, i(0) = 0$):*
  $ q(t) = Q_0 cos(omega_0 t), quad i(t) = (d q)/(d t) = -omega_0 Q_0 sin(omega_0 t) = -I_"max" sin(omega_0 t) $
  where maximum current is $I_"max" = omega_0 Q_0 = Q_0 / sqrt(L C)$.
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Ideal LC Energy Sloshing & Non-Zero Initial Current]
    #v(3pt)
    *Problem:* A $20.0 mu"F"$ capacitor is charged to $V_0 = 50.0 "V"$ and then connected at $t = 0$ across an ideal $80.0 "mH"$ ($0.0800 "H"$) inductor.
    - *(a)* Calculate the natural oscillation frequency $f_0$ and period $T$.
    - *(b)* Calculate the maximum charge $Q_0$ and maximum current $I_"max"$.
    - *(c)* Find the earliest time $t_1 > 0$ at which the energy stored in the inductor equals *three times* the energy stored in the capacitor ($U_L = 3 U_C$).
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) Angular Frequency & Period:*
      $ omega_0 = 1 / sqrt((0.0800 "H")(20.0 times 10^(-6) "F")) = 1 / sqrt(1.60 times 10^(-6)) = 790.6 "rad/s" $
      $ f_0 = omega_0 / (2 pi) = 790.6 / (2 pi) = boxed(125.8 "Hz"), quad T = 1 / f_0 = boxed(7.95 times 10^(-3) "s" = 7.95 "ms") $
    - *(b) Peak Charge & Peak Current:*
      $ Q_0 = C V_0 = (20.0 times 10^(-6) "F")(50.0 "V") = boxed(1.00 times 10^(-3) "C" = 1.00 "mC") $
      $ I_"max" = omega_0 Q_0 = (790.6 "rad/s")(1.00 times 10^(-3) "C") = boxed(0.791 "A") $
    - *(c) Energy Split ($U_L = 3 U_C$):* Total energy is $U_"tot" = U_C + U_L = U_C + 3 U_C = 4 U_C$, so $U_C = 1/4 U_"tot"$:
      $ q(t_1)^2 / (2 C) = 1/4 (Q_0^2 / (2 C)) arrow.r.double cos(omega_0 t_1) = 1/2 arrow.r.double omega_0 t_1 = pi / 3 "rad" $
      $ t_1 = pi / (3 omega_0) = T / 6 = (7.95 "ms") / 6 = boxed(1.32 "ms") $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 5: SECTION 2 — PART A: DAMPED SERIES RLC DIFFERENTIAL EQUATIONS
// ============================================================================
#section-banner("SECTION 2 • PART A", "Damped Series RLC Circuits: Second-Order ODEs & Regimes", "Analyzing underdamped, critically damped, and overdamped electromagnetic oscillations.")

#text(size: 9.3pt)[
  *1. Series RLC Loop Differential Equation:*
  Adding resistance $R$ to an $L C$ loop introduces Joule heating dissipation ($P_R = i^2 R$), turning Kirchhoff's Loop Rule ($V_L + V_R + V_C = 0$) into a damped harmonic oscillator ODE:
  $ L (d^2 q)/(d t^2) + R (d q)/(d t) + q / C = 0 arrow.r.double (d^2 q)/(d t^2) + (R / L) (d q)/(d t) + (1 / (L C)) q = 0 $
]

#v(4pt)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 8pt,
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.2pt)[1. Underdamped ($R < 2 sqrt(L / C)$)]
        #v(2pt)
        - Oscillates with exponentially decaying envelope:
          $ q(t) = Q_0 e^(-(R t) / (2 L)) cos(omega_d t + phi) $
        - Damped frequency:
          $ omega_d = sqrt(1 / (L C) - (R / (2 L))^2) $
      ]
    )
  ],
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.2pt)[2. Critically Damped ($R = 2 sqrt(L / C)$)]
        #v(2pt)
        - Fastest return to $q = 0$ without crossing zero:
          $ q(t) = (A + B t) e^(-(R t) / (2 L)) $
        - Critical resistance:
          $ R_"crit" = boxed(2 sqrt(L / C)) $
      ]
    )
  ],
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.2pt)[3. Overdamped ($R > 2 sqrt(L / C)$)]
        #v(2pt)
        - Sluggish exponential decay with *zero* oscillations:
          $ q(t) = A_1 e^(r_1 t) + A_2 e^(r_2 t) $
        - Two distinct negative real roots $r_1, r_2 < 0$.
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Lightly Damped RLC Energy Decay & Critical Resistance]
    #v(3pt)
    *Problem:* A series RLC circuit contains $L = 0.25 "H"$, $C = 4.0 mu"F"$, and resistor $R = 5.0 Omega$.
    - *(a)* Calculate the critical resistance $R_"crit"$ and verify that the circuit is underdamped.
    - *(b)* Calculate the damped angular frequency $omega_d$ and compare it to the undamped natural frequency $omega_0$.
    - *(c)* Approximately how long does it take for the stored electromagnetic energy $U(t)$ to drop to $1 / e^2$ ($13.5\%$) of its initial value $U_0$?
    #v(3pt)
    *Solution:*
    - *(a)* $R_"crit" = 2 sqrt(0.25 / (4.0 times 10^(-6))) = 2 sqrt(6.25 times 10^4) = boxed(500 Omega)$. Since $R = 5.0 Omega << 500 Omega$, it is *lightly underdamped*.
    - *(b)* $omega_0 = 1 / sqrt((0.25)(4.0 times 10^(-6))) = boxed(1000 "rad/s")$; $omega_d = sqrt(1000^2 - (5.0 / 0.50)^2) = sqrt(10^6 - 100) = boxed(999.95 "rad/s")$.
    - *(c)* Since $U(t) prop [Q(t)]^2 prop e^(-(R t) / L)$, setting $e^(-(R t) / L) = e^(-2)$ gives $t = (2 L) / R = (2 (0.25)) / 5.0 = boxed(0.10 "s")$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 6: SECTION 2 — PART B: DISPLACEMENT CURRENT & AMPERE-MAXWELL LAW
// ============================================================================
#section-banner("SECTION 2 • PART B", "Displacement Current & The Ampere-Maxwell Law", "Computing I_D = epsilon_0 (d Phi_E / dt) and deriving B(r) inside a charging capacitor.")

#text(size: 9.3pt)[
  *1. Maxwell's Displacement Current ($I_D$):*
  $ I_D = epsilon_0 (d Phi_E)/(d t) quad arrow.r.double quad integral.cont arrow(B) dot d arrow(l) = mu_0 (I_C + I_D) = mu_0 I_C + mu_0 epsilon_0 (d Phi_E)/(d t) $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Magnetic Field Inside & Outside a Charging Circular Capacitor]
    #v(3pt)
    *Problem:* A circular parallel-plate capacitor of plate radius $R$ is being charged by a steady current $I_0$ in the connecting wires. Neglect edge fringing. Derive the induced magnetic field magnitude $B(r)$ at radial distance $r$ from the central axis *(a)* inside the gap ($r < R$) and *(b)* outside the gap ($r >= R$).
    #v(3pt)
    *Step-by-Step Ampere-Maxwell Proof:*
    1. *Electric flux inside the gap ($E = Q / (epsilon_0 pi R^2)$):* Through a concentric circle of radius $r < R$:
       $ Phi_E(r) = E (pi r^2) = (Q / (epsilon_0 pi R^2)) (pi r^2) = (Q r^2) / (epsilon_0 R^2) $
    2. *Enclosed displacement current ($I_C = 0$ inside gap, $d Q / d t = I_0$):*
       $ I_"D, enc"(r) = epsilon_0 (d Phi_E(r))/(d t) = epsilon_0 (r^2 / (epsilon_0 R^2)) (d Q)/(d t) = I_0 (r / R)^2 $
    3. *(a) Inside ($r < R$):* Apply $B (2 pi r) = mu_0 I_"D, enc"(r)$:
       $ B_"in"(r) = (mu_0 I_0 (r / R)^2) / (2 pi r) = boxed((mu_0 I_0 r) / (2 pi R^2)) quad ("linear in } r, peaks at } r = R") $
    4. *(b) Outside ($r >= R$):* All electric flux is enclosed ($I_"D, enc" = I_0$): $B_"out"(r) = boxed((mu_0 I_0) / (2 pi r))$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 7: SECTION 3 — ALL FOUR UNIFIED MAXWELL'S EQUATIONS & EM WAVES
// ============================================================================
#section-banner("SECTION 3 • UNIFICATION", "The Four Unified Maxwell's Equations & Electromagnetic Waves", "Synthesizing Gauss, Faraday, and Ampere-Maxwell into the speed of light c = 1 / sqrt(mu_0 epsilon_0).")

#table(
  columns: (1.5fr, 2.0fr, 2.5fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Maxwell's Law],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Integral Form],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Physical Meaning & Field Topology],
  ),

  [*1. Gauss's Law (Electricity)*],
  [$integral.cont arrow(E) dot d arrow(A) = Q_"enc" / epsilon_0$],
  [Electric charges act as sources ($+$) and sinks ($-$) for electric field lines.],

  [*2. Gauss's Law (Magnetism)*],
  [$integral.cont arrow(B) dot d arrow(A) = 0$],
  [No isolated magnetic monopoles exist; magnetic field lines always form closed loops.],

  [*3. Faraday's Law*],
  [$integral.cont arrow(E) dot d arrow(l) = -(d Phi_B)/(d t)$],
  [A time-varying magnetic flux induces a curly, non-conservative electric field.],

  [*4. Ampere-Maxwell Law*],
  [$integral.cont arrow(B) dot d arrow(l) = mu_0 I_C + mu_0 epsilon_0 (d Phi_E)/(d t)$],
  [Both conduction currents ($I_C$) and changing electric fluxes ($I_D$) generate circulating $arrow(B)$.]
)

#v(8pt)

#callout(
  "Electromagnetic Wave Prediction & Speed of Light in Vacuum",
  [
    In empty space ($Q_"enc" = 0, I_C = 0$), a changing $arrow(E)$ creates a changing $arrow(B)$ (Ampere-Maxwell), which in turn creates a changing $arrow(E)$ (Faraday) — propagating self-sustaining transverse waves at speed:
    $ c = boxed(1 / sqrt(mu_0 epsilon_0)) = 1 / sqrt((4 pi times 10^(-7))(8.854 times 10^(-12))) = boxed(3.00 times 10^8 "m/s") $
    - *Orthogonality & Poynting Direction:* $arrow(E) perp arrow(B) perp arrow(c)$, with wave propagation along $arrow(E) times arrow(B)$ and amplitude ratio $E_0 / B_0 = c$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: TOP 7 UNIT 14 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 14 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency LC oscillation, damping, and Maxwell displacement mistakes.")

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
  [Confusing $f_0$ (Hz) with $omega_0$ (rad/s) in $omega_0 = 1 / sqrt(L C)$],
  [$1 / sqrt(L C)$ yields *angular frequency* in rad/s, off by factor $2 pi$ from Hz.],
  [Always divide by $2 pi$ for frequency in Hz: $f_0 = 1 / (2 pi sqrt(L C))$.],

  [*2*],
  [Thinking $U_C = U_L$ occurs at $q = Q_0 / 2$ instead of $q = Q_0 / sqrt(2)$],
  [Energy scales with $q^2$, so halving $q$ drops $U_C$ to $1/4$ of total energy!],
  [Set $q^2 / (2 C) = 1/2 (Q_0^2 / (2 C)) arrow.r.double |q| = Q_0 / sqrt(2)$ (at $t = T / 8$).],

  [*3*],
  [Using $Q_0 = C V_0$ as peak charge when an LC loop also has *initial current* $I_0$],
  [Initial inductor energy $1/2 L I_0^2$ transfers to the capacitor, raising peak charge.],
  [Use energy conservation: $Q_"max"^2 / (2 C) = Q_0^2 / (2 C) + 1/2 L I_0^2$.],

  [*4*],
  [Setting $B = 0$ inside a charging capacitor gap because $I_C = 0$],
  [Changing electric flux creates displacement current $I_D = epsilon_0 d Phi_E / d t != 0$.],
  [Inside a circular capacitor ($r < R$), $B(r) = (mu_0 I_D r) / (2 pi R^2)$ grows linearly with $r$.],

  [*5*],
  [Using total $I_D$ instead of enclosed fraction $(r / R)^2 I_D$ inside $r < R$],
  [Only electric flux inside radius $r$ pierces your Amperian loop of radius $r$.],
  [Scale $I_"D, enc" = I_D (r / R)^2$ for $r < R$, and full $I_D$ for $r >= R$.],

  [*6*],
  [Forgetting the $2$ in the RLC envelope decay exponent $e^(-(R t) / (2 L))$],
  [Charge amplitude decays as $e^(-(R t) / (2 L))$, whereas *energy* decays as $e^(-(R t) / L)$.],
  [Amplitude exponent: $-R t / (2 L)$; Energy exponent: $-R t / L$.],

  [*7*],
  [Writing $R_"crit" = sqrt(L / C)$ without the factor of $2$],
  [Setting discriminant $(R / (2 L))^2 - 1 / (L C) = 0$ gives $R / (2 L) = 1 / sqrt(L C)$.],
  [Remember critical damping is $R_"crit" = 2 sqrt(L / C)$.]
)

#pagebreak()
// ============================================================================
// PAGE 9: TIMED AP FREE-RESPONSE QUESTION 1 (RL-TO-LC SWITCHING OSCILLATOR)
// ============================================================================
#section-banner("UNIT 14 • FRQ 1", "RL Energizing Followed by Ideal LC Harmonic Oscillation", "Suggested Time: 15 Minutes • 15 Points • Multi-Stage Circuit ODE & Energy Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* In a two-position switch circuit, an ideal battery of EMF $epsilon$ and resistor $R$ are connected in series with an ideal inductor $L$ when switch $S$ is in Position 1. An uncharged capacitor $C$ sits in a parallel branch that connects across $L$ when switch $S$ is thrown to Position 2 (isolating the battery and resistor).

    - *(a)* *(3 pts)* Switch $S$ is placed in Position 1 for a very long time until steady state is reached. Express the steady-state inductor current $I_0$ and stored magnetic energy $U_0$ in terms of $epsilon, R$, and $L$.
    - *(b)* *(4 pts)* At $t = 0$, switch $S$ is thrown instantaneously from Position 1 to Position 2. Write Kirchhoff's Loop Rule for the resulting $L C$ loop and derive the second-order differential equation for capacitor charge $q(t)$.
    - *(c)* *(4 pts)* Solve the differential equation from part (b) to obtain $q(t)$ and $i(t)$ for $t >= 0$ in terms of $epsilon, R, L, C$, and $t$.
    - *(d)* *(4 pts)* Derive the maximum voltage $V_"C, max"$ reached across the capacitor and the earliest time $t_1 > 0$ at which the capacitor reaches $V_"C, max"$.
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
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 2 (MAXWELL DISPLACEMENT CURRENT)
// ============================================================================
#section-banner("UNIT 14 • FRQ 2", "Ampere-Maxwell Law: Non-Uniform Charging Capacitor Field", "Suggested Time: 15 Minutes • 15 Points • Displacement Current & RC Coupling")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* An air-filled parallel-plate capacitor consists of two circular conducting plates of radius $R$ separated by small gap $d$. At $t = 0$, the initially uncharged capacitor is connected in series with a resistor $R_"res"$ and an ideal battery of EMF $epsilon$. Neglect edge fringing.

    - *(a)* *(3 pts)* Write the time-dependent conduction current $I_C(t)$ in the connecting wires and the electric field magnitude $E(t)$ between the plates for $t >= 0$.
    - *(b)* *(4 pts)* Derive the total displacement current $I_D(t) = epsilon_0 (d Phi_E)/(d t)$ across the entire plate gap and verify that $I_D(t) = I_C(t)$ at every instant $t >= 0$.
    - *(c)* *(5 pts)* Using the Ampere-Maxwell Law, derive the magnetic field magnitude $B(r, t)$ inside the capacitor gap at radial distance $r < R$ from the central axis as a function of $r$ and $t$.
    - *(d)* *(3 pts)* At what radial distance $r$ and time $t$ does the magnetic field inside the capacitor achieve its global maximum value $B_"max"$, and what is $B_"max"$?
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 3 (DAMPED RLC & ENERGY RATE)
// ============================================================================
#section-banner("UNIT 14 • FRQ 3", "Damped Series RLC Circuit: Differential Equation & Power Proof", "Suggested Time: 15 Minutes • 15 Points • Calculus Energy Dissipation Proof")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A capacitor $C$ is charged to initial voltage $V_0$ ($Q_0 = C V_0$) and connected at $t = 0$ in series with an inductor $L$ and a small resistor $R$ ($R < 2 sqrt(L / C)$).

    - *(a)* *(3 pts)* Write Kirchhoff's Loop Rule for the series RLC loop and obtain the second-order differential equation in terms of $q(t), L, R$, and $C$.
    - *(b)* *(4 pts)* Using $U(t) = q^2 / (2 C) + 1/2 L i^2$, differentiate $U(t)$ with respect to time $t$ and use your differential equation from part (a) to prove that $d U / d t = -i^2 R$ at every instant.
    - *(c)* *(4 pts)* Find the value of resistance $R_"crit"$ that would make the circuit critically damped, and state qualitatively how the behavior of $q(t)$ changes if $R$ is increased above $R_"crit"$.
    - *(d)* *(4 pts)* For the lightly underdamped case ($R << 2 sqrt(L / C)$), write an expression for the damped oscillation frequency $f_d$ and calculate how many complete oscillation cycles occur before the charge amplitude drops to $e^(-1)$ ($36.8\%$) of $Q_0$.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 4 (LC RESONANCE & INDUCTANCE LAB)
// ============================================================================
#section-banner("UNIT 14 • FRQ 4", "Experimental Design: Determining Unknown Inductance via LC Resonance", "Suggested Time: 15 Minutes • 15 Points • Oscillation Period & Data Linearization")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A student determines the unknown inductance $L$ of an air-core coil by connecting it in parallel with five different precision capacitors $C$ and measuring the natural oscillation period $T$ of the resulting $L C$ circuit on a digital storage oscilloscope:

    #align(center)[
      #table(
        columns: 6,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*Capacitance $C$ ($mu$F)*], [1.0], [2.0], [4.0], [6.0], [9.0],
        [*Oscillation Period $T$ (ms)*], [2.81], [3.97], [5.62], [6.88], [8.43],
      )
    ]

    - *(a)* *(3 pts)* Write the theoretical equation relating oscillation period $T$ to inductance $L$ and capacitance $C$.
    - *(b)* *(4 pts)* Identify what quantities to plot on the vertical ($Y$) and horizontal ($X$) axes to obtain a straight line whose slope yields $L$, and write an explicit formula for the theoretical slope $m_"slope"$.
    - *(c)* *(4 pts)* Using the data point at $C = 9.0 mu"F"$ ($9.0 times 10^(-6) "F"$) and $T = 8.43 "ms"$ ($8.43 times 10^(-3) "s"$), calculate the experimental inductance $L$ in henries ($"H"$).
    - *(d)* *(4 pts)* On the oscilloscope trace, the student notices that the oscillation amplitude slowly decays to half its initial value after $12$ complete cycles. Explain physically why this decay occurs in a real coil and estimate the effective winding resistance $R_"coil"$ of the inductor.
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
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 14 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Steady state in Position 1 ($V_L = 0$): $I_0 = boxed(epsilon / R)$ *(1.5 pts)*; stored magnetic energy $U_0 = 1/2 L I_0^2 = boxed((L epsilon^2) / (2 R^2))$ *(1.5 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Kirchhoff Loop in Position 2: $L (d i)/(d t) + q / C = 0 arrow.r.double boxed((d^2 q)/(d t^2) + (1 / (L C)) q = 0)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - With initial conditions $q(0) = 0$ and $i(0) = I_0 = epsilon / R$ ($omega_0 = 1 / sqrt(L C)$): $q(t) = boxed((epsilon / R) sqrt(L C) sin(t / sqrt(L C)))$ *(2 pts)*; $i(t) = d q / d t = boxed((epsilon / R) cos(t / sqrt(L C)))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Energy balance ($1/2 C V_"C, max"^2 = 1/2 L I_0^2$): $V_"C, max" = I_0 sqrt(L / C) = boxed((epsilon / R) sqrt(L / C))$ *(2 pts)*; earliest time is quarter-period $t_1 = T / 4 = boxed((pi / 2) sqrt(L C))$ *(2 pts)*
  ],
  [*4 pts*]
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
    - With $C = (epsilon_0 pi R^2)/d$ and $tau = R_"res" C$: $I_C(t) = boxed((epsilon / R_"res") e^(-t / (R_"res" C)))$ *(1.5 pts)*; $E(t) = Q(t) / (epsilon_0 pi R^2) = boxed((epsilon / d)(1 - e^(-t / (R_"res" C))))$ *(1.5 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Total flux $Phi_E(t) = E(t) (pi R^2) = (C epsilon / epsilon_0)(1 - e^(-t / (R_"res" C)))$ *(2 pts)*; $I_D(t) = epsilon_0 (d Phi_E)/(d t) = boxed((epsilon / R_"res") e^(-t / (R_"res" C))) = I_C(t)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Ampere-Maxwell loop of radius $r < R$: $B (2 pi r) = mu_0 I_D(t) (r^2 / R^2) arrow.r.double B(r, t) = boxed((mu_0 epsilon r) / (2 pi R^2 R_"res") e^(-t / (R_"res" C)))$ *(5 pts)*
  ],
  [*5 pts*],
  [*(d)*],
  [
    - Global maximum occurs at the *plate edge ($r = R$)* and *initial instant ($t = 0^+$)*: $B_"max" = boxed((mu_0 epsilon) / (2 pi R R_"res"))$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & E&M VAULT FINALE
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 14 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Loop equation ($V_L + V_R + V_C = 0$): $boxed(L (d^2 q)/(d t^2) + R (d q)/(d t) + q / C = 0)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Differentiating $U(t)$: $(d U)/(d t) = (q / C)(d q)/(d t) + L i (d i)/(d t) = i (L (d^2 q)/(d t^2) + q / C)$. Substituting $L (d^2 q)/(d t^2) + q / C = -R (d q)/(d t) = -i R$ from part (a) yields $(d U)/(d t) = boxed(-i^2 R)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $R_"crit" = boxed(2 sqrt(L / C))$ *(2 pts)*; for $R > R_"crit"$ (overdamped), $q(t)$ decays exponentially to zero *without oscillating or crossing $q = 0$* *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $f_d = boxed((1 / (2 pi)) sqrt(1 / (L C) - (R / (2 L))^2))$ *(2 pts)*; amplitude drops to $e^(-1)$ at $t = (2 L) / R$, so number of cycles is $N = f_d t approx boxed((1 / (pi R)) sqrt(L / C))$ *(2 pts)*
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
    - Period of ideal LC oscillator: $T = boxed(2 pi sqrt(L C))$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Squaring gives $T^2 = (4 pi^2 L) C$: plot *$Y = T^2$* versus *$X = C$*; theoretical slope $m_"slope" = boxed(4 pi^2 L)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $L = T^2 / (4 pi^2 C) = (8.43 times 10^(-3))^2 / (4 pi^2 (9.0 times 10^(-6))) = (7.106 times 10^(-5)) / (3.553 times 10^(-4)) = boxed(0.200 "H")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Copper windings have non-zero ohmic resistance $R_"coil"$, dissipating energy via Joule heating ($i^2 R_"coil"$) *(2 pts)*. Setting $e^(-(R_"coil" t)/(2 L)) = 1/2$ at $t = 12 T = 0.101 "s"$ gives $R_"coil" = (2 L ln 2) / t = (2 (0.200)(0.693)) / 0.101 = boxed(2.74 Omega)$ *(2 pts)*
  ],
  [*4 pts*]
)

#v(6pt)
#callout(
  "CONGRATULATIONS — ALL 14 UNITS OF AP PHYSICS C (MECHANICS + E&M) COMPLETE!",
  [
    You have completed every single unit of the *Science Behind Things AP Physics C Mastery Vault* (*Units 01–07 Mechanics* + *Units 08–14 Electricity & Magnetism* — *280+ pages* of calculus-first proofs, decision matrices, lab linearizations, and 56 rubric-graded FRQs). You are ready to stitch your E&M bundle, generate your E&M Survival Kit lead magnet, and launch both vaults!
  ]
)