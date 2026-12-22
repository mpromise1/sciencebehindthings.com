// ============================================================================
// AP PHYSICS C: MECHANICS — PHASE 2: EXAM SIMULATION & FRQ MASTERY BANK
// File 2: FRQ_Mastery_Bank_21_Problems.typ
// Chunk 1 (Pages 1–6): Cover, Progress Tracker & Units 01–03 (FRQs 1–9)
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — 21-Problem FRQ Mastery Bank* #h(1fr) *Timed Exam-Level Practice (15 Min / FRQ)*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) FRQ Bank • Page #counter(page).display("1 of 1", both: true)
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

#let frq-card(num, tag, title, prompt, height: 1.55in) = {
  block(
    width: 100%,
    breakable: false,
    [
      #block(
        width: 100%,
        fill: box-gray,
        stroke: 0.75pt + border-gray,
        inset: 9pt,
        radius: (top: 4pt),
        [
          #grid(
            columns: (1fr, auto),
            [#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ #num: #title]],
            [#text(font: "Inter", weight: "bold", size: 8pt, fill: accent-gold)[#tag • 15 Pts • 15 Min]]
          )
          #v(3pt)
          #prompt
        ]
      )
      #v(-6.5pt)
      #block(
        width: 100%,
        height: height,
        stroke: (left: 0.75pt + border-gray, right: 0.75pt + border-gray, bottom: 0.75pt + border-gray),
        fill: white,
        radius: (bottom: 4pt),
        inset: 7pt,
        [#text(font: "Inter", size: 7.5pt, fill: rgb("#94A3B8"), weight: "bold")[STUDENT WORKSPACE — FRQ #num]]
      )
    ]
  )
}

// ============================================================================
// PAGE 1: COVER & 315-POINT SELF-GRADING TRACKER
// ============================================================================
#v(0.7em)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS • PHASE 2
]
#v(0.2em)
#text(font: "Inter", weight: "black", size: 25pt, fill: primary-navy, hyphenate: false)[
  21-PROBLEM FRQ MASTERY BANK
]
#v(0.15em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  Original Calculus Derivations, Lab Data Linearizations & Multi-Body AP Free-Response Problems
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.8em)

#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 4pt + accent-gold, rest: 0.5pt + border-gray),
  inset: 11pt,
  radius: (right: 4pt),
  [
    #text(font: "Inter", weight: "bold", size: 10pt, fill: primary-navy)[
      HOW TO USE THIS 21-PROBLEM BANK FOR AP SCORE 5 EXECUTION
    ]
    #v(3pt)
    - *Three Distinct Problem Archetypes Per Unit:* Every unit includes *(1) a Pure Calculus Derivation*, *(2) a Multi-Body / Coupled System Analysis*, and *(3) an Experimental Design / Linearization Prompt*.
    - *Strict Exam Timing:* Set a 15-minute timer per FRQ (or 45 minutes per 3-question unit set). Show every differential equation, integration limit, and algebraic step before substituting numbers.
    - *Grade Against the Companion Rubric Book:* Score each problem out of 15 points using `FRQ_StepByStep_Solutions_and_Rubrics.pdf` and log your progress in the 315-point tracker below.
  ]
)

#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10.5pt, fill: primary-navy)[
  MASTER 315-POINT SELF-SCORING TRACKER (3 FRQs PER UNIT × 15 POINTS)
]
#v(4pt)

#table(
  columns: (1.8fr, 0.9fr, 0.9fr, 0.9fr, 1.1fr, 1.4fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  align: (left, center, center, center, center, center),
  fill: (x, y) => if y == 0 { primary-navy } else if y == 8 { rgb("#FEF3C7") } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Curriculum Unit],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Calculus FRQ],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Multi-Body FRQ],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Lab / Graph FRQ],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Unit Total],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Target Pace (5)],
  ),
  [*Unit 01: Kinematics*], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 45], [36+ / 45],
  [*Unit 02: Forces & Drag*], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 45], [36+ / 45],
  [*Unit 03: Work, Energy & Power*], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 45], [36+ / 45],
  [*Unit 04: Linear Momentum*], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 45], [36+ / 45],
  [*Unit 05: Rotational Dynamics*], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 45], [35+ / 45],
  [*Unit 06: Simple Harmonic Motion*], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 45], [35+ / 45],
  [*Unit 07: Gravitation & Orbits*], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 15], [\_\_\_ / 45], [35+ / 45],
  [*GRAND TOTAL (21 FRQs)*], [\_\_\_ / 105], [\_\_\_ / 105], [\_\_\_ / 105], [*\_\_\_ / 315*], [*250+ / 315*]
)

#v(1fr)
#align(center)[
  #text(size: 9pt, weight: "bold", fill: primary-navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8pt, fill: rgb("#64748B"))[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: UNIT 01 — KINEMATICS (FRQs 1 & 2)
// ============================================================================
#section-banner("UNIT 01 • KINEMATICS", "Calculus Kinematics, 2D Projectiles & Trajectory Linearization", "Complete FRQs 1–3 (45 Minutes Total). Use g = 10 m/s^2 unless stated otherwise.")

#frq-card(
  1,
  "CALCULUS DERIVATION",
  "Position-Dependent Deceleration & Non-Uniform Jerk",
  [
    An experimental magnetic brake test vehicle moves along a straight horizontal track ($+x$ direction). For $0 <= t <= 4.0 "s"$, its acceleration varies with time according to $a_1(t) = 6.0 t - 1.5 t^2$ (in $"m/s"^2$), starting from rest at $x(0) = 0$. At $t = 4.0 "s"$, the propulsion cuts off and the magnetic brake engages, producing a position-dependent deceleration $a_2(x) = -k x'$ (in $"m/s"^2$), where $x' = x - x(4.0)$ is the distance traveled past the braking line and $k = 2.0 "s"^(-2)$.
    - *(a)* *(4 pts)* Derive expressions for the vehicle's velocity $v_1(t)$ and position $x_1(t)$ during $0 <= t <= 4.0 "s"$, and evaluate both at $t = 4.0 "s"$.
    - *(b)* *(4 pts)* Find the time $t_"max"$ at which the vehicle reaches its peak speed during the first $4.0 "s"$, and determine whether the vehicle is speeding up or slowing down at $t = 3.0 "s"$. Justify your answer.
    - *(c)* *(4 pts)* Using $a_2 = v (d v)/(d x')$, derive the vehicle's speed $v_2(x')$ as a function of braking distance $x'$, and calculate the total stopping distance $x'_"stop"$ past the braking line.
    - *(d)* *(3 pts)* Calculate the total elapsed time from $t = 0$ until the vehicle comes completely to rest.
  ],
  height: 2.15in
)

#v(8pt)

#frq-card(
  2,
  "MULTI-BODY / 2D VECTORS",
  "Intercepting Projectile & Relative Wind Drift",
  [
    From the edge of a vertical cliff of height $H = 45 "m"$, a drone launches a supply capsule horizontally at speed $v_0 = 20 "m/s"$ at $t = 0$. Simultaneously, an autonomous rover on the flat valley floor below starts from rest at horizontal distance $D = 80 "m"$ from the base of the cliff and accelerates toward the cliff with constant acceleration $a_r$ to catch the capsule just before impact.
    - *(a)* *(3 pts)* Calculate the flight time $t_"land"$ of the capsule and the horizontal distance $x_"land"$ from the cliff base where it strikes the valley floor.
    - *(b)* *(4 pts)* Calculate the speed and impact angle (below the horizontal) of the capsule just before it lands.
    - *(c)* *(4 pts)* Determine the required constant acceleration $a_r$ of the rover so that it arrives at $x_"land"$ at the exact instant $t_"land"$, and find the velocity of the capsule *relative to the rover* ($arrow(v)_"cap/rover"$) at impact.
    - *(d)* *(4 pts)* Suppose a steady horizontal headwind blows toward the cliff, giving the capsule a constant horizontal acceleration $a_x = -2.0 "m/s"^2$ while leaving vertical free fall unchanged. Find the new landing position $x'_"land"$ of the capsule.
  ],
  height: 2.15in
)

#pagebreak()

// ============================================================================
// PAGE 3: UNIT 01 (FRQ 3) & UNIT 02 — FORCES & DRAG (FRQ 4)
// ============================================================================
#frq-card(
3,
"EXPERIMENTAL LINEARIZATION",
"Measuring Launch Speed & g via Horizontal Ramp Trajectory",
[
A student sets up a curved launch ramp on a table of height $H$ so that a steel marble leaves the table edge horizontally at height $y_0 = H$ above the floor. By releasing the marble from different heights $h$ up the ramp, the student varies the horizontal launch speed $v_0$ and measures the horizontal landing range $R$ on the floor.
- (a) (4 pts) Design a clear, repeatable experimental procedure to measure $R$ as a function of release height $h$, naming all measuring instruments and stating two ways to reduce experimental uncertainty.
- (b) (4 pts) Assuming the marble rolls without slipping down the ramp ($I_"cm" = 2/5 m r^2$), derive the theoretical relationship between horizontal range $R$, ramp release height $h$, and table height $H$.
- (c) (4 pts) Linearize your equation from part (b) into $Y = m_"slope" X + b$ so that plotting $R^2$ on the vertical axis versus $h$ on the horizontal axis yields a straight line. Identify the theoretical slope $m_"slope"$.
- (d) (3 pts) If a student's best-fit line of $R^2$ vs. $h$ has a small negative horizontal intercept ($h_0 > 0$ at $R^2 = 0$), propose a physical explanation for this shift.
],
height: 2.05in
)
#v(10pt)
#section-banner("UNIT 02 • FORCES & DRAG", "Coupled Pulleys, Resistive Drag ODEs & Circular Dynamics", "Complete FRQs 4–6 (45 Minutes Total). Draw clean FBDs without components.")
#frq-card(
4,
"CALCULUS DERIVATION",
"Upward Launch with Linear Air Resistance",
[
A weather sensor of mass $m = 0.50 "kg"$ is launched vertically upward ($+y$ upward) from the ground at $t = 0$ with initial speed $v_0 = 30 "m/s"$. Throughout its flight, air exerts a linear resistive drag force $arrow(F)d = -b arrow(v)$ opposing velocity, where $b = 0.25 "N" dot "s/m"$. Use $g = 10 "m/s"^2$.
- (a) (3 pts) Write Newton's Second Law as a first-order differential equation for $v(t)$ during the upward ascent ($v > 0$), and calculate the initial downward acceleration $a(0)$ immediately after launch.
- (b) (5 pts) Using separation of variables and explicit integration limits, derive the upward velocity $v(t)$ as a function of time $t$.
- (c) (4 pts) Calculate the exact time $t"peak"$ required for the sensor to reach its maximum altitude ($v = 0$).
- (d) (3 pts) Explain qualitatively why the time required for the sensor to fall back down from its peak to the ground is greater than $t_"peak"$, and state its terminal speed $v_t$ if dropped from a very high altitude.
],
height: 2.05in
)
#pagebreak()
// ============================================================================
// PAGE 4: UNIT 02 — FORCES & DRAG (FRQs 5 & 6)
// ============================================================================
#frq-card(
5,
"MULTI-BODY SYSTEM",
"Three-Block Movable Pulley & Rough Table System",
[
Block $A$ ($m_A = 4.0 "kg"$) rests on a rough horizontal table ($mu_s = 0.35$, $mu_k = 0.20$) and is connected by a light, inextensible cord passing over an ideal fixed pulley at the table edge and around a light movable pulley supporting hanging Block $B$ ($m_B = 6.0 "kg"$), with the free end of the cord anchored vertically to an overhead beam. Use $g = 10 "m/s"^2$.
- (a) (3 pts) On the dots below, draw clean Free-Body Diagrams (forces only, no components) for Block $A$ and Block $B$ while the system is accelerating.
- (b) (3 pts) Derive the kinematic constraint equation relating the rightward acceleration $a_A$ of Block $A$ to the downward acceleration $a_B$ of Block $B$.
- (c) (5 pts) Verify that static friction cannot hold Block $A$ at rest, then calculate the cord tension $T$ and both accelerations $a_A$ and $a_B$.
- (d) (4 pts) Suppose a small block $C$ of mass $m_C = 2.0 "kg"$ is placed on top of Block $A$. Determine the minimum coefficient of static friction $mu_"s, top"$ between $C$ and $A$ so that $C$ rides along without slipping.
],
height: 2.15in
)
#v(8pt)
#frq-card(
6,
"EXPERIMENTAL LINEARIZATION",
"Conical Pendulum Determination of g",
[
A student attaches a small rubber stopper of mass $m$ to a light string of fixed length $L = 1.00 "m"$ suspended from a motorized vertical spindle. By adjusting the motor voltage, the student spins the stopper in a horizontal circle at various constant angular speeds $omega$ and uses video analysis to measure the angle $theta$ the string makes with the vertical.
- (a) (4 pts) Derive the theoretical relationship between angular speed $omega$, string length $L$, angle $theta$, and gravitational acceleration $g$.
- (b) (4 pts) Linearize your equation from part (a) so that plotting $omega^2$ on the vertical axis versus $1 / cos theta$ on the horizontal axis produces a straight line. Identify the theoretical slope and intercept.
- (c) (4 pts) A linear fit to the student's $omega^2$ vs. $1 / cos theta$ graph gives a slope of $9.85 "rad"^2 / "s"^2$. Calculate the experimental value of $g$, and find the minimum angular speed $omega_"min"$ below which the stopper hangs straight down ($theta = 0$).
- (d) (3 pts) If the student replaces the stopper with one of twice the mass ($2 m$) while keeping $L = 1.00 "m"$ unchanged, how do the slope and $omega_"min"$ change? Justify your answer.
],
height: 2.15in
)
#pagebreak()
// ============================================================================
// PAGE 5: UNIT 03 — WORK, ENERGY & POWER (FRQs 7 & 8)
// ============================================================================
#section-banner("UNIT 03 • WORK, ENERGY & POWER", "Line Integrals, Potential Energy Wells & Constant Power", "Complete FRQs 7–9 (45 Minutes Total). Track conservative vs. non-conservative energy.")
#frq-card(
7,
"CALCULUS DERIVATION",
"2D Conservative Force Field & Constant-Power Ascent",
[
A $2.0 "kg"$ robotic probe moves in the $x y$-plane under a conservative force field given by $arrow(F)(x, y) = (3 x^2 y - 4 x) hat(i) + (x^3 + 6 y^2) hat(j)$ (in newtons, with $x, y$ in meters).
- (a) (3 pts) Prove mathematically that $arrow(F)(x, y)$ is a conservative force field.
- (b) (4 pts) Defining potential energy $U(0, 0) = 0$, derive the scalar potential energy function $U(x, y)$.
- (c) (4 pts) If the probe starts from rest at $(0, 0)$ and moves solely under $arrow(F)$ to $(2.0 "m", 1.0 "m")$, calculate the work done by $arrow(F)$ and the probe's speed at $(2.0 "m", 1.0 "m")$.
- (d) (4 pts) Later, on a level test track, the $2.0 "kg"$ probe accelerates from rest under a constant net mechanical power $P_0 = 36 "W"$. Derive its position $x(t)$ as a function of time $t$ and calculate how far it travels in $t = 3.0 "s"$.
],
height: 2.15in
)
#v(8pt)
#frq-card(
8,
"MULTI-BODY / GRAPHICAL",
"Anharmonic Potential Energy Well & Spring-Ramp Chain",
[
A particle of mass $m = 0.50 "kg"$ moves along the $x$-axis under a single conservative force with potential energy $U(x) = 2 x^4 - 16 x^2 + 32$ (in joules, with $x$ in meters).
- (a) (3 pts) Derive the force function $F_x(x)$ acting on the particle.
- (b) (4 pts) Find all equilibrium positions of the particle and classify each as stable or unstable using the second derivative test.
- (c) (4 pts) Calculate the angular frequency $omega$ of small-amplitude oscillations around the positive stable equilibrium point.
- (d) (4 pts) If the particle is released from rest at $x_0 = 1.0 "m"$, calculate its maximum speed $v_"max"$ and determine whether it can cross the central barrier at $x = 0$ into the negative-$x$ well. Justify quantitatively.
],
height: 2.15in
)
#pagebreak()
// ============================================================================
// PAGE 6: UNIT 03 (FRQ 9) — EXPERIMENTAL LINEARIZATION
// ============================================================================
#frq-card(
9,
"EXPERIMENTAL LINEARIZATION",
"Non-Linear Spring Constant & Friction Dissipation Lab",
[
A student compresses a horizontal spring of unknown spring constant $k$ by distance $x$ against a block of known mass $m = 0.25 "kg"$ on a rough horizontal table. Upon release from rest, the block leaves the spring at $x = 0$ and slides a total distance $D$ along the rough table before coming to rest. (Note: the spring zone itself is frictionless; friction acts only over distance $D$ after launch.)
- (a) (4 pts) Write an energy balance relating spring compression $x$, spring constant $k$, mass $m$, kinetic friction coefficient $mu_k$, $g$, and stopping distance $D$, and linearize it into $D = m_"slope" x^2 + b$.
- (b) (4 pts) Describe a clear experimental procedure using standard classroom lab equipment to collect data for $D$ vs. $x$, specifying how to minimize measurement error.
- (c) (4 pts) Suppose the student's plot of $D$ vs. $x^2$ yields a best-fit slope of $m_"slope" = 80 "m"^(-1)$, and in a separate trial with a photogate at $x = 0$, a compression of $x = 0.10 "m"$ produces a launch speed of $v_0 = 2.0 "m/s"$. Calculate both $k$ and $mu_k$ (use $g = 10 "m/s"^2$).
- (d) (3 pts) If friction also acted inside the spring compression zone (over total sliding distance $x + D$), explain how the graph of $D$ vs. $x^2$ would change qualitatively (would it remain linear, curve upward, or curve downward?).
],
height: 2.35in
)
#v(10pt)
#block(
width: 100%,
fill: box-gray,
stroke: (left: 4pt + primary-navy, rest: 0.5pt + border-gray),
inset: 11pt,
radius: (right: 4pt),
[
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[
SEMESTER 1 CHECKPOINT (FRQs 1–9 COMPLETE • 135 POINTS)
]
#v(3pt)
Before advancing to Units 04–07 on Pages 7–14, check your solutions for FRQs 1–9 in FRQ_StepByStep_Solutions_and_Rubrics.pdf (Pages 1–6). Pay close attention to integration limits in FRQ 1(c) & 4(b), sign conventions in FRQ 7(b), and linearization axes in FRQs 3, 6, and 9!
]
)
#pagebreak()
// ============================================================================
// PAGE 7: UNIT 04 — LINEAR MOMENTUM & CENTER OF MASS (FRQs 10 & 11)
// ============================================================================
#section-banner("UNIT 04 • LINEAR MOMENTUM", "Center-of-Mass Integrals, 2D Collisions & Impulse Lab", "Complete FRQs 10–12 (45 Minutes Total). Use g = 10 m/s^2 unless stated otherwise.")

#frq-card(
  10,
  "CALCULUS DERIVATION",
  "Non-Uniform Triangular Plate Center of Mass & Variable Impulse",
  [
    A thin, flat triangular metal plate of uniform surface mass density $sigma$ (in $"kg/m"^2$) lies in the first quadrant of the $x y$-plane, bounded by the $x$-axis ($y = 0$), the vertical line $x = L$, and the line $y(x) = (H / L) x$, where $L = 3.0 "m"$ and $H = 1.5 "m"$.
    - *(a)* *(4 pts)* Using vertical differential strips of width $d x$, derive the total mass $M$ of the plate in terms of $sigma, L$, and $H$, and determine its $x$-coordinate of center of mass $x_"cm"$.
    - *(b)* *(4 pts)* Using horizontal differential strips of height $d y$ (or vertical strip centroids $y_"strip" = 1/2 y(x)$), derive the $y$-coordinate of center of mass $y_"cm"$.
    - *(c)* *(4 pts)* Suppose the plate has total mass $M = 4.0 "kg"$ and rests on a frictionless horizontal ice surface. A thruster attached to its center of mass fires along the $+x$ direction with time-varying force $F(t) = F_0 sin((pi t) / T_0)$ for $0 <= t <= T_0$, where $F_0 = 20 "N"$ and $T_0 = 0.50 "s"$. Calculate the total impulse $J$ delivered and the plate's final speed $v_f$.
    - *(d)* *(3 pts)* Calculate the average force $F_"avg"$ exerted by the thruster during the $0.50 "s"$ burn.
  ],
  height: 2.15in
)

#v(8pt)

#frq-card(
  11,
  "MULTI-BODY SYSTEM",
  "Two-Dimensional Glancing Elastic Collision & Zero-Momentum Frame",
  [
    Puck $A$ of mass $m_A = 2.0 "kg"$ slides east ($+x$) at $v_(A, i) = 5.0 "m/s"$ on a frictionless air table and strikes stationary Puck $B$ of mass $m_B = 2.0 "kg"$ off-center. After the elastic collision, Puck $A$ moves at angle $theta_A = 37^degree$ north of east ($cos 37^degree = 0.80, sin 37^degree = 0.60$).
    - *(a)* *(4 pts)* Using conservation of kinetic energy and vector momentum for equal-mass elastic collisions, prove that the angle between the final velocity vectors $arrow(v)_(A, f)$ and $arrow(v)_(B, f)$ must be $90^degree$, and find the recoil direction $theta_B$ (south of east) of Puck $B$.
    - *(b)* *(4 pts)* Calculate the post-collision speeds $v_(A, f)$ and $v_(B, f)$ of both pucks.
    - *(c)* *(4 pts)* Calculate the velocity $arrow(v)_"cm"$ of the two-puck center of mass before and after the collision.
    - *(d)* *(3 pts)* Determine the speed of each puck as measured in the *center-of-mass reference frame* before and after the collision.
  ],
  height: 2.15in
)

#pagebreak()

// ============================================================================
// PAGE 8: UNIT 04 (FRQ 12) & UNIT 05 — ROTATIONAL DYNAMICS (FRQ 13)
// ============================================================================
#frq-card(
  12,
  "EXPERIMENTAL LINEARIZATION",
  "Ballistic Pendulum Mass Ratio & Kinetic Energy Loss Lab",
  [
    A student uses a ballistic pendulum of fixed length $L = 1.00 "m"$ and bob mass $M = 0.95 "kg"$ to determine the launch speed $v_0$ of steel spheres of varying mass $m$. Each sphere is fired horizontally into the stationary pendulum bob, embedding inside it, and a low-friction angle indicator records the maximum swing angle $theta_"max"$ from the vertical.
    - *(a)* *(4 pts)* Derive an algebraic relationship between the initial sphere speed $v_0$, sphere mass $m$, bob mass $M$, pendulum length $L$, $g$, and maximum angle $theta_"max"$.
    - *(b)* *(4 pts)* Assuming $v_0$ is identical for every sphere mass $m$, rearrange your equation into linear form $Y = m_"slope" X + b$ with $Y = 1 / sqrt(1 - cos theta_"max")$ on the vertical axis and $X = M / m$ on the horizontal axis. Identify the theoretical slope and vertical intercept.
    - *(c)* *(4 pts)* A best-fit line of $1 / sqrt(1 - cos theta_"max")$ vs. $M / m$ yields a slope of $0.447$. Using $g = 10 "m/s"^2$ and $L = 1.00 "m"$, calculate the projectile launch speed $v_0$.
    - *(d)* *(3 pts)* Calculate the fraction of initial kinetic energy $(Delta K) / K_i$ dissipated into thermal energy during impact when $m = 0.050 "kg"$ and $M = 0.95 "kg"$.
  ],
  height: 2.05in
)

#v(10pt)
#section-banner("UNIT 05 • ROTATIONAL DYNAMICS", "Inertia Integrals, Rolling Cylinders & Angular Momentum", "Complete FRQs 13–15 (45 Minutes Total). Use g = 10 m/s^2 unless stated otherwise.")

#frq-card(
  13,
  "CALCULUS DERIVATION",
  "Non-Uniform Rod Moment of Inertia & Unwinding Spool",
  [
    A thin rigid rod of length $L = 1.5 "m"$ has a linear mass density that varies with distance $x$ from its left end ($x = 0$) according to $lambda(x) = lambda_0 (1 + (2 x) / L)$, where $lambda_0 = 0.80 "kg/m"$.
    - *(a)* *(4 pts)* Integrate $M = integral_0^L lambda(x) d x$ to calculate the total mass $M$ of the rod.
    - *(b)* *(5 pts)* Using $I_0 = integral_0^L x^2 lambda(x) d x$, derive the rotational inertia $I_0$ of the rod about a perpendicular axis passing through its *left end* ($x = 0$), and evaluate $I_0$ numerically.
    - *(c)* *(3 pts)* The rod is pivoted horizontally at $x = 0$ and released from rest from a horizontal orientation. Calculate its initial angular acceleration $alpha_0$ immediately after release ($g = 10 "m/s"^2$).
    - *(d)* *(3 pts)* Calculate the angular speed $omega_"vert"$ of the rod as it swings through the vertical position.
  ],
  height: 2.05in
)

#pagebreak()

// ============================================================================
// PAGE 9: UNIT 05 — ROTATIONAL DYNAMICS (FRQs 14 & 15)
// ============================================================================
#frq-card(
  14,
  "MULTI-BODY SYSTEM",
  "Massive Pulley Atwood Machine & Rolling-to-Sliding Transition",
  [
    A uniform solid disk pulley of mass $M_p = 4.0 "kg"$ and radius $R = 0.25 "m"$ ($I_p = 1/2 M_p R^2$) rotates on a frictionless horizontal axle. A light, inextensible cord passes over the pulley without slipping, connecting Block $1$ ($m_1 = 3.0 "kg"$) on a rough horizontal table ($mu_k = 0.20$) to hanging Block $2$ ($m_2 = 5.0 "kg"$). Use $g = 10 "m/s"^2$.
    - *(a)* *(4 pts)* Draw clean Free-Body Diagrams for Block $1$, Block $2$, and the pulley (showing forces at their points of application on the pulley).
    - *(b)* *(5 pts)* Write translational and rotational equations of motion and solve for the linear acceleration $a$ of the blocks.
    - *(c)* *(3 pts)* Calculate the cord tensions $T_1$ (horizontal segment) and $T_2$ (vertical segment), verifying that $T_2 > T_1$.
    - *(d)* *(3 pts)* Find the speed $v$ of Block $2$ after it descends $h = 1.6 "m"$ from rest using rotational energy conservation.
  ],
  height: 2.15in
)

#v(8pt)

#frq-card(
  15,
  "EXPERIMENTAL LINEARIZATION",
  "Determining Rotational Inertia of a Flywheel via Falling Mass",
  [
    A student wraps a light string around the central axle (known radius $r = 0.040 "m"$) of a heavy laboratory flywheel mounted on low-friction bearings. Known hanging masses $m$ are attached to the free end of the string and released from rest at height $h = 1.00 "m"$ above the floor, while a stopwatch measures the descent time $t$. (Bearings exert a small constant frictional torque $tau_f$.)
    - *(a)* *(4 pts)* Derive an expression relating hanging mass $m$, axle radius $r$, linear acceleration $a$, frictional torque $tau_f$, $g$, and flywheel rotational inertia $I$.
    - *(b)* *(4 pts)* Assuming $m g >> m a$, linearize your relation so that plotting $m g r$ on the vertical axis versus angular acceleration $alpha = (2 h) / (r t^2)$ on the horizontal axis yields a straight line. Identify the slope and vertical intercept.
    - *(c)* *(4 pts)* A best-fit line of $m g r$ vs. $alpha$ gives a slope of $0.185 "kg" dot "m"^2$ and vertical intercept of $0.060 "N" dot "m"$. State the flywheel's rotational inertia $I$ and bearing frictional torque $tau_f$.
    - *(d)* *(3 pts)* Explain why keeping $m << I / r^2$ justifies neglecting the $m a r$ term in part (b).
  ],
  height: 2.15in
)

#pagebreak()

// ============================================================================
// PAGE 10: UNIT 06 — SIMPLE HARMONIC MOTION (FRQs 16 & 17)
// ============================================================================
#section-banner("UNIT 06 • SIMPLE HARMONIC MOTION", "Differential Equations, Torsional/Physical Pendulums & SHM Labs", "Complete FRQs 16–18 (45 Minutes Total). Use g = 10 m/s^2 unless stated otherwise.")

#frq-card(
  16,
  "CALCULUS DERIVATION",
  "Floating Cylinder Buoyancy Oscillator & Phase Kinematics",
  [
    A uniform solid cylinder of cross-sectional area $A$, length $L$, and mass $M$ floats upright in equilibrium in a liquid of density $rho$ with submerged depth $h_"eq" = M / (rho A)$. At $t = 0$, the cylinder is pushed downward an additional distance $y_0$ below equilibrium and released from rest. By Archimedes' Principle, upward buoyant force equals $rho V_"sub" g$.
    - *(a)* *(4 pts)* Taking $+y$ downward from the static equilibrium position, write Newton's Second Law and derive the second-order differential equation of motion for $y(t)$.
    - *(b)* *(4 pts)* Prove that the cylinder executes Simple Harmonic Motion and derive expressions for its angular frequency $omega$ and oscillation period $T$ in terms of $M, rho, A$, and $g$.
    - *(c)* *(4 pts)* Suppose $M = 2.0 "kg"$, $A = 0.025 "m"^2$, $rho = 1,000 "kg/m"^3$, and $y_0 = 0.080 "m"$. Write explicit numerical equations for $y(t)$ and $v(t)$ for $t >= 0$.
    - *(d)* *(3 pts)* Calculate the cylinder's speed as it passes through $y = +0.040 "m"$.
  ],
  height: 2.15in
)

#v(8pt)

#frq-card(
  17,
  "MULTI-BODY SYSTEM",
"Two-Spring Coupled Cart & Inelastic Clay Impact",
[
A cart of mass $M = 1.50 "kg"$ rests on a frictionless horizontal track between two ideal springs anchored to opposite walls: Spring 1 ($k_1 = 120 "N/m"$) on the left and Spring 2 ($k_2 = 180 "N/m"$) on the right. Both springs are at their natural lengths when the cart is at $x = 0$.
- (a) (4 pts) Derive the effective spring constant $k_"eff"$ and oscillation period $T_1$ of the cart when displaced from $x = 0$.
- (b) (4 pts) The cart is pulled to $x_0 = +0.20 "m"$ and released from rest. Calculate its maximum speed $v_"max"$ as it passes through $x = 0$.
- (c) (4 pts) At the exact instant the cart passes through $x = 0$ moving left, a lump of clay of mass $m = 0.50 "kg"$ drops vertically onto the cart and sticks to it. Calculate the new angular frequency $omega_2$ and new amplitude $A_2$.
- (d) (3 pts) Calculate the mechanical energy lost during the clay impact.
],
height: 2.15in
)
#pagebreak()
// ============================================================================
// PAGE 11: UNIT 06 (FRQ 18) & UNIT 07 — GRAVITATION & ORBITS (FRQ 19)
// ============================================================================
#frq-card(
18,
"EXPERIMENTAL LINEARIZATION",
"Measuring Torsional Constant kappa via Inertia Disks",
[
A student suspends a horizontal platform of unknown rotational inertia $I_0$ from a vertical steel wire of unknown torsional constant $kappa$ ($tau = -kappa theta$). By placing uniform solid metal rings of known mass $M$ and inner/outer radii $R_1, R_2$ ($I_"ring" = 1/2 M (R_1^2 + R_2^2)$) concentrically on the platform, the student varies the added rotational inertia $I_"add"$ and measures the torsional oscillation period $T$.
- (a) (4 pts) Derive the period equation $T$ in terms of $I_0$, $I_"add"$, and $kappa$, and linearize it into $T^2 = m_"slope" I_"add" + b$.
- (b) (4 pts) Explain how to calculate both $kappa$ and $I_0$ from the slope and vertical intercept of a $T^2$ vs. $I_"add"$ graph.
- (c) (4 pts) A linear fit to the student's data yields slope $m_"slope" = 158 "s"^2 / ("kg" dot "m"^2)$ and vertical intercept $b = 0.790 "s"^2$. Calculate $kappa$ and $I_0$.
- (d) (3 pts) If a ring is accidentally placed off-center by distance $d$ from the wire axis, explain how the measured period $T$ would be affected.
],
height: 2.05in
)
#v(10pt)
#section-banner("UNIT 07 • GRAVITATION & ORBITS", "Shell Theorem Integrals, Elliptical Orbits & Kepler Labs", "Complete FRQs 19–21 (45 Minutes Total). Use G = 6.67 x 10^-11 N m^2/kg^2.")
#frq-card(
19,
"CALCULUS DERIVATION",
"Exponential-Core Planet Density & Interior Escape Speed",
[
A spherical planet of radius $R$ has a dense core whose radial mass density decreases linearly from center to surface according to $rho(r) = rho_0 (1 - (3 r) / (4 R))$ for $0 <= r <= R$. Express all answers in terms of $G, rho_0, R$, and fundamental constants.
- (a) (4 pts) Using spherical shell integration ($d M = 4 pi r^2 rho(r) d r$), derive the enclosed mass $M_"enc"(r)$ for $0 <= r <= R$ and find the planet's total mass $M$.
- (b) (3 pts) Derive the gravitational field $g(r)$ inside ($0 < r <= R$) and outside ($r >= R$) the planet.
- (c) (4 pts) Taking $V_g(infinity) = 0$, integrate $V_g(0) - V_g(R) = integral_R^0 g(r) d r$ to find the gravitational potential $V_g(0)$ at the exact center of the planet.
- (d) (4 pts) Calculate the minimum launch speed $v_"esc, center"$ required for a neutrino-shielded capsule fired from a tunnel at $r = 0$ to escape completely to infinity.
],
height: 2.05in
)
#pagebreak()
// ============================================================================
// PAGE 12: UNIT 07 — GRAVITATION & ORBITS (FRQs 20 & 21)
// ============================================================================
#frq-card(
20,
"MULTI-BODY SYSTEM",
"Elliptical Hohmann Capture & Two-Asteroid Head-On Impact",
[
A deep-space probe of mass $m = 500 "kg"$ approaches a spherical planet of mass $M = 6.0 times 10^(24) "kg"$ and radius $R = 6.0 times 10^6 "m"$ along an elliptical orbit with apoapsis $r_a = 4 R$ and periapsis $r_p = R$ (grazing the upper atmosphere). Use $G = 6.67 times 10^(-11) "N" dot "m"^2 / "kg"^2$.
- (a) (4 pts) Calculate the semi-major axis $a$ and orbital period $T$ of the probe's elliptical orbit.
- (b) (4 pts) Using conservation of angular momentum and mechanical energy, calculate the probe's speed $v_p$ at periapsis ($r_p = R$) and speed $v_a$ at apoapsis ($r_a = 4 R$).
- (c) (4 pts) At periapsis ($r_p = R$), the probe fires a retro-rocket to slow down into a circular orbit of radius $R$. Calculate the required speed reduction $Delta v$ and the work $W_"retro"$ done by the retro-rocket.
- (d) (3 pts) Compare the total mechanical energy $E_"ellipse"$ before the burn to $E_"circ"$ after the burn.
],
height: 2.15in
)
#v(8pt)
#frq-card(
21,
"EXPERIMENTAL LINEARIZATION",
"Determining Exoplanet Star Mass from Transit Orbital Data",
[
Astronomers observe five exoplanets orbiting a distant star in nearly circular orbits. Using transit photometry and radial velocity measurements, they determine each planet's orbital radius $r$ (in meters) and orbital period $T$ (in seconds).
- (a) (4 pts) Starting from Newton's Law of Universal Gravitation and centripetal acceleration, derive Kepler's Third Law ($T^2$ in terms of $r^3$) and identify the slope $m_"slope"$ of a $T^2$ vs. $r^3$ graph.
- (b) (4 pts) Explain why plotting $T^2$ vs. $r^3$ is superior to plotting $T$ vs. $r$ for determining the host star's mass $M_"star"$, and describe how to account for data uncertainty using error bars on the graph.
- (c) (4 pts) A linear fit to the astronomers' $T^2$ vs. $r^3$ data yields a slope of $m_"slope" = 1.48 times 10^(-19) "s"^2 / "m"^3$. Calculate the mass $M_"star"$ of the host star (and express it as a multiple of our Sun's mass $M_"Sun" = 2.0 times 10^(30) "kg"$).
- (d) (3 pts) If one of the outer planets has a massive moon whose orbital radius and period around the planet are measured, explain how astronomers can also determine the planet's mass $M_"planet"$.
],
height: 2.15in
)
