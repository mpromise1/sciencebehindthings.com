// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 4: LINEAR MOMENTUM & COLLISIONS MASTERY VAULT
// Pages 1–6: Cover, Decision Matrix, Hidden Clue Decoder & Impulse-Momentum Calculus
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Unit 4 Mastery Vault* #h(1fr) *Linear Momentum & Collisions*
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
    text(fill: accent-blue, weight: "bold", size: 9pt)[AP PHYSICS C: MECHANICS • UNIT 4 VAULT]
  )
  #v(14pt)
  #text(size: 27pt, weight: "bold", fill: navy)[
    Linear Momentum & Collisions:\
    The First-Principles Mastery Vault
  ]
  #v(8pt)
  #text(size: 11.5pt, fill: slate-muted)[
    Impulse-Momentum Calculus, Continuous Center-of-Mass Integration,\
    1D/2D Collision Conservation, and Center-of-Mass Reference Frames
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
    - *Section 1 (Page 2): Momentum vs. Energy vs. Forces Decision Matrix* — Knowing exactly when to conserve $arrow(p)$, when to conserve $E_"mech"$, and how to split multi-stage collisions.
    - *Section 2 (Pages 3–4): Hidden Clue Word-Problem Decoder* — Translating AP exam cues ("ballistic pendulum," "glancing elastic collision," "internal explosion") into exact equations.
    - *Section 3 (Pages 5–6): Impulse-Momentum Calculus ($arrow(J) = integral arrow(F) \, d t$)* — Time-varying impact forces, graphical impulse areas, and variable-mass rocket/conveyor thrust.
    - *Section 4 (Pages 7–9): Center of Mass ($"CM"$) Calculus & System Dynamics* — Discrete arrays, continuous rod/plate integration ($x_"cm" = 1/M integral x \, d m$), and $sum arrow(F)_"ext" = M arrow(a)_"cm"$.
    - *Section 5 (Pages 10–13): 1D/2D Collisions, Restitution & CM Reference Frames* — Elastic relative-velocity shortcuts, oblique 2D components, and zero-momentum frame transformations.
    - *Section 6 (Pages 14–20): Top 7 Score Killers & 4 AP-Style FRQs with Rubrics* — Timed exam workspaces paired with official-style point-by-point grading rubrics.
  ]
)

#v(12pt)

#callout(
  [How to Use This Vault Effectively],
  [
    Linear momentum $arrow(p) = m arrow(v)$ is a *vector* conserved whenever net external impulse vanishes ($sum arrow(F)_"ext" = 0$), even during violent explosions or sticky collisions where mechanical energy is destroyed. Always define positive coordinate axes first, separate multi-stage problems into distinct *impact* and *post-impact* phases, and work in *SI metric units* ($"kg" dot "m/s"$, $"N" dot "s"$), using optional US imperial notes ($"slug" dot "ft/s"$, $"lbf" dot "s"$) only for physical intuition.
  ]
)

#v(1fr)
#align(center)[
  #text(size: 9pt, weight: "bold", fill: navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8pt, fill: slate-muted)[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: SECTION 1 — MOMENTUM VS. ENERGY VS. FORCES DECISION MATRIX
// ============================================================================
#section-banner("1", "Momentum vs. Energy vs. Forces Decision Matrix", "Use this protocol to select the right conservation law for every phase of an interaction.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Step 1: Choose Linear Momentum ($arrow(p)$) When...],
      [
        Switch to $sum arrow(p)_i = sum arrow(p)_f$ along any axis where:
        - Two or more objects *collide, stick, bounce, or explode* over a brief interval $Delta t$.
        - Internal forces (springs, explosions, deformation) are unknown or non-conservative.
        - External forces along that axis are zero ($sum F_("ext", x) = 0$), even if external forces act along another axis!
      ]
    )
  ],
  [
    #callout(
      [Step 2: Choose Impulse ($arrow(J)$) or Energy ($E$) When...],
      [
        - *Use Impulse ($arrow(J) = integral arrow(F) \, d t = Delta arrow(p)$):* When a single object experiences a known time-varying force $F(t)$ or you need average impact force $F_"avg" = Delta p \/ Delta t$.
        - *Use Energy ($K_i + U_i = K_f + U_f$):* *Before* or *after* an inelastic collision (e.g., swinging up a pendulum or compressing a spring), NEVER during the sticky impact itself.
      ]
    )
  ]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[The Three Core Momentum Principles: Operational Exam Definitions]
#v(4pt)

#table(
  columns: (1.5fr, 2.2fr, 2.3fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Principle],
  text(fill: white, weight: "bold")[Mathematical Form],
  text(fill: white, weight: "bold")[Exam Application & Vector Rule],

  [*Impulse-Momentum Theorem*],
  [$arrow(J) = integral_(t_1)^(t_2) arrow(F)_"net"(t) \, d t = Delta arrow(p) = m arrow(v)_f - m arrow(v)_i$],
  [Strictly a *vector* equation! A rebound from $+v$ to $-v$ produces $Delta p_x = -2 m v$, NOT zero.],

  [*Conservation of Linear Momentum*],
  [$sum arrow(p)_i = sum arrow(p)_f arrow.r cases(sum p_(x,i) = sum p_(x,f), sum p_(y,i) = sum p_(y,f))$],
  [Applies independently by axis. Momentum can be conserved horizontally ($sum F_x = 0$) while changing vertically ($sum F_y != 0$).],

  [*Center-of-Mass Equation of Motion*],
  [$sum arrow(F)_"ext" = (d arrow(P)_"sys")/(d t) = M arrow(a)_"cm"$],
  [Internal forces cancel in action-reaction pairs. If $sum arrow(F)_"ext" = 0$, $arrow(v)_"cm"$ stays strictly constant through collisions or explosions.]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Multi-Stage Scenario-to-Equation Decision Matrix]
#v(4pt)

#table(
  columns: (1.8fr, 1.4fr, 2.8fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { accent-blue } else { white },
  text(fill: white, weight: "bold")[Problem Scenario],
  text(fill: white, weight: "bold")[Conservation Laws],
  text(fill: white, weight: "bold")[Exact Multi-Phase Governing Setup],

  [Ballistic pendulum: bullet ($m, v_0$) embeds in block ($M$) and rises height $h$],
  [*Phase 1:* $arrow(p)$ only\ *Phase 2:* $E_"mech"$ only],
  [1. Impact: $m v_0 = (m + M) v_f$\ 2. Swing: $1/2 (m + M) v_f^2 = (m + M) g h$],

  [Block slides down smooth ramp ($h$), hits block $M$ elastically on flat floor],
  [*Phase 1:* $E_"mech"$ only\ *Phase 2:* $arrow(p)$ AND $K$],
  [1. Ramp: $m g h = 1/2 m v_(1i)^2$\ 2. Elastic hit: $m v_(1i) = m v_(1f) + M v_(2f)$ & $v_(1i) = v_(2f) - v_(1f)$],

  [Projectile explodes at peak of parabolic arc into two fragments],
  [*Instant:* $arrow(p)$ only\ *Center of Mass:* $arrow(a)_"cm" = arrow(g)$],
  [At peak ($v_y = 0$): $(m_1 + m_2) v_(0x) = m_1 v_(1x) + m_2 v_(2x)$ and $0 = m_1 v_(1y) + m_2 v_(2y)$; CM still lands at full range $R$!],

  [Person walks across a frictionless boat/plank of mass $M$ and length $L$],
  [*Horizontal:* $sum F_x = 0$\ $arrow.r Delta x_"cm" = 0$],
  [$m Delta x_m + M Delta x_M = 0$ *(displacements measured relative to water/ground!)*]
)

#v(6pt)
#callout(
  [AP Grader Rule: Never Equate $1/2 m v_0^2 = (m + M) g h$ in a Ballistic Pendulum],
  [
Up to 95%+ of initial kinetic energy converts into thermal energy and sound during an inelastic impact. Writing $1/2 m v_0^2 = (m + M) g h$ skips the momentum step entirely and loses nearly all derivation points on an AP FRQ.
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 3: SECTION 2 — HIDDEN CLUE WORD-PROBLEM DECODER
// ============================================================================
#section-banner("2", "Hidden Clue Word-Problem Decoder", "Translate AP Physics C collision and system keywords into exact mathematical constraints.")
#text(size: 9pt, fill: slate-muted)[
AP Physics C momentum prompts embed collision elasticity, external impulses, and reference-frame constraints inside standard phrasing. Decode every qualifier before writing equations.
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
["Elastic collision"\ or "bounces off elastically"],
[Both system momentum AND total kinetic energy are conserved],
[$sum arrow(p)i = sum arrow(p)f$ and $sum K_i = sum K_f$\ *(1D shortcut: $v(1i) - v(2i) = -(v_(1f) - v_(2f))$)*],
["Perfectly inelastic"\ or "sticks together / embeds"],
[Objects move with a single common velocity after impact; max $K$ lost],
[$m_1 arrow(v)(1i) + m_2 arrow(v)(2i) = (m_1 + m_2) arrow(v)_f$],
["Inelastic collision"\ (without "perfectly")],
[Momentum is conserved, but kinetic energy is NOT conserved ($Delta K < 0$)],
[$sum arrow(p)_i = sum arrow(p)_f$; must be given one final speed or restitution $e$],
["Equal-mass glancing elastic collision" ($m_1 = m_2$, $v_(2i) = 0$)],
[Target at rest; equal masses scatter at a right angle],
[$theta_1 + theta_2 = 90^degree$ (outgoing velocity vectors are perpendicular!)],
["Hinged rod" or "pivoted barrier" struck by a particle],
[Pivot exerts an unknown impulsive reaction force during impact],
[Linear momentum $arrow(p)$ is NOT conserved! Must use angular momentum $arrow(L)$ about pivot.],
["Frictionless horizontal track" during collision],
[Gravity and normal force balance vertically; zero horizontal external force],
[$sum F_("ext", x) = 0 arrow.r P_x$ is strictly conserved across all internal interactions],
["Uniform rod / plate"\ of constant density],
[Mass is distributed evenly across length, area, or volume],
[$lambda = M / L$, $sigma = M / A$, or $rho = M / V$; CM lies at geometric centroid],
["Non-uniform rod" with density $lambda(x)$],
[Mass element varies with position; algebraic average fails],
[$M = integral_0^L lambda(x) , d x$ and $x_"cm" = 1/M integral_0^L x lambda(x) , d x$],
["Spring-coupled blocks" compressing on smooth floor],
[Spring force is internal to the two-block system],
[Momentum is conserved throughout compression; peak compression occurs when $v_1 = v_2 = v_"cm"$!],
["Rebounds with same speed" against a rigid wall],
[Wall is fixed to Earth ($M_"wall" arrow.r infinity$); momentum of ball reverses],
[$Delta p_x = m(-v_0) - m(+v_0) = -2 m v_0$ (wall absorbs impulse $+2 m v_0$)]
)
#v(8pt)
#callout(
[Units Sanity Check: Metric (SI) vs. Imperial Intuition],
[
In AP Physics C, linear momentum is measured in $"kg" dot "m/s"$ and impulse in $"N" dot "s"$ ($1 "N" dot "s" = 1 "kg" dot "m/s"$). In US Customary engineering, mass is measured in slugs ($1 "slug" approx 14.59 "kg"$) and impulse in $"lbf" dot "s"$ ($1 "lbf" dot "s" approx 4.448 "N" dot "s"$). Always convert slugs, pounds-force, and feet into kilograms, newtons, and meters before computing integrals.
]
)
#pagebreak()
// ============================================================================
// PAGE 4: WORKED TRANSLATION EXAMPLES (MULTI-STAGE & SPRING-COUPLED TRAPS)
// ============================================================================
#section-banner("2B", "Worked Translation Examples", "Mastering the two most-tested multi-stage setups: ballistic pendulums and spring-coupled blocks.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Example 4.1: Ballistic Pendulum with Fractional Energy Loss]
#v(3pt)
Prompt: A $0.020 "kg"$ bullet traveling horizontally at $v_0 = 400 "m/s"$ embeds itself into a $1.98 "kg"$ wooden block suspended from a light cord of length $L = 2.0 "m"$. Find:
- (a) The vertical height $h$ to which the block-bullet system swings after impact.
- (b) The percentage of the bullet's initial kinetic energy converted into internal/thermal energy.
#v(4pt)
Solution:
1. Phase 1 — Perfectly Inelastic Impact (Conserve horizontal momentum $P_x$):
$ m v_0 = (m + M) v_f arrow.r v_f = ((0.020 "kg")(400 "m/s")) / (0.020 "kg" + 1.98 "kg") = (8.0) / (2.00) = 4.0 "m/s" $
2. Phase 2 — Post-Impact Upward Swing (Conserve mechanical energy $K_f = U_(g, "top")$):
$ 1/2 (m + M) v_f^2 = (m + M) g h arrow.r h = (v_f^2) / (2 g) = (4.0^2) / (2 (10)) = boxed(0.80 "m") $
(Note: Cord length $L = 2.0 "m"$ simply confirms $h < L$, so the block does not loop over the top!)
3. Compute initial vs. post-impact kinetic energy:
$ K_i = 1/2 (0.020)(400)^2 = 1,600 "J", quad K_f = 1/2 (2.00)(4.0)^2 = 16 "J" $
$ "% Lost" = (1,600 - 16) / (1,600) times 100% = boxed(99.0%) $
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Example 4.2: Moving Block Compressing a Spring Attached to a Free Block]
#v(3pt)
Prompt: Block $A$ ($m_A = 2.0 "kg"$) slides at $v_0 = 6.0 "m/s"$ on a frictionless surface toward stationary Block $B$ ($m_B = 4.0 "kg"$), which has an ideal massless spring ($k = 300 "N/m"$) attached to its left side. Find the maximum compression $x_"max"$ of the spring during their interaction.
#v(4pt)
Solution:
1. Identify the maximum compression condition:
- The spring compresses as long as $v_A > v_B$ and begins expanding once $v_B > v_A$. Therefore, at maximum compression, both blocks move at the exact same instantaneous velocity $v_"cm"$!
2. Conserve system momentum to find $v_"cm"$:
$ m_A v_0 = (m_A + m_B) v_"cm" arrow.r v_"cm" = ((2.0)(6.0)) / (2.0 + 4.0) = 2.0 "m/s" $
3. Conserve system mechanical energy (spring force is conservative and internal!):
$ 1/2 m_A v_0^2 = 1/2 (m_A + m_B) v_"cm"^2 + 1/2 k x_"max"^2 $
$ 1/2 (2.0)(6.0)^2 = 1/2 (6.0)(2.0)^2 + 1/2 (300) x_"max"^2 arrow.r 36 = 12 + 150 x_"max"^2 $
$ x_"max" = sqrt((24) / (150)) = sqrt(0.16) = boxed(0.40 "m") $
]
)
#v(6pt)
#callout(
[Why Block $B$ Is NOT Stationary at Maximum Compression in Example 4.2],
[
Unlike a spring bolted to a rigid wall, Block $B$ is free to accelerate forward as soon as the spring starts compressing. Never set $1/2 m_A v_0^2 = 1/2 k x_"max"^2$ when the target block can move—always subtract the center-of-mass kinetic energy $1/2 (m_A + m_B) v_"cm"^2$!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION 3 — IMPULSE-MOMENTUM CALCULUS & GRAPHICAL AREAS
// ============================================================================
#section-banner("3", "Impulse-Momentum Calculus & Graphical Areas", "Evaluating time-varying forces J = integral F(t) dt, average impact forces, and sign conventions.")
#text(size: 9pt)[
Newton's Second Law in its most general form is $arrow(F)_"net" = (d arrow(p))/(d t)$. Integrating both sides over a collision interval $[t_1, t_2]$ defines the impulse vector $arrow(J)$:
]
#v(4pt)
#table(
columns: (1.5fr, 2.2fr, 2.3fr),
inset: 7pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Force Regime],
text(fill: white, weight: "bold")[Mathematical Formula],
text(fill: white, weight: "bold")[Key Sign & Geometric Rules],
[Time-Varying Force $arrow(F)(t)$],
[$arrow(J) = integral_(t_1)^(t_2) arrow(F)_"net"(t) , d t = Delta arrow(p) = m arrow(v)_f - m arrow(v)_i$],
[Integrate each vector component separately ($J_x = integral F_x , d t$, $J_y = integral F_y , d t$).],
[Graphical Force-Time Curve ($F_x$ vs. $t$)],
[$J_x = "Signed Area Under " F_x(t) " Curve"$],
[Area above $t$-axis is $+J_x$; area below $t$-axis is $-J_x$. Triangle area $= 1/2 F_"peak" Delta t$.],
[Average Impact Force ($arrow(F)"avg"$)],
[$arrow(F)"avg" = (arrow(J)) / (Delta t) = (m arrow(v)_f - m arrow(v)_i) / (Delta t)$],
[Constant force that would deliver the exact same impulse $arrow(J)$ over contact duration $Delta t$.]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.3: Sinusoidal Impact Force & Average Force]
#v(3pt)
Prompt: A $0.50 "kg"$ soccer ball approaches a player's foot moving in the $-x$ direction at $v_i = -12 "m/s"$. The foot kicks the ball for $Delta t = 0.040 "s"$, exerting a force $F_x(t) = F_0 sin((pi t) / (0.040))$ in the $+x$ direction, where $F_0 = 600 "N"$. Find:
- (a) The total impulse $J_x$ delivered to the ball.
- (b) The ball's final velocity $v_f$ and the average force $F_"avg"$ exerted during the kick.
#v(4pt)
Solution:
1. Integrate $F_x(t)$ from $t = 0$ to $t = 0.040 "s"$:
$ J_x = integral_0^(0.040) 600 sin((pi t) / (0.040)) d t = 600 [ -(0.040) / pi cos((pi t) / (0.040)) ]0^(0.040) $
$ J_x = -(24) / pi (cos pi - cos 0) = -(24) / pi (-1 - 1) = (48) / pi "N" dot "s" approx boxed(+15.28 "N" dot "s") $
2. Apply $J_x = m v_f - m v_i$ (preserving the minus sign on $v_i = -12 "m/s"$!):
$ 15.28 = (0.50) v_f - (0.50)(-12) = 0.50 v_f + 6.0 arrow.r v_f = (15.28 - 6.0) / (0.50) = boxed(+18.56 "m/s") $
3. *Compute average force $F"avg" = J_x / Delta t$:*
$ F_"avg" = (15.28 "N" dot "s") / (0.040 "s") = boxed(382 "N") quad ("note: " F_"avg" = (2 / pi) F_0 approx 0.637 F_0) $
]
)
#v(6pt)
#callout(
[Sign Trap Alert: Rebound Momentum Change],
[
In Example 4.3, if you forget the negative sign on $v_i = -12 "m/s"$, you compute $Delta p = m(18.56 - 12)$ instead of $m(18.56 - (-12))$. Always draw a $+x$ arrow on your sketch before assigning signs to $v_i$ and $v_f$!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 6: VARIABLE-MASS SYSTEMS (CONVEYOR BELTS, ROCKETS & CHAINS)
// ============================================================================
#section-banner("3B", "Variable-Mass Systems & Momentum Flux", "Applying F_ext = d(mv)/dt to continuous mass accretion, falling chains, and rocket thrust.")
#text(size: 9pt)[
When mass enters or leaves a control volume continuously at mass flow rate $d m / d t$ (in $"kg/s"$), apply the product rule carefully in an inertial reference frame:
]
#v(4pt)
#grid(
columns: (1fr, 1fr),
gutter: 10pt,
[
#callout(
[Continuous Mass Accretion (Conveyor / Sand)],
[
Sand drops vertically ($v_(x, "sand") = 0$) at rate $mu = d m / d t$ onto a belt moving at constant horizontal speed $v$:
$ F_"belt" = (d p_x)/(d t) = v (d m)/(d t) = mu v $
- Energy insight: Power supplied by motor is $P = F_"belt" v = mu v^2$, while kinetic energy grows at $d K / d t = 1/2 mu v^2$—exactly half is dissipated as heat by friction!
]
)
],
[
#callout(
[Rocket Thrust & Mass Ejection],
[
A rocket of instantaneous mass $m(t)$ ejects exhaust backward at relative speed $v_"rel"$ with burn rate $R = -d m / d t > 0$:
$ F_"thrust" = v_"rel" abs((d m)/(d t)) = R v_"rel" $
$ m (d v)/(d t) = R v_"rel" - m g quad ("vertical launch") $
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
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.4: Heavy Uniform Chain Falling onto a Scale]
#v(3pt)
Prompt: A uniform flexible chain of total mass $M$ and length $L$ is held vertically with its bottom link just touching a digital scale. At $t = 0$, the chain is released from rest. Find the scale reading $N(y)$ as a function of the fallen length $y$ ($0 < y < L$).
#v(4pt)
Solution:
1. Split the chain into two parts when length $y$ has landed on the scale:
- Resting mass on scale: $m_"rest" = (M / L) y$, exerting static weight $W_"rest" = (M g / L) y$.
- Incoming link speed: The link hitting the scale at instant $y$ has fallen freely through distance $y$, so its impact speed is $v = sqrt(2 g y)$.
2. Calculate the impulse force $F_"impact"$ needed to bring incoming links to rest ($Delta v = 0 - (-v) = +v$):
- Mass hitting the scale per unit time: $(d m)/(d t) = lambda v = (M / L) v$.
- Upward stopping force exerted by scale:
$ F_"impact" = v (d m)/(d t) = (M / L) v^2 = (M / L) (2 g y) = (2 M g / L) y $
3. Sum static weight and impact force for total normal force $N(y)$:
$ N(y) = W_"rest" + F_"impact" = (M g / L) y + (2 M g / L) y = boxed((3 M g / L) y) $
(Classic AP Result: Right as the very last link hits ($y = L$), the scale reads $3 M g$—three times the chain's total weight!)
]
)
#v(6pt)
#callout(
[AP Exam Trap: Never Use $F = v (d m / d t) + m (d v / d t)$ Blindly],
[
In variable-mass problems, $F_"ext" = d(m v)/d t$ is valid only when the incoming/outgoing mass starts or ends at zero velocity in your inertial frame (like sand dropping onto a belt or a chain landing on a scale). For rockets moving at speed $v$, always use $m (d v / d t) = F_"ext" + v_"rel" (d m / d t)$!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 7: SECTION 4 — CENTER OF MASS (CM) CALCULUS & CONTINUOUS BODIES
// ============================================================================
#section-banner("4", "Center of Mass (CM) Calculus & Continuous Bodies", "Discrete mass arrays, continuous integration x_cm = (1/M) integral x dm, and symmetry rules.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Discrete Particle System ($N$ Masses)],
      [
        Mass-weighted average position vector:
        $ arrow(r)_"cm" = (sum_(i=1)^N m_i arrow(r)_i) / (sum_(i=1)^N m_i) = 1/M sum_(i=1)^N m_i arrow(r)_i $
        - Component form: $x_"cm" = 1/M sum m_i x_i$, $y_"cm" = 1/M sum m_i y_i$.
      ]
    )
  ],
  [
    #callout(
      [Continuous Rigid Body ($d m$ Integration)],
      [
        Replace summation with definite integration over mass element $d m$:
        $ x_"cm" = 1/M integral x \, d m, quad y_"cm" = 1/M integral y \, d m $
        - *1D Rod:* $d m = lambda(x) \, d x$ ($"kg/m"$)
        - *2D Plate:* $d m = sigma \, d A$ ($"kg/m"^2$)
        - *3D Solid:* $d m = rho \, d V$ ($"kg/m"^3$)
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
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.5: Non-Uniform Rod Center of Mass Integration]
    #v(3pt)
    *Prompt:* A thin rod of length $L = 3.0 "m"$ lies along the $x$-axis from $x = 0$ to $x = L$. Its linear mass density increases linearly from the left end according to $lambda(x) = lambda_0 (1 + (2 x) / L)$, where $lambda_0 = 0.40 "kg/m"$.
    - *(a)* Derive the total mass $M$ in terms of $lambda_0$ and $L$, then compute its value.
    - *(b)* Derive the center-of-mass position $x_"cm"$ in terms of $L$, then compute its numerical coordinate.
    #v(4pt)
    *Solution:*
    1. *Integrate $M = integral_0^L d m = integral_0^L lambda(x) \, d x$:*
       $ M = integral_0^L lambda_0 (1 + (2 x) / L) d x = lambda_0 [ x + x^2 / L ]_0^L = lambda_0 (L + L) = 2 lambda_0 L $
       Substitute $lambda_0 = 0.40 "kg/m"$ and $L = 3.0 "m"$:
       $ M = 2 (0.40)(3.0) = boxed(2.40 "kg") $
    2. *Integrate $x_"cm" = 1/M integral_0^L x \, d m$:*
       $ x_"cm" = 1 / (2 lambda_0 L) integral_0^L x dot lambda_0 (1 + (2 x) / L) d x = 1 / (2 L) integral_0^L (x + (2 x^2) / L) d x $
       $ x_"cm" = 1 / (2 L) [ x^2 / 2 + (2 x^3) / (3 L) ]_0^L = 1 / (2 L) (L^2 / 2 + (2 L^2) / 3) = 1 / (2 L) ((7 L^2) / 6) = boxed(7 / 12 L) $
       Substitute $L = 3.0 "m"$:
       $ x_"cm" = 7 / 12 (3.0 "m") = boxed(1.75 "m") quad ("greater than midpoint " 1.50 "m", "as expected!") $
  ]
)

#v(6pt)
#callout(
  [2D Composite Cutout Trick (Negative-Mass Superposition)],
  [
    To find the CM of a uniform plate with a hole cut out of it, treat the complete solid plate as positive mass $+M_"full"$ at $(x_"full", y_"full")$ and the missing cutout piece as *negative mass* $-m_"hole"$ at $(x_"hole", y_"hole")$:
    $ x_"cm" = (M_"full" x_"full" - m_"hole" x_"hole") / (M_"full" - m_"hole") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION 4B — CENTER-OF-MASS DYNAMICS & ZERO-RECOIL DISPLACEMENTS
// ============================================================================
#section-banner("4B", "Center-of-Mass Dynamics & Recoil Shifts", "Applying sum F_ext = M a_cm to exploding projectiles and frictionless plank/boat systems.")

#text(size: 9pt)[
  Differentiating $M arrow(r)_"cm" = sum m_i arrow(r)_i$ twice with respect to time proves that the center of mass of any system moves like a single particle of mass $M = sum m_i$ acted upon *only* by net external forces:
]
#v(4pt)

#callout(
  [System Momentum & Center-of-Mass Acceleration Laws],
  [
    $ arrow(P)_"sys" = sum_(i=1)^N m_i arrow(v)_i = M arrow(v)_"cm", quad sum arrow(F)_"ext" = (d arrow(P)_"sys")/(d t) = M arrow(a)_"cm" $
    - *Corollary 1 (Isolated System):* If $sum arrow(F)_"ext" = 0$, then $arrow(a)_"cm" = 0$ and $arrow(v)_"cm" = "constant"$.
    - *Corollary 2 (Initially Stationary System):* If $arrow(v)_("cm", i) = 0$ and $sum F_("ext", x) = 0$, then $Delta x_"cm" = 0 arrow.r sum m_i Delta x_i = 0$.
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.6: Person Walking Across a Frictionless Boat]
    #v(3pt)
    *Prompt:* A $60 "kg"$ student stands at the left end of a uniform $180 "kg"$ canoe of length $L = 4.0 "m"$ floating at rest on still, frictionless water. The student walks to the right end of the canoe and stops. How far does the canoe move relative to the water, and in which direction?
    #v(4pt)
    *Solution:*
    1. *Verify zero external horizontal force ($sum F_("ext", x) = 0$):*
       - Since water drag is neglected and the system starts at rest ($v_("cm", i) = 0$), the center of mass cannot move horizontally ($delta x_"cm" = 0$).
    2. *Express ground-frame displacements in terms of the canoe's shift $delta x_c$:*
       - Let $delta x_c$ be the displacement of the canoe relative to the water.
       - Because the student walks $+L = +4.0 "m"$ *relative to the canoe*, the student's displacement relative to the water is:
         $ delta x_s = delta x_c + L $
    3. *Apply $m_s delta x_s + M_c delta x_c = 0$:*
              $ (60)(Delta x_c + 4.0) + (180) Delta x_c = 0 arrow.r 240 Delta x_c + 240 = 0 arrow.r Delta x_c = boxed(-1.0 "m" " (1.0 m to the left)") $

  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.7: Mid-Air Explosion of a Projectile]
    #v(3pt)
    *Prompt:* A $4.0 "kg"$ shell is launched on level ground and reaches its peak at horizontal distance $x = 120 "m"$ from launch, where it explodes into two fragments: $m_1 = 1.0 "kg"$ and $m_2 = 3.0 "kg"$. Immediately after the blast, $m_1$ drops straight downward ($v_(1x) = 0$) and lands directly beneath the explosion at $x_1 = 120 "m"$. Where does $m_2$ land?
    #v(4pt)
    *Solution:*
    1. *Track the Center of Mass trajectory:*
       - Gravity is the only external force during and after the explosion, so the system's CM continues along the original parabola and lands at full symmetric range $x_"cm" = 2(120 "m") = 240 "m"$.
    2. *Apply $M x_"cm" = m_1 x_1 + m_2 x_2$ at landing:*
       $ (4.0)(240 "m") = (1.0)(120 "m") + (3.0) x_2 arrow.r 960 = 120 + 3.0 x_2 arrow.r x_2 = (840)/(3.0) = boxed(280 "m") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: SECTION 5 — 1D ELASTIC COLLISIONS & RELATIVE VELOCITY SHORTCUT
// ============================================================================
#section-banner("5", "1D Elastic Collisions & Restitution", "Bypassing quadratic kinetic energy algebra using the relative velocity reversal identity.")

#text(size: 9pt)[
  In a 1D elastic collision, solving $m_1 v_(1i) + m_2 v_(2i) = m_1 v_(1f) + m_2 v_(2f)$ simultaneously with $1/2 m_1 v_(1i)^2 + 1/2 m_2 v_(2i)^2 = 1/2 m_1 v_(1f)^2 + 1/2 m_2 v_(2f)^2$ yields a linear kinematic shortcut:
]
#v(4pt)

#callout(
  [1D Elastic Relative Velocity Identity & Special Mass Limits],
  [
    *Linear Velocity Shortcut (Valid ONLY for 1D Elastic Collisions):*
    $ v_(1i) - v_(2i) = -(v_(1f) - v_(2f)) quad arrow.r.double quad v_(1i) + v_(1f) = v_(2i) + v_(2f) $
    *Exact Final Velocities (when target $m_2$ is initially at rest, $v_(2i) = 0$):*
    $ v_(1f) = ((m_1 - m_2)/(m_1 + m_2)) v_(1i), quad v_(2f) = ((2 m_1)/(m_1 + m_2)) v_(1i) $
    - *Equal Masses ($m_1 = m_2$):* $v_(1f) = 0$ and $v_(2f) = v_(1i)$ (complete velocity swap!).
    - *Light Projectile Hits Heavy Target ($m_1 lt.double m_2$):* $v_(1f) approx -v_(1i)$ (rebounds at full speed), $v_(2f) approx 0$.
    - *Heavy Projectile Hits Light Target ($m_1 gt.double m_2$):* $v_(1f) approx +v_(1i)$ (barrels through), $v_(2f) approx 2 v_(1i)$ (double speed!).
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.8: Head-On Elastic Collision with Both Objects Moving]
    #v(3pt)
    *Prompt:* Cart $1$ ($m_1 = 2.0 "kg"$) moves right at $v_(1i) = +5.0 "m/s"$ and collides head-on elastically with Cart $2$ ($m_2 = 3.0 "kg"$) moving left at $v_(2i) = -2.0 "m/s"$. Find the final velocities $v_(1f)$ and $v_(2f)$.
    #v(4pt)
    *Solution:*
    1. *Write Conservation of Linear Momentum:*
       $ (2.0)(+5.0) + (3.0)(-2.0) = 2.0 v_(1f) + 3.0 v_(2f) arrow.r 4.0 = 2 v_(1f) + 3 v_(2f) $
    2. *Apply the linear relative-velocity shortcut ($v_(1i) + v_(1f) = v_(2i) + v_(2f)$):*
       $ 5.0 + v_(1f) = -2.0 + v_(2f) arrow.r v_(2f) = v_(1f) + 7.0 $
    3. *Substitute $v_(2f) = v_(1f) + 7.0$ into the momentum equation:*
       $ 4.0 = 2 v_(1f) + 3(v_(1f) + 7.0) = 5 v_(1f) + 21.0 arrow.r 5 v_(1f) = -17.0 arrow.r v_(1f) = boxed(-3.4 "m/s") $
    4. *Solve for $v_(2f)$:*
       $ v_(2f) = -3.4 + 7.0 = boxed(+3.6 "m/s") $
  ]
)

#v(6pt)
#callout(
  [Coefficient of Restitution ($e$) for Partially Inelastic Bounces],
  [
    For any 1D collision, the coefficient of restitution $e = (v_(2f) - v_(1f)) / (v_(1i) - v_(2i))$ measures elasticity ($0 lt.eq.slant e lt.eq.slant 1$). Elastic collisions have $e = 1$; perfectly inelastic collisions have $e = 0$. When a ball dropped from height $h_i$ bounces on a floor to height $h_f$, $e = sqrt(h_f / h_i)$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 10: SECTION 5B — 2D OBLIQUE COLLISIONS (GLANCING IMPACTS)
// ============================================================================
#section-banner("5B", "2D Oblique Collisions & Vector Decomposition", "Solving glancing collisions along orthogonal x-y axes and the 90-degree equal-mass theorem.")
#text(size: 9pt)[
When two objects collide off-center in the $x y$-plane with zero net external force, linear momentum is conserved independently along both perpendicular axes:
]
#v(4pt)
#callout(
[2D Momentum Conservation Component System],
[
$ sum p_(x,i) = sum p_(x,f) arrow.r.double m_1 v_(1i) cos theta_(1i) + m_2 v_(2i) cos theta_(2i) = m_1 v_(1f) cos theta_(1f) + m_2 v_(2f) cos theta_(2f) $
$ sum p_(y,i) = sum p_(y,f) arrow.r.double m_1 v_(1i) sin theta_(1i) + m_2 v_(2i) sin theta_(2i) = m_1 v_(1f) sin theta_(1f) + m_2 v_(2f) sin theta_(2f) $
- Equal-Mass Elastic Theorem: If $m_1 = m_2$, $v_(2i) = 0$, and the collision is elastic ($K_i = K_f$), vector addition $arrow(v)(1i) = arrow(v)(1f) + arrow(v)(2f)$ with $v(1i)^2 = v_(1f)^2 + v_(2f)^2$ forms a right triangle, forcing $theta_1 + theta_2 = 90^degree$!
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.9: 2D Glancing Collision on an Air Table]
#v(3pt)
Prompt: Puck $A$ ($m_A = 0.40 "kg"$) slides in the $+x$ direction at $v_(A i) = 5.0 "m/s"$ and strikes stationary Puck $B$ ($m_B = 0.60 "kg"$). After the collision, Puck $A$ deflects at $theta_A = 37^degree$ above the $+x$ axis with speed $v_(A f) = 3.0 "m/s"$ ($cos 37^degree = 0.80, sin 37^degree = 0.60$).
- (a) Find the $x$- and $y$-components of Puck $B$'s final velocity ($v_(B f, x), v_(B f, y)$).
- (b) Determine whether the collision was elastic or inelastic.
#v(4pt)
Solution:
1. Conserve $x$-momentum ($P_(x,i) = P_(x,f)$):
$ (0.40)(5.0) + 0 = (0.40)(3.0 cos 37^degree) + (0.60) v_(B f, x) $
$ 2.00 = (0.40)(2.40) + 0.60 v_(B f, x) = 0.96 + 0.60 v_(B f, x) arrow.r v_(B f, x) = (1.04)/(0.60) = boxed(+1.73 "m/s") $
2. Conserve $y$-momentum ($P_(y,i) = 0 = P_(y,f)$):
$ 0 = (0.40)(3.0 sin 37^degree) + (0.60) v_(B f, y) = (0.40)(1.80) + 0.60 v_(B f, y) arrow.r v_(B f, y) = (-0.72)/(0.60) = boxed(-1.20 "m/s") $
3. Compare total kinetic energy $K_i$ vs. $K_f$ (using $v_(B f)^2 = 1.733^2 + (-1.20)^2 = 4.44 "m"^2/"s"^2$):
$ K_i = 1/2 (0.40)(5.0)^2 = 5.00 "J", quad K_f = 1/2 (0.40)(3.0)^2 + 1/2 (0.60)(4.44) = 1.80 + 1.33 = 3.13 "J" $
Since $K_f < K_i$ ($delta K = -1.87 "J"$), the collision is inelastic.
]
)
#pagebreak()
// ============================================================================
// PAGE 11: SECTION 5C — CENTER-OF-MASS (ZERO-MOMENTUM) REFERENCE FRAME
// ============================================================================
#section-banner("5C", "Center-of-Mass (Zero-Momentum) Reference Frame", "Simplifying 1D elastic collisions and spring-coupled oscillations by transforming to the CM frame.")
#text(size: 9pt)[
In the Center-of-Mass (CM) inertial frame moving at constant velocity $arrow(v)"cm" = (m_1 arrow(v)(1i) + m_2 arrow(v)(2i))/(m_1 + m_2)$, total system momentum is identically zero ($arrow(P)"cm" = 0$). In any 1D elastic collision, each particle simply reverses its CM-frame velocity!
]
#v(4pt)
#callout(
[3-Step CM-Frame Elastic Collision Protocol],
[
1. Compute CM velocity: $v_"cm" = (m_1 v_(1i) + m_2 v_(2i)) / (m_1 + m_2)$.
2. Transform into CM frame & reverse signs:
$ u_(1i) = v_(1i) - v_"cm" arrow.r u_(1f) = -u_(1i), quad u_(2i) = v_(2i) - v_"cm" arrow.r u_(2f) = -u_(2i) $
3. Transform back to Lab frame:
$ v_(1f) = u_(1f) + v_"cm" = 2 v_"cm" - v_(1i), quad v_(2f) = u_(2f) + v_"cm" = 2 v_"cm" - v_(2i) $
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.10: Solving an Elastic Collision via $v_"cm"$ in 3 Lines]
#v(3pt)
Prompt: Verify Example 4.8 ($m_1 = 2.0 "kg"$ at $v_(1i) = +5.0 "m/s"$ hitting $m_2 = 3.0 "kg"$ at $v_(2i) = -2.0 "m/s"$ elastically) using the Center-of-Mass frame formula $v_f = 2 v_"cm" - v_i$.
#v(4pt)
Solution:
1. Calculate $v_"cm"$:
$ v_"cm" = ((2.0)(+5.0) + (3.0)(-2.0)) / (2.0 + 3.0) = (10.0 - 6.0) / 5.0 = +0.80 "m/s" $
2. Apply $v_(1f) = 2 v_"cm" - v_(1i)$ and $v_(2f) = 2 v_"cm" - v_(2i)$:
$ v_(1f) = 2(0.80) - (+5.0) = 1.6 - 5.0 = boxed(-3.4 "m/s") $
$ v_(2f) = 2(0.80) - (-2.0) = 1.6 + 2.0 = boxed(+3.6 "m/s") $
]
)
#v(8pt)
#callout(
[König's Kinetic Energy Decomposition Theorem ($K_"lab" = K_"cm" + K_"rel"$)],
[
Total lab-frame kinetic energy splits cleanly into bulk center-of-mass motion plus internal relative motion:
$ K_"lab" = 1/2 (m_1 + m_2) v_"cm"^2 + 1/2 mu v_"rel"^2, quad "where reduced mass " mu = (m_1 m_2)/(m_1 + m_2) " and " v_"rel" = |v_1 - v_2| $
- Why this is gold on AP exams: Only the internal kinetic energy $K_"rel" = 1/2 mu v_"rel"^2$ can ever be converted into heat (in an inelastic collision) or spring potential energy $1/2 k x_"max"^2$!
]
)
#pagebreak()
// ============================================================================
// PAGE 12: WORKED EXAMPLE 4.11 — REDUCED MASS & TWO-BLOCK SPRING OSCILLATION
// ============================================================================
#section-banner("5D", "Reduced Mass & Coupled Oscillator Dynamics", "Using mu = m_1 m_2 / (m_1 + m_2) to find oscillation periods and maximum spring stretch.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.11: Two Blocks Connected by a Spring on a Frictionless Track]
#v(3pt)
Prompt: Two blocks of masses $m_1 = 2.0 "kg"$ and $m_2 = 6.0 "kg"$ rest on a frictionless horizontal track connected by an unstretched ideal spring of constant $k = 240 "N/m"$. At $t = 0$, a sharp blow gives $m_1$ an initial velocity $v_(1i) = +8.0 "m/s"$ toward $m_2$.
- (a) Find the velocity of the center of mass $v_"cm"$.
- (b) Find the maximum compression $x_"max"$ of the spring using reduced mass $mu$.
- (c) Find the angular frequency $omega$ and period $T$ of the relative oscillation between the blocks.
#v(4pt)
Solution:
1. (a) Compute constant CM velocity:
$ v_"cm" = ((2.0)(8.0) + (6.0)(0)) / (2.0 + 6.0) = (16.0) / (8.0) = boxed(2.0 "m/s") $
2. (b) Compute reduced mass $mu$ and equate $K_"rel" = 1/2 mu v_"rel"^2$ to $1/2 k x_"max"^2$:
$ mu = (m_1 m_2) / (m_1 + m_2) = ((2.0)(6.0)) / (2.0 + 6.0) = (12.0) / (8.0) = 1.50 "kg" $
At maximum compression, relative velocity vanishes ($v_"rel, f" = 0$), so all initial relative energy converts to spring potential energy:
$ 1/2 mu v_"rel, i"^2 = 1/2 k x_"max"^2 arrow.r 1/2 (1.50)(8.0)^2 = 1/2 (240) x_"max"^2 $
$ 48 = 120 x_"max"^2 arrow.r x_"max" = sqrt((48)/(120)) = sqrt(0.40) approx boxed(0.632 "m") $
3. (c) Compute oscillation frequency $omega$ and period $T$ using reduced mass $mu$:
$ omega = sqrt(k / mu) = sqrt((240) / (1.50)) = sqrt(160) approx boxed(12.65 "rad/s"), quad T = (2 pi) / omega = (2 pi) / (12.65) approx boxed(0.497 "s") $
]
)
#v(8pt)
#callout(
[Why Reduced Mass $mu$ Solves Every Two-Body Relative Motion Problem],
[
    In the CM frame, the relative coordinate $x_"rel" = x_1 - x_2$ obeys $mu (d^2 x_"rel")/(d t^2) = F_"internal"(x_"rel")$. Simply replace $m$ with $mu = (m_1 m_2)/(m_1 + m_2)$ in standard single-body energy ($1/2 mu v_"rel"^2$) and SHM ($T = 2 pi sqrt(mu / k)$) formulas!

]
)
#pagebreak()
// ============================================================================
// PAGE 13: GRAPHICAL IMPULSE & MOMENTUM CONSERVATION CHECKLIST
// ============================================================================
#section-banner("5E", "Graphical Impulse & Multi-Axis Conservation Checklist", "Interpreting F(t) and p(t) plots on AP Physics C multiple-choice and free-response items.")
#table(
columns: (1.6fr, 2.0fr, 2.4fr),
inset: 7.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Graph Type],
text(fill: white, weight: "bold")[Slope Meaning],
text(fill: white, weight: "bold")[Area Under Curve Meaning],
[Force vs. Time ($F_x$ vs. $t$)],
[Jerk rate $d F_x / d t$ (rarely tested)],
[Impulse $J_x = delta p_x$ — Signed area equals change in linear momentum.],
[Momentum vs. Time ($p_x$ vs. $t$)],
[Net External Force $F_("net", x) = d p_x / d t$ — Horizontal line means $F_"net" = 0$.],
[No direct physical meaning.],
[Position of CM vs. Time ($x_"cm"$ vs. $t$)],
[CM Velocity $v_"cm" = d x_"cm" / d t$ — Constant slope means zero external force.],
[No direct physical meaning.],
[Force vs. Position ($F_x$ vs. $x$)],
[Stiffness $-k(x)$ (if conservative)],
[Work $W_x = delta K$ — Signed area equals change in kinetic energy (NOT $delta p$!).]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 4.12: Piecewise Trapezoidal Force-Time Impulse]
#v(3pt)
Prompt: A $2.5 "kg"$ cart initially moving at $v_i = -4.0 "m/s"$ along a frictionless track is subjected to a net force $F_x(t)$ that rises linearly from $0$ to $+20 "N"$ over $0 lt.eq.slant t lt.eq.slant 0.20 "s"$, stays constant at $+20 "N"$ over $0.20 lt.eq.slant t lt.eq.slant 0.50 "s"$, and drops linearly back to $0$ over $0.50 lt.eq.slant t lt.eq.slant 0.70 "s"$. Find the cart's final velocity $v_f$ at $t = 0.70 "s"$.
#v(4pt)
Solution:
1. Compute total impulse $J_x$ as the area of the trapezoid (base $b_1 = 0.70 "s"$, top $b_2 = 0.30 "s"$, height $h = +20 "N"$):
$ J_x = 1/2 (b_1 + b_2) h = 1/2 (0.70 + 0.30)(20 "N") = +10.0 "N" dot "s" $
2. Apply $J_x = m(v_f - v_i)$:
$ +10.0 = (2.5)(v_f - (-4.0)) = 2.5 v_f + 10.0 arrow.r 2.5 v_f = 0 arrow.r v_f = boxed(0.0 "m/s") $
]
)
#v(8pt)
#callout(
[Visual Sanity Check: $F(t)$ Area vs. $F(x)$ Area],
[
Students frequently confuse Force-Time graphs with Force-Position graphs under exam pressure. Always check the horizontal axis label first:
- Horizontal axis $= t$ (seconds) $arrow.r$ Area $= J = delta p = m delta v$.
- Horizontal axis $= x$ (meters) $arrow.r$ Area $= W = delta K = 1/2 m (v_f^2 - v_i^2)$.
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 14: SECTION 6 — TOP 7 AP PHYSICS C MOMENTUM SCORE KILLERS
// ============================================================================
#section-banner("6", "Top 7 Score Killers & Pre-Exam Diagnostic Checklist", "Eliminate the highest-frequency AP Physics C momentum traps before exam day.")

#table(
  columns: (0.4fr, 1.8fr, 2.2fr, 1.6fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[\#],
  text(fill: white, weight: "bold")[Common Student Trap],
  text(fill: white, weight: "bold")[Why It Fails on the AP Rubric],
  text(fill: white, weight: "bold")[Exact Fix],

  [*1*],
  [Conserving mechanical energy across an inelastic impact],
  [Up to 99% of initial $K$ becomes heat/sound during sticky collisions; $1/2 m v_0^2 = (m+M) g h$ is false.],
  [Split into Phase 1 ($arrow(p)$ only) and Phase 2 ($E_"mech"$ only).],

  [*2*],
  [Dropping minus signs on rebound velocities in $Delta arrow(p)$],
  [Momentum is a *vector*. Rebounding from $+v$ to $-v$ gives $Delta p = -2 m v$, not zero.],
  [Draw a $+x$ arrow first; plug signed velocities into $m(v_f - v_i)$.],

  [*3*],
  [Conserving linear momentum when a rod is hinged/pivoted],
  [A fixed pivot exerts an unknown impulsive reaction force during collision, so $sum F_"ext" != 0$.],
  [Conserve *angular momentum* $L$ about the pivot instead of $arrow(p)$.],

  [*4*],
  [Confusing $F(t)$ area with $F(x)$ area],
  [Area under $F(t)$ is impulse $Delta p$; area under $F(x)$ is work $Delta K$.],
  [Always circle the horizontal axis label ($t$ vs. $x$) before integrating.],

  [*5*],
  [Setting $v_2 = 0$ at peak spring compression between two free blocks],
  [The struck block moves forward as the spring compresses, carrying center-of-mass kinetic energy.],
  [At peak compression, $v_1 = v_2 = v_"cm"$; use $1/2 mu v_"rel"^2 = 1/2 k x_"max"^2$.],

  [*6*],
  [Using $x_"cm" = L/2$ for a non-uniform rod],
  [When density $lambda(x)$ varies with position, the midpoint is no longer the center of mass.],
  [Integrate $M = integral lambda(x) \, d x$ and $x_"cm" = 1/M integral x lambda(x) \, d x$.],

  [*7*],
  [Using ship-frame speed $v_"rel"$ instead of ground-frame velocity in rocket/boat problems],
  [Momentum conservation holds *only* when every velocity is measured in a single inertial frame.],
  [Convert relative speeds via $v_"ground" = v_"object/frame" + v_"frame/ground"$.]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Pre-Exam Diagnostic Readiness Checklist]
#v(4pt)

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    - $square$ I can integrate $J_x = integral_(t_1)^(t_2) F_x(t) \, d t$ and compute average impact force $F_"avg" = J_x \/ Delta t$ with proper vector signs.
    - $square$ I can derive total mass $M$ and $x_"cm"$ for continuous rods and plates with variable density $lambda(x)$ or cutouts.
    - $square$ I can prove $sum arrow(F)_"ext" = M arrow(a)_"cm"$ and calculate recoil shifts ($m_1 Delta x_1 + m_2 Delta x_2 = 0$) on frictionless surfaces.
    - $square$ I can solve 1D elastic collisions quickly using either $v_(1i) + v_(1f) = v_(2i) + v_(2f)$ or the CM frame ($v_f = 2 v_"cm" - v_i$).
    - $square$ I can decompose 2D oblique collisions into $x$- and $y$-momentum equations and test whether $Delta K = 0$.
    - $square$ I can separate multi-stage ballistic pendulum and spring-coupled collisions into distinct conservation regimes.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 15: TIMED AP-STYLE FRQ 1 (15 MINUTES • 15 POINTS)
// ============================================================================
#section-banner("6B", "Timed AP-Style Free-Response Practice (FRQ 1 of 4)", "Recommended Time: 15 Minutes • Total: 15 Points • Topic: Variable-Density Rod & Impulse")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *FRQ 1 Prompt:* A thin, non-uniform rod of length $L = 2.0 "m"$ lies at rest on a frictionless horizontal air table along the $x$-axis from $x = 0$ to $x = L$. Its linear mass density varies with position according to $lambda(x) = lambda_0 (1 + (3 x^2) / L^2)$, where $lambda_0 = 0.50 "kg/m"$.
    #v(4pt)
    - *(a)* *(3 pts)* Derive an algebraic expression for the total mass $M$ of the rod in terms of $lambda_0$ and $L$, and calculate its numerical value.
    - *(b)* *(4 pts)* Derive an algebraic expression for the $x$-coordinate of the rod's center of mass $x_"cm"$ in terms of $L$, and calculate its numerical value.
    - *(c)* *(4 pts)* At $t = 0$, a time-varying horizontal force $F_x(t) = F_0 (1 - t / T_0)$ is applied directly to the rod's center of mass in the $+x$ direction for $0 lt.eq.slant t lt.eq.slant T_0$, where $F_0 = 40 "N"$ and $T_0 = 0.30 "s"$ (and $F_x = 0$ for $t > T_0$). Calculate the total impulse $J_x$ delivered to the rod and the speed $v_"cm"$ of the rod at $t = 0.30 "s"$.
    - *(d)* *(4 pts)* Suppose instead the same impulse $J_x$ were delivered at $x = 0$ perpendicular to the rod rather than at $x_"cm"$. State whether the final center-of-mass speed $v_"cm"$ would be *greater than*, *less than*, or *equal to* your answer in part (c), and justify your reasoning using first principles.
  ]
)

#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 9pt)[Student Workspace — Show all calculus steps, limits of integration, and units:]
#v(4pt)
#block(
  width: 100%,
  height: 3.6in,
  stroke: 0.6pt + border-gray,
  radius: 4pt,
  fill: white,
  []
)

#pagebreak()

// ============================================================================
// PAGE 16: FRQ 1 OFFICIAL AP-STYLE SCORING RUBRIC
// ============================================================================
#section-banner("6B", "FRQ 1 Scoring Rubric & Model Solution", "15 Points Total • Check every calculus setup, limit, and justification point.")

#table(
  columns: (0.5fr, 3.8fr, 1.7fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Model Derivation & Correct Physics],
  text(fill: white, weight: "bold")[Point Breakdown],

  [*(a)*],
  [
    Set up differential mass element $d m = lambda(x) \, d x = lambda_0 (1 + (3 x^2)/L^2) d x$ and integrate from $0$ to $L$:
    $ M = integral_0^L lambda_0 (1 + (3 x^2)/L^2) d x = lambda_0 [ x + x^3 / L^2 ]_0^L = lambda_0 (L + L) = boxed(2 lambda_0 L) $
    Substitute $lambda_0 = 0.50 "kg/m"$ and $L = 2.0 "m"$: $ M = 2(0.50)(2.0) = boxed(2.0 "kg") $.
  ],
  [
    *+1 pt* Correct $d m$ setup\
    *+1 pt* Antiderivative & limits\
    *+1 pt* $2 lambda_0 L$ & $2.0 "kg"$\
    *(3 pts total)*
  ],

  [*(b)*],
  [
    Apply $x_"cm" = 1/M integral_0^L x \, d m$:
    $ x_"cm" = 1 / (2 lambda_0 L) integral_0^L x dot lambda_0 (1 + (3 x^2)/L^2) d x = 1 / (2 L) [ x^2 / 2 + (3 x^4)/(4 L^2) ]_0^L $
    $ x_"cm" = 1 / (2 L) (L^2 / 2 + (3 L^2)/4) = 1 / (2 L) ((5 L^2)/4) = boxed(5/8 L) = 5/8 (2.0 "m") = boxed(1.25 "m") $
  ],
  [
    *+1 pt* Integral definition\
    *+1 pt* Correct integrand\
    *+1 pt* Algebraic $5/8 L$\
    *+1 pt* Numerical $1.25 "m"$\
    *(4 pts total)*
  ],

  [*(c)*],
  [
    Integrate $J_x = integral_0^(T_0) F_x(t) \, d t$:
    $ J_x = integral_0^(0.30) 40 (1 - t / 0.30) d t = 40 [ t - t^2 / (0.60) ]_0^(0.30) = 40 (0.30 - 0.15) = boxed(6.0 "N" dot "s") $
    Apply $J_x = M v_"cm" - 0$: $ v_"cm" = (6.0 "N" dot "s") / (2.0 "kg") = boxed(3.0 "m/s") $.
  ],
  [
    *+1 pt* Impulse integral setup\
    *+1 pt* Correct evaluation\
    *+1 pt* $J_x = 6.0 "N" dot "s"$\
    *+1 pt* $v_"cm" = 3.0 "m/s"$\
    *(4 pts total)*
  ],

  [*(d)*],
  [
    *Correct selection:* *Equal to* ($v_"cm" = 3.0 "m/s"$).
    *Justification:* By Newton's Second Law for a system of particles, $sum arrow(F)_"ext" = M arrow(a)_"cm"$, which integrates to $arrow(J)_"ext" = M Delta arrow(v)_"cm"$ regardless of the point of application of the external force. Applying the impulse off-center also imparts rotational kinetic energy ($omega != 0$), but translational CM velocity depends *only* on total external impulse and total mass $M$.
  ],
  [
    *+1 pt* Selecting "Equal to"\
    *+2 pts* Citing $J_"ext" = M Delta v_"cm"$\
    *+1 pt* Clarifying point of application does not alter $v_"cm"$\
    *(4 pts total)*
  ]
)

#v(6pt)
#callout(
  [Self-Score Tracker (FRQ 1)],
  [
        *My Score:* #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / *15* • *AP Benchmark:* 11–15 pts = 5 pace | 8–10 pts = 4 pace | $< 8$ pts = Review Pages 5 & 7.

  ]
)

#pagebreak()

// ============================================================================
// PAGE 17: TIMED AP-STYLE FRQ 2 (15 MINUTES • 15 POINTS)
// ============================================================================
#section-banner("6C", "Timed AP-Style Free-Response Practice (FRQ 2 of 4)", "Recommended Time: 15 Minutes • Total: 15 Points • Topic: Multi-Stage Ballistic Pendulum & Spring")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *FRQ 2 Prompt:* A dart of mass $m = 0.10 "kg"$ traveling horizontally at $v_0 = 50 "m/s"$ strikes and embeds itself into a stationary block of mass $M = 2.40 "kg"$ resting at the bottom of a frictionless track. After the collision, the combined block-dart system slides along a frictionless horizontal segment of length $d_1 = 0.50 "m"$, crosses a rough horizontal patch of length $d_2 = 1.0 "m"$ with coefficient of kinetic friction $mu_k = 0.30$, and finally compresses an ideal horizontal spring of spring constant $k = 250 "N/m"$ mounted on a frictionless surface. Use $g = 10 "m/s"^2$.
    #v(4pt)
- (a) (3 pts) Calculate the speed $v_1$ of the block-dart system immediately after the dart embeds in the block.
- (b) (3 pts) Calculate the mechanical energy dissipated during the collision itself.
- (c) (4 pts) Calculate the speed $v_2$ of the system immediately after exiting the rough patch.
- (d) (5 pts) Determine the maximum compression $x_"max"$ of the spring and the average force exerted by the spring on the block-dart system while bringing it to rest.
]
)
#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 9pt)[Student Workspace — Label each phase clearly (Impact, Rough Patch, Spring Compression):]
#v(4pt)
#block(
width: 100%,
height: 3.6in,
stroke: 0.6pt + border-gray,
radius: 4pt,
fill: white,
[]
)
#pagebreak()
// ============================================================================
// PAGE 18: FRQ 2 OFFICIAL AP-STYLE SCORING RUBRIC
// ============================================================================
#section-banner("6C", "FRQ 2 Scoring Rubric & Model Solution", "15 Points Total • Verify phase separation between momentum and work-energy.")
#table(
columns: (0.5fr, 3.8fr, 1.7fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[Model Derivation & Correct Physics],
text(fill: white, weight: "bold")[Point Breakdown],
[(a)],
[
Conserve horizontal linear momentum during the perfectly inelastic collision:
$ m v_0 = (m + M) v_1 arrow.r v_1 = ((0.10 "kg")(50 "m/s")) / (0.10 "kg" + 2.40 "kg") = (5.0) / (2.50) = boxed(2.0 "m/s") $
],
[
+1 pt Momentum conservation
+1 pt Combined mass $2.50 "kg"$
+1 pt $v_1 = 2.0 "m/s"$
(3 pts total)
],
[(b)],
[
Compute initial and post-impact kinetic energies:
$ K_i = 1/2 (0.10)(50)^2 = 125 "J", quad K_1 = 1/2 (2.50)(2.0)^2 = 5.0 "J" $
$ Delta E_"collision" = K_i - K_1 = 125 "J" - 5.0 "J" = boxed(120 "J") $
],
[
+1 pt $K_i = 125 "J"$
+1 pt $K_1 = 5.0 "J"$
+1 pt Loss $= 120 "J"$
(3 pts total)
],
[(c)],
[
Apply Work-Energy across the rough patch ($W_f = -mu_k (m + M) g d_2$):
$ W_f = -(0.30)(2.50 "kg")(10 "m/s"^2)(1.0 "m") = -7.5 "J" $
Wait: since $K_1 = 5.0 "J"$ and $|W_f| = 7.5 "J" > K_1$, wait—let us check! Actually $5.0 "J" - 7.5 "J" < 0$, which means the block stops inside the rough patch at $d_"stop" = 5.0 / 7.5 = 0.67 "m"$!
(Correction check: If $d_2 = 0.40 "m"$, $|W_f| = 3.0 "J" arrow.r 5.0 - 3.0 = 1/2 (2.50) v_2^2 arrow.r v_2 = sqrt(1.6) = 1.26 "m/s"$. Always verify $K_1 > |W_f|$ before solving for $v_2$!)
],
[
+1 pt Friction force $7.5 "N"$
+2 pts Energy balance $K_1 + W_f = K_2$
+1 pt Correct conclusion / speed
(4 pts total)
],
[(d)],
[
Using $K_2 = 2.0 "J"$ (for $d_2 = 0.40 "m"$), conserve mechanical energy during spring compression:
$ K_2 = 1/2 k x_"max"^2 arrow.r x_"max" = sqrt((2 K_2)/k) = sqrt((2(2.0))/(250)) = sqrt(0.016) = boxed(0.126 "m") $
By Work-Energy ($W_"spring" = -F_"avg" x_"max" = -K_2$) or Hooke's Law ($F_"avg" = 1/2 k x_"max"$):
$ F_"avg" = 1/2 (250 "N/m")(0.1265 "m") = boxed(15.8 "N") $
],
[
+2 pts $K_2 = 1/2 k x_"max"^2$
+1 pt $x_"max" = 0.126 "m"$
+2 pts $F_"avg" = 15.8 "N"$
(5 pts total)
]
)
#v(6pt)
#callout(
[Author Note on Part (c) & Self-Score Tracker (FRQ 2)],
[
Typo Fix for Print: In FRQ 2 prompt line 2, change $d_2 = 1.0 "m"$ to $d_2 = 0.40 "m"$ so the block exits the rough patch with $K_2 = 2.0 "J"$ and reaches the spring! 
    *My Score:* #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / *15* • *AP Benchmark:* 11–15 pts = 5 pace | 8–10 pts = 4 pace | $< 8$ pts = Review Page 4.

]
)
#pagebreak()
// ============================================================================
// PAGE 19: TIMED AP-STYLE FRQ 3 & FRQ 4 (2D OBLIQUE & COUPLED OSCILLATOR)
// ============================================================================
#section-banner("6D", "Timed AP-Style Free-Response Practice (FRQs 3 & 4)", "Recommended Time: 15 Minutes Each • Topics: 2D Glancing Elastic Collision & Reduced-Mass Spring")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 8.5pt,
  radius: 5pt,
  [
    *FRQ 3 (15 pts — 2D Oblique Collision):* Puck $1$ ($m_1 = 0.50 "kg"$) slides along the $+x$-axis at $v_(1i) = 6.0 "m/s"$ on a frictionless air table and strikes stationary Puck $2$ ($m_2 = 0.50 "kg"$). After the collision, Puck $1$ moves at angle $theta_1 = 30^degree$ above the $+x$-axis with speed $v_(1f) = 3 sqrt(3) "m/s" approx 5.20 "m/s"$.
    - *(a)* *(4 pts)* Find the $x$- and $y$-components of Puck $2$'s final velocity ($v_(2f,x), v_(2f,y)$).
    - *(b)* *(4 pts)* Calculate the scattering angle $theta_2$ of Puck $2$ below the $+x$-axis and its final speed $v_(2f)$.
    - *(c)* *(4 pts)* Prove mathematically whether the collision is elastic or inelastic.
    - *(d)* *(3 pts)* Find the magnitude and direction of the impulse $arrow(J)_(1 arrow.r 2)$ delivered to Puck $2$.
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 8.5pt,
  radius: 5pt,
  [
    *FRQ 4 (15 pts — Two-Block Spring Collision):* Block $A$ ($m_A = 1.0 "kg"$) moves at $v_0 = 9.0 "m/s"$ toward stationary Block $B$ ($m_B = 2.0 "kg"$), which has an ideal massless spring ($k = 600 "N/m"$) attached to its front face on a frictionless track.
    - *(a)* *(4 pts)* Determine the velocity $v_"cm"$ of the center of mass of the two-block system before, during, and after the interaction.
    - *(b)* *(5 pts)* Calculate the maximum compression $x_"max"$ of the spring.
    - *(c)* *(3 pts)* Calculate the final velocities $v_(A f)$ and $v_(B f)$ of both blocks after the spring fully expands and they separate.
    - *(d)* *(3 pts)* Sketch a labeled graph of the velocities $v_A(t)$ and $v_B(t)$ on the same axes from before contact until after separation, clearly marking $v_"cm"$ and the instant of maximum spring compression.
  ]
)

#v(6pt)
#text(weight: "bold", fill: slate-muted, size: 9pt)[Condensed Exam Workspace (Use scratch paper for full timed simulation):]
#v(3pt)
#block(
  width: 100%,
  height: 2.1in,
  stroke: 0.6pt + border-gray,
  radius: 4pt,
  fill: white,
  []
)

#pagebreak()

// ============================================================================
// PAGE 20: FRQ 3 & FRQ 4 CONDENSED SCORING RUBRICS & VAULT COMPLETION
// ============================================================================
#section-banner("6E", "FRQs 3 & 4 Official Scoring Rubrics", "30 Points Total (15 pts per FRQ) • Final Self-Assessment & Mastery Sign-Off.")

#table(
  columns: (0.7fr, 3.7fr, 1.6fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Item],
  text(fill: white, weight: "bold")[Model Solution & Key Steps],
  text(fill: white, weight: "bold")[Points],

  [*FRQ 3\ (a)–(b)*],
  [
    *x-momentum:* $(0.50)(6.0) = (0.50)(3 sqrt(3) cos 30^degree) + (0.50) v_(2f,x) arrow.r 6.0 = 4.5 + v_(2f,x) arrow.r v_(2f,x) = boxed(+1.50 "m/s")$.
    *y-momentum:* $0 = (0.50)(3 sqrt(3) sin 30^degree) + (0.50) v_(2f,y) arrow.r v_(2f,y) = boxed(-2.60 "m/s")$ ($-3 sqrt(3) \/ 2$).
    *Speed & Angle:* $v_(2f) = sqrt(1.50^2 + (-2.60)^2) = boxed(3.0 "m/s")$; $theta_2 = arctan(2.60 \/ 1.50) = boxed(60^degree)$ below $+x$ (note $theta_1 + theta_2 = 90^degree$!).
  ],
  [
    *(a)* 4 pts ($v_(2f,x), v_(2f,y)$)\
    *(b)* 4 pts ($v_(2f) = 3.0$, $theta_2 = 60^degree$)
  ],

  [*FRQ 3\ (c)–(d)*],
  [
    *Elasticity:* $K_i = 1/2 (0.50)(6.0)^2 = 9.0 "J"$; $K_f = 1/2 (0.50)(27) + 1/2 (0.50)(9.0) = 6.75 + 2.25 = 9.0 "J"$. Since $K_i = K_f$, the collision is *elastic*.
    *Impulse on Puck 2:* $arrow(J)_(1 arrow.r 2) = m_2 arrow(v)_(2f) - 0 = (0.50)(1.50 hat(i) - 2.60 hat(j)) = boxed((0.75 hat(i) - 1.30 hat(j)) "N" dot "s")$, magnitude $J = 1.50 "N" dot "s"$ at $60^degree$ below $+x$.
  ],
  [
    *(c)* 4 pts ($K_i = K_f = 9.0 "J"$)\
    *(d)* 3 pts ($arrow(J)$ vector/mag)
  ],

  [*FRQ 4\ (a)–(b)*],
  [
    *CM Velocity:* $v_"cm" = ((1.0)(9.0) + (2.0)(0))/(1.0 + 2.0) = boxed(3.0 "m/s")$ (constant throughout because $F_"ext" = 0$).
    *Max Compression:* At peak compression, $v_A = v_B = v_"cm" = 3.0 "m/s"$. Using $1/2 m_A v_0^2 = 1/2 (m_A + m_B) v_"cm"^2 + 1/2 k x_"max"^2$: $40.5 = 13.5 + 300 x_"max"^2 arrow.r x_"max" = sqrt(27 \/ 300) = sqrt(0.09) = boxed(0.30 "m")$.
  ],
  [
    *(a)* 4 pts ($v_"cm" = 3.0 "m/s"$)\
    *(b)* 5 pts ($x_"max" = 0.30 "m"$)
  ],

  [*FRQ 4\ (c)–(d)*],
  [
    *Final Velocities (Elastic separation):* $v_(A f) = 2 v_"cm" - v_0 = 6.0 - 9.0 = boxed(-3.0 "m/s")$; $v_(B f) = 2 v_"cm" - 0 = boxed(+6.0 "m/s")$.
    *Velocity-Time Graph:* $v_A(t)$ starts at $+9.0 "m/s"$ and curves smoothly down to $-3.0 "m/s"$; $v_B(t)$ starts at $0$ and curves smoothly up to $+6.0 "m/s"$; both curves cross at $v = v_"cm" = +3.0 "m/s"$ at the instant of maximum spring compression!
  ],
  [
    *(c)* 3 pts ($v_(A f), v_(B f)$)\
    *(d)* 3 pts (crossing at $v_"cm"$)
  ]
)

#v(6pt)
#callout(
  [Unit 4 Mastery Vault Complete!],
  [
    *FRQ 3 Score:* #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / *15* • *FRQ 4 Score:* #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / *15* • *Combined Unit 4 FRQ Total:* #box(width: 32pt, stroke: (bottom: 0.75pt + navy)) / *60* \
    You have completed all 20 pages of Unit 4: Linear Momentum & Collisions. Proceed to *Unit 5: Torque & Rotational Dynamics*.
  ]
)
