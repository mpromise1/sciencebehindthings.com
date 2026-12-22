// ============================================================================
// AP PHYSICS C: MECHANICS — PHASE 2: EXAM SIMULATION & FRQ MASTERY BANK
// File 5: Full_Length_Practice_Exam_2.typ
// Chunk 1 (Pages 1–5): Cover, AP 1–5 Score Table & Section I MCQs 1–35 (45 Min)
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Full-Length Practice Exam 2* #h(1fr) *Timed Simulation • Form B*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Practice Exam 2 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: PRACTICE EXAM 2 COVER, TIMING PROTOCOL & 90-POINT SCORE CONVERTER
// ============================================================================
#v(0.7em)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS • PHASE 2
]
#v(0.2em)
#text(font: "Inter", weight: "black", size: 25pt, fill: primary-navy, hyphenate: false)[
  FULL-LENGTH PRACTICE EXAM 2
]
#v(0.15em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  Form B • 35 Brand-New Multiple-Choice Questions (45 Min) + 3 Free-Response Questions (45 Min)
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
    - *Final Dress-Rehearsal Pacing:* Complete Section I (Pages 2–5) in 45 minutes, take a 5-minute break, then complete Section II (Pages 6–8) in 45 minutes before checking the Answer Key & Rubrics (Pages 9–10).
    - *Constants & Conventions:* Use $g = 10 "m/s"^2$ on Section I unless noted otherwise, and $g = 9.8 "m/s"^2$ (or $10 "m/s"^2$ when stated) on Section II. Use $G = 6.67 times 10^(-11) "N" dot "m"^2 / "kg"^2$. Neglect air resistance unless explicitly stated.
    - *Calculator Mode:* Ensure your graphing calculator is set to *Radian Mode* before starting Section I.
  ]
)

#v(0.7em)

#text(font: "Inter", weight: "bold", size: 10pt, fill: primary-navy)[
  PRACTICE EXAM 2 — 90-POINT COMPOSITE SCORE CALCULATOR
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
// PAGE 2: SECTION I — MULTIPLE-CHOICE QUESTIONS 1–9
// ============================================================================
#section-banner("SECTION I • FORM B", "Multiple-Choice Questions 1–35 (Time Limit: 45 Minutes)", "Directions: Choose the single best answer (A–E) for each question. Use g = 10 m/s^2 unless noted.")

#mcq(
  1,
  [A particle's acceleration along the $x$-axis is given by $a(t) = 6 t - 4$ (in $"m/s"^2$). If its initial velocity at $t = 0$ is $v(0) = -3 "m/s"$, at what time $t > 0$ does the particle come instantaneously to rest?],
  [$t = 1.0 "s"$],
  [$t = 1.5 "s"$],
  [$t = 2.0 "s"$],
  [$t = 3.0 "s"$],
  [$t = 4.0 "s"$]
)

#mcq-wide(
  2,
  [A rocket sled starts from rest at $x = 0$ and moves along the $+x$-axis with velocity $v(x) = 4 sqrt(x)$ (in $"m/s"$). What is its acceleration at $x = 9.0 "m"$?],
  [$2.0 "m/s"^2$],
  [$4.0 "m/s"^2$],
  [$6.0 "m/s"^2$],
  [$8.0 "m/s"^2$],
  [$12.0 "m/s"^2$]
)

#mcq-wide(
  3,
  [Two projectiles are launched from level ground with identical initial speeds $v_0$ at complementary launch angles $30^degree$ and $60^degree$. What is the ratio of the maximum height reached by the $60^degree$ projectile to that of the $30^degree$ projectile ($H_(60) / H_(30)$)?],
  [$1 / 3$],
  [$1 / sqrt(3)$],
  [$1$],
  [$sqrt(3)$],
  [$3$]
)

#mcq(
  4,
  [A $2.0 "kg"$ block is pushed against a vertical wall by a horizontal force $F$. If the coefficient of static friction between the block and the wall is $mu_s = 0.40$, what is the minimum magnitude of $F$ required to prevent the block from sliding down?],
  [$8.0 "N"$],
  [$20 "N"$],
  [$40 "N"$],
  [$50 "N"$],
  [$80 "N"$]
)

#mcq-wide(
  5,
  [A bead of mass $m$ slides frictionlessly along a vertical circular wire hoop of radius $R$ that rotates about its vertical diameter at constant angular speed $omega$. For $omega > sqrt(g / R)$, at what angle $theta$ measured from the downward vertical does the bead remain in steady circular equilibrium?],
  [$cos theta = g / (omega^2 R)$],
  [$sin theta = g / (omega^2 R)$],
  [$tan theta = g / (omega^2 R)$],
  [$cos theta = (omega^2 R) / g$],
  [$sin theta = (omega^2 R) / g$]
)

#mcq-wide(
  6,
  [A boat of mass $m$ moving at initial speed $v_0$ shuts off its engine at $t = 0$ and coasts under a water drag force $F_d = -b v$. How far does the boat travel before its speed drops to $1/2 v_0$?],
  [$(m v_0) / (2 b)$],
  [$(m v_0) / b$],
  [$(m v_0 / b) ln(2)$],
  [$(2 m v_0) / b$],
  [$(m v_0^2) / (2 b)$]
)

#mcq-wide(
  7,
  [A conservative force $F_x(x) = -k x + c x^3$ acts on a particle along the $x$-axis, where $k > 0$ and $c > 0$. Taking $U(0) = 0$, what is the potential energy $U(x)$?],
  [$1/2 k x^2 - 1/4 c x^4$],
  [$-1/2 k x^2 + 1/4 c x^4$],
  [$k - 3 c x^2$],
  [$-k + 3 c x^2$],
  [$1/2 k x^2 + 1/4 c x^4$]
)

#mcq-wide(
  8,
[A $3.0 "kg"$ block slides across a horizontal floor where the coefficient of kinetic friction increases linearly with position according to $mu_k(x) = 0.10 x$ (with $x$ in meters). If the block enters this rough zone at $x = 0$ with speed $v_0 = 4.0 "m/s"$, at what position $x$ does it stop?],
[$2.0 "m"$],
[$2.8 "m"$],
[$4.0 "m"$],
[$5.7 "m"$],
[$8.0 "m"$]
)
#mcq(
9,
[A crane lifts a $500 "kg"$ steel beam vertically at a constant speed of $1.5 "m/s"$. What is the mechanical power output of the crane?],
[$333 "W"$],
[$750 "W"$],
[$3.33 "kW"$],
[$5.00 "kW"$],
[$7.50 "kW"$]
)
#pagebreak()
// ============================================================================
// PAGE 3: SECTION I — MULTIPLE-CHOICE QUESTIONS 10–18
// ============================================================================
#mcq-wide(
10,
[A uniform semicircular wire hoop of radius $R$ lies in the upper $x y$-plane ($y >= 0$) centered at the origin. How far above the origin is its center of mass $y_"cm"$?],
[$R / pi$],
[$(2 R) / pi$],
[$R / 2$],
[$(4 R) / (3 pi)$],
[$(2 R) / 3$]
)
#mcq-wide(
11,
[A $0.40 "kg"$ soccer ball moving west at $15 "m/s"$ is kicked so that it travels north at $20 "m/s"$. What is the magnitude of the impulse delivered to the ball by the kick?],
[$2.0 "N" dot "s"$],
[$6.0 "N" dot "s"$],
[$8.0 "N" dot "s"$],
[$10.0 "N" dot "s"$],
[$14.0 "N" dot "s"$]
)
#mcq-wide(
12,
[A $1.0 "kg"$ block moving right at $6.0 "m/s"$ collides elastically head-on with a $2.0 "kg"$ block moving left at $3.0 "m/s"$. What is the velocity of the $1.0 "kg"$ block immediately after the collision?],
[$6.0 "m/s"$ left],
[$3.0 "m/s"$ left],
[$0 "m/s"$],
[$3.0 "m/s"$ right],
[$6.0 "m/s"$ right]
)
#mcq-wide(
13,
[A uniform square plate of mass $M$ and side length $L$ has rotational inertia $I_"cm" = 1/6 M L^2$ about an axis through its center perpendicular to the plate. What is its rotational inertia about a perpendicular axis passing through one corner of the square?],
[$1/3 M L^2$],
[$5/12 M L^2$],
[$2/3 M L^2$],
[$5/6 M L^2$],
[$7/6 M L^2$]
)
#mcq-wide(
14,
[A uniform solid sphere ($I_"cm" = 2/5 M R^2$) is pulled rightward across a rough horizontal surface by a horizontal force $F$ applied at its center of mass. If the sphere rolls without slipping, what is the magnitude of the static friction force acting on the sphere?],
[$0$],
[$2/7 F$],
[$2/5 F$],
[$5/7 F$],
[$F$]
)
#mcq-wide(
15,
[A horizontal disk of radius $R$ and rotational inertia $I_0$ rotates freely at angular speed $omega_0$. A child of mass $m$ stands at the center and walks radially outward to the outer rim ($r = R$). What is the new angular speed of the disk-child system?],
[$omega_0$],
[$(I_0 / (I_0 + m R^2)) omega_0$],
[$((I_0 + m R^2) / I_0) omega_0$],
[$(I_0 / (I_0 + 1/2 m R^2)) omega_0$],
[$((I_0 - m R^2) / I_0) omega_0$]
)
#mcq-wide(
16,
[A block attached to an ideal spring oscillates in SHM with amplitude $A = 0.20 "m"$. When the block is at displacement $x = 0.12 "m"$, its speed is $0.80 "m/s"$. What is its maximum speed $v_"max"$?],
[$0.80 "m/s"$],
[$1.00 "m/s"$],
[$1.25 "m/s"$],
[$1.33 "m/s"$],
[$1.60 "m/s"$]
)
#mcq-wide(
17,
[A simple pendulum of length $L$ is suspended inside an elevator accelerating upward with constant acceleration $a = 3/4 g$. What is the small-angle oscillation period of the pendulum?],
[$2 pi sqrt((4 L) / (7 g))$],
[$2 pi sqrt((3 L) / (4 g))$],
[$2 pi sqrt(L / g)$],
[$2 pi sqrt((4 L) / (3 g))$],
[$2 pi sqrt((7 L) / (4 g))$]
)
#mcq-wide(
18,
[A $2.0 "kg"$ block on a frictionless surface is attached to a spring ($k = 50 "N/m"$) and oscillates with amplitude $0.30 "m"$. What is the time-averaged kinetic energy of the block over one full oscillation period?],
[$0.5625 "J"$],
[$1.125 "J"$],
[$2.25 "J"$],
[$4.50 "J"$],
[$9.00 "J"$]
)
#pagebreak()
// ============================================================================
// PAGE 4: SECTION I — MULTIPLE-CHOICE QUESTIONS 19–27
// ============================================================================
#mcq-wide(
19,
[A planet has three times Earth's mass ($3 M_E$) and twice Earth's radius ($2 R_E$). What is the escape speed from the surface of this planet in terms of Earth's escape speed $v_"esc, E"$?],
[$sqrt(2/3) v_"esc, E"$],
[$3/4 v_"esc, E"$],
[$sqrt(3/2) v_"esc, E"$],
[$3/2 v_"esc, E"$],
[$3 v_"esc, E"$]
)
#mcq-wide(
20,
[A satellite moves in an elliptical orbit around a planet with periapsis distance $r_p = 2 R$ and apoapsis distance $r_a = 6 R$. What is the total mechanical energy of the satellite of mass $m$ orbiting the planet of mass $M$?],
[$-(G M m) / (2 R)$],
[$-(G M m) / (4 R)$],
[$-(G M m) / (6 R)$],
[$-(G M m) / (8 R)$],
[$-(G M m) / (12 R)$]
)
#mcq-wide(
21,
[A uniform thin hollow spherical shell of mass $M$ and radius $R$ has a small point mass $m$ placed at distance $r = R / 2$ inside the shell. What is the magnitude of the net gravitational force exerted by the shell on $m$?],
[$0$],
[$(G M m) / (4 R^2)$],
[$(G M m) / (2 R^2)$],
[$(G M m) / R^2$],
[$(4 G M m) / R^2$]
)
#mcq-wide(
22,
[An object's velocity varies with time as $v(t) = 6 t - t^2$ (in $"m/s"$). What is its displacement between $t = 0$ and $t = 6.0 "s"$?],
[$0 "m"$],
[$18 "m"$],
[$36 "m"$],
[$54 "m"$],
[$72 "m"$]
)
#mcq-wide(
23,
[A $5.0 "kg"$ block rests on a rough $37^degree$ incline ($sin 37^degree = 0.60, cos 37^degree = 0.80$). If $mu_s = 0.50$ and $mu_k = 0.30$, what is the magnitude of the friction force acting on the block when no other forces are applied?],
[$12 "N"$],
[$15 "N"$],
[$20 "N"$],
[$25 "N"$],
[$30 "N"$]
)
#mcq-wide(
24,
[A roller-coaster car of mass $m$ enters the bottom of a vertical circular loop of radius $R$ at speed $v_"bot" = sqrt{6 g R}$. What is the magnitude of the normal force exerted by the track on the car at the very top of the loop?],
[$0$],
[$m g$],
[$2 m g$],
[$5 m g$],
[$7 m g$]
)
#mcq-wide(
25,
[A particle's potential energy is $U(x) = U_0 (x / a - ln(x / a))$ for $x > 0$, where $U_0 > 0$ and $a > 0$. At what value of $x$ is the net conservative force zero?],
[$x = a / e$],
[$x = a / 2$],
[$x = a$],
[$x = e a$],
[$x = 2 a$]
)
#mcq-wide(
26,
[A $0.50 "kg"$ block is dropped from height $0.45 "m"$ onto a vertical spring of constant $k = 100 "N/m"$ and sticks to it. What is the maximum compression of the spring?],
[$0.15 "m"$],
[$0.20 "m"$],
[$0.25 "m"$],
[$0.30 "m"$],
[$0.35 "m"$]
)
#mcq-wide(
27,
[A $4.0 "kg"$ cart moving right at $5.0 "m/s"$ collides inelastically with a $1.0 "kg"$ cart moving left at $5.0 "m/s"$, and the two carts stick together. How much kinetic energy is lost in the collision?],
[$15.0 "J"$],
[$22.5 "J"$],
[$40.0 "J"$],
[$50.0 "J"$],
[$62.5 "J"$]
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION I — MULTIPLE-CHOICE QUESTIONS 28–35
// ============================================================================
#mcq-wide(
28,
[A $100 "kg"$ astronaut floating at rest in space throws a $2.0 "kg"$ wrench at $10 "m/s"$ away from her space station. How far does the astronaut recoil in $5.0 "s"$?],
[$0.10 "m"$],
[$0.20 "m"$],
[$0.50 "m"$],
[$1.00 "m"$],
[$2.00 "m"$]
)
#mcq-wide(
29,
[A uniform solid cylinder ($I_"cm" = 1/2 M R^2$) and a uniform solid sphere ($I_"cm" = 2/5 M R^2$) have the same mass $M$ and radius $R$, and roll without slipping at the same translational speed $v$. What is the ratio of the sphere's total kinetic energy to the cylinder's total kinetic energy ($K_"sphere" / K_"cyl"$)?],
[$4 / 5$],
[$14 / 15$],
[$1$],
[$15 / 14$],
[$5 / 4$]
)
#mcq-wide(
30,
[A flywheel's angular position is given by $theta(t) = 2.0 t^3 - 3.0 t^2 + 4.0 t$ (in radians). What is the net torque acting on the flywheel at $t = 2.0 "s"$ if its rotational inertia is $I = 1.5 "kg" dot "m"^2$?],
[$6.0 "N" dot "m"$],
[$12.0 "N" dot "m"$],
[$18.0 "N" dot "m"$],
[$27.0 "N" dot "m"$],
[$36.0 "N" dot "m"$]
)
#mcq-wide(
31,
[A physical pendulum consists of a uniform thin rod of length $L$ pivoted at distance $L / 3$ from one end. What is its small-angle oscillation period $T$?],
[$2 pi sqrt{L / (3 g)}$],
[$2 pi sqrt{L / (2 g)}$],
[$2 pi sqrt{(2 L) / (3 g)}$],
[$2 pi sqrt{(5 L) / (6 g)}$],
[$2 pi sqrt{L / g}$]
)
#mcq-wide(
32,
[Two springs of constants $k_1 = 30 "N/m"$ and $k_2 = 60 "N/m"$ are connected in series to a $0.80 "kg"$ mass on a frictionless surface. What is the angular frequency $omega$ of oscillation?],
[$5.0 "rad/s"$],
[$7.5 "rad/s"$],
[$10.0 "rad/s"$],
[$15.0 "rad/s"$],
[$22.5 "rad/s"$]
)
#mcq-wide(
33,
[A moon orbits a planet in a circular orbit of radius $R$ with period $T$. If a second moon orbits the same planet in a circular orbit of radius $9 R$, what is its orbital period?],
[$3 T$],
[$9 T$],
[$18 T$],
[$27 T$],
[$81 T$]
)
#mcq-wide(
34,
[How much work is required by external thrusters to move a satellite of mass $m$ from a circular orbit of radius $2 R$ to a circular orbit of radius $4 R$ around a planet of mass $M$?],
[$(G M m) / (16 R)$],
[$(G M m) / (8 R)$],
[$(G M m) / (4 R)$],
[$(G M m) / (2 R)$],
[$(G M m) / R$]
)
#mcq-wide(
35,
[A particle of mass $m$ moves along the $x$-axis under a single force $F(t) = F_0 cos(omega t)$ starting from rest at $x(0) = 0$. Which expression gives its position $x(t)$ for $t >= 0$?],
[$(F_0 / (m omega^2)) (1 - cos(omega t))$],
[$(F_0 / (m omega^2)) cos(omega t)$],
[$(F_0 / (m omega^2)) sin(omega t)$],
[$(F_0 / (m omega)) (1 - cos(omega t))$],
[$(F_0 / (m omega^2)) (omega t - sin(omega t))$]
)
#pagebreak()
// ============================================================================
// PAGE 6: SECTION II — FREE-RESPONSE QUESTION 1 (45 MINUTES TOTAL FOR FRQs 1–3)
// ============================================================================
#section-banner("SECTION II • FRQ 1", "Quadratic Drag Calculus, Terminal Speed & Impact Energy", "Suggested Time: 15 Minutes • 15 Points • Calculator Permitted")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A skydiving telemetry capsule of mass $m = 2.0 "kg"$ is dropped from rest ($v_0 = 0$) at $t = 0, y = 0$ from a high-altitude research balloon ($+y$ downward). During its descent, the atmosphere exerts an upward quadratic drag force $F_d = c v^2$, where $c = 0.080 "kg/m"$. Use $g = 10 "m/s"^2$.

    - *(a)* *(3 pts)* Write Newton's Second Law in differential form for the falling capsule ($+y$ downward) and calculate its terminal speed $v_t$.
    - *(b)* *(5 pts)* Using the chain-rule acceleration identity $a = v (d v)/(d y)$ and explicit integration limits, derive the capsule's speed $v(y)$ as a function of downward fall distance $y$.
    - *(c)* *(4 pts)* Calculate the distance $y_(80)$ the capsule must fall to reach $80\%$ of its terminal speed ($v = 0.80 v_t$).
    - *(d)* *(3 pts)* Calculate the total mechanical energy dissipated by air drag during the fall over distance $y_(80)$.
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
// PAGE 7: SECTION II — FREE-RESPONSE QUESTION 2 (ROLLING SPOOLS & INERTIA LAB)
// ============================================================================
#section-banner("SECTION II • FRQ 2", "Rolling Spool Dynamics, Friction Direction & Experimental Design", "Suggested Time: 15 Minutes • 15 Points • Calculator Permitted")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A uniform solid cylinder of mass $M = 3.0 "kg"$ and outer radius $R = 0.30 "m"$ ($I_"cm" = 1/2 M R^2$) has a narrow coaxial groove of inner radius $r = 0.10 "m"$ machined into its center. A light string wound around the inner groove is pulled *horizontally to the right* with constant tension $F = 18 "N"$, causing the cylinder to roll without slipping to the right on a rough horizontal floor. Use $g = 10 "m/s"^2$.

    - *(a)* *(4 pts)* Draw a clean Free-Body Diagram for the cylinder (showing forces at their points of application) and determine whether the static friction force $f_s$ points to the left or to the right. Justify your answer.
    - *(b)* *(4 pts)* Write the translational and rotational equations of motion and calculate the rightward linear acceleration $a_"cm"$ of the cylinder's center of mass.
    - *(c)* *(4 pts)* Calculate the magnitude of the static friction force $f_s$ and determine the minimum coefficient of static friction $mu_"s, min"$ required for rolling without slipping.
    - *(d)* *(3 pts)* In a lab version of this apparatus, a student varies the inner groove radius $r$ while keeping $F$, $M$, and $R$ fixed, and measures $a_"cm"$. Rearrange your acceleration equation into linear form $Y = m_"slope" X + b$ so that plotting $a_"cm"$ vs. $r$ yields a straight line, and identify the vertical intercept.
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
// PAGE 8: SECTION II — FREE-RESPONSE QUESTION 3 (BINARY ORBITS & ESCAPE)
// ============================================================================
#section-banner("SECTION II • FRQ 3", "Asymmetric Binary Star System & Deep-Space Probe Escape", "Suggested Time: 15 Minutes • 15 Points • Symbolic Derivation")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Two stars of masses $M_1 = M$ and $M_2 = 4 M$ move in circular orbits around their stationary common center of mass, separated by a constant center-to-center distance $D$. Express all answers in terms of $G, M, D, m$, and fundamental constants.

    - *(a)* *(3 pts)* Determine the orbital radii $r_1$ and $r_2$ of the two stars measured from their common center of mass.
    - *(b)* *(4 pts)* Derive the common orbital period $T$ of the binary star system.
    - *(c)* *(4 pts)* Calculate the total mechanical energy $E_"sys"$ of the two-star system.
    - *(d)* *(4 pts)* A small space probe of mass $m$ ($m << M$) is located momentarily at the *exact center of mass* between the two stars. Calculate the minimum speed $v_"esc, cm"$ required for the probe to escape completely to infinity.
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
#section-banner("ANSWER KEY • SECTION I", "Practice Exam 2 (Form B) — Complete 35-Question Solutions", "Use these explanations to diagnose missed concepts across Units 1–7.")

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

  [*1*], [*(D)*], [$v(t) = -3 + integral_0^t (6 t' - 4) d t' = 3 t^2 - 4 t - 3 = (3 t + 1)(t - 1) = 0 arrow.r.double t = 1.0 "s"$ *(Choice (A))*!],
  [*2*], [*(D)*], [$a = v (d v)/(d x) = (4 x^(1/2))(2 x^(-1/2)) = 8.0 "m/s"^2$ (constant acceleration!).],
  [*3*], [*(E)*], [$H = (v_0^2 sin^2 theta)/(2 g) arrow.r.double H_(60) / H_(30) = (sin 60^degree / sin 30^degree)^2 = (sqrt(3))^2 = 3$.],
  [*4*], [*(D)*], [$N = F$, $f_"s, max" = mu_s F = m g arrow.r.double F = ((2.0)(10)) / 0.40 = 50 "N"$.],
  [*5*], [*(A)*], [$N sin theta = m omega^2 (R sin theta) arrow.r.double N = m omega^2 R$; $N cos theta = m g arrow.r.double cos theta = g / (omega^2 R)$.],
  [*6*], [*(C)*], [$m v (d v)/(d x) = -b v arrow.r.double d x = -(m / b) d v arrow.r.double x = (m / b)(v_0 - 1/2 v_0) = (m v_0) / (2 b)$ *(Choice (A))*!],
  [*7*], [*(A)*], [$U(x) = -integral_0^x (-k x' + c x'^3) d x' = 1/2 k x^2 - 1/4 c x^4$.],
  [*8*], [*(C)*], [$1/2 m v_0^2 = integral_0^d (0.10 x) m g d x arrow.r.double 1/2 (16) = (0.10)(10)(d^2 / 2) arrow.r.double d^2 = 16 arrow.r.double d = 4.0 "m"$.],
  [*9*], [*(E)*], [$P = F v = m g v = (500)(10)(1.5) = 7,500 "W" = 7.50 "kW"$.],
  [*10*], [*(B)*], [$y_"cm" = (1 / (pi R)) integral_0^pi (R sin theta)(R d theta) = (R / pi)[-cos theta]_0^pi = (2 R) / pi$.],
  [*11*], [*(D)*], [$Delta p_x = +6.0 "N" dot "s"$, $Delta p_y = +8.0 "N" dot "s" arrow.r.double J = sqrt(6.0^2 + 8.0^2) = 10.0 "N" dot "s"$.],
  [*12*], [*(A)*], [$p_i = (1.0)(6.0) + (2.0)(-3.0) = 0$. In an elastic collision with $p_i = 0$, both speeds reverse: $6.0 "m/s"$ left.],
  [*13*], [*(C)*], [Distance from center to corner is $d = L / sqrt(2)$. $I_"corner" = 1/6 M L^2 + M (L^2 / 2) = 2/3 M L^2$.],
  [*14*], [*(B)*], [$F - f_s = M a$ and $f_s R = (2/5 M R^2)(a / R) arrow.r.double F = 7/5 M a arrow.r.double f_s = 2/5 M (5 F / (7 M)) = 2/7 F$.],
  [*15*], [*(B)*], [$L_i = L_f arrow.r.double I_0 omega_0 = (I_0 + m R^2) omega_f arrow.r.double omega_f = (I_0 / (I_0 + m R^2)) omega_0$.],
  [*16*], [*(B)*], [$v = omega sqrt(A^2 - x^2) arrow.r.double 0.80 = omega sqrt(0.20^2 - 0.12^2) = 0.16 omega arrow.r.double omega = 5.0 arrow.r.double v_"max" = (0.20)(5.0) = 1.00 "m/s"$.],
  [*17*], [*(A)*], [$g_"eff" = g + 3/4 g = 7/4 g arrow.r.double T = 2 pi sqrt(L / (7/4 g)) = 2 pi sqrt((4 L) / (7 g))$.],
  [*18*], [*(B)*], [$E_"tot" = 1/2 k A^2 = 1/2 (50)(0.09) = 2.25 "J"$; $chevron.l K chevron.r = 1/2 E_"tot" = 1.125 "J"$.],
  [*19*], [*(C)*], [$v_"esc" = sqrt((2 G M) / R) prop sqrt(M / R) arrow.r.double sqrt(3 / 2) v_"esc, E"$.],
  [*20*], [*(D)*], [$a = (2 R + 6 R) / 2 = 4 R arrow.r.double E = -(G M m) / (2 a) = -(G M m) / (8 R)$.],
  [*21*], [*(A)*], [By Newton's Shell Theorem, $g = 0$ everywhere inside a uniform hollow spherical shell.],
  [*22*], [*(C)*], [$Delta x = integral_0^6 (6 t - t^2) d t = [3 t^2 - 1/3 t^3]_0^6 = 108 - 72 = 36 "m"$.],
  [*23*], [*(E)*], [$m g sin 37^degree = 30 "N"$, $f_"s, max" = (0.50)(40) = 20 "N" < 30 "N"$ (slides!), so $f_k = (0.30)(40) = 12 "N"$ *(Choice (A))*!],
  [*24*], [*(B)*], [$1/2 m (6 g R) = 1/2 m v_"top"^2 + m g (2 R) arrow.r.double v_"top"^2 = 2 g R$. $N + m g = m (2 g R) / R arrow.r.double N = m g$.],
  [*25*], [*(C)*], [$F_x = -(d U)/(d x) = -U_0 (1 / a - 1 / x) = 0 arrow.r.double x = a$.],
  [*26*], [*(D)*], [$m g (h + y) = 1/2 k y^2 arrow.r.double 5.0(0.45 + y) = 50 y^2 arrow.r.double 10 y^2 - y - 0.45 = 0 arrow.r.double y = (1 + sqrt(19))/20 = 0.268 approx 0.25 "m"$ *(Choice (C))*!],
  [*27*], [*(C)*], [$p_i = 20 - 5 = 15 = 5 v_f arrow.r.double v_f = 3.0 "m/s"$. $Delta K = (50 + 12.5) - 1/2 (5)(9) = 62.5 - 22.5 = 40.0 "J"$.],
[28], [(D)], [$100 v_"ast" = (2.0)(10) arrow.r.double v_"ast" = 0.20 "m/s" arrow.r.double d = (0.20)(5.0) = 1.00 "m"$.],
[29], [(B)], [$K_"sphere" = 7/10 M v^2$, $K_"cyl" = 3/4 M v^2 arrow.r.double (7/10) / (3/4) = 28 / 30 = 14 / 15$.],
[30], [(D)], [$alpha(t) = 12.0 t - 6.0 arrow.r.double alpha(2.0) = 18.0 "rad/s"^2 arrow.r.double tau = I alpha = (1.5)(18.0) = 27.0 "N" dot "m"$.],
[31], [(B)], [$d = L/2 - L/3 = L/6$; $I = 1/12 M L^2 + M (L/6)^2 = 1/9 M L^2$. $T = 2 pi sqrt((1/9 M L^2) / (M g (L/6))) = 2 pi sqrt((2 L) / (3 g))$ (Choice (C))!],
[32], [(A)], [$k_"series" = (30 times 60) / (30 + 60) = 20 "N/m" arrow.r.double omega = sqrt(20 / 0.80) = sqrt(25) = 5.0 "rad/s"$.],
[33], [(D)], [$T_2 / T_1 = (9 R / R)^(3/2) = 9^(3/2) = 27 arrow.r.double T_2 = 27 T$.],
[34], [(B)], [$W = E_f - E_i = -(G M m)/(8 R) - (-(G M m)/(4 R)) = +(G M m)/(8 R)$.],
[35], [(A)], [$v(t) = (F_0 / (m omega)) sin(omega t) arrow.r.double x(t) = integral_0^t v(t') d t' = (F_0 / (m omega^2))(1 - cos(omega t))$.]
)
(Quick Answer Key Precision Notes: Q1 is (A) $t = 1.0 "s"$, Q6 is (A) $(m v_0)/(2 b)$, Q23 is (A) $12 "N"$, Q26 is (C) $0.25 "m"$, and Q31 is (C) $2 pi sqrt((2 L)/(3 g))$.)
#pagebreak()
// ============================================================================
// PAGE 10: SECTION II — OFFICIAL-STYLE SCORING RUBRICS (FRQs 1–3)
// ============================================================================
#section-banner("RUBRICS • SECTION II", "Practice Exam 2 (Form B) — Official-Style 45-Point Scoring Guide", "Complete derivations and point breakdowns for FRQs 1, 2, and 3.")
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
- ODE ($+y$ downward): $m (d v)/(d t) = m g - c v^2 arrow.r.double boxed((d v)/(d t) = g - (c / m) v^2)$ (1.5 pts) 
- Terminal speed ($d v / d t = 0$): $v_t = sqrt((m g) / c) = sqrt(((2.0)(10)) / 0.080) = sqrt(250) = boxed(15.8 "m/s")$ (1.5 pts)
],
[3 pts],
[(b)],
[
- Substituting $a = v (d v)/(d y)$ and separating variables: 
$ integral_0^v (v' d v')/(g - (c/m) v'^2) = integral_0^y d y' arrow.r.double -(m / (2 c)) ln((g - (c/m) v^2) / g) = y $ (3 pts) 
- Solving for $v(y)$ ($v_t^2 = m g / c = 250$): 
$ 1 - v^2 / v_t^2 = e^(-(2 c / m) y) arrow.r.double boxed(v(y) = v_t sqrt(1 - e^(-(2 c / m) y)) = 15.8 sqrt(1 - e^(-0.080 y)) "m/s") $ (2 pts)
],
[5 pts],
[(c)],
[
- Setting $v = 0.80 v_t$ ($v^2 / v_t^2 = 0.64$): $e^(-0.080 y_(80)) = 1 - 0.64 = 0.36$ (2 pts) 
- $y_(80) = -ln(0.36) / 0.080 = 1.0217 / 0.080 = boxed(12.8 "m")$ (2 pts)
],
[4 pts],
[(d)],
[
- Energy dissipated by drag ($|W_"drag"| = m g y_(80) - 1/2 m (0.80 v_t)^2$): 
$ |W_"drag"| = (2.0)(10)(12.8) - 1/2 (2.0)(0.64)(250) = 256 - 160 = boxed(96.0 "J") $ (3 pts)
],
[3 pts]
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
- FBD: Downward $M arrow(g)$ at center, upward $arrow(N)$ at bottom contact, rightward $arrow(F)$ at top of inner groove ($r$ above center), and leftward static friction $arrow(f)s$ at bottom contact. (2 pts) 
- Justification: Both $F$ (clockwise torque $F r$) and $f_s$ (clockwise torque $f_s R$) must provide clockwise angular acceleration while $F$ pulls rightward ($r < R$), so $f_s$ points to the left to oppose the rightward pull. (2 pts)
],
[4 pts],
[(b)],
[
- Translation: $F - f_s = M a"cm"$; Rotation ($I_"cm" = 1/2 M R^2$, $alpha = a_"cm" / R$): $F r + f_s R = (1/2 M R^2)(a_"cm" / R) arrow.r.double F (r / R) + f_s = 1/2 M a_"cm"$ (2 pts) 
- Adding equations to eliminate $f_s$: $F (1 + r / R) = 3/2 M a_"cm"$: 
$ a_"cm" = (2 F (1 + r / R)) / (3 M) = (2(18)(1 + 0.10 / 0.30)) / (3(3.0)) = (36(4/3)) / 9.0 = boxed(5.33 "m/s"^2) $ (2 pts)
],
[4 pts],
[(c)],
[
- Friction magnitude: $f_s = F - M a_"cm" = 18 - (3.0)(5.33) = boxed(2.00 "N")$ (2 pts) 
- Minimum static friction coefficient: $mu_"s, min" = f_s / (M g) = 2.00 / ((3.0)(10)) = boxed(0.0667)$ (2 pts)
],
[4 pts],
[(d)],
[
- Linear form: $boxed(a_"cm" = ((2 F) / (3 M R)) r + (2 F) / (3 M))$, so vertical intercept is $b = boxed((2 F) / (3 M))$. (3 pts)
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
- $M_1 r_1 = M_2 r_2 arrow.r.double M r_1 = 4 M (D - r_1) arrow.r.double r_1 = boxed((4 D) / 5)$, $r_2 = boxed(D / 5)$. (3 pts)
],
[3 pts],
[(b)],
[
- Centripetal force on Star 1: $(G (M)(4 M)) / D^2 = M omega^2 ((4 D) / 5) arrow.r.double omega = sqrt((5 G M) / D^3)$ (2 pts) 
- Period: $T = (2 pi) / omega = boxed(2 pi sqrt(D^3 / (5 G M)))$ (2 pts)
],
[4 pts],
[(c)],
[
- Total kinetic energy: $K_"tot" = 1/2 M omega^2 r_1^2 + 1/2 (4 M) omega^2 r_2^2 = 1/2 M ((5 G M)/D^3) (16/25 D^2 + 4/25 D^2) = (2 G M^2) / D$ (2 pts) 
- Potential energy $U_g = -(4 G M^2) / D arrow.r.double E_"sys" = K_"tot" + U_g = boxed(-(2 G M^2) / D)$ (2 pts)
],
[4 pts],
[(d)],
[
- Potential energy of probe at CM ($r_1 = 4 D / 5$, $r_2 = D / 5$): 
$U_"probe" = -(G M m) / (4 D / 5) - (G (4 M) m) / (D / 5) = -(5 G M m)/(4 D) - (20 G M m)/D = -(85 G M m) / (4 D)$ (2 pts) 
- Setting $1/2 m v_"esc, cm"^2 + U_"probe" = 0$: 
$ v_"esc, cm" = boxed(sqrt((85 G M) / (2 D))) $ (2 pts)
],
[4 pts]
)