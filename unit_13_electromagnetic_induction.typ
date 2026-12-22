// ============================================================================
// AP PHYSICS C: ELECTRICITY & MAGNETISM — UNIT 13 MASTERY VAULT
// Unit 13: Electromagnetic Induction (Faraday, Lenz, Motional EMF & Inductors)
// Chunk 1A (Pages 1–2): Cover Page & Master Induction Setup Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Electricity & Magnetism — Unit 13* #h(1fr) *Electromagnetic Induction & Inductors*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 13 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 13 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: ELECTRICITY & MAGNETISM
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 13: ELECTROMAGNETIC INDUCTION & INDUCTORS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Faraday's Law, Lenz's Law, Motional EMF & RL Differential Equations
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[14–20%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP E&M Exam Weight] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Core synthesis unit linking Mechanics ODEs & E&M fields]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[RL ODEs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Terminal Speed & Transients] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Sliding rails, induced E-fields & inductor energy density]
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
  UNIT 13 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Induction Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between flux integrals, motional EMF rails, and RL switch rules.],
  [*Pages 4–5*], [*Section 1 — Magnetic Flux, Faraday's Law, Lenz's Law & Motional EMF:* Non-uniform flux integrals, 3-step Lenz direction protocol, and sliding bar ODEs.],
  [*Pages 6–8*], [*Section 2 — Induced Electric Fields, Self/Mutual Inductance & Magnetic Energy:* Non-conservative $integral.cont arrow(E) dot d arrow(l) = -d Phi_B / d t$, solenoid $L$, and $u_B = B^2 / (2 mu_0)$.],
  [*Pages 9–11*], [*Section 3 — RL Circuits & Top 7 Unit 13 Score Killers:* $t = 0^+$ open-switch vs. $t arrow.r infinity$ short-circuit steady state, growth/decay ODEs, and exam traps.],
  [*Pages 12–16*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level derivation and lab practice with complete grading keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of RL Circuits: Opposite of Capacitors!",
  [
    Whenever a switch closes in a circuit containing an *ideal inductor* ($L$, zero wire resistance) with initial current $i(0) = 0$:
    1. *At $t = 0^+$ (Instant switch closes):* An inductor opposes sudden changes in current ($epsilon_L = -L d i / d t$), so $i_L(0^+) = 0$ — it acts like an *open break in the wire*!
    2. *At $t arrow.r infinity$ (Steady state):* Current is constant ($d i / d t = 0 arrow.r.double epsilon_L = 0$), so an ideal inductor acts like a *zero-resistance short-circuit wire*!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER INDUCTION SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Induction Setup Decision Matrix", "How to identify the exact induction law and differential equation in the first 30 seconds.")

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

  [*Stationary Loop in Changing $B(t)$ or Rotating Loop*],
  [Faraday's Law ($epsilon = -N (d Phi_B)/(d t)$)],
  [Compute $Phi_B(t) = integral arrow(B) dot d arrow(A)$ first, then differentiate with respect to $t$; find direction via Lenz's Law.],

  [*Conducting Bar Sliding on Rails in Uniform $B$*],
  [Motional EMF + Newton's 2nd Law],
  [$epsilon = B L v$, induced current $I = (B L v) / R$, magnetic braking force $F_B = I L B = (B^2 L^2 v) / R$ opposing velocity.],

  [*Cylindrical Region With Time-Varying $d B / d t$* (No wire needed)],
  [General Faraday Electric Field Law],
  [$integral.cont arrow(E) dot d arrow(l) = -(d Phi_B)/(d t) arrow.r.double E (2 pi r) = pi r^2 |d B / d t|$ (inside) or $pi R^2 |d B / d t|$ (outside).],

  [*Deriving Self-Inductance $L$ of a Coil Geometry*],
  [Flux-Linkage Ratio ($L = (N Phi_B) / I$)],
  [Assume current $I$, find $B$ via Ampere's Law, compute flux $Phi_B$ through one turn, and divide $N Phi_B$ by $I$.],

  [*RL Circuit — Asks for $i(t)$ or $V_L(t)$*],
  [Kirchhoff Loop ODE ($epsilon - i R - L (d i)/(d t) = 0$)],
  [Separate variables with time constant $tau_L = L / R$: growth $i(t) = (epsilon / R)(1 - e^(-t / tau_L))$, decay $i(t) = I_0 e^(-t / tau_L)$.]
)

#v(8pt)

#callout(
  "Lenz's Law 3-Step Direction Protocol (Zero Guessing)",
  [
    1. *Identify the existing field direction* ($arrow(B)_"ext"$) piercing the loop (into page, out of page, up, etc.).
    2. *Determine whether magnetic flux $|Phi_B|$ is INCREASING or DECREASING:*
       - If $|Phi_B|$ is *increasing*, the loop creates an induced field $arrow(B)_"ind"$ *OPPOSITE* to $arrow(B)_"ext"$ to fight the growth.
       - If $|Phi_B|$ is *decreasing*, the loop creates an induced field $arrow(B)_"ind"$ in the *SAME* direction as $arrow(B)_"ext"$ to prop it up.
    3. *Apply the Right-Hand Rule:* Point your right thumb along $arrow(B)_"ind"$; your fingers curl in the exact direction of induced current $I_"ind"$.
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 13 Hidden-Clue Word-Problem Translations", "Decode College Board Faraday, motional EMF, and inductor phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Rectangular loop pulled at constant speed $v$ out of uniform $B$"*], [Active edge cuts field lines: $|epsilon| = B L v$, current $I = (B L v) / R$, external pulling force $F_"pull" = (B^2 L^2 v) / R$.],

  [*"Loop completely inside uniform $B$ moving at speed $v$"*], [Magnetic flux $Phi_B = B A$ is *constant* ($d Phi_B / d t = 0$), so $epsilon = 0$ and $I_"ind" = 0$!],

  [*"Rectangular loop moving near a long straight current wire"*], [$B(r) = (mu_0 I) / (2 pi r)$ is *non-uniform* across the loop — integrate $Phi_B = integral_c^(c+w) ((mu_0 I) / (2 pi r)) L d r = ((mu_0 I L) / (2 pi)) ln((c + w) / c)$.],

  [*"Coil of $N$ turns rotating at angular speed $omega$ in uniform $B$"*], [$Phi_B(t) = N B A cos(omega t) arrow.r.double epsilon(t) = -d Phi_B / d t = N B A omega sin(omega t)$ (AC generator).],

  [*"Conducting rod of length $L$ pivoted at one end rotating at $omega$"*], [Tip moves at $v = omega L$, average bar speed is $v_"avg" = 1/2 omega L$: $|epsilon| = integral_0^L B (omega r) d r = 1/2 B omega L^2$.],

  [*"Metal bar sliding down inclined rails in vertical field $B$"*], [Flux area normal uses $cos theta$: $Phi_B = B (L x cos theta) arrow.r.double |epsilon| = B L v cos theta$, braking force along incline is $F_B = (B^2 L^2 v cos^2 theta) / R$.],

  [*"Terminal velocity $v_T$ of a falling conducting loop/bar"*], [Net force equals zero ($m g = F_B = (B^2 L^2 v_T) / R$), giving $v_T = (m g R) / (B^2 L^2)$.],

  [*"Total charge $Delta Q$ that flows around a loop during flux change"*], [$Delta Q = integral I d t = integral (|epsilon| / R) d t = |Delta Phi_B| / R$ (depends *only* on net flux change, independent of how fast it happens!).],

  [*"Ideal inductor immediately after switch closes ($t = 0^+$)"*], [$i_L(0^+) = 0$ (acts as an open circuit); full branch voltage drops across the inductor ($|V_L(0^+)| = epsilon$).],

  [*"Ideal inductor in steady state ($t arrow.r infinity$)"*], [$d i / d t = 0 arrow.r.double V_L(infinity) = 0$ (acts as a zero-resistance wire).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: MAGNETIC FLUX INTEGRALS & FARADAY'S LAW
// ============================================================================
#section-banner("SECTION 1 • PART A", "Magnetic Flux Integrals & Faraday's Law of Induction", "Computing Phi_B = integral B . dA across non-uniform fields and differentiating with respect to time.")

#text(size: 9.3pt)[
  *1. Magnetic Flux ($Phi_B$) & Faraday's Law:*
  - *Magnetic Flux:* $Phi_B = integral_"surface" arrow(B) dot d arrow(A) = integral B cos theta d A$ (units: $1 "Weber (Wb)" = 1 "T" dot "m"^2$).
  - *Faraday's Law of Induction:* For a tightly wound coil of $N$ identical turns, the induced EMF equals the negative time rate of change of magnetic flux through one turn:
    $ epsilon = -N (d Phi_B)/(d t) = -N d / (d t) (integral arrow(B) dot d arrow(A)) $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Rectangular Loop Pulled Away From a Long Current-Carrying Wire]
    #v(3pt)
    *Problem:* A long straight wire carries steady current $I_0$ upward ($+hat(j)$). A coplanar rectangular conducting loop of height $h$, width $w$, and total resistance $R$ lies to the right of the wire, with its near vertical edge at distance $x(t)$ moving away to the right at constant speed $v = d x / d t$. Derive *(a)* the instantaneous flux $Phi_B(x)$, *(b)* the induced EMF magnitude $|epsilon|$ and current direction, and *(c)* the external force $F_"ext"$ needed to maintain constant speed $v$.
    #v(3pt)
    *Step-by-Step Calculus Solution:*
    - *(a) Non-Uniform Flux Integral:* At distance $r$ to the right of the wire, $B(r) = (mu_0 I_0) / (2 pi r)$ points *into the page* ($-hat(k)$). Slice the loop into vertical strips of width $d r$ and area $d A = h d r$:
      $ Phi_B(x) = integral_x^(x+w) ((mu_0 I_0) / (2 pi r)) (h d r) = boxed((mu_0 I_0 h) / (2 pi) ln((x + w) / x)) $
    - *(b) Induced EMF & Lenz's Law Direction:* Differentiate $Phi_B(x(t))$ using the chain rule ($d x / d t = v$):
      $ |epsilon| = |(d Phi_B)/(d t)| = (mu_0 I_0 h) / (2 pi) |1 / (x + w) - 1 / x| (d x)/(d t) = boxed((mu_0 I_0 h w v) / (2 pi x (x + w))) $
      As the loop moves away, inward flux decreases; by Lenz's Law, $arrow(B)_"ind"$ points *into the page* to oppose the loss, so induced current flows *clockwise*.
    - *(c) External Force ($P_"mech" = P_"elec"$):* Power balance $F_"ext" v = epsilon^2 / R$ gives $F_"ext" = boxed(((mu_0 I_0 h w) / (2 pi x (x + w)))^2 v / R)$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: MOTIONAL EMF & SLIDING-RAIL DIFFERENTIAL EQUATIONS
// ============================================================================
#section-banner("SECTION 1 • PART B", "Motional EMF & Sliding-Rail Differential Equations", "Solving exponential velocity decay v(t) and terminal speed v_T for conductors in magnetic fields.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Frictionless Sliding Bar With Initial Speed $v_0$ (Exponential Decay)]
    #v(3pt)
    *Problem:* A metal bar of mass $m$ and length $L$ slides without friction on two horizontal parallel rails connected at the left end by resistor $R$. A uniform magnetic field $B$ points into the page ($-hat(k)$). At $t = 0$, the bar is given an initial rightward velocity $v_0$ and released. Derive $v(t)$, the total distance $x_"max"$ traveled before stopping, and verify energy conservation.
    #v(3pt)
    *Step-by-Step Calculus Solution:*
    1. *Motional EMF & Braking Force:* Flux grows as $Phi_B(x) = B L x$, so $|epsilon| = B L v$ and counterclockwise current is $I(v) = (B L v) / R$. By Right-Hand Rule, $arrow(F)_B = I (arrow(L) times arrow(B))$ points *leftward* (opposing motion):
       $ F_B = -I L B = -(B^2 L^2) / R v $
    2. *Newton's 2nd Law ODE & Separation of Variables:*
       $ m (d v)/(d t) = -(B^2 L^2) / R v arrow.r.double (d v)/v = -(B^2 L^2) / (m R) d t $
       Integrate from $v(0) = v_0$ to $v(t)$ (with characteristic braking time $tau = (m R) / (B^2 L^2)$):
       $ v(t) = boxed(v_0 e^(-(B^2 L^2 t) / (m R))) = v_0 e^(-t / tau) $
    3. *Total Stopping Distance ($x_"max" = integral_0^infinity v(t) d t$):*
       $ x_"max" = integral_0^infinity v_0 e^(-t / tau) d t = v_0 tau = boxed((m R v_0) / (B^2 L^2)) $
    4. *Total Thermal Energy Dissipated in $R$:*
       $ E_"thermal" = integral_0^infinity [I(t)]^2 R d t = integral_0^infinity ((B L v_0) / R)^2 R e^(-2 t / tau) d t = ((B^2 L^2 v_0^2) / R) (tau / 2) = boxed(1/2 m v_0^2) $
       *(100% of initial kinetic energy converts cleanly into Joule heating in resistor $R$!)*
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: INDUCED NON-CONSERVATIVE ELECTRIC FIELDS
// ============================================================================
#section-banner("SECTION 2 • PART A", "Induced Electric Fields: integral.cont E . dl = -d Phi_B / dt", "How a time-varying magnetic field generates curly, non-conservative electric fields in empty space.")

#text(size: 9.3pt)[
  *1. General Form of Faraday's Law:*
  A changing magnetic flux generates an induced electric field $arrow(E)_"ind"$ even in empty space where no conducting wire exists. Unlike electrostatic fields ($integral.cont arrow(E)_"static" dot d arrow(l) = 0$), induced electric fields form closed circular loops and are *non-conservative*:
  $ integral.cont arrow(E)_"ind" dot d arrow(l) = -(d Phi_B)/(d t) $
]

#v(4pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Cylindrical Solenoid With Linearly Increasing Magnetic Field $B(t) = alpha t$]
    #v(3pt)
    *Problem:* A long cylindrical region (or ideal solenoid) of radius $R$ contains a uniform axial magnetic field pointing into the page ($-hat(k)$) that increases linearly with time as $B(t) = alpha t$ ($alpha > 0$), with $B = 0$ outside ($r > R$). Derive the induced electric field magnitude $E(r)$ and direction *(a)* inside ($r < R$) and *(b)* outside ($r > R$).
    #v(3pt)
    *Step-by-Step Symmetry Proof:*
    - *(a) Inside ($r < R$):* Choose a concentric circular Amperian/Faraday loop of radius $r < R$. Flux inside is $Phi_B(t) = B(t) (pi r^2) = alpha pi r^2 t$:
      $ E(r) (2 pi r) = |(d Phi_B)/(d t)| = alpha pi r^2 arrow.r.double boxed(E_"in"(r) = (alpha r) / 2) quad ("linear in " r) $
    - *(b) Outside ($r > R$):* For a circular path of radius $r > R$, magnetic flux exists *only* inside radius $R$, so $Phi_B(t) = alpha pi R^2 t$:
      $ E(r) (2 pi r) = |(d Phi_B)/(d t)| = alpha pi R^2 arrow.r.double boxed(E_"out"(r) = (alpha R^2) / (2 r)) quad ("decays as " 1 / r) $
    - *Direction (Lenz's Law):* Because inward magnetic flux is increasing, induced current in a hypothetical ring would flow *counterclockwise* — so $arrow(E)_"ind"$ curls *counterclockwise* everywhere!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: SELF-INDUCTANCE, MUTUAL INDUCTANCE & ENERGY DENSITY
// ============================================================================
#section-banner("SECTION 2 • PART B", "Self-Inductance L, Mutual Inductance M & Magnetic Energy u_B", "Deriving L = N Phi_B / I for solenoids and toroids, plus magnetic energy density u_B = B^2 / (2 mu_0).")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Self-Inductance & Back-EMF]
        #v(3pt)
        - *Self-inductance definition* (units: $1 "Henry (H)" = 1 "T" dot "m"^2 / "A"$):
          $ L = (N Phi_B) / I $
        - *Self-induced EMF (Back-EMF):*
          $ epsilon_L = -L (d i)/(d t) $
        - *Mutual inductance ($M$ between two coils):*
          $ M = (N_2 Phi_(21)) / I_1 = (N_1 Phi_(12)) / I_2, quad epsilon_2 = -M (d i_1)/(d t) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Inductor Energy & Field Density]
        #v(3pt)
        - *Energy stored in inductor $L$:*
          $ U_L = integral_0^I L i d i = boxed(1/2 L I^2) $
        - *Magnetic energy density ($u_B$ in $"J/m"^3$):*
          $ u_B = boxed(B^2 / (2 mu_0)) $
        - *Total field energy in volume:*
          $ U_B = integral (B(r)^2) / (2 mu_0) d V $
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Derivation 2.2: Self-Inductance of an Ideal Solenoid & Toroid]
    #v(3pt)
    - *Part A (Ideal Solenoid of length $l$, cross-sectional area $A$, and $n = N / l$ turns per meter):*
      1. Interior magnetic field is $B = mu_0 n I$.
      2. Flux through each turn is $Phi_B = B A = mu_0 n I A$.
      3. Multiply by $N = n l$ turns and divide by $I$:
         $ L_"solenoid" = (N Phi_B) / I = ((n l)(mu_0 n I A)) / I = boxed(mu_0 n^2 A l = (mu_0 N^2 A) / l) $
    - *Part B (Rectangular-Cross-Section Toroid of $N$ turns, height $h$, inner radius $a$, outer radius $b$):*
      1. Inside core ($a < r < b$), $B(r) = (mu_0 N I) / (2 pi r)$ varies across the radial width!
      2. Integrate flux across differential strips $d A = h d r$ from $r = a$ to $r = b$:
         $ Phi_B = integral_a^b ((mu_0 N I) / (2 pi r)) (h d r) = (mu_0 N I h) / (2 pi) ln(b / a) arrow.r.double L_"toroid" = (N Phi_B) / I = boxed((mu_0 N^2 h) / (2 pi) ln(b / a)) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 8: SECTION 3 — PART A: RL CIRCUITS GROWTH & DECAY DIFFERENTIAL EQUATIONS
// ============================================================================
#section-banner("SECTION 3 • PART A", "RL Circuits: Current Growth & Decay Differential Equations", "Solving Kirchhoff loop ODEs with inductors and analyzing multi-branch RL switch states.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Energizing RL Circuit ($i(0) = 0$)]
        #v(3pt)
        - *Kirchhoff Loop ODE ($tau_L = L / R$):*
          $ epsilon - i R - L (d i)/(d t) = 0 arrow.r.double (d i)/(epsilon / R - i) = (R / L) d t $
        - *Current growth $i(t)$:*
          $ i(t) = boxed((epsilon / R) (1 - e^(-t / tau_L))) = I_"max" (1 - e^(-t / tau_L)) $
        - *Inductor back-EMF magnitude $|V_L(t)|$:*
          $ |V_L(t)| = L (d i)/(d t) = boxed(epsilon e^(-t / tau_L)) $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. De-Energizing RL Circuit ($i(0) = I_0$)]
        #v(3pt)
        - *Kirchhoff Loop ODE (Battery bypassed):*
          $ -i R - L (d i)/(d t) = 0 arrow.r.double (d i)/i = -(R / L) d t $
        - *Current decay $i(t)$:*
          $ i(t) = boxed(I_0 e^(-t / tau_L)) $
        - *Inductor voltage magnitude $|V_L(t)|$:*
          $ |V_L(t)| = L |(d i)/(d t)| = boxed(I_0 R e^(-t / tau_L)) $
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Two-Resistor Parallel-Branch RL Switch Transient]
    #v(3pt)
    *Problem:* A battery of EMF $epsilon = 24 "V"$ is connected in series with resistor $R_1 = 4.0 Omega$ and a parallel pair consisting of resistor $R_2 = 12.0 Omega$ and an ideal inductor $L = 0.60 "H"$. Switch $S$ closes at $t = 0$.
    - *(a)* Find currents $I_1(0^+)$, $I_2(0^+)$, and $I_L(0^+)$ immediately after $S$ closes ($t = 0^+$).
    - *(b)* Find steady-state currents $I_1(infinity)$, $I_2(infinity)$, $I_L(infinity)$ and stored magnetic energy $U_L(infinity)$ as $t arrow.r infinity$.
    - *(c)* After steady state is reached, switch $S$ is opened. Find the decay time constant $tau_"decay"$ and initial voltage across $R_2$.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) At $t = 0^+$ (Inductor acts as open break, $I_L(0^+) = 0$):* All current flows through $R_1$ and $R_2$ in series:
      $ boxed(I_L(0^+) = 0), quad boxed(I_1(0^+) = I_2(0^+) = epsilon / (R_1 + R_2) = 24 / (4.0 + 12.0) = 1.5 "A") $
    - *(b) At $t arrow.r infinity$ (Inductor acts as short-circuit wire, $V_L = 0$):* $L$ shorts out parallel resistor $R_2$ completely!
      $ boxed(I_2(infinity) = 0), quad boxed(I_1(infinity) = I_L(infinity) = epsilon / R_1 = 24 / 4.0 = 6.0 "A"), quad U_L(infinity) = 1/2 L I_L^2 = 1/2 (0.60)(6.0)^2 = boxed(10.8 "J") $
    - *(c) Switch $S$ Opened (Inductor discharges through $R_2$):* Inductor current cannot jump ($I_L(0_"new"^+) = 6.0 "A"$), so $6.0 "A"$ is forced through $R_2$:
      $ tau_"decay" = L / R_2 = 0.60 / 12.0 = boxed(0.050 "s" = 50 "ms"), quad V_(R_2)(0_"new"^+) = I_L R_2 = (6.0 "A")(12.0 Omega) = boxed(72 "V") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TOP 7 UNIT 13 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 13 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency Faraday, Lenz, motional EMF, and inductor mistakes.")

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
  [Treating an inductor like a capacitor at $t = 0^+$ and $t arrow.r infinity$],
  [Inductors oppose *current* change ($i_L(0^+) = 0$ open), opposite of capacitors ($V_C(0^+) = 0$ short).],
  [At $t = 0^+$, $L$ is an *open break*; at $t arrow.r infinity$, ideal $L$ is a *short-circuit wire*.],

  [*2*],
  [Writing RL time constant as $tau = R L$ instead of $tau = L / R$],
  [$R L$ has units of $Omega dot "H" = Omega^2 dot "s"$, not seconds!],
  [Always divide inductance by resistance: $tau_L = L / R$ (in seconds).],

  [*3*],
  [Using $Phi_B = B A$ when a loop sits next to a long straight wire],
  [$B(r) = mu_0 I / (2 pi r)$ varies across the loop width and must be integrated.],
  [Integrate $Phi_B = integral B(r) h d r$ across the loop's radial width.],

  [*4*],
  [Thinking a loop moving inside a *uniform* $B$ field has induced current],
    [When the entire loop stays inside uniform $B$, $d Phi_B / d t = 0 arrow.r.double epsilon = 0$.],
  [Induced EMF occurs *only* while entering/exiting the field or if $B(t)$ changes.],

  [*5*],
  [Assuming $arrow(E)_"ind"$ is zero outside a solenoid where $B = 0$],
  [$integral.cont arrow(E) dot d arrow(l) = -d Phi_B / d t$ depends on flux *enclosed* inside $r < R$.],
  [Outside a changing solenoid ($r > R$), $E(r) = (R^2 / (2 r)) |d B / d t| != 0$.],

  [*6*],
  [Forgetting that inductor current *cannot drop instantaneously* when a switch opens],
  [Opening a switch forces $I_L(0^-)$ through whatever parallel resistor remains.],
  [Keep $i_L(0^+) = i_L(0^-)$ continuous across any switching event.],

  [*7*],
  [Dropping $cos theta$ in $Phi_B = B A cos theta$ for tilted or rotating coils],
  [Measures area normal $hat(n)$ vs. $arrow(B)$; when coil plane is parallel to $arrow(B)$, $theta = 90^degree$ and $Phi_B = 0$.],
  [Always measure $theta$ between the *perpendicular area normal* $hat(n)$ and $arrow(B)$.]
)

#pagebreak()
// ============================================================================
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 1 (INCLINED SLIDING RAIL ODE)
// ============================================================================
#section-banner("UNIT 13 • FRQ 1", "Motional EMF: Sliding Conducting Bar on Inclined Rails", "Suggested Time: 15 Minutes • 15 Points • Newton's 2nd Law ODE & Terminal Speed")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Two parallel frictionless conducting rails separated by width $L$ are inclined at angle $theta$ above the horizontal and connected at the top end by a resistor $R$. A uniform magnetic field $arrow(B) = B hat(k)$ points vertically upward throughout the region. A metal bar of mass $m$ and negligible resistance is placed horizontally across the rails and released from rest at $t = 0$.

    - *(a)* *(3 pts)* As the bar slides down the incline at instantaneous speed $v$, derive the magnitude of the induced EMF $|epsilon|$ and current $I$ in terms of $B, L, v, theta$, and $R$.
    - *(b)* *(4 pts)* Determine the magnitude and direction of the magnetic force $arrow(F)_B$ acting on the bar, and show that the component of magnetic force opposing motion *up* the incline equals $((B^2 L^2 cos^2 theta) / R) v$.
    - *(c)* *(5 pts)* Write Newton's 2nd Law along the incline and solve the first-order differential equation to derive $v(t)$ as a function of time $t$.
    - *(d)* *(3 pts)* Derive the bar's terminal speed $v_T$ and verify that at terminal speed, the rate of gravitational potential energy loss equals the rate of Joule heating ($I^2 R$) in resistor $R$.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 2 (TIME-VARYING SOLENOID & RING)
// ============================================================================
#section-banner("UNIT 13 • FRQ 2", "Induced Electric Field & Concentric Conducting Ring", "Suggested Time: 15 Minutes • 15 Points • Non-Conservative E-Field & Flux Rate")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A long ideal solenoid of radius $R_1 = 0.050 "m"$ has $n = 800 "turns/m"$ and carries a time-varying current $I(t) = I_0 e^(-beta t)$, where $I_0 = 5.0 "A"$ and $beta = 4.0 "s"^(-1)$, directed counterclockwise when viewed from above (producing an upward magnetic field $+hat(k)$ inside the solenoid). A single circular conducting loop of radius $R_2 = 0.12 "m"$ ($R_2 > R_1$) and total resistance $R_"loop" = 0.25 Omega$ encircles the solenoid concentrically.

    - *(a)* *(4 pts)* Derive an expression for the magnetic flux $Phi_B(t)$ through the outer conducting loop for $t >= 0$.
    - *(b)* *(4 pts)* Derive the induced EMF magnitude $|epsilon(t)|$ and current $I_"loop"(t)$ in the outer loop, and state whether $I_"loop"$ flows *clockwise* or *counterclockwise* when viewed from above.
    - *(c)* *(4 pts)* Using $integral.cont arrow(E) dot d arrow(l) = -d Phi_B / d t$, calculate the magnitude of the induced electric field $E_"ind"$ at radial distance $r = R_2 = 0.12 "m"$ at $t = 0$.
    - *(d)* *(3 pts)* Calculate the total net charge $Delta Q$ that flows around the outer conducting loop from $t = 0$ to $t arrow.r infinity$.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 3 (MULTI-LOOP RL SWITCH TRANSIENT)
// ============================================================================
#section-banner("UNIT 13 • FRQ 3", "Multi-Loop RL Circuit: Switch Transients & Energy Balance", "Suggested Time: 15 Minutes • 15 Points • Inductor Differential Equation & Power")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* An ideal battery of EMF $epsilon = 15.0 "V"$ is connected in series with resistor $R_1 = 3.0 Omega$ and a parallel branch consisting of resistor $R_2 = 6.0 Omega$ and an ideal inductor $L = 0.40 "H"$. Switch $S$ is closed at $t = 0$.

    - *(a)* *(3 pts)* Determine the current $I_1(0^+)$ through $R_1$, $I_2(0^+)$ through $R_2$, and $I_L(0^+)$ through the inductor immediately after $S$ closes ($t = 0^+$).
    - *(b)* *(3 pts)* Determine the steady-state currents $I_1(infinity)$, $I_2(infinity)$, and $I_L(infinity)$ a long time after $S$ closes ($t arrow.r infinity$).
    - *(c)* *(5 pts)* Set up and solve the first-order differential equation to derive the inductor current $i_L(t)$ for all $t >= 0$.
    - *(d)* *(4 pts)* After steady state is reached, switch $S$ is opened. Calculate the initial thermal power dissipated in $R_2$ immediately after $S$ opens, and calculate the total thermal energy dissipated in $R_2$ from the moment $S$ opens until current ceases.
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
// PAGE 13: TIMED AP FREE-RESPONSE QUESTION 4 (FARADAY INDUCTION & MUTUAL LAB)
// ============================================================================
#section-banner("UNIT 13 • FRQ 4", "Experimental Design: Determining mu_0 via Solenoid Mutual Induction", "Suggested Time: 15 Minutes • 15 Points • AC Flux Rate & Linearization Lab")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A student determines $mu_0$ by inserting a small secondary pickup coil ($N_2 = 200 "turns"$, cross-sectional area $A_2 = 4.0 times 10^(-4) "m"^2$) coaxially inside a long primary solenoid ($n_1 = 1200 "turns/m"$). A function generator drives a sinusoidal current $I_1(t) = I_"max" sin(2 pi f t)$ through the primary solenoid at fixed amplitude $I_"max" = 0.50 "A"$ across various frequencies $f$, and an oscilloscope measures peak induced EMF $epsilon_"max"$ across the secondary coil:

    #align(center)[
      #table(
        columns: 6,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*Frequency $f$ (Hz)*], [100], [200], [300], [400], [500],
        [*Peak EMF $epsilon_"max"$ (mV)*], [23.7], [47.4], [71.1], [94.8], [118.4],
      )
    ]

    - *(a)* *(4 pts)* Using Faraday's Law ($epsilon_2 = -N_2 d Phi_B / d t$), derive an expression for the peak induced EMF $epsilon_"max"$ in terms of $mu_0, n_1, N_2, A_2, I_"max"$, and $f$.
    - *(b)* *(3 pts)* Identify what to plot on the vertical ($Y$) and horizontal ($X$) axes to obtain a linear graph, and write an explicit formula for the theoretical slope $m_"slope"$.
    - *(c)* *(4 pts)* Using the data at $f = 500 "Hz"$ ($epsilon_"max" = 0.1184 "V"$) with $n_1 = 1200 "m"^(-1)$, $N_2 = 200$, $A_2 = 4.0 times 10^(-4) "m"^2$, and $I_"max" = 0.50 "A"$, calculate the experimental value of $mu_0$ and its percent error relative to $4 pi times 10^(-7) "T" dot "m/A"$.
    - *(d)* *(4 pts)* Suppose the pickup coil axis is accidentally tilted by angle $phi = 25^degree$ relative to the primary solenoid axis. State whether the experimentally determined $mu_0$ would be *greater than*, *less than*, or *equal to* the true value, and justify quantitatively.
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
#section-banner("READER RUBRICS • PART 1", "Unit 13 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Normal flux area $A_"perp" = L x cos theta arrow.r.double |epsilon| = d Phi_B / d t = boxed(B L v cos theta)$, $I = boxed((B L v cos theta) / R)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Current flows across bar so $arrow(F)_B = I (arrow(L) times arrow(B))$ points *horizontally to the right* ($F_B = I L B = (B^2 L^2 v cos theta)/R$) *(2 pts)*. Projecting up the incline multiplies by $cos theta$: $F_"up" = F_B cos theta = boxed(((B^2 L^2 cos^2 theta) / R) v)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - ODE: $m (d v)/(d t) = m g sin theta - ((B^2 L^2 cos^2 theta) / R) v$. Separating variables ($tau = (m R)/(B^2 L^2 cos^2 theta)$) with $v(0) = 0$: $v(t) = boxed(((m g R sin theta) / (B^2 L^2 cos^2 theta)) (1 - e^(-t / tau)))$ *(5 pts)*
  ],
  [*5 pts*],
  [*(d)*],
  [
    - Terminal speed ($t arrow.r infinity$): $v_T = boxed((m g R sin theta) / (B^2 L^2 cos^2 theta))$ *(1.5 pts)*. Power check: $P_"grav" = m g v_T sin theta = (m^2 g^2 R sin^2 theta)/(B^2 L^2 cos^2 theta) = ((B L v_T cos theta)/R)^2 R = I_T^2 R$ *(1.5 pts)*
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
    - Field exists *only inside solenoid radius $R_1$* ($A = pi R_1^2$): $Phi_B(t) = B(t) (pi R_1^2) = boxed(mu_0 n I_0 pi R_1^2 e^(-beta t))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $|epsilon(t)| = |d Phi_B / d t| = boxed(mu_0 n I_0 pi R_1^2 beta e^(-beta t))$ *(2 pts)*; $I_"loop"(t) = boxed((mu_0 n I_0 pi R_1^2 beta e^(-beta t)) / R_"loop")$ *(1 pt)*. Since upward flux is *decreasing*, Lenz's Law gives upward $arrow(B)_"ind" arrow.r.double$ *counterclockwise* when viewed from above *(1 pt)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $E_"ind" (2 pi R_2) = |epsilon(0)| arrow.r.double E_"ind" = (mu_0 n I_0 R_1^2 beta) / (2 R_2) = ((4 pi times 10^(-7))(800)(5.0)(0.050)^2 (4.0)) / (2 (0.12)) = boxed(2.09 times 10^(-4) "V/m")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Total charge: $Delta Q = |Delta Phi_B| / R_"loop" = (mu_0 n I_0 pi R_1^2) / R_"loop" = ((4 pi times 10^(-7))(800)(5.0) pi (0.050)^2) / 0.25 = boxed(1.58 times 10^(-4) "C")$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 15: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 14
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 13 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - At $t = 0^+$, $L$ is open: $boxed(I_L(0^+) = 0)$, $boxed(I_1(0^+) = I_2(0^+) = 15.0 / (3.0 + 6.0) = 1.67 "A")$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - At $t arrow.r infinity$, $L$ shorts out $R_2$: $boxed(I_2(infinity) = 0)$, $boxed(I_1(infinity) = I_L(infinity) = 15.0 / 3.0 = 5.0 "A")$ *(3 pts)*
  ],
  [*3 pts*],
  [*(c)*],
  [
    - Junction $I_1 = I_2 + i_L$ and $I_2 R_2 = L (d i_L)/(d t)$; outer loop $epsilon - I_1 R_1 - L (d i_L)/(d t) = 0$ yields $L (1 + R_1/R_2) (d i_L)/(d t) + i_L R_1 = epsilon$. With $R_"th" = (R_1 R_2)/(R_1 + R_2) = 2.0 Omega$ and $tau_L = L / R_"th" = 0.20 "s"$, $i_L(t) = boxed(5.0 (1 - e^(-5.0 t)) "A")$ *(5 pts)*
  ],
  [*5 pts*],
  [*(d)*],
  [
    - Opening $S$ forces $I_L = 5.0 "A"$ through $R_2 = 6.0 Omega$: $P_0 = I_L^2 R_2 = (5.0)^2 (6.0) = boxed(150 "W")$ *(2 pts)*; total thermal energy equals stored inductor energy $U_L = 1/2 L I_L^2 = 1/2 (0.40)(5.0)^2 = boxed(5.0 "J")$ *(2 pts)*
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
    - $Phi_B(t) = mu_0 n_1 I_"max" A_2 sin(2 pi f t) arrow.r.double epsilon_2(t) = -N_2 (d Phi_B)/(d t) = -2 pi f mu_0 n_1 N_2 A_2 I_"max" cos(2 pi f t)$, so peak EMF is $epsilon_"max" = boxed(2 pi mu_0 n_1 N_2 A_2 I_"max" f)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Plot *$Y = epsilon_"max"$* versus *$X = f$*; slope $m_"slope" = boxed(2 pi mu_0 n_1 N_2 A_2 I_"max")$ *(3 pts)*
  ],
  [*3 pts*],
  [*(c)*],
  [
    - $mu_0 = epsilon_"max" / (2 pi n_1 N_2 A_2 I_"max" f) = 0.1184 / (2 pi (1200)(200)(4.0 times 10^(-4))(0.50)(500)) = 0.1184 / 150.80 = boxed(7.85 times 10^(-7) "T" dot "m/A")$ ($37.5\%$ error vs. $1.257 times 10^(-6)$) *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - *Less than* the true value *(1 pt)*. Tilting by $phi = 25^degree$ reduces intercepted flux by $cos 25^degree = 0.906$, lowering $epsilon_"max"$ and the measured slope by $9.4\%$, which directly yields a smaller calculated $mu_0$ *(3 pts)*.
  ],
  [*4 pts*]
)

#v(6pt)
#callout(
  "Unit 13 Complete (60 Rubric Points) • Bridge to Unit 14: LC/RLC Oscillations & Maxwell's Equations",
  [
In Unit 13, you mastered inductors ($L$) and Faraday's Law. In Unit 14: LC/RLC Oscillations & Maxwell's Equations (the capstone of AP Physics C: E&M), we pair capacitors ($C$) with inductors ($L$) to derive second-order harmonic oscillator ODEs ($omega_0 = 1 / sqrt(L C)$), damped RLC energy decay, Maxwell's displacement current ($I_D = epsilon_0 d Phi_E / d t$), and all four unified Maxwell's Equations!
]
)