// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — UNIT 11 MASTERY VAULT
// Unit 11: Electric Circuits (Ohm's Law, Kirchhoff's Laws, Power & RC ODEs)
// Chunk 1A (Pages 1–2): Cover Page & Master Circuits Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Unit 11* #h(1fr) *Electric Circuits & RC Differential Equations*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 11 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 11 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 11: ELECTRIC CIRCUITS & RC DIFFERENTIAL EQUATIONS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Resistivity Integrals, Kirchhoff Loops, Power & RC Transients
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
        #text(size: 8pt, fill: rgb("#475569"))[Guaranteed FRQ presence on RC transients & Kirchhoff loops]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[Calculus ODEs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[First-Principles Proofs] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Separation of variables for charging/discharging q(t)]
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
  UNIT 11 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Circuits Setup Decision Matrix & 10-Phrase Word-Problem Decoder:* Instant rules for $t = 0^+$ uncharged capacitors vs. $t arrow.r infinity$ steady state.],
  [*Pages 4–5*], [*Section 1 — Current Density, Microscopic Ohm's Law & Resistance Integrals:* $I = d q / d t$, $arrow(J) = sigma arrow(E)$, non-uniform/tapered resistor integrals, and real EMF batteries.],
  [*Pages 6–8*], [*Section 2 — Kirchhoff's Laws, Power & RC Differential Equations:* Multi-loop systems, energy accounting ($E_"batt" = U_C + E_"resistor"$), and separation-of-variables ODE proofs.],
  [*Page 9*], [*Top 7 Unit 11 Score Killers & Pre-Exam Diagnostic Checklist:* Avoiding Kirchhoff sign flips, wrong time constants $tau = R_"th" C$, and steady-state capacitor traps.],
  [*Pages 10–15*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level derivation and experimental lab practice with complete grading keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of RC Circuits: t = 0+ vs. Steady State (t -> infinity)",
  [
    Whenever a switch closes in a circuit containing an *initially uncharged capacitor* ($q(0) = 0$):
    1. *At $t = 0^+$ (Instant switch closes):* Capacitor voltage is zero ($Delta V_C = q/C = 0$), so an uncharged capacitor acts like an *ideal short-circuit wire* ($Delta V_C = 0$).
    2. *At $t arrow.r infinity$ (Long time later / Steady state):* Capacitor is fully charged ($d q / d t = 0$), so zero current enters the capacitor branch—it acts like an *open break in the wire* ($I_C = 0$).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER ELECTRIC CIRCUITS SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Electric Circuits Setup Decision Matrix", "How to select the exact circuit analysis tool or ODE setup in the first 30 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Circuit Scenario],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Primary Method],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Equations & Execution Rule],
  ),

  [*Conductor with Varying Area $A(x)$ or Resistivity $rho(x)$*],
  [Differential Resistance Integral ($d R = rho d x / A(x)$)],
  [Slice perpendicular to current flow (series slices) and integrate $R = integral_0^L (rho(x) d x) / A(x)$.],

  [*Single-Battery Series/Parallel Resistor Network*],
  [Equivalent Resistance Reduction],
  [Series: $R_"eq" = sum R_i$ (same $I$). Parallel: $1 / R_"eq" = sum 1 / R_i$ (same $Delta V$). Find total $I = epsilon / R_"eq"$ first.],

  [*Multi-Battery / Bridge Circuit* (Cannot reduce to series/parallel)],
  [Kirchhoff's Junction & Loop Rules],
  [Assign branch currents ($sum I_"in" = sum I_"out"$), traverse closed loops ($sum Delta V = 0$), and solve linear system.],

  [*RC Circuit — Asks for $q(t), i(t),$ or $V_C(t)$*],
  [Kirchhoff Loop ODE + Separation of Variables],
  [Write $epsilon - i R - q / C = 0$ with $i = d q / d t$, separate variables, and integrate from $q(0)$ to $q(t)$.],

  [*Multi-Resistor RC Circuit* (Asks for time constant $tau$)],
  [Thevenin Equivalent Resistance ($tau = R_"th" C$)],
  [Short out ideal batteries ($epsilon arrow.r 0$) and find equivalent resistance $R_"th"$ seen across the capacitor terminals.]
)

#v(8pt)

#callout(
  "Kirchhoff's Loop Rule Sign Convention (Never Miss a Sign)",
  [
    Pick a traversal direction (clockwise or counterclockwise) around any closed loop and add every potential change $Delta V$:
    - *Across a Battery ($-$ terminal to $+$ terminal):* $Delta V = +epsilon$ (and $-epsilon$ if traversing $+$ to $-$).
    - *Across a Resistor (moving *with* assumed current $I$):* $Delta V = -I R$ (and $+I R$ if moving *against* $I$).
    - *Across a Capacitor (moving from $+$ plate to $-$ plate):* $Delta V = -q / C$ (and $+q / C$ from $-$ to $+$).
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 11 Hidden-Clue Word-Problem Translations", "Decode College Board circuit, switch, and RC transient phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Ideal battery / negligible internal resistance"*], [Terminal voltage equals EMF ($Delta V_"term" = epsilon$) regardless of current $I$.],

  [*"Real battery with internal resistance $r$"*], [Terminal voltage drops under load: $Delta V_"term" = epsilon - I r$ (or $epsilon + I r$ while being charged!).],

  [*"Ideal ammeter / ideal voltmeter"*], [Ideal ammeter has $R_A = 0$ (acts like a wire in series); ideal voltmeter has $R_V = infinity$ (draws zero current in parallel).],

  [*"Switch closed at $t = 0$ (uncharged capacitor)"*], [$q(0^+) = 0$ and $Delta V_C(0^+) = 0$ (capacitor acts as a short-circuit wire at $t = 0^+$).],

  [*"Long time after switch is closed ($t arrow.r infinity$)"*], [Steady state reached: $d q / d t = 0 arrow.r.double I_C = 0$ (capacitor branch acts as an open break).],

  [*"One time constant ($t = tau = R C$)"*], [Charging: $q(tau) = 0.632 Q_"max"$; Discharging: $q(tau) = 0.368 Q_0$ and $i(tau) = 0.368 I_0$.],

  [*"Maximum power delivered to external load $R$"*], [Occurs when load resistance matches internal battery resistance ($R = r$), giving $P_"max" = epsilon^2 / (4 r)$.],

  [*"Ohmic material / constant resistivity $rho$"*], [$V = I R$ is linear ($R$ is constant); microscopically, $arrow(J) = sigma arrow(E) = arrow(E) / rho$.],

  [*"Total energy delivered by battery during charging"*], [$E_"batt" = Q_"max" epsilon = C epsilon^2$ (half stores in capacitor $1/2 C epsilon^2$, half dissipates as heat in $R$!).],

  [*"Switch thrown from position A to position B"*], [Capacitor charge $q$ cannot jump instantaneously: $q(t_"switch"^+) = q(t_"switch"^-)$.]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: CURRENT DENSITY, MICROSCOPIC OHM'S LAW & INTEGRALS
// ============================================================================
#section-banner("SECTION 1 • PART A", "Current Density, Drift Speed & Resistance Integrals", "Connecting microscopic charge carriers to macroscopic resistance R = integral (rho dx / A).")

#text(size: 9.3pt)[
  *1. Electric Current & Current Density ($arrow(J)$):*
  - *Instantaneous Current:* $I = (d q)/(d t)$ (in Amperes: $1 "A" = 1 "C/s"$); total charge passed is $Q = integral_(t_1)^(t_2) I(t) d t$.
  - *Current Density & Drift Speed:* For carrier density $n$ (carriers per $"m"^3$), carrier charge $q$, and drift speed $v_d$:
    $ arrow(J) = n q arrow(v)_d, quad I = integral arrow(J) dot d arrow(A) quad ("for uniform " J: I = J A = n q v_d A) $
  - *Microscopic Ohm's Law:* $arrow(J) = sigma arrow(E) = arrow(E) / rho$, where $sigma$ is conductivity and $rho = 1 / sigma$ is resistivity (in $Omega dot "m"$).

  *2. Macroscopic Resistance & Calculus Integrals:*
  For a uniform wire of length $L$ and constant cross-section $A$, $R = (rho L) / A$. When cross-sectional area $A(x)$ or resistivity $rho(x)$ varies along the current path:
  $ R = integral_0^L (rho(x) d x) / A(x) quad ("series slices " perp " current") quad "or" quad 1 / R = integral (d A) / (rho L) quad ("parallel shells " parallel " current") $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Resistance of a Tapered Frustum Cone & Radial Cylinder]
    #v(3pt)
    *Part A (Truncated Cone):* A solid copper frustum of length $L$ and uniform resistivity $rho$ tapers linearly from radius $a$ at $x = 0$ to radius $b$ at $x = L$, so $r(x) = a + ((b - a)/L) x$. Derive its axial resistance $R$.
    - *Slice into thin disks of thickness $d x$ and area $A(x) = pi [r(x)]^2$:*
      $ R = integral_0^L (rho d x) / (pi [a + ((b - a)/L) x]^2) = rho / pi [-L / (b - a) 1 / (a + ((b - a)/L) x)]_0^L = (rho L) / (pi (b - a)) (1 / a - 1 / b) = boxed((rho L) / (pi a b)) $
    #v(4pt)
    *Part B (Radial Cylindrical Shell):* Current flows *radially outward* from inner radius $a$ to outer radius $b$ through a hollow cylinder of length $L$ and resistivity $rho$.
    - *Slice into concentric cylindrical shells of radius $r$, thickness $d r$, and area $A(r) = 2 pi r L$:*
      $ R = integral_a^b (rho d r) / (2 pi r L) = boxed(rho / (2 pi L) ln(b / a)) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: EMF, INTERNAL RESISTANCE & POWER DISSIPATION
// ============================================================================
#section-banner("SECTION 1 • PART B", "Real EMF Sources, Terminal Voltage & Power Optimization", "Modeling internal battery resistance r and proving the Maximum Power Transfer Theorem.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Real Battery Terminal Voltage]
        #v(3pt)
        A real battery consists of an ideal EMF $epsilon$ in series with internal resistance $r$:
        - *Discharging (supplying current $I$):*
          $ Delta V_"term" = epsilon - I r $
        - *Open-circuit ($I = 0$):* $Delta V_"term" = epsilon$.
        - *Short-circuit ($R_"ext" = 0$):* $I_"short" = epsilon / r$.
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Electric Power Equations]
        #v(3pt)
        - *Total power converted by EMF:* $P_"EMF" = I epsilon$
        - *Power delivered to external load:* $P_"load" = I Delta V_"term"$
        - *Joule heating dissipated in resistor $R$:*
          $ P_R = I Delta V_R = I^2 R = (Delta V_R)^2 / R $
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Maximum Power Transfer Theorem Proof ($d P / d R = 0$)]
    #v(3pt)
    *Problem:* A battery of EMF $epsilon$ and fixed internal resistance $r$ is connected to a variable external load resistor $R$. Find the value of $R$ that maximizes the power $P(R)$ delivered to the external load, and find $P_"max"$.
    #v(3pt)
    *Calculus Proof:*
    1. *Express load power $P(R)$:* Current is $I = epsilon / (R + r)$, so $P(R) = I^2 R = (epsilon^2 R) / (R + r)^2$.
    2. *Differentiate with respect to $R$ and set $d P / d R = 0$:*
       $ (d P)/(d R) = epsilon^2 ((R + r)^2 (1) - R dot 2(R + r)) / (R + r)^4 = (epsilon^2 (r - R)) / (R + r)^3 = 0 arrow.r.double boxed(R = r) $
    3. *Maximum power delivered:* $P_"max" = (epsilon^2 r) / (r + r)^2 = boxed(epsilon^2 / (4 r))$ (at $50%$ efficiency, since equal power is dissipated inside $r$).
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: KIRCHHOFF'S JUNCTION & LOOP RULES
// ============================================================================
#section-banner("SECTION 2 • PART A", "Kirchhoff's Rules & Multi-Loop Circuit Systems", "Solving multi-battery networks using charge conservation at nodes and energy conservation around loops.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Kirchhoff's Junction Rule (Charge Conservation)]
        #v(3pt)
        At any node (branch point) in a steady-state DC circuit, total current entering equals total current leaving:
        $ sum I_"in" = sum I_"out" $
        *(If there are $N$ junctions, write $N - 1$ independent junction equations.)*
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Kirchhoff's Loop Rule (Energy Conservation)]
        #v(3pt)
        Around any closed conducting loop, the algebraic sum of all electric potential differences equals zero:
        $ sum_"loop" Delta V_i = 0 $
        *(If solving yields a negative current $I_k < 0$, the magnitude is exact and true flow is opposite your assumed arrow!)*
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Two-Battery, Three-Branch Multi-Loop Network]
    #v(3pt)
    *Problem:* A central resistor $R_3 = 4.0 Omega$ is connected in parallel between two battery branches: Left branch has $epsilon_1 = 12.0 "V"$ (positive terminal up) in series with $R_1 = 2.0 Omega$; Right branch has $epsilon_2 = 6.0 "V"$ (positive terminal up) in series with $R_2 = 6.0 Omega$. Find all three branch currents $I_1, I_2, I_3$ and the power dissipated in $R_3$.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Assign currents at top node:* Assume $I_1$ flows up through left branch into top node, $I_2$ flows up through right branch into top node, and $I_3$ flows down through center $R_3$:
       $ I_1 + I_2 = I_3 $
    2. *Left Loop (clockwise around left & center branches):*
       $ +12.0 - 2.0 I_1 - 4.0 I_3 = 0 arrow.r.double I_1 + 2.0 I_3 = 6.0 arrow.r.double I_1 = 6.0 - 2.0 I_3 $
    3. *Right Loop (counterclockwise around right & center branches):*
       $ +6.0 - 6.0 I_2 - 4.0 I_3 = 0 arrow.r.double 3.0 I_2 + 2.0 I_3 = 3.0 arrow.r.double I_2 = 1.0 - 2/3 I_3 $
    4. *Substitute into Junction Equation:*
       $ (6.0 - 2.0 I_3) + (1.0 - 2/3 I_3) = I_3 arrow.r.double 7.0 = (11 / 3) I_3 arrow.r.double boxed(I_3 = 21 / 11 "A" approx 1.91 "A down") $
       $ I_1 = 6.0 - 42 / 11 = boxed(24 / 11 "A" approx 2.18 "A up"), quad I_2 = 1.0 - 14 / 11 = boxed(-3 / 11 "A" approx 0.273 "A down") $
       *(Negative sign on $I_2$ means the $12.0 "V"$ battery actually charges the $6.0 "V"$ battery!)*
    5. *Power in $R_3$:* $P_3 = I_3^2 R_3 = (21 / 11)^2 (4.0) = boxed(14.6 "W")$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: RC CHARGING & DISCHARGING DIFFERENTIAL EQUATIONS
// ============================================================================
#section-banner("SECTION 2 • PART B", "RC Circuits: First-Order Differential Equations (ODEs)", "Deriving charging and discharging q(t), i(t), and V_C(t) via separation of variables.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Charging RC Circuit ($q(0) = 0$)]
        #v(3pt)
        - *Kirchhoff Loop ODE ($i = d q / d t$):*
          $ epsilon - R (d q)/(d t) - q / C = 0 arrow.r.double (d q)/(C epsilon - q) = (d t)/(R C) $
        - *Integrate from $0$ to $q(t)$ ($tau = R C$):*
          $ q(t) = boxed(C epsilon (1 - e^(-t / tau))) = Q_"max" (1 - e^(-t / tau)) $
        - *Current $i(t) = d q / d t$:*
          $ i(t) = boxed((epsilon / R) e^(-t / tau)) = I_0 e^(-t / tau) $
        - *Capacitor Voltage $V_C(t) = q(t) / C$:*
          $ V_C(t) = boxed(epsilon (1 - e^(-t / tau))) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Discharging RC Circuit ($q(0) = Q_0$)]
        #v(3pt)
        - *Kirchhoff Loop ODE ($i = -d q / d t$):*
          $ q / C + R (d q)/(d t) = 0 arrow.r.double (d q)/q = -(d t)/(R C) $
        - *Integrate from $Q_0$ to $q(t)$ ($tau = R C$):*
          $ q(t) = boxed(Q_0 e^(-t / tau)) $
        - *Discharge Current Magnitude $|i(t)|$:*
          $ |i(t)| = boxed((Q_0 / (R C)) e^(-t / tau)) = I_0 e^(-t / tau) $
        - *Capacitor Voltage $V_C(t) = q(t) / C$:*
          $ V_C(t) = boxed(V_0 e^(-t / tau)) $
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Exact Energy Accounting Proof During RC Charging]
    #v(3pt)
    *Problem:* Prove by integrating instantaneous resistor power $P_R(t) = [i(t)]^2 R$ from $t = 0$ to $t = infinity$ that *exactly half* ($1/2 C epsilon^2$) of the total energy delivered by the battery ($E_"batt" = C epsilon^2$) is dissipated as thermal energy in resistor $R$, regardless of the value of $R$.
    #v(3pt)
    *Calculus Proof:*
    $ E_"resistor" = integral_0^infinity [i(t)]^2 R d t = integral_0^infinity ((epsilon / R) e^(-t / (R C)))^2 R d t = (epsilon^2 / R) integral_0^infinity e^(-(2 t) / (R C)) d t $
    $ E_"resistor" = (epsilon^2 / R) [-(R C) / 2 e^(-(2 t) / (R C))]_0^infinity = (epsilon^2 / R) (0 - (-(R C) / 2)) = boxed(1/2 C epsilon^2) $
    Since $U_C = 1/2 C epsilon^2$ and $E_"resistor" = 1/2 C epsilon^2$, total battery work is $E_"batt" = U_C + E_"resistor" = C epsilon^2 = Q_"max" epsilon$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 8: SECTION 2 — PART C: MULTI-BRANCH RC SWITCH & THEVENIN TIME CONSTANT
// ============================================================================
#section-banner("SECTION 2 • PART C", "Multi-Branch RC Circuits: Switch States & Thevenin Time Constant", "Solving complex RC networks at t = 0+, steady state t -> infinity, and switch opening.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.3: Two-Resistor Parallel-Branch RC Transient Analysis]
    #v(3pt)
    *Problem:* A battery of EMF $epsilon = 30 "V"$ is connected in series with resistor $R_1 = 10 Omega$ and a parallel combination of resistor $R_2 = 20 Omega$ and an initially uncharged capacitor $C = 50 mu"F"$. Switch $S$ closes at $t = 0$.
    - *(a)* Find the current $I_1(0^+)$ through $R_1$ and $I_2(0^+)$ through $R_2$ immediately after $S$ closes ($t = 0^+$).
    - *(b)* Find the steady-state currents $I_1(infinity), I_2(infinity)$ and final capacitor charge $Q_"final"$ as $t arrow.r infinity$.
    - *(c)* After steady state is reached, switch $S$ is opened. Find the discharge time constant $tau_"dis"$ and initial discharge current $I_"dis"(0^+)$ through $R_2$.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) At $t = 0^+$ (Capacitor acts as short circuit, $Delta V_C = 0$):*
      - Since $C$ is in parallel with $R_2$, $Delta V_(R_2)(0^+) = Delta V_C(0^+) = 0 arrow.r.double boxed(I_2(0^+) = 0)$.
      - All current bypasses $R_2$ through the uncharged capacitor: $boxed(I_1(0^+) = epsilon / R_1 = 30 / 10 = 3.0 "A")$.
    - *(b) At $t arrow.r infinity$ (Capacitor acts as open break, $I_C = 0$):*
      - $R_1$ and $R_2$ are now in simple series: $boxed(I_1(infinity) = I_2(infinity) = epsilon / (R_1 + R_2) = 30 / 30 = 1.0 "A")$.
      - Capacitor voltage equals voltage across parallel $R_2$: $V_C(infinity) = I_2(infinity) R_2 = (1.0 "A")(20 Omega) = 20 "V"$.
      - Final charge: $Q_"final" = C V_C(infinity) = (50 mu"F")(20 "V") = boxed(1000 mu"C" = 1.0 "mC")$.
    - *(c) Switch $S$ Opened (Discharging solely through $R_2$):*
      - Opening $S$ isolates the $R_1$-battery branch, so $C$ discharges strictly through $R_2$:
        $ tau_"dis" = R_2 C = (20 Omega)(50 times 10^(-6) "F") = boxed(1.0 times 10^(-3) "s" = 1.0 "ms"), quad I_"dis"(0^+) = V_C(infinity) / R_2 = 20 / 20 = boxed(1.0 "A") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TOP 7 UNIT 11 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 11 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency Kirchhoff, power, and RC differential equation mistakes.")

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
  [Assuming an uncharged capacitor is an *open circuit* at $t = 0^+$],
  [Confuses $t = 0^+$ ($V_C = 0$, short circuit) with $t arrow.r infinity$ ($I_C = 0$, open circuit).],
  [At $t = 0^+$ (uncharged), replace $C$ with a wire; at $t arrow.r infinity$, replace $C$ with an open gap.],

  [*2*],
  [Assuming $V_C(infinity) = epsilon$ when another resistor sits in *parallel* with $C$],
  [In steady state, current flows through the parallel resistor, creating a voltage divider.],
  [Find $V_C(infinity)$ from the steady-state voltage across the parallel branch ($I_2 R_2 < epsilon$).],

  [*3*],
  [Using the charging time constant $tau_"chg"$ when a switch opens to discharge],
  [Opening a switch changes the active resistor path seen by the capacitor.],
  [Re-evaluate $R_"th"$ across $C$ for each new switch position ($tau = R_"th" C$).],

  [*4*],
  [Writing $i = +d q / d t$ during *discharging* without a minus sign],
  [Makes charge grow exponentially ($e^{+t/tau}$) instead of decaying ($e^{-t/tau}$).],
  [During discharge, charge leaves the positive plate, so $i = -d q / d t$.],

  [*5*],
  [Adding internal resistance $r$ with the wrong sign while *charging* a battery],
  [Forcing current *into* the $+$ terminal requires $Delta V_"term" = epsilon + I r > epsilon$.],
  [Discharging battery: $Delta V = epsilon - I r$; Charging battery: $Delta V = epsilon + I r$.],

  [*6*],
  [Assuming $E_"batt" = 1/2 C epsilon^2$ during RC charging],
  [Battery delivers $Q epsilon = C epsilon^2$; the missing $1/2 C epsilon^2$ heats the resistor.],
  [Always account for both $U_C = 1/2 C epsilon^2$ and $E_"resistor" = 1/2 C epsilon^2$.],

  [*7*],
  [Changing current arrows mid-problem after getting a negative value],
  [Flipping signs halfway breaks consistency across your remaining loop equations.],
  [Keep your original arrows fixed throughout; interpret a negative answer at the end.]
)

#v(8pt)
#callout(
  "Unit 11 Pre-Exam Diagnostic Checklist",
  [
    - *[ ] Boundary Check on Every RC ODE:* Plug $t = 0$ and $t arrow.r infinity$ into your derived $q(t)$ and $i(t)$ to confirm they match your initial and steady-state values!
    - *[ ] Sign Check on Kirchhoff Loops:* Confirm every resistor traversed *with* current has $-I R$ and every battery traversed $-$ to $+$ has $+epsilon$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 1 (NON-UNIFORM RESISTOR & POWER)
// ============================================================================
#section-banner("UNIT 11 • FRQ 1", "Non-Uniform Conductivity Cylinder & Internal Battery Optimization", "Suggested Time: 15 Minutes • 15 Points • Calculus Resistance & Power Maximization")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A solid cylindrical resistor of length $L$ and uniform cross-sectional area $A$ has a position-dependent electrical resistivity $rho(x) = rho_0 (1 + x / L)$ for $0 <= x <= L$, where $rho_0 > 0$. This resistor is connected across a real battery of EMF $epsilon$ and internal resistance $r$.

    - *(a)* *(4 pts)* Using $d R = (rho(x) d x) / A$, derive an expression for the total resistance $R_"cyl"$ of the cylinder in terms of $rho_0, L$, and $A$.
    - *(b)* *(4 pts)* When connected to the battery, derive the current $I$ in the circuit and the electric field magnitude $E(x)$ inside the cylinder as a function of position $x$.
    - *(c)* *(4 pts)* Find the value of area $A$ (in terms of $rho_0, L$, and $r$) that maximizes the total thermal power dissipated inside the cylinder, and calculate that maximum power $P_"max"$.
    - *(d)* *(3 pts)* Sketch $E(x)$ versus $x$ from $x = 0$ to $x = L$, clearly labeling $E(0)$ and $E(L)$.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 2 (MULTI-LOOP RC TRANSIENT ODE)
// ============================================================================
#section-banner("UNIT 11 • FRQ 2", "Multi-Branch RC Circuit: Switch Transients & ODE Proof", "Suggested Time: 15 Minutes • 15 Points • Differential Equation & Steady-State Analysis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* An ideal battery of EMF $epsilon$ is connected in series with resistor $R_1$ and a parallel pair consisting of resistor $R_2$ and an initially uncharged capacitor $C$. Switch $S$ is closed at $t = 0$. Express all answers in terms of $epsilon, R_1, R_2, C, t$, and fundamental constants.

    - *(a)* *(3 pts)* Determine the current $I_1(0^+)$ through $R_1$ and current $I_C(0^+)$ into the capacitor immediately after switch $S$ closes ($t = 0^+$).
    - *(b)* *(3 pts)* Determine the steady-state capacitor charge $Q_"final"$ and current $I_1(infinity)$ a long time after switch $S$ closes ($t arrow.r infinity$).
    - *(c)* *(5 pts)* Using Kirchhoff's Junction and Loop Rules for arbitrary time $t > 0$, set up and solve the first-order differential equation to derive $q(t)$ on the capacitor during charging.
    - *(d)* *(4 pts)* After steady state is reached, switch $S$ is opened at $t = 0_"new"$. Derive the discharging current $i_"dis"(t)$ through $R_2$ and calculate the total thermal energy dissipated in $R_2$ during discharge.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 3 (TWO-BATTERY KIRCHHOFF NETWORK)
// ============================================================================
#section-banner("UNIT 11 • FRQ 3", "Multi-Battery Kirchhoff Network & Power Balance", "Suggested Time: 15 Minutes • 15 Points • Linear System & Terminal Voltage")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* In a three-branch DC network, the left branch contains a real battery with EMF $epsilon_1 = 18.0 "V"$ and internal resistance $r_1 = 1.0 Omega$ in series with external resistor $R_1 = 5.0 Omega$. The middle branch contains a single load resistor $R_3 = 3.0 Omega$. The right branch contains a second real battery with EMF $epsilon_2 = 6.0 "V"$ (same polarity orientation as $epsilon_1$) and internal resistance $r_2 = 2.0 Omega$ in series with $R_2 = 4.0 Omega$.

    - *(a)* *(5 pts)* Write Kirchhoff's Junction and Loop equations and solve for the magnitude and direction of the current in each of the three branches.
    - *(b)* *(4 pts)* Calculate the terminal voltage $Delta V_"term, 1"$ across battery 1 and $Delta V_"term, 2"$ across battery 2.
    - *(c)* *(3 pts)* Calculate the total rate of chemical-to-electrical energy conversion in battery 1 and the rate at which electrical energy is stored chemically in battery 2.
    - *(d)* *(3 pts)* Verify conservation of energy by showing that total electrical power supplied equals total thermal power dissipated plus chemical charging power.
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
// PAGE 13: TIMED AP FREE-RESPONSE QUESTION 4 (RC DECAY LINEARIZATION LAB)
// ============================================================================
#section-banner("UNIT 11 • FRQ 4", "Experimental Design: Determining Unknown Capacitance via RC Decay", "Suggested Time: 15 Minutes • 15 Points • Logarithmic Linearization & Voltmeter Resistance")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A student charges an unknown capacitor $C$ to initial voltage $V_0 = 10.0 "V"$ and then discharges it through a precision resistor $R = 50.0 "k"Omega$, recording capacitor voltage $V_C(t)$ every $5.0 "s"$:

    #align(center)[
      #table(
        columns: 7,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*Time $t$ (s)*], [0.0], [5.0], [10.0], [15.0], [20.0], [25.0],
        [*Voltage $V_C$ (V)*], [10.0], [7.79], [6.07], [4.72], [3.68], [2.87],
      )
    ]

    - *(a)* *(3 pts)* Write the theoretical equation for $V_C(t)$ during discharge in terms of $V_0, R, C$, and $t$.
    - *(b)* *(4 pts)* Explain how to plot the data to obtain a straight line (state vertical axis $Y$, horizontal axis $X$, slope $m_"slope"$, and y-intercept $b$).
    - *(c)* *(4 pts)* Using the data at $t = 0.0 "s"$ and $t = 20.0 "s"$, calculate the experimental time constant $tau$ and the unknown capacitance $C$ in microfarads ($mu"F"$).
    - *(d)* *(4 pts)* Suppose the digital voltmeter connected in parallel across $C$ has a finite internal resistance $R_V = 1.0 "M"Omega$ (not infinite!). Would the experimentally measured capacitance $C_"meas"$ be *greater than*, *less than*, or *equal to* the true capacitance $C_"true"$? Justify quantitatively.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.4in,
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
#section-banner("READER RUBRICS • PART 1", "Unit 11 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Integrating series slices: $R_"cyl" = integral_0^L (rho_0 (1 + x / L) d x) / A = (rho_0 / A) [x + x^2 / (2 L)]_0^L = boxed((3 rho_0 L) / (2 A))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Current: $I = epsilon / (R_"cyl" + r) = boxed(epsilon / ((3 rho_0 L)/(2 A) + r))$ *(2 pts)*; local field $E(x) = J rho(x) = (I / A) rho_0 (1 + x / L) = boxed((epsilon rho_0 (1 + x / L)) / (3/2 rho_0 L + A r))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Maximum power occurs when load matches internal resistance ($R_"cyl" = r$): $(3 rho_0 L) / (2 A) = r arrow.r.double boxed(A = (3 rho_0 L) / (2 r))$ *(2 pts)*; $P_"max" = boxed(epsilon^2 / (4 r))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Linear straight line with positive slope rising from $E(0) = (epsilon rho_0) / (3/2 rho_0 L + A r)$ to $E(L) = 2 E(0)$. *(3 pts)*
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
    - At $t = 0^+$, uncharged $C$ shorts out $R_2$: $boxed(I_1(0^+) = I_C(0^+) = epsilon / R_1)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - At $t arrow.r infinity$, $I_C = 0$: $boxed(I_1(infinity) = epsilon / (R_1 + R_2))$, $V_C(infinity) = I_1 R_2 = (epsilon R_2)/(R_1 + R_2) arrow.r.double boxed(Q_"final" = (C epsilon R_2) / (R_1 + R_2))$ *(3 pts)*
  ],
  [*3 pts*],
  [*(c)*],
  [
    - Junction $I_1 = I_2 + d q / d t$ with $I_2 = q / (R_2 C)$; outer loop $epsilon - I_1 R_1 - q / C = 0$ yields $R_1 (d q)/(d t) + q (1/C + R_1/(R_2 C)) = epsilon$. Separating variables with $R_"th" = (R_1 R_2)/(R_1 + R_2)$ gives $q(t) = boxed((C epsilon R_2)/(R_1 + R_2) (1 - e^(-t / (R_"th" C))))$ *(5 pts)*
  ],
  [*5 pts*],
  [*(d)*],
  [
    - Discharging solely through $R_2$: $i_"dis"(t) = boxed((epsilon / (R_1 + R_2)) e^(-t / (R_2 C)))$ *(2 pts)*; thermal energy equals stored energy $U_0 = Q_"final"^2 / (2 C) = boxed(1/2 C ((epsilon R_2)/(R_1 + R_2))^2)$ *(2 pts)*
  ],
  [*4 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 15: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 12
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 11 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Junction $I_1 + I_2 = I_3$; Left loop $18.0 - 6.0 I_1 - 3.0 I_3 = 0 arrow.r.double I_1 = 3.0 - 0.5 I_3$; Right loop $6.0 - 6.0 I_2 - 3.0 I_3 = 0 arrow.r.double I_2 = 1.0 - 0.5 I_3$. Solving gives $4.0 = 2.0 I_3 arrow.r.double boxed(I_3 = 2.0 "A down")$, $boxed(I_1 = 2.0 "A up")$, $boxed(I_2 = 0.0 "A")$ *(5 pts)*
  ],
  [*5 pts*],
  [*(b)*],
  [
    - Battery 1: $Delta V_"term, 1" = epsilon_1 - I_1 r_1 = 18.0 - (2.0)(1.0) = boxed(16.0 "V")$ *(2 pts)*; Battery 2 ($I_2 = 0$): $Delta V_"term, 2" = epsilon_2 - 0 = boxed(6.0 "V")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Battery 1 conversion: $P_"chem, 1" = I_1 epsilon_1 = (2.0)(18.0) = boxed(36.0 "W")$ *(2 pts)*; Battery 2 ($I_2 = 0$): $boxed(0.0 "W")$ *(1 pt)*
  ],
  [*3 pts*],
  [*(d)*],
  [
    - Total thermal dissipation: $P_"diss" = I_1^2 (r_1 + R_1) + I_3^2 R_3 + I_2^2 (r_2 + R_2) = (2.0)^2 (6.0) + (2.0)^2 (3.0) + 0 = 24.0 + 12.0 = boxed(36.0 "W") = P_"chem, 1"$. *(3 pts)*
  ],
  [*3 pts*]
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
    - Exponential decay: $V_C(t) = boxed(V_0 e^(-t / (R C)))$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Take natural log: $ln V_C(t) = -(1 / (R C)) t + ln V_0$. Plot *$Y = ln V_C$* vs. *$X = t$*; slope $m_"slope" = boxed(-1 / (R C))$, y-intercept $b = boxed(ln V_0)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - At $t = 20.0 "s"$, $V_C(20.0) = 3.68 "V" = 0.368 V_0 = V_0 e^(-1) arrow.r.double boxed(tau = 20.0 "s")$ *(2 pts)*; $C = tau / R = 20.0 / (50.0 times 10^3) = boxed(4.00 times 10^(-4) "F" = 400 mu"F")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - *Less than* $C_"true"$ *(1 pt)*. The voltmeter sits in *parallel* with $R$, lowering effective discharge resistance to $R_"eff" = (R R_V)/(R + R_V) < R$. Since $tau_"meas" = R_"eff" C_"true"$ is smaller, dividing $tau_"meas"$ by the larger nominal $R$ yields $C_"meas" = tau_"meas" / R < C_"true"$ *(3 pts)*.
  ],
  [*4 pts*]
)

#v(6pt)
#callout(
  "Unit 11 Complete (60 Rubric Points) • Bridge to Unit 12: Magnetic Fields & Forces",
  [
    In Unit 11, you mastered moving charges inside wires and RC circuits. In *Unit 12: Magnetic Fields & Forces*, those moving charges generate and experience magnetic fields ($arrow(F)_B = q arrow(v) times arrow(B)$ and $d arrow(F)_B = I d arrow(l) times arrow(B)$) — culminating in *Biot-Savart Law* vector integrals and *Ampere's Law* symmetry proofs!
  ]
)
