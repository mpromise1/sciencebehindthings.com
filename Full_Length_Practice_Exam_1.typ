// ============================================================================
// AP PHYSICS C: MECHANICS — PHASE 2: EXAM SIMULATION & FRQ MASTERY BANK
// File 4: Full_Length_Practice_Exam_1.typ
// Chunk 1 (Pages 1–6): Cover, AP 1–5 Score Table & Section I MCQs 1–35 (45 Min)
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Full-Length Practice Exam 1* #h(1fr) *Timed Simulation • Form A*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Practice Exam 1 • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.52em, justify: false)
#set block(spacing: 5.5pt)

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
    inset: (x: 12pt, y: 7.5pt),
    radius: 4pt,
    breakable: false,
    [
      #text(font: "Inter", fill: rgb("#FBBF24"), size: 8.5pt, weight: "bold", tracking: 0.8pt)[#tag]
      #v(-2pt)
      #text(font: "Inter", fill: white, size: 12.5pt, weight: "bold")[#title]
      #if subtitle != "" [
        #v(-2pt)
        #text(fill: rgb("#E2E8F0"), size: 8.5pt)[#subtitle]
      ]
    ]
  )
  v(4pt)
}

#let mcq(num, prompt, a, b, c, d, e) = {
  block(
    width: 100%,
    breakable: false,
    inset: (bottom: 3.5pt),
    [
      *#num.* #prompt
      #v(1.5pt)
      #grid(
        columns: (1fr, 1fr, 1fr, 1fr, 1fr),
        gutter: 4pt,
        [(A) #a],
        [(B) #b],
        [(C) #c],
        [(D) #d],
        [(E) #e],
      )
    ]
  )
}

#let mcq-wide(num, prompt, a, b, c, d, e) = {
  block(
    width: 100%,
    breakable: false,
    inset: (bottom: 3.5pt),
    [
      *#num.* #prompt
      #v(1.5pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 4pt,
        [(A) #a],
        [(B) #b],
        [(C) #c],
        [(D) #d],
        [(E) #e],
      )
    ]
  )
}

// ============================================================================
// PAGE 1: PRACTICE EXAM 1 COVER, TIMING PROTOCOL & 90-POINT SCORE CONVERTER
// ============================================================================
#v(0.7em)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS • PHASE 2
]
#v(0.2em)
#text(font: "Inter", weight: "black", size: 25pt, fill: primary-navy, hyphenate: false)[
  FULL-LENGTH PRACTICE EXAM 1
]
#v(0.15em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  Form A • 35 Multiple-Choice Questions (45 Min) + 3 Free-Response Questions (45 Min)
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.7em)

#table(
  columns: (1.1fr, 1.8fr, 1.0fr, 0.9fr, 1.2fr),
  stroke: 0.6pt + border-gray,
  inset: 6.5pt,
  align: left + horizon,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Section],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Question Format],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Time Limit],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Weight],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Raw-to-Scaled],
  ),
  [*Section I*],
  [35 Multiple-Choice Questions (5 choices A–E)],
  [45 Minutes \ (1.28 min / Q)],
  [50% \ (45 pts)],
  [$(N_"correct" / 35) times 45$],
  [*Section II*],
  [3 Free-Response Questions (15 pts each = 45 pts)],
  [45 Minutes \ (15 min / FRQ)],
  [50% \ (45 pts)],
  [$(N_"FRQ" / 45) times 45$]
)

#v(0.7em)

#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 4pt + accent-gold, rest: 0.5pt + border-gray),
  inset: 10pt,
  radius: (right: 4pt),
  [
    #text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[
      EXAM SIMULATION RULES & PHYSICAL CONSTANTS
    ]
    #v(3pt)
    - *Strict 90-Minute Pacing:* Complete Section I (Pages 2–6) in 45 minutes, take a 5-minute break, then complete Section II (Pages 7–9) in 45 minutes before checking the Answer Key & Rubrics (Pages 10–14).
    - *Constants & Conventions:* Use $g = 10 "m/s"^2$ on Section I unless noted otherwise, and $g = 9.8 "m/s"^2$ (or $10 "m/s"^2$ when stated) on Section II. Use $G = 6.67 times 10^(-11) "N" dot "m"^2 / "kg"^2$. Neglect air resistance unless explicitly stated.
    - *No Guessing Penalty:* Answer every multiple-choice item; your raw score is simply the total number of correct answers out of 35.
  ]
)

#v(0.7em)

#text(font: "Inter", weight: "bold", size: 10pt, fill: primary-navy)[
  PRACTICE EXAM 1 — 90-POINT COMPOSITE SCORE CALCULATOR
]
#v(3pt)

#grid(
  columns: (1.25fr, 1fr),
  gutter: 12pt,
  [
    #block(
      width: 100%,
      stroke: 0.75pt + primary-navy,
      inset: 9pt,
      radius: 4pt,
      [
        *1. Section I Scaled Score (Max 45):* \
        $ ("MCQ Correct: " \_\_\_\_ / 35) times 1.286 = \_\_\_\_\_\_ " pts" $
        #v(4pt)
        *2. Section II Scaled Score (Max 45):* \
        $ ("FRQ 1: " \_\_\_) + ("FRQ 2: " \_\_\_) + ("FRQ 3: " \_\_\_) = \_\_\_\_\_\_ " / 45 pts" $
        #v(4pt)
        *3. Total Composite Score (Max 90):* \
        $ "Section I + Section II" = \_\_\_\_\_\_ " / 90 pts" $
      ]
    )
  ],
  [
    #table(
      columns: (1fr, 1.3fr),
      stroke: 0.5pt + border-gray,
      inset: 5pt,
      align: center + horizon,
      fill: (_, y) => if y == 0 { primary-navy } else if y == 1 { rgb("#FEF3C7") } else { white },
      table.header(
        text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Composite Score],
        text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Projected AP Score],
      ),
      [*55 – 90 pts*], [*5* (Extremely Well Qualified)],
      [*43 – 54 pts*], [*4* (Well Qualified)],
      [*33 – 42 pts*], [*3* (Qualified)],
      [*24 – 32 pts*], [*2* (Possibly Qualified)],
      [*0 – 23 pts*], [*1* (No Recommendation)]
    )
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: SECTION I — MULTIPLE-CHOICE QUESTIONS 1–8
// ============================================================================
#section-banner("SECTION I • FORM A", "Multiple-Choice Questions 1–35 (Time Limit: 45 Minutes)", "Directions: Choose the single best answer (A–E) for each question. Use g = 10 m/s^2 unless noted.")

#mcq(
  1,
  [A particle moves along the $x$-axis with position $x(t) = t^3 - 6 t^2 + 9 t + 4$ (in meters) for $t >= 0$. At what time $t$ does the particle achieve its *minimum* velocity?],
  [$t = 0 "s"$],
  [$t = 1.0 "s"$],
  [$t = 2.0 "s"$],
  [$t = 3.0 "s"$],
  [$t = 4.0 "s"$]
)

#mcq(
  2,
  [An object starts from rest at $x = 0$ and moves along the $+x$-axis with acceleration $a(x) = 6 x^2$ (in $"m/s"^2$). What is its speed when it passes $x = 2.0 "m"$?],
  [$4.0 "m/s"$],
  [$5.7 "m/s"$],
  [$8.0 "m/s"$],
  [$16.0 "m/s"$],
  [$32.0 "m/s"$]
)

#mcq-wide(
  3,
  [A ball is launched from level ground at angle $theta$ above the horizontal with speed $v_0$. Which of the following expressions equals the ratio of its kinetic energy at the peak of its trajectory to its kinetic energy at launch?],
  [$sin theta$],
  [$cos theta$],
  [$sin^2 theta$],
  [$cos^2 theta$],
  [$tan^2 theta$]
)

#mcq-wide(
  4,
  [A river of width $W = 120 "m"$ flows due east at $3.0 "m/s"$. A boat whose speed in still water is $5.0 "m/s"$ aims in such a direction that it travels *straight north* across the river perpendicular to the banks. How long does the crossing take?],
  [$20 "s"$],
  [$24 "s"$],
  [$30 "s"$],
  [$40 "s"$],
  [$60 "s"$]
)

#mcq(
  5,
  [Two blocks of masses $m_1 = 3.0 "kg"$ and $m_2 = 5.0 "kg"$ are connected by a light string over an ideal frictionless pulley. What is the tension in the string after the system is released from rest?],
  [$15.0 "N"$],
  [$25.0 "N"$],
  [$30.0 "N"$],
  [$37.5 "N"$],
  [$50.0 "N"$]
)

#mcq-wide(
  6,
  [A raindrop of mass $m$ falls from rest through air that exerts a quadratic drag force $F_d = c v^2$. When the raindrop has reached half of its terminal speed ($v = 1/2 v_t$), what is the magnitude of its downward acceleration?],
  [$1/4 g$],
  [$1/2 g$],
  [$3/4 g$],
  [$g$],
  [$5/4 g$]
)

#mcq-wide(
  7,
  [A small block of mass $m$ rests on a rough turntable at distance $R$ from the center. The turntable starts from rest and increases its angular speed with constant angular acceleration $alpha$. If the coefficient of static friction is $mu_s$, at what angular speed $omega$ does the block begin to slip?],
  [$sqrt(mu_s g / R)$],
  [$sqrt((mu_s g / R)^2 - alpha^2)$],
  [$((mu_s g)^2 / R^2 - alpha^2)^(1/4)$],
  [$sqrt(mu_s g / R - alpha)$],
  [$((mu_s g)^2 / R^2 + alpha^2)^(1/4)$]
)

#pagebreak()

// ============================================================================
// PAGE 3: SECTION I — MULTIPLE-CHOICE QUESTIONS 8–16
// ============================================================================
#mcq(
  8,
  [A conservative force acts on a particle along the $x$-axis with potential energy $U(x) = 3 x^3 - 9 x + 5$ (in joules). At what value of $x > 0$ is the particle in *stable* equilibrium?],
[$x = 0$],
[$x = 1.0 "m"$],
[$x = sqrt(3) "m"$],
[$x = 3.0 "m"$],
[$x = 9.0 "m"$]
)
#mcq-wide(
9,
[A $4.0 "kg"$ block slides down a rough $30^degree$ incline ($sin 30^degree = 0.50$) of length $5.0 "m"$ starting from rest. If its speed at the bottom is $6.0 "m/s"$, how much mechanical energy was dissipated by kinetic friction?],
[$28 "J"$],
[$52 "J"$],
[$72 "J"$],
[$100 "J"$],
[$128 "J"$]
)
#mcq-wide(
10,
[A variable force $F_x(x) = F_0 e^(-x / L)$ acts on a particle of mass $m$ initially at rest at $x = 0$. What is the particle's kinetic energy as $x arrow.r infinity$?],
[$1/2 F_0 L$],
[$F_0 L$],
[$2 F_0 L$],
[$F_0 L / e$],
[$F_0 / L$]
)
#mcq(
11,
[A $1,200 "kg"$ car accelerates uniformly from rest to $20 "m/s"$ in $8.0 "s"$ on a level road. What is the instantaneous net power delivered to the car at $t = 4.0 "s"$?],
[$15 "kW"$],
[$30 "kW"$],
[$45 "kW"$],
[$60 "kW"$],
[$120 "kW"$]
)
#mcq-wide(
12,
[A $0.20 "kg"$ rubber ball dropped from height $5.0 "m"$ onto a concrete floor rebounds to a maximum height of $3.2 "m"$. If the ball is in contact with the floor for $0.020 "s"$, what is the magnitude of the average net force acting on the ball during contact?],
[$20 "N"$],
[$80 "N"$],
[$100 "N"$],
[$180 "N"$],
[$200 "N"$]
)
#mcq(
13,
[A $2.0 "kg"$ block moving east at $6.0 "m/s"$ collides with a $4.0 "kg"$ block moving west at $3.0 "m/s"$ on a frictionless surface. If the two blocks stick together, what is their common final speed?],
[$0 "m/s"$],
[$1.0 "m/s"$],
[$2.0 "m/s"$],
[$3.0 "m/s"$],
[$4.0 "m/s"$]
)
#mcq-wide(
14,
[A uniform wire of length $2 L$ is bent at a $90^degree$ right angle at its midpoint so that one segment of length $L$ lies along the $+x$-axis and the other segment of length $L$ lies along the $+y$-axis. What is the distance of the wire's center of mass from the corner $(0, 0)$?],
[$L / 4$],
[$L / (2 sqrt(2))$],
[$L / 2$],
[$L / sqrt(2)$],
[$L$]
)
#mcq(
15,
[A uniform solid disk of mass $M$ and radius $R$ has a circular hole of radius $R / 2$ cut out of it, with the edge of the hole touching the center of the disk and its outer rim. What is the rotational inertia of the remaining object about the center of the original disk?],
[$1/4 M R^2$],
[$11/32 M R^2$],
[$13/32 M R^2$],
[$3/8 M R^2$],
[$7/16 M R^2$]
)
#pagebreak()
// ============================================================================
// PAGE 4: SECTION I — MULTIPLE-CHOICE QUESTIONS 16–25
// ============================================================================
#mcq-wide(
16,
[A wheel of rotational inertia $I = 2.5 "kg" dot "m"^2$ slows down from $20 "rad/s"$ to rest in $5.0 "s"$ under a constant frictional torque. How many radians does the wheel rotate while stopping?],
[$10 "rad"$],
[$25 "rad"$],
[$50 "rad"$],
[$100 "rad"$],
[$200 "rad"$]
)
#mcq-wide(
17,
[A uniform solid cylinder of mass $M$ and radius $R$ rolls without slipping down a ramp inclined at angle $theta$. What is the magnitude of the static friction force acting on the cylinder?],
[$1/3 M g sin theta$],
[$1/2 M g sin theta$],
[$2/3 M g sin theta$],
[$1/3 M g cos theta$],
[$M g sin theta$]
)
#mcq-wide(
18,
[An ice skater spinning with angular speed $omega_0$ and rotational inertia $I_0$ pulls her arms inward, reducing her rotational inertia to $1/3 I_0$. What is the ratio of her final rotational kinetic energy to her initial rotational kinetic energy ($K_f / K_i$)?],
[$1/9$],
[$1/3$],
[$1$],
[$3$],
[$9$]
)
#mcq-wide(
19,
[A block on a frictionless horizontal table is attached to a spring and oscillates in SHM with amplitude $A$ and period $T$. What is the shortest time required for the block to move from $x = +A$ to $x = +A / 2$?],
[$T / 12$],
[$T / 8$],
[$T / 6$],
[$T / 4$],
[$T / 3$]
)
#mcq-wide(
20,
[A $0.50 "kg"$ mass hangs vertically from an ideal spring of constant $k = 50 "N/m"$ in static equilibrium. If the mass is pulled down an additional $0.10 "m"$ and released from rest, what is its maximum speed during the oscillation?],
[$0.50 "m/s"$],
[$1.0 "m/s"$],
[$2.0 "m/s"$],
[$5.0 "m/s"$],
[$10 "m/s"$]
)
#mcq-wide(
21,
[A simple pendulum of length $L$ has period $T_0$ on Earth. If the same pendulum is taken to a planet whose mass is twice Earth's mass ($2 M_E$) and whose radius is twice Earth's radius ($2 R_E$), what is its new period?],
[$1/2 T_0$],
[$T_0 / sqrt{2}$],
[$T_0$],
[$sqrt{2} T_0$],
[$2 T_0$]
)
#mcq-wide(
22,
[A spacecraft is in an elliptical orbit around Earth with perigee distance $r_p$ and apogee distance $r_a$. Which of the following quantities has the same magnitude at both perigee and apogee?],
[Orbital speed],
[Kinetic energy],
[Gravitational potential energy],
[Angular momentum about Earth's center],
[Centripetal acceleration]
)
#mcq-wide(
23,
[What is the escape speed from the surface of a uniform spherical asteroid of mass $M$ and radius $R$, compared to the circular orbital speed $v_"orb"$ just above its surface?],
[$1/2 v_"orb"$],
[$v_"orb"$],
[$sqrt{2} v_"orb"$],
[$2 v_"orb"$],
[$4 v_"orb"$]
)
#mcq-wide(
24,
[Two identical spheres of mass $M$ and radius $R$ are initially at rest in deep space with their centers separated by distance $6 R$. Released from rest, they accelerate toward each other under mutual gravity. What is the speed of each sphere at the instant their surfaces touch?],
[$sqrt{(G M) / (6 R)}$],
[$sqrt{(G M) / (3 R)}$],
[$sqrt{(2 G M) / (3 R)}$],
[$sqrt{(G M) / R}$],
[$sqrt{(4 G M) / (3 R)}$]
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION I — MULTIPLE-CHOICE QUESTIONS 25–35
// ============================================================================
#mcq(
25,
[A particle's velocity is given by $v(t) = 12 - 3 t^2$ (in $"m/s"$). What is its average acceleration between $t = 1.0 "s"$ and $t = 3.0 "s"$?],
[$-18 "m/s"^2$],
[$-12 "m/s"^2$],
[$-6.0 "m/s"^2$],
[$0 "m/s"^2$],
[$+12 "m/s"^2$]
)
#mcq-wide(
26,
[A $10 "kg"$ box is pulled across a rough horizontal floor ($mu_k = 0.25$) by a rope angled at $37^degree$ above the horizontal ($cos 37^degree = 0.80, sin 37^degree = 0.60$) with tension $T = 50 "N"$. What is the horizontal acceleration of the box?],
[$1.50 "m/s"^2$],
[$2.25 "m/s"^2$],
[$2.75 "m/s"^2$],
[$3.25 "m/s"^2$],
[$4.00 "m/s"^2$]
)
#mcq-wide(
27,
[A block of mass $m$ slides from rest down a frictionless curved track of height $H$ and then enters a rough horizontal section with coefficient of kinetic friction $mu_k$. How far does the block slide along the horizontal section before stopping?],
[$mu_k H$],
[$H / mu_k$],
[$H / (2 mu_k)$],
[$2 mu_k H$],
[$sqrt{2 g H} / mu_k$]
)
#mcq-wide(
28,
[A $3.0 "kg"$ object moving at $4.0 "m/s"$ explodes into two fragments of masses $1.0 "kg"$ and $2.0 "kg"$. If the $1.0 "kg"$ fragment moves backward at $2.0 "m/s"$, what is the speed of the $2.0 "kg"$ fragment?],
[$4.0 "m/s"$],
[$5.0 "m/s"$],
[$6.0 "m/s"$],
[$7.0 "m/s"$],
[$8.0 "m/s"$]
)
#mcq-wide(
29,
[A force $arrow(F) = (4 hat(i) - 2 hat(j)) "N"$ acts at position $arrow(r) = (3 hat(i) + 5 hat(j)) "m"$ relative to the origin. What is the torque $arrow(tau) = arrow(r) times arrow(F)$ about the origin?],
[$-26 hat(k) "N" dot "m"$],
[$-14 hat(k) "N" dot "m"$],
[$+14 hat(k) "N" dot "m"$],
[$+22 hat(k) "N" dot "m"$],
[$+26 hat(k) "N" dot "m"$]
)
#mcq-wide(
30,
[A uniform thin rod of length $L$ and mass $M$ is pivoted at one end and held horizontally, then released from rest. What is the linear speed of the free tip of the rod when it reaches its lowest vertical position?],
[$sqrt{g L}$],
[$sqrt{2 g L}$],
[$sqrt{3 g L}$],
[$sqrt{(3 g L) / 2}$],
[$2 sqrt{g L}$]
)
#mcq-wide(
31,
[A particle in SHM has position $x(t) = 0.40 cos(5.0 t + pi / 3)$ (in meters). What is the magnitude of its acceleration at $t = 0$?],
[$1.0 "m/s"^2$],
[$2.0 "m/s"^2$],
[$5.0 "m/s"^2$],
[$8.66 "m/s"^2$],
[$10.0 "m/s"^2$]
)
#mcq-wide(
32,
[A uniform solid sphere ($I_"cm" = 2/5 M R^2$) is suspended as a physical pendulum from a pivot on its outer surface. What is its small-angle oscillation period $T$?],
[$2 pi sqrt{(2 R) / (5 g)}$],
[$2 pi sqrt{R / g}$],
[$2 pi sqrt{(7 R) / (5 g)}$],
[$2 pi sqrt{(5 R) / (3 g)}$],
[$2 pi sqrt{(2 R) / g}$]
)
#mcq-wide(
33,
[Two stars of equal mass $M$ revolve in a circular orbit around their common center of mass separated by constant distance $d$. What is the orbital speed $v$ of each star?],
[$sqrt{(G M) / (4 d)}$],
[$sqrt{(G M) / (2 d)}$],
[$sqrt{(G M) / d}$],
[$sqrt{(2 G M) / d}$],
[$2 sqrt{(G M) / d}$]
)
#mcq-wide(
34,
[A satellite in a circular orbit of radius $R$ has total mechanical energy $E_0$. If thrusters boost it into a higher circular orbit of radius $2 R$, what is its new total mechanical energy?],
[$2 E_0$],
[$1/2 E_0$],
[$-1/2 E_0$],
[$1/4 E_0$],
[$-2 E_0$]
)
#mcq-wide(
35,
[A particle moves along the $x$-axis with acceleration $a(t) = -k v(t)^2$, where $k > 0$ is a constant and $v(0) = v_0 > 0$. Which expression gives $v(t)$ for $t > 0$?],
[$v_0 e^(-k t)$],
[$v_0 / (1 + k v_0 t)$],
[$v_0 (1 - k v_0 t)$],
[$v_0 / (1 + k t^2)$],
[$v_0 e^(-k v_0 t)$]
)
#pagebreak()
// ============================================================================
// PAGE 6: SECTION II — FREE-RESPONSE QUESTION 1 (45 MINUTES TOTAL FOR FRQs 1–3)
// ============================================================================
#section-banner("SECTION II • FRQ 1", "Drag Calculus, Coupled Atwood & Conservation of Energy", "Suggested Time: 15 Minutes • 15 Points • Calculator Permitted")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A weather-balloon instrument pod of mass $m_1 = 2.0 "kg"$ is connected by a light, inextensible cord passing over an ideal frictionless pulley to a counterweight block of mass $m_2 = 3.0 "kg"$. The system is released from rest at $t = 0$. Throughout the motion, a surrounding viscous medium exerts a linear resistive drag force $F_d = b v$ opposing the velocity of the descending counterweight $m_2$ (with negligible drag on $m_1$), where $b = 2.5 "N" dot "s/m"$. Use $g = 10 "m/s"^2$.

    - *(a)* *(3 pts)* Write Newton's Second Law as a single coupled differential equation for the downward speed $v(t)$ of counterweight $m_2$ in terms of $m_1, m_2, g, b, v$, and $t$, and calculate the initial acceleration $a(0)$ immediately after release.
    - *(b)* *(5 pts)* Using separation of variables and explicit integration limits, derive the downward velocity $v(t)$ of $m_2$ as a function of time $t$.
    - *(c)* *(3 pts)* Calculate the terminal speed $v_t$ of the system and the characteristic time constant $tau$.
    - *(d)* *(4 pts)* Suppose the viscous medium is removed ($b = 0$) and the pulley is replaced by a uniform solid disk of mass $M_p = 2.0 "kg"$ and radius $R = 0.20 "m"$ ($I_p = 1/2 M_p R^2$) over which the cord rolls without slipping. Calculate the new constant acceleration $a_"disk"$ of the blocks.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 5.1in,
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
// PAGE 7: SECTION II — FREE-RESPONSE QUESTION 2 (ROTATIONAL COLLISION & SHM)
// ============================================================================
#section-banner("SECTION II • FRQ 2", "Rotational Impact, Torsion Constant & Experimental Linearization", "Suggested Time: 15 Minutes • 15 Points • Calculator Permitted")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A uniform thin horizontal bar of mass $M = 1.20 "kg"$ and length $L = 1.00 "m"$ ($I_"bar" = 1/12 M L^2$) is suspended at its center from a vertical torsional wire of unknown torsional constant $kappa$ ($tau = -kappa theta$), resting in equilibrium at $theta = 0$. A small putty dart of mass $m = 0.30 "kg"$ traveling horizontally at speed $v_0 = 5.0 "m/s"$ perpendicular to the bar strikes one end of the bar ($r = L / 2$) at $t = 0$ and sticks to it instantaneously.

    - *(a)* *(4 pts)* Calculate the total rotational inertia $I_"tot"$ of the bar-dart system about the vertical wire and the angular speed $omega_0$ immediately after the collision.
    - *(b)* *(4 pts)* After the collision, the bar-dart system oscillates torsionally with maximum angular amplitude $theta_"max" = 0.50 "rad"$. Using rotational energy conservation, calculate the torsional constant $kappa$ of the wire.
    - *(c)* *(4 pts)* Write the differential equation of motion for $theta(t)$ after impact and calculate the torsional oscillation period $T$.
    - *(d)* *(3 pts)* In a follow-up lab, a student varies the dart mass $m$ stuck at distance $r = L / 2$ and measures the oscillation period $T$. Rearrange $T = 2 pi sqrt{(I_"bar" + m (L/2)^2) / kappa}$ into linear form $Y = m_"slope" X + b$ so that plotting $T^2$ vs. $m$ yields a straight line, and identify the slope.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 5.1in,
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
// PAGE 8: SECTION II — FREE-RESPONSE QUESTION 3 (GRAVITATION & SHELL THEOREM)
// ============================================================================
#section-banner("SECTION II • FRQ 3", "Interior Planetary Gravity, Tunnel SHM & Escape Velocity", "Suggested Time: 15 Minutes • 15 Points • Symbolic & Numerical")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A spherical planet of radius $R = 4.0 times 10^6 "m"$ has uniform mass density $rho_0$ and surface gravitational acceleration $g_0 = 8.0 "m/s"^2$. A narrow, evacuated tunnel is drilled along a diameter straight through the center of the planet. A small research capsule of mass $m = 200 "kg"$ is released from rest at the surface ($r = R$) and falls through the tunnel.

    - *(a)* *(4 pts)* Using Newton's Shell Theorem, derive an expression for the gravitational force $F_r(r)$ acting on the capsule at radial distance $r < R$ from the planet's center in terms of $m, g_0, R$, and $r$.
    - *(b)* *(4 pts)* Prove that the capsule executes Simple Harmonic Motion inside the tunnel, and calculate its oscillation period $T$ (in minutes).
    - *(c)* *(4 pts)* Calculate the maximum speed $v_"max"$ of the capsule as it passes through the exact center of the planet ($r = 0$).
    - *(d)* *(3 pts)* Compare $v_"max"$ from part (c) to the speed $v_"esc"$ required to escape completely to infinity from the planet's *surface* ($r = R$).
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 5.1in,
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
// PAGE 9: SECTION I — MULTIPLE-CHOICE ANSWER KEY (Q1–35)
// ============================================================================
#section-banner("ANSWER KEY • SECTION I", "Practice Exam 1 (Form A) — Complete 35-Question Solutions", "Use these explanations to diagnose missed concepts across Units 1–7.")

#table(
  columns: (0.45fr, 0.5fr, 3.85fr),
  inset: 4.5pt,
  stroke: 0.5pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Q\#],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Ans],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Concise Solution],
  ),

  [*1*], [*(C)*], [$v(t) = 3 t^2 - 12 t + 9$; set $a(t) = 6 t - 12 = 0 arrow.r.double t = 2.0 "s"$.],
  [*2*], [*(C)*], [$v (d v)/(d x) = 6 x^2 arrow.r.double 1/2 v^2 = [2 x^3]_0^2 = 16 arrow.r.double v = sqrt(32) = 5.7 "m/s"$ *(Choice (B))*!],
  [*3*], [*(D)*], [$v_"peak" = v_0 cos theta arrow.r.double K_"peak" / K_0 = (v_0 cos theta)^2 / v_0^2 = cos^2 theta$.],
  [*4*], [*(C)*], [$v_"north" = sqrt(5.0^2 - 3.0^2) = 4.0 "m/s" arrow.r.double t = 120 / 4.0 = 30 "s"$.],
  [*5*], [*(D)*], [$T = (2 m_1 m_2 g)/(m_1 + m_2) = (2(3.0)(5.0)(10)) / 8.0 = 37.5 "N"$.],
  [*6*], [*(C)*], [$a = g (1 - v^2 / v_t^2) = g (1 - (1/2)^2) = 3/4 g$.],
  [*7*], [*(C)*], [$a_"tot" = sqrt(a_r^2 + a_t^2) = sqrt((omega^2 R)^2 + (alpha R)^2) = mu_s g arrow.r.double omega = ((mu_s g)^2 / R^2 - alpha^2)^(1/4)$.],
  [*8*], [*(B)*], [$U'(x) = 9 x^2 - 9 = 0 arrow.r.double x = 1.0 "m"$; $U''(1.0) = 18 > 0$ (stable).],
  [*9*], [*(A)*], [$Delta E_"loss" = m g L sin 30^degree - 1/2 m v^2 = (4.0)(10)(5.0)(0.5) - 1/2 (4.0)(36) = 100 - 72 = 28 "J"$.],
  [*10*], [*(B)*], [$K_infinity = integral_0^infinity F_0 e^(-x / L) d x = F_0 L$.],
  [*11*], [*(B)*], [$a = 20 / 8.0 = 2.5 "m/s"^2$, $F = (1200)(2.5) = 3,000 "N"$, $v(4) = 10 "m/s" arrow.r.double P = F v = 30 "kW"$.],
  [*12*], [*(D)*], [$v_i = sqrt(2(10)(5.0)) = 10 "m/s"$ down; $v_f = sqrt(2(10)(3.2)) = 8.0 "m/s"$ up. $F_"avg" = (0.20)(8.0 - (-10)) / 0.020 = 180 "N"$.],
  [*13*], [*(A)*], [$p_i = (2.0)(6.0) + (4.0)(-3.0) = 0 arrow.r.double v_f = 0 "m/s"$.],
  [*14*], [*(B)*], [$x_"cm" = L/4$, $y_"cm" = L/4 arrow.r.double r_"cm" = sqrt((L/4)^2 + (L/4)^2) = L / (2 sqrt(2))$.],
  [*15*], [*(C)*], [$M_"hole" = 1/4 M$, $d = R/2$. $I = 1/2 M R^2 - [1/2 (M/4)(R/2)^2 + (M/4)(R/2)^2] = (1/2 - 3/32) M R^2 = 13/32 M R^2$.],
  [*16*], [*(C)*], [$Delta theta = 1/2 (omega_0 + omega_f) t = 1/2 (20 + 0)(5.0) = 50 "rad"$.],
  [*17*], [*(A)*], [$a = 2/3 g sin theta$, $M g sin theta - f_s = M a arrow.r.double f_s = 1/3 M g sin theta$.],
  [*18*], [*(D)*], [$L_i = L_f arrow.r.double omega_f = 3 omega_0$. $K = L^2 / (2 I) arrow.r.double K_f / K_i = I_0 / (1/3 I_0) = 3$.],
  [*19*], [*(C)*], [$cos(omega t) = 1/2 arrow.r.double omega t = pi / 3 arrow.r.double t = (pi / 3) / (2 pi / T) = T / 6$.],
  [*20*], [*(B)*], [$omega = sqrt(k / m) = sqrt(50 / 0.50) = 10 "rad/s" arrow.r.double v_"max" = A omega = (0.10)(10) = 1.0 "m/s"$.],
  [*21*], [*(D)*], [$g' = G(2 M_E)/(2 R_E)^2 = 1/2 g_0 arrow.r.double T' = 2 pi sqrt(L / (1/2 g_0)) = sqrt(2) T_0$.],
  [*22*], [*(D)*], [Gravity is a central force ($tau = 0$), so angular momentum $L$ is strictly conserved.],
  [*23*], [*(C)*], [$v_"esc" = sqrt((2 G M)/R) = sqrt(2) v_"orb"$.],
  [*24*], [*(B)*], [$-(G M^2)/(6 R) = 2(1/2 M v^2) - (G M^2)/(2 R) arrow.r.double v^2 = (G M)/(3 R) arrow.r.double v = sqrt((G M)/(3 R))$.],
  [*25*], [*(B)*], [$a_"avg" = (v(3) - v(1)) / (3 - 1) = (-15 - 9) / 2 = -12 "m/s"^2$.],
[26], [(C)], [$N = 100 - 50(0.60) = 70 "N"$, $f_k = (0.25)(70) = 17.5 "N"$, $a = (40 - 17.5) / 10 = 2.25 "m/s"^2$ (Choice (B))!],
[27], [(B)], [$m g H = mu_k m g d arrow.r.double d = H / mu_k$.],
[28], [(D)], [$(3.0)(4.0) = (1.0)(-2.0) + (2.0) v_2 arrow.r.double 14 = 2.0 v_2 arrow.r.double v_2 = 7.0 "m/s"$.],
[29], [(A)], [$tau_z = x F_y - y F_x = (3)(-2) - (5)(4) = -26 "N" dot "m"$.],
[30], [(C)], [$M g (L / 2) = 1/2 (1/3 M L^2) omega^2 arrow.r.double omega = sqrt((3 g) / L) arrow.r.double v_"tip" = omega L = sqrt(3 g L)$.],
[31], [(C)], [$a(0) = -A omega^2 cos(pi / 3) = -(0.40)(25)(0.50) = -5.0 "m/s"^2$ (magnitude $5.0$).],
[32], [(C)], [$I_"pivot" = 2/5 M R^2 + M R^2 = 7/5 M R^2 arrow.r.double T = 2 pi sqrt((7 R) / (5 g))$.],
[33], [(A)], [$(G M^2)/d^2 = (M v^2)/(d / 2) arrow.r.double v = sqrt((G M)/(2 d))$ (Choice (B))!],
[34], [(B)], [$E = -(G M m)/(2 r) prop 1 / r arrow.r.double E_"new" = 1/2 E_0$.],
[35], [(B)], [$integral_(v_0)^v d v' / v'^2 = -k t arrow.r.double 1/v - 1/v_0 = k t arrow.r.double v(t) = v_0 / (1 + k v_0 t)$.]
)
(Quick Answer Key Precision Notes: Q2 is (B) $5.7 "m/s"$, Q26 is (B) $2.25 "m/s"^2$, and Q33 is (B) $sqrt((G M)/(2 d))$.)
#pagebreak()
// ============================================================================
// PAGE 10: SECTION II — OFFICIAL-STYLE SCORING RUBRICS (FRQs 1–3)
// ============================================================================
#section-banner("RUBRICS • SECTION II", "Practice Exam 1 (Form A) — Official-Style 45-Point Scoring Guide", "Complete derivations and point breakdowns for FRQs 1, 2, and 3.")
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
[(a)],
[
- Coupled Newton's 2nd Law: $m_2 g - m_1 g - b v = (m_1 + m_2) (d v)/(d t) arrow.r.double boxed((d v)/(d t) = ((m_2 - m_1) g - b v)/(m_1 + m_2))$ (2 pts) 
- Initial acceleration at $v = 0$: $a(0) = ((3.0 - 2.0)(10)) / (2.0 + 3.0) = boxed(2.00 "m/s"^2)$ (1 pt)
],
[3 pts],
[(b)],
[
- Separating variables ($M_"tot" = 5.0 "kg"$, $Delta m g = 10 "N"$, $b = 2.5$): 
$ integral_0^v (d v')/(10 - 2.5 v') = integral_0^t (d t') / 5.0 arrow.r.double -1 / 2.5 ln((10 - 2.5 v)/10) = t / 5.0 $ (3 pts) 
- Solving for $v(t)$: $1 - 0.25 v = e^(-0.50 t) arrow.r.double boxed(v(t) = 4.0 (1 - e^(-0.50 t)) "m/s")$ (2 pts)
],
[5 pts],
[(c)],
[
- Terminal speed ($d v / d t = 0$): $v_t = ((m_2 - m_1) g) / b = 10 / 2.5 = boxed(4.00 "m/s")$ (1.5 pts) 
- Time constant: $tau = (m_1 + m_2) / b = 5.0 / 2.5 = boxed(2.00 "s")$ (1.5 pts)
],
[3 pts],
[(d)],
[
- Including disk rotational inertia ($I_p = 1/2 M_p R^2$): 
$ a_"disk" = ((m_2 - m_1) g) / (m_1 + m_2 + 1/2 M_p) = ((3.0 - 2.0)(10)) / (2.0 + 3.0 + 1.0) = 10 / 6.0 = boxed(1.67 "m/s"^2) $ (4 pts)
],
[4 pts]
)
#v(6pt)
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
[(a)],
[
- Total rotational inertia: $I_"tot" = 1/12 M L^2 + m (L/2)^2 = 1/12 (1.20)(1.00)^2 + (0.30)(0.50)^2 = 0.100 + 0.075 = boxed(0.175 "kg" dot "m"^2)$ (2 pts) 
- Conservation of angular momentum ($L_i = L_f$): $m v_0 (L/2) = I_"tot" omega_0 arrow.r.double omega_0 = ((0.30)(5.0)(0.50)) / 0.175 = boxed(4.29 "rad/s")$ (2 pts)
],
[4 pts],
[(b)],
[
- Torsional potential energy ($U_"tor" = 1/2 kappa theta^2$): $1/2 I_"tot" omega_0^2 = 1/2 kappa theta_"max"^2$ (2 pts) 
- $kappa = (I_"tot" omega_0^2) / theta_"max"^2 = ((0.175)(4.286)^2) / (0.50)^2 = 3.214 / 0.25 = boxed(12.9 "N" dot "m/rad")$ (2 pts)
],
[4 pts],
[(c)],
[
- ODE: $I_"tot" (d^2 theta)/(d t^2) = -kappa theta arrow.r.double boxed((d^2 theta)/(d t^2) = -(73.5 "s"^(-2)) theta)$ (2 pts) 
- Period: $T = 2 pi sqrt(I_"tot" / kappa) = 2 pi sqrt(0.175 / 12.86) = boxed(0.733 "s")$ (2 pts)
],
[4 pts],
[(d)],
[
- Squaring $T$: $boxed(T^2 = ((pi^2 L^2) / kappa) m + (4 pi^2 I_"bar") / kappa)$, so slope $m_"slope" = boxed((pi^2 L^2) / kappa)$. (3 pts)
],
[3 pts]
)
#v(6pt)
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
[(a)],
[
- Shell Theorem enclosed mass $M_"enc" = M (r / R)^3$ and $g_0 = G M / R^2$: 
$F_r(r) = -(G M_"enc" m)/r^2 = -((G M m)/R^3) r = boxed(-((m g_0) / R) r)$ (4 pts)
],
[4 pts],
[(b)],
[
- $m (d^2 r)/(d t^2) = -((m g_0)/R) r arrow.r.double (d^2 r)/(d t^2) = -(g_0 / R) r$ (SHM with $omega = sqrt(g_0 / R)$) (2 pts) 
- $T = 2 pi sqrt(R / g_0) = 2 pi sqrt((4.0 times 10^6) / 8.0) = 2 pi (707.1) = 4,443 "s" = boxed(74.0 "min")$ (2 pts)
],
[4 pts],
[(c)],
[
- $v_"max" = A omega = R sqrt(g_0 / R) = sqrt(g_0 R) = sqrt((8.0)(4.0 times 10^6)) = boxed(5.66 times 10^3 "m/s")$ (4 pts)
],
[4 pts],
[(d)],
[
- Surface escape speed is $v_"esc" = sqrt(2 g_0 R) = sqrt(2) v_"max" = boxed(8.00 times 10^3 "m/s")$ ($v_"max"$ is $1 / sqrt(2)$ of escape speed). (3 pts)
],
[3 pts]
)