// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — EXAM BANK & LAB PLAYBOOK
// File: 08_EM_Exam_Bank_And_Lab_Playbook.typ
// Chunk 1A (Pages 1–2): Cover Page & Master E&M Lab Linearization Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Exam Bank & Lab Playbook* #h(1fr) *Forms A & B*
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
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 6.5pt)

// --- Color Palette & Helpers ---
#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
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
        #text(fill: rgb("#E2E8F0"), size: 8.2pt)[#subtitle]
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
// PAGE 1: E&M EXAM BANK & LAB LINEARIZATION PLAYBOOK COVER PAGE
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  E&M EXAM SIMULATOR & LAB LINEARIZATION PLAYBOOK
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  Master Lab Matrix (Y = mX + b), Two Timed Full-Length Practice Exams (Forms A & B) & Score Converters
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.9em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[
      #text(size: 18pt, weight: "bold", fill: accent-gold)[Lab Matrix] \
      #text(size: 8.5pt, weight: "bold", fill: primary-navy)[8 Core E&M Experiments] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#475569"))[Exact Y vs. X axes, slopes, and systematic error traps]
    ])
  ],
  [
    #block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[
      #text(size: 18pt, weight: "bold", fill: accent-gold)[Forms A & B] \
      #text(size: 8.5pt, weight: "bold", fill: primary-navy)[2 Full Timed Mock Exams] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#475569"))[6 synthesis FRQs (90 rubric points) + AP 1–5 score scales]
    ])
  ],
  [
    #block(width: 100%, fill: box-gray, stroke: 0.75pt + border-gray, inset: 10pt, radius: 5pt, align(center)[
      #text(size: 18pt, weight: "bold", fill: accent-gold)[Exam Ready] \
      #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Strict 45-Min Pacing] \
      #v(2pt)
      #text(size: 8pt, fill: rgb("#475569"))[Simulates exact Section II Free-Response timing]
    ])
  ]
)

#v(1.0em)
#callout(
  "How to Simulate Official AP Physics C: E&M Section II Exam Conditions",
  [
    - *Official Section II Format:* 3 Free-Response Questions (15 points each = 45 points total) in *45 minutes* (15 minutes per FRQ).
    - *Calculator & Reference Rules:* Graphing calculator and official AP Physics C Equation Sheet allowed; show every integral limit, Gaussian/Amperian surface definition, and differential equation step for full Reader credit.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: MASTER E&M EXPERIMENTAL DESIGN & LINEARIZATION MATRIX (Y = mX + b)
// ============================================================================
#section-banner("EXPERIMENTAL DESIGN", "Master E&M Lab Linearization Matrix (Y = mX + b)", "Guaranteed axes, theoretical slopes, and systematic error justifications for FRQ 4.")

#table(
  columns: (1.5fr, 1.3fr, 1.2fr, 2.0fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[E&M Experiment],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Governing Law],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Plot Y vs. X],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Theoretical Slope & Target Constant],
  ),

  [*1. Dielectric Constant $kappa$* (Varying spacing $d$)],
  [$C = (kappa epsilon_0 A) / d$],
  [$C$ vs. $1 / d$],
  [Slope $m = kappa epsilon_0 A arrow.r.double kappa = m / (epsilon_0 A)$. Air gaps act in *series*, lowering measured $kappa$.],

  [*2. Wire Resistivity $rho$* (Varying length $L$)],
  [$R = (rho L) / A$],
  [$R$ vs. $L$],
  [Slope $m = rho / A arrow.r.double rho = m A$. Non-zero y-intercept equals lead/contact resistance $R_"contact"$.],

  [*3. Battery EMF $epsilon$ & Internal $r$*],
  [$Delta V_"term" = epsilon - I r$],
  [$Delta V_"term"$ vs. $I$],
  [Slope $m = -r$; y-intercept $b = epsilon$ (open-circuit terminal voltage).],

  [*4. RC Exponential Decay* (Finding $C$ or $R$)],
  [$ln V_C = -(1/(R C)) t + ln V_0$],
  [$ln V_C$ vs. $t$],
  [Slope $m = -1 / (R C) arrow.r.double tau = -1 / m$. Finite voltmeter $R_V$ in parallel lowers measured $tau$.],

  [*5. Magnetic Current Balance* (Finding $mu_0$)],
  [$F_B = (mu_0 L / (2 pi d)) I^2$],
  [$F_B$ vs. $I^2$],
  [Slope $m = (mu_0 L) / (2 pi d) arrow.r.double mu_0 = (2 pi d m) / L$. Reversing currents cancels $B_"Earth"$.],

  [*6. Cyclotron e/m Ratio* (Electron beam radius $R$)],
  [$e / m = (2 Delta V) / (B^2 R^2)$],
  [$R^2$ vs. $Delta V$],
  [Slope $m = (2 m_e) / (e B^2) arrow.r.double e / m_e = 2 / (m B^2)$.],

  [*7. AC Solenoid Mutual Induction* (Finding $mu_0$)],
  [$epsilon_"max" = 2 pi mu_0 n_1 N_2 A_2 I_0 f$],
  [$epsilon_"max"$ vs. $f$],
  [Slope $m = 2 pi mu_0 n_1 N_2 A_2 I_0$. Coil tilt angle $phi$ reduces slope by factor $cos phi$.],

  [*8. LC Oscillator Resonance* (Finding $L$)],
  [$T^2 = (4 pi^2 L) C$],
  [$T^2$ vs. $C$],
  [Slope $m = 4 pi^2 L arrow.r.double L = m / (4 pi^2)$. Winding resistance damps amplitude, not $T$.]
)

#pagebreak()
// ============================================================================
// PAGE 3: PRACTICE EXAM FORM A — FRQ A1 (GAUSS, POTENTIAL & CAPACITANCE)
// ============================================================================
#section-banner("PRACTICE EXAM FORM A • FRQ 1", "Non-Uniform Insulating Sphere, Conducting Shell & Energy", "Suggested Time: 15 Minutes • 15 Points • Units 08, 09 & 10 Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A solid insulating sphere of radius $R$ has radially varying volume charge density $rho(r) = rho_0 (r / R)$ for $0 <= r <= R$, where $rho_0 > 0$. It is surrounded concentrically by a thin conducting spherical shell of radius $2 R$ that carries net charge $-Q_"sphere"$, where $Q_"sphere"$ is the total charge of the inner insulating sphere. Assume $V(infinity) = 0$.

    - *(a)* *(3 pts)* Derive an expression for the total charge $Q_"sphere"$ of the inner insulating sphere in terms of $rho_0$ and $R$.
    - *(b)* *(4 pts)* Using Gauss's Law, derive the electric field magnitude $E(r)$ in all three regions: *(i)* $r < R$, *(ii)* $R < r < 2 R$, and *(iii)* $r > 2 R$.
    - *(c)* *(5 pts)* Using $Delta V = -integral arrow(E) dot d arrow(r)$, derive the electric potential $V(r)$ in all three regions: *(i)* $r >= 2 R$, *(ii)* $R <= r < 2 R$, and *(iii)* $0 <= r < R$.
    - *(d)* *(3 pts)* Calculate the total electrostatic energy $U_E$ stored in the electric field throughout all of space by integrating $u_E = 1/2 epsilon_0 E(r)^2$ over spherical shells ($d V = 4 pi r^2 d r$).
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
      STUDENT CALCULATION WORKSPACE — FORM A, FRQ 1
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 4: PRACTICE EXAM FORM A — FRQ A2 (MULTI-SWITCH RC & RL TRANSIENTS)
// ============================================================================
#section-banner("PRACTICE EXAM FORM A • FRQ 2", "Coupled RC Charging & RL Inductor Switching Network", "Suggested Time: 15 Minutes • 15 Points • Units 11 & 13 Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* An ideal battery of EMF $epsilon = 20.0 "V"$ is connected in series with resistor $R_1 = 4.0 Omega$ and two parallel branches: Branch 1 contains resistor $R_2 = 6.0 Omega$ in series with an initially uncharged capacitor $C = 50 mu"F"$; Branch 2 contains resistor $R_3 = 12.0 Omega$ in series with an ideal inductor $L = 0.24 "H"$. Switch $S$ closes at $t = 0$.

    - *(a)* *(4 pts)* Immediately after switch $S$ closes ($t = 0^+$), determine the currents $I_1(0^+)$, $I_C(0^+)$, and $I_L(0^+)$ in each branch.
    - *(b)* *(4 pts)* A very long time after switch $S$ closes ($t arrow.r infinity$), determine the steady-state currents $I_1(infinity)$, $I_C(infinity)$, and $I_L(infinity)$, as well as the final capacitor charge $Q_"final"$.
    - *(c)* *(4 pts)* Calculate the total energy stored in the capacitor plus inductor ($U_C + U_L$) in steady state as $t arrow.r infinity$.
    - *(d)* *(3 pts)* After steady state is reached, switch $S$ is opened, isolating the battery and $R_1$ so the capacitor and inductor discharge around the remaining closed loop ($R_2, C, R_3, L$). Determine the initial current $I_"loop"(0_"new"^+)$ immediately after $S$ opens.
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
      STUDENT CALCULATION WORKSPACE — FORM A, FRQ 2
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: PRACTICE EXAM FORM A — FRQ A3 (AMPERE'S LAW & FARADAY LOOP)
// ============================================================================
#section-banner("PRACTICE EXAM FORM A • FRQ 3", "Time-Varying Current Wire & Coplanar Rectangular Loop", "Suggested Time: 15 Minutes • 15 Points • Units 12 & 13 Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A long straight vertical wire carries an upward current that increases linearly with time as $I(t) = k t$, where $k > 0$. A stationary rectangular conducting loop of height $h$, width $w$, and total resistance $R_"loop"$ sits coplanar to the right of the wire, with its near vertical edge at distance $d$ from the wire.

    - *(a)* *(4 pts)* Derive an expression for the magnetic flux $Phi_B(t)$ passing through the rectangular loop at time $t$.
    - *(b)* *(4 pts)* Derive the induced EMF magnitude $|epsilon|$ and current $I_"loop"$ in the loop, and state whether $I_"loop"$ flows *clockwise* or *counterclockwise*.
    - *(c)* *(4 pts)* Derive the magnitude and direction of the net magnetic force $arrow(F)_"net"(t)$ exerted by the long wire on the rectangular loop at time $t$.
    - *(d)* *(3 pts)* Determine whether the net magnetic force on the loop *increases*, *decreases*, or *remains constant* as time $t$ increases, and justify your answer physically.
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
      STUDENT CALCULATION WORKSPACE — FORM A, FRQ 3
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: PRACTICE EXAM FORM A — OFFICIAL-STYLE 45-POINT SCORING RUBRIC
// ============================================================================
#section-banner("FORM A RUBRIC", "Practice Exam Form A: Official-Style Scoring Rubric (45 Points)", "Complete step-by-step solutions and AP Reader point allocations for Form A.")

#text(font: "Inter", weight: "bold", size: 9.2pt, fill: primary-navy)[Form A • FRQ 1 Scoring Rubric (15 Points)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 4.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*], [$Q_"sphere" = integral_0^R rho_0 (r / R)(4 pi r^2 d r) = boxed(pi rho_0 R^3)$ *(3 pts)*], [*3 pts*],
  [*(b)*], [*(i)* $r < R$: $E(r) = boxed((rho_0 r^2) / (4 epsilon_0 R))$ *(2 pts)*; *(ii)* $R < r < 2 R$: $E(r) = boxed((rho_0 R^3) / (4 epsilon_0 r^2))$ *(1 pt)*; *(iii)* $r > 2 R$: $Q_"net" = 0 arrow.r.double boxed(E(r) = 0)$ *(1 pt)*], [*4 pts*],
  [*(c)*], [*(i)* $r >= 2 R$: $boxed(V(r) = 0)$ *(1 pt)*; *(ii)* $R <= r < 2 R$: $V(r) = -integral_(2 R)^r E_"ii" d r' = boxed((rho_0 R^3) / (4 epsilon_0) (1 / r - 1 / (2 R)))$ *(2 pts)*; *(iii)* $0 <= r < R$: $V(r) = V(R) - integral_R^r E_"i" d r' = boxed((rho_0 R^2) / (8 epsilon_0) + (rho_0 (R^3 - r^3)) / (12 epsilon_0 R))$ *(2 pts)*], [*5 pts*],
  [*(d)*], [$U_E = integral_0^R 1/2 epsilon_0 E_"i"^2 (4 pi r^2 d r) + integral_R^(2 R) 1/2 epsilon_0 E_"ii"^2 (4 pi r^2 d r) = (pi rho_0^2 R^5) / (56 epsilon_0) + (pi rho_0^2 R^5) / (16 epsilon_0) = boxed((9 pi rho_0^2 R^5) / (112 epsilon_0))$ *(3 pts)*], [*3 pts*]
)

#v(6pt)
#text(font: "Inter", weight: "bold", size: 9.2pt, fill: primary-navy)[Form A • FRQ 2 Scoring Rubric (15 Points)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 4.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*], [At $t = 0^+$, $C$ is short ($V_C = 0$) and $L$ is open ($I_L = 0$): $boxed(I_L(0^+) = 0)$, $boxed(I_1(0^+) = I_C(0^+) = 20.0 / (4.0 + 6.0) = 2.0 "A")$ *(4 pts)*], [*4 pts*],
  [*(b)*], [At $t arrow.r infinity$, $C$ is open ($I_C = 0$) and $L$ is short ($V_L = 0$): $boxed(I_C(infinity) = 0)$, $boxed(I_1(infinity) = I_L(infinity) = 20.0 / (4.0 + 12.0) = 1.25 "A")$; $V_C = I_L R_3 = 15.0 "V" arrow.r.double Q_"final" = (50 mu"F")(15.0 "V") = boxed(750 mu"C")$ *(4 pts)*], [*4 pts*],
  [*(c)*], [$U_C = 1/2 (50 times 10^(-6))(15.0)^2 = 5.625 times 10^(-3) "J"$; $U_L = 1/2 (0.24)(1.25)^2 = 0.1875 "J"$; total $U_"tot" = boxed(0.193 "J")$ *(4 pts)*], [*4 pts*],
  [*(d)*], [Inductor current is continuous ($I_L = 1.25 "A"$ clockwise), so $boxed(I_"loop"(0_"new"^+) = 1.25 "A")$ *(3 pts)*], [*3 pts*]
)

#v(6pt)
#text(font: "Inter", weight: "bold", size: 9.2pt, fill: primary-navy)[Form A • FRQ 3 Scoring Rubric (15 Points)]
#v(2pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 4.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*], [$Phi_B(t) = integral_d^(d+w) ((mu_0 k t) / (2 pi r)) h d r = boxed((mu_0 k h t) / (2 pi) ln((d + w) / d))$ *(4 pts)*], [*4 pts*],
  [*(b)*], [$|epsilon| = d Phi_B / d t = boxed((mu_0 k h) / (2 pi) ln((d + w) / d))$ (constant!), $I_"loop" = boxed((mu_0 k h) / (2 pi R_"loop") ln((d + w) / d))$; inward flux increases, so current flows *counterclockwise* *(4 pts)*], [*4 pts*],
  [*(c)*], [Near edge current is downward (antiparallel to wire $arrow.r$ *repelled* right), far edge is upward (*attracted* left): $F_"net"(t) = (mu_0 I(t) I_"loop" h) / (2 pi) (1 / d - 1 / (d + w)) = boxed((mu_0^2 k^2 h^2 w t) / (4 pi^2 R_"loop" d (d + w)) ln((d + w) / d))$ *to the right* *(4 pts)*], [*4 pts*],
  [*(d)*], [*Increases linearly with $t$* *(1 pt)*: although $I_"loop"$ is constant, the magnetic field $B(t) = mu_0 k t / (2 pi r)$ from the main wire grows linearly with $t$, so $F_B = I_"loop" h Delta B(t) prop t$ *(2 pts)*], [*3 pts*]
)

#pagebreak()
// ============================================================================
// PAGE 7: PRACTICE EXAM FORM B — FRQ B1 (SPLIT DIELECTRIC & VIRTUAL WORK)
// ============================================================================
#section-banner("PRACTICE EXAM FORM B • FRQ 1", "Dual-Dielectric Capacitor Network, Induced Charge & Battery Work", "Suggested Time: 15 Minutes • 15 Points • Units 09 & 10 Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* An air-filled parallel-plate capacitor ($C_0 = 12.0 mu"F"$, plate area $A$, gap separation $d$) is connected to an ideal battery of EMF $V_0 = 50.0 "V"$. While the battery *remains connected*, two dielectric slabs—each of area $A / 2$ and thickness $d$, with dielectric constants $kappa_1 = 2.0$ and $kappa_2 = 6.0$—are slid side-by-side into the gap so they completely fill the left and right halves of the capacitor.

    - *(a)* *(3 pts)* Calculate the initial charge $Q_0$ and initial stored energy $U_0$ before the slabs are inserted.
    - *(b)* *(4 pts)* Derive the new equivalent capacitance $C_"new"$ with both dielectric slabs in place, and calculate the new total charge $Q_"new"$ on the plates.
    - *(c)* *(4 pts)* Calculate the magnitude of the induced bound charge $Q_"ind, 1"$ and $Q_"ind, 2"$ on the surfaces of each dielectric slab.
    - *(d)* *(4 pts)* Calculate the total energy $W_"batt"$ supplied by the battery during the insertion of the two slabs, and compare it to the change in stored capacitor energy $Delta U = U_"new" - U_0$.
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
      STUDENT CALCULATION WORKSPACE — FORM B, FRQ 1
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: PRACTICE EXAM FORM B — FRQ B2 (CYLINDRICAL AMPERE & CYCLOTRON)
// ============================================================================
#section-banner("PRACTICE EXAM FORM B • FRQ 2", "Hollow Cylindrical Conductor & Transverse Electron Deflection", "Suggested Time: 15 Minutes • 15 Points • Unit 12 Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A long, thick-walled hollow conducting cylinder of inner radius $a$ and outer radius $b$ carries a steady total current $I_0$ out of the page ($+hat(k)$), distributed uniformly across its annular cross-section ($a <= r <= b$).

    - *(a)* *(5 pts)* Using Ampere's Law, derive the magnetic field magnitude $B(r)$ in all three regions: *(i)* $r < a$, *(ii)* $a <= r <= b$, and *(iii)* $r > b$.
    - *(b)* *(3 pts)* Verify that your expression for $B(r)$ in region *(ii)* agrees continuously with regions *(i)* and *(iii)* at the boundaries $r = a$ and $r = b$.
    - *(c)* *(4 pts)* An electron (charge $-e$, mass $m_e$) passes at speed $v_0$ directly above the cylinder's central axis at radial distance $r_0 = 2 b$, moving parallel to the cylinder in the $+hat(k)$ direction (same direction as $I_0$). Determine the magnitude and direction of the magnetic force $arrow(F)_B$ on the electron.
    - *(d)* *(3 pts)* Calculate the instantaneous radius of curvature $R_"curv"$ of the electron's trajectory at that point.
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
      STUDENT CALCULATION WORKSPACE — FORM B, FRQ 2
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: PRACTICE EXAM FORM B — FRQ B3 (DAMPED RLC & MAXWELL UNIFICATION)
// ============================================================================
#section-banner("PRACTICE EXAM FORM B • FRQ 3", "LC Oscillator Discharge & Maxwell Displacement Current", "Suggested Time: 15 Minutes • 15 Points • Units 13 & 14 Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A circular parallel-plate capacitor of plate radius $R$ and capacitance $C$ is charged to initial voltage $V_0$ and connected at $t = 0$ across an ideal inductor of inductance $L$ ($R_"wire" = 0$).

    - *(a)* *(4 pts)* Write the charge $q(t)$ on the capacitor and current $i(t)$ in the inductor for $t >= 0$ in terms of $C, V_0, L$, and $t$.
    - *(b)* *(4 pts)* Derive an expression for the displacement current $I_D(t)$ between the circular capacitor plates and show that $I_D(t) = i(t)$ at every instant.
    - *(c)* *(4 pts)* Using the Ampere-Maxwell Law, derive the magnetic field magnitude $B(r, t)$ inside the capacitor gap at radial distance $r < R$ as a function of $r$ and $t$.
    - *(d)* *(3 pts)* Find the maximum magnetic energy density $u_"B, max"$ inside the capacitor gap at $r = R$, and compare its ratio to the maximum electric energy density $u_"E, max"$ between the plates (express $u_"B, max" / u_"E, max"$ in terms of $R, d, L, C$, and $c$).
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
      STUDENT CALCULATION WORKSPACE — FORM B, FRQ 3
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 10: PRACTICE EXAM FORM B — 45-POINT RUBRIC & AP 1–5 SCORE CONVERTER
// ============================================================================
#section-banner("FORM B RUBRIC & SCORE SCALE", "Practice Exam Form B Scoring Rubric & AP 1–5 Converter", "Complete step-by-step solutions (45 Points) + College Board Section II score benchmarks.")

#text(font: "Inter", weight: "bold", size: 9pt, fill: primary-navy)[Form B • FRQ 1 Scoring Rubric (15 Points)]
#v(1pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 4pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*], [$Q_0 = C_0 V_0 = (12.0 mu"F")(50.0 "V") = boxed(600 mu"C")$; $U_0 = 1/2 C_0 V_0^2 = boxed(1.50 times 10^(-2) "J")$ *(3 pts)*], [*3 pts*],
  [*(b)*], [Parallel halves: $C_"new" = C_0 ((kappa_1 + kappa_2) / 2) = 12.0 ((2.0 + 6.0)/2) = boxed(48.0 mu"F")$; $Q_"new" = (48.0)(50.0) = boxed(2400 mu"C")$ *(4 pts)*], [*4 pts*],
  [*(c)*], [$Q_"free, 1" = (2.0)(300) = 600 mu"C" arrow.r.double Q_"ind, 1" = 600(1 - 1/2.0) = boxed(300 mu"C")$; $Q_"free, 2" = (6.0)(300) = 1800 mu"C" arrow.r.double Q_"ind, 2" = 1800(1 - 1/6.0) = boxed(1500 mu"C")$ *(4 pts)*], [*4 pts*],
  [*(d)*], [$W_"batt" = (Delta Q) V_0 = (1800 mu"C")(50.0 "V") = boxed(9.00 times 10^(-2) "J")$; $Delta U = 1/2 (48.0 - 12.0)(10^(-6))(50.0)^2 = boxed(4.50 times 10^(-2) "J")$ (half of battery work pulls the slabs inward!) *(4 pts)*], [*4 pts*]
)

#v(4pt)
#text(font: "Inter", weight: "bold", size: 9pt, fill: primary-navy)[Form B • FRQ 2 Scoring Rubric (15 Points)]
#v(1pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 4pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*], [*(i)* $r < a$: $boxed(B = 0)$ *(1 pt)*; *(ii)* $a <= r <= b$: $J = I_0 / (pi (b^2 - a^2)) arrow.r.double B(r) = boxed((mu_0 I_0 (r^2 - a^2)) / (2 pi r (b^2 - a^2)))$ *(3 pts)*; *(iii)* $r > b$: $boxed(B(r) = (mu_0 I_0) / (2 pi r))$ *(1 pt)*], [*5 pts*],
  [*(b)*], [Plugging $r = a$ gives $B(a) = 0$; plugging $r = b$ cancels $(b^2 - a^2)$ to yield $B(b) = (mu_0 I_0) / (2 pi b)$ *(3 pts)*], [*3 pts*],
  [*(c)*], [At $r_0 = 2 b$ above axis, $arrow(B) = -(mu_0 I_0)/(4 pi b) hat(i)$ (left). With $arrow(v) = +v_0 hat(k)$ and $q = -e$, $arrow(F)_B = (-e)(v_0 hat(k) times (-B hat(i))) = boxed(+(e v_0 mu_0 I_0) / (4 pi b) hat(j))$ *(upward, away from cylinder)* *(4 pts)*], [*4 pts*],
  [*(d)*], [$R_"curv" = (m_e v_0) / (e B(2 b)) = boxed((4 pi b m_e v_0) / (e mu_0 I_0))$ *(3 pts)*], [*3 pts*]
)

#v(4pt)
#text(font: "Inter", weight: "bold", size: 9pt, fill: primary-navy)[Form B • FRQ 3 Scoring Rubric (15 Points) & Section II AP Score Benchmarks]
#v(1pt)
#table(
  columns: (0.45fr, 3.85fr, 0.7fr),
  inset: 4pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
  ),
  [*(a)*], [With $omega_0 = 1 / sqrt(L C)$: $q(t) = boxed(C V_0 cos(t / sqrt(L C)))$ *(2 pts)*; $i(t) = boxed(-(V_0 sqrt(C / L)) sin(t / sqrt(L C)))$ *(2 pts)*], [*4 pts*],
  [*(b)*], [$I_D(t) = epsilon_0 (d / (d t))(q(t) / epsilon_0) = d q / d t = i(t)$ *(4 pts)*], [*4 pts*],
  [*(c)*], [$B(r, t) = (mu_0 I_D(t) r) / (2 pi R^2) = boxed(-(mu_0 V_0 r sqrt(C / L)) / (2 pi R^2) sin(t / sqrt(L C)))$ *(4 pts)*], [*4 pts*],
  [*(d)*], [$u_"B, max" = B_"max"^2 / (2 mu_0) = (mu_0 V_0^2 C) / (8 pi^2 R^2 L)$, $u_"E, max" = 1/2 epsilon_0 (V_0 / d)^2 arrow.r.double u_"B, max" / u_"E, max" = boxed((d^2 C) / (4 pi^2 R^2 L c^2))$ (using $mu_0 epsilon_0 = 1 / c^2$) *(3 pts)*], [*3 pts*]
)

#v(5pt)
#table(
  columns: (1.5fr, 1.1fr, 1.1fr, 1.1fr, 1.2fr),
  inset: 4.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else { box-gray },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[45-Pt Mock Exam Score],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[28–45 pts],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[21–27 pts],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[15–20 pts],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[10–14 pts],
  ),
  [*Projected AP Score*], [*5 (Extremely Qualified)*], [*4 (Well Qualified)*], [*3 (Qualified)*], [*2 (Possibly Qualified)*]
)
