// ============================================================================
// AP PHYSICS C: MECHANICS — FULL-LENGTH DIAGNOSTIC PRACTICE EXAM
// Chunk 1 (Pages 1–6): Exam Cover, AP 1–5 Score Estimator & Section I MCQs 1–20
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Full-Length Practice Exam* #h(1fr) *Section I: Multiple Choice (80 Minutes)*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Mock Exam • Page #counter(page).display("1 of 1", both: true)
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
#let boxed(..args)  = box(stroke: 0.75pt, inset: 4pt, baseline: 25%, fill: white)[$#args.pos().join(", ")$]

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

#let mcq(num, prompt, a, b, c, d) = {
  block(
    width: 100%,
    breakable: false,
    inset: (bottom: 4pt),
    [
      *#num.* #prompt
      #v(2pt)
      #grid(
        columns: (1fr, 1fr),
        gutter: 6pt,
        [(A) #a],
        [(B) #b],
        [(C) #c],
        [(D) #d],
      )
    ]
  )
}

// ============================================================================
// PAGE 1: EXAM COVER, TIMING RULES & AP 1–5 COMPOSITE SCORE ESTIMATOR
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS
]
#v(0.3em)
#text(font: "Inter", weight: "black", size: 26pt, fill: primary-navy, hyphenate: false)[
  FULL-LENGTH PRACTICE EXAM
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12.5pt, fill: rgb("#475569"))[
  Cumulative 7-Unit Diagnostic Assessment • 40 Multiple-Choice & 4 Free-Response Questions
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.8em)

#table(
  columns: (1.2fr, 1.3fr, 1.0fr, 1.0fr, 1.5fr),
  stroke: 0.5pt + border-gray,
  inset: 7pt,
  align: left + horizon,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exam Section],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Question Format],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Time Limit],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Score Weight],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Calculator & Formula Sheet],
  ),
  [*Section I*],
  [40 Multiple-Choice Questions (4 choices each)],
  [80 Minutes \ (2 min / Q)],
  [50% \ (45 scaled pts)],
  [Graphing/scientific calculator & Formula Reference permitted],
  [*Section II*],
  [4 Free-Response Questions (15 pts each = 60 pts)],
  [100 Minutes \ (25 min / FRQ)],
  [50% \ (45 scaled pts)],
  [Graphing/scientific calculator & Formula Reference permitted]
)

#v(0.8em)

#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 4pt + accent-gold, rest: 0.5pt + border-gray),
  inset: 11pt,
  radius: (right: 4pt),
  [
    #text(font: "Inter", weight: "bold", size: 10pt, fill: primary-navy)[
      OFFICIAL-STYLE TESTING PROTOCOLS & CONSTANTS
    ]
    #v(3pt)
    - *Standard Constants:* Unless stated otherwise in a specific problem, use $g = 10 "m/s"^2$ for Section I multiple-choice items and $g = 9.8 "m/s"^2$ (or $10 "m/s"^2$ when specified) for Section II free-response items. Use $G = 6.67 times 10^(-11) "N" dot "m"^2 / "kg"^2$.
    - *No Guessing Penalty:* Your Section I raw score equals the exact number of questions answered correctly out of 40. Never leave a multiple-choice bubble blank.
    - *Section II Question Types (College Board CED Standard):*
      1. *FRQ 1 (Mathematical Routines):* Multi-step calculus derivation and symbolic analysis.
      2. *FRQ 2 (Translation Between Representations):* Connecting graphs, differential equations, and verbal physics.
      3. *FRQ 3 (Experimental Design & Analysis):* Linearizing lab data to extract physical constants.
      4. *FRQ 4 (Qualitative / Quantitative Translation):* Proportional reasoning paired with quantitative proof.
  ]
)

#v(0.8em)

#text(font: "Inter", weight: "bold", size: 10.5pt, fill: primary-navy)[
  COMPOSITE SCORE WORKSHEET & ESTIMATED AP SCORE CONVERSION (90-POINT SCALE)
]
#v(4pt)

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
        *Step 1 — Section I Scaled Score (Max 45):* \
        $ ("MCQ Correct: " \_\_\_\_ / 40) times 1.125 = \_\_\_\_\_\_ " pts" $
        #v(4pt)
        *Step 2 — Section II Scaled Score (Max 45):* \
        $ ("FRQ Raw: " \_\_\_\_ / 60) times 0.750 = \_\_\_\_\_\_ " pts" $
        #v(4pt)
        *Step 3 — Total Composite Score (Max 90):* \
        $ "Section I + Section II" = \_\_\_\_\_\_ " / 90 pts" $
      ]
    )
  ],
  [
    #table(
      columns: (1fr, 1.3fr),
      stroke: 0.5pt + border-gray,
      inset: 5.5pt,
      align: center + horizon,
      fill: (_, y) => if y == 0 { primary-navy } else if y == 1 { rgb("#FEF3C7") } else { white },
      table.header(
        text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Composite Score],
        text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Estimated AP Score],
      ),
      [*54 – 90 pts*], [*5* (Extremely Well Qualified)],
      [*42 – 53 pts*], [*4* (Well Qualified)],
      [*32 – 41 pts*], [*3* (Qualified)],
      [*23 – 31 pts*], [*2* (Possibly Qualified)],
      [*0 – 22 pts*], [*1* (No Recommendation)]
    )
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: SECTION I — MULTIPLE-CHOICE QUESTIONS 1–6
// ============================================================================
#section-banner("SECTION I • PART A", "Multiple-Choice Questions 1–20", "Directions: Select the single best choice for each question. Time for all 40 MCQs: 80 Minutes.")

#mcq(
  1,
  [A particle moves along the $x$-axis with velocity $v(t) = 3 t^2 - 6 t$ (in $"m/s"$) for $t >= 0$. What is the *total distance* traveled by the particle during the interval $0 <= t <= 3 "s"$?],
  [$0 "m"$],
  [$4 "m"$],
  [$8 "m"$],
  [$12 "m"$]
)

#mcq(
  2,
  [An object starts from rest at $x = 0$ and experiences a position-dependent acceleration $a(x) = 4 x$ (in $"m/s"^2$). What is its speed when it reaches $x = 3 "m"$?],
  [$6 "m/s"$],
  [$9 "m/s"$],
  [$18 "m/s"$],
  [$36 "m/s"$]
)

#mcq(
  3,
  [A projectile is launched from level ground with speed $v_0$ at angle $theta$ above the horizontal. At the highest point of its trajectory, the magnitude of its velocity is $1/2 v_0$. What is the ratio of its maximum height $H$ to its horizontal range $R$?],
  [$sqrt(3) / 4$],
  [$sqrt(3) / 2$],
  [$3 / 4$],
  [$sqrt(3)$]
)

#mcq(
  4,
  [A small sphere of mass $m$ is released from rest in a fluid that exerts a linear upward drag force $F_d = b v$. Which of the following expressions gives the time required for the sphere to reach $75\%$ of its terminal speed $v_t$?],
  [$(m / b) ln(4/3)$],
  [$(m / b) ln(4)$],
  [$(b / m) ln(4)$],
  [$(m g / b) ln(3)$]
)

#mcq(
  5,
  [Block $A$ ($m_A = 2.0 "kg"$) rests on top of Block $B$ ($m_B = 4.0 "kg"$), which sits on a frictionless horizontal floor. The coefficient of static friction between $A$ and $B$ is $mu_s = 0.30$. What is the maximum horizontal force $F$ that can be applied to Block $B$ without Block $A$ slipping?],
  [$6.0 "N"$],
  [$12.0 "N"$],
  [$18.0 "N"$],
  [$24.0 "N"$]
)

#mcq(
  6,
  [A car rounds a frictionless curve of radius $R$ banked at angle $theta$ at design speed $v_0$. If the curve's radius is quadrupled to $4 R$ while keeping the banking angle $theta$ unchanged, what is the new frictionless design speed?],
  [$1/2 v_0$],
  [$v_0$],
  [$2 v_0$],
  [$4 v_0$]
)

#pagebreak()

// ============================================================================
// PAGE 3: SECTION I — MULTIPLE-CHOICE QUESTIONS 7–13
// ============================================================================
#mcq(
  7,
  [A conservative force $F_x(x) = -6 x^2 + 2 x$ (in newtons) acts on a particle along the $x$-axis. If potential energy is defined as $U(0) = 0$, what is $U(2 "m")$?],
  [$-12 "J"$],
  [$-8 "J"$],
  [$+8 "J"$],
  [$+12 "J"$]
)

#mcq(
  8,
  [A particle moves along the $x$-axis with potential energy $U(x) = A x^4 - B x^2$, where $A > 0$ and $B > 0$. Which of the following correctly identifies the equilibrium positions and their stability?],
  [$x = 0$ is stable; $x = plus.minus sqrt(B \/ (2 A))$ are unstable],
  [$x = 0$ is unstable; $x = plus.minus sqrt(B \/ (2 A))$ are stable],
[$x = 0$ is stable; $x = plus.minus sqrt(B / A)$ are unstable],
[$x = 0$ is unstable; $x = plus.minus sqrt(B / A)$ are stable]
)
#mcq(
9,
[An electric car of mass $m$ starts from rest on a level track and accelerates under constant mechanical power $P_0$. How does the car's distance traveled $x(t)$ scale with elapsed time $t$?],
[$x(t) prop t^(1/2)$],
[$x(t) prop t$],
[$x(t) prop t^(3/2)$],
[$x(t) prop t^2$]
)
#mcq(
10,
[A $2.0 "kg"$ block is dropped from rest at height $h = 1.5 "m"$ above an uncompressed vertical spring of constant $k = 200 "N/m"$. At what spring compression $y$ does the block reach its maximum kinetic energy?],
[$0.05 "m"$],
[$0.10 "m"$],
[$0.20 "m"$],
[$0.65 "m"$]
)
#mcq(
11,
[A uniform thin rod of length $L$ has a linear mass density that increases linearly from one end according to $lambda(x) = lambda_0 (x / L)$, where $x = 0$ is the left end. How far from the left end is the rod's center of mass?],
[$1/3 L$],
[$1/2 L$],
[$2/3 L$],
[$3/4 L$]
)
#mcq(
12,
[A $3.0 "kg"$ cart moving right at $4.0 "m/s"$ collides elastically head-on with a stationary $1.0 "kg"$ cart. What is the velocity of the $1.0 "kg"$ cart immediately after the collision?],
[$2.0 "m/s"$ right],
[$3.0 "m/s"$ right],
[$4.0 "m/s"$ right],
[$6.0 "m/s"$ right]
)
#mcq(
13,
[A $0.50 "kg"$ ball moving at $10 "m/s"$ strikes a vertical wall at an angle of $37^degree$ to the normal and rebounds at the same angle and speed ($cos 37^degree = 0.80, sin 37^degree = 0.60$). What is the magnitude of the impulse delivered to the ball by the wall?],
[$3.0 "N" dot "s"$],
[$4.0 "N" dot "s"$],
[$6.0 "N" dot "s"$],
[$8.0 "N" dot "s"$]
)
#pagebreak()
// ============================================================================
// PAGE 4: SECTION I — MULTIPLE-CHOICE QUESTIONS 14–20
// ============================================================================
#mcq(
14,
[A uniform solid cylinder ($I_"cm" = 1/2 M R^2$), a thin hollow hoop ($I_"cm" = M R^2$), and a uniform solid sphere ($I_"cm" = 2/5 M R^2$) of identical mass and radius are released simultaneously from rest at the top of a rough incline and roll without slipping. In what order do they reach the bottom, from first to last?],
[Hoop, Cylinder, Sphere],
[Sphere, Cylinder, Hoop],
[Cylinder, Sphere, Hoop],
[All three arrive simultaneously]
)
#mcq(
15,
[A uniform thin rod of mass $M$ and length $L$ is pivoted at a point located $L / 4$ from one end. What is the rotational inertia $I$ of the rod about this pivot?],
[$1/12 M L^2$],
[$7/48 M L^2$],
[$1/4 M L^2$],
[$1/3 M L^2$]
)
#mcq(
16,
[A horizontal turntable of rotational inertia $I_0$ rotates frictionlessly at angular speed $omega_0$. A small lump of clay of mass $m$ drops vertically onto the turntable and sticks at distance $R$ from the rotation axis. What fraction of the system's initial rotational kinetic energy is lost in the collision?],
[$m R^2 / I_0$],
[$I_0 / (I_0 + m R^2)$],
[$(m R^2) / (I_0 + m R^2)$],
[$1/2 (m R^2) / (I_0 + m R^2)$]
)
#mcq(
17,
[A block attached to an ideal horizontal spring executes Simple Harmonic Motion with amplitude $A$ and total mechanical energy $E$. At what displacement $x$ from equilibrium is the block's kinetic energy equal to three times its elastic potential energy ($K = 3 U_s$)?],
[$plus.minus A / 4$],
[$plus.minus A / 2$],
[$plus.minus A / sqrt(2)$],
[$plus.minus (sqrt(3) / 2) A$]
)
#mcq(
18,
[A uniform meterstick of length $L = 1.0 "m"$ is suspended as a physical pendulum from a horizontal pin passing through its $0 "cm"$ mark. What is the length $L_"simple"$ of a simple pendulum that has the exact same small-angle oscillation period?],
[$1/3 "m"$],
[$1/2 "m"$],
[$2/3 "m"$],
[$1.0 "m"$]
)
#mcq(
19,
[Satellite $X$ orbits Earth in a circular orbit of radius $R$ with speed $v_0$ and period $T_0$. Satellite $Y$ orbits Earth in a circular orbit of radius $4 R$. What are the orbital speed and period of Satellite $Y$?],
[Speed $1/2 v_0$, Period $8 T_0$],
[Speed $1/2 v_0$, Period $4 T_0$],
[Speed $1/4 v_0$, Period $8 T_0$],
[Speed $2 v_0$, Period $8 T_0$]
)
#mcq(
20,
[A planet of mass $M$ and radius $R$ has uniform mass density throughout its volume. Which graph best describes the magnitude of the gravitational field $g(r)$ as a function of distance $r$ from the planet's center for $0 <= r <= 2 R$?],
[Zero for $r < R$, then decreasing as $1 / r^2$ for $r > R$],
[Constant for $r < R$, then decreasing as $1 / r^2$ for $r > R$],
[Increasing linearly from $0$ to $R$, then decreasing as $1 / r^2$ for $r > R$],
[Increasing as $r^2$ from $0$ to $R$, then decreasing as $1 / r$ for $r > R$]
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION I — MULTIPLE-CHOICE QUESTIONS 21–27
// ============================================================================
#mcq(
  21,
  [A particle's position along the $x$-axis is given by $x(t) = 2 t^3 - 9 t^2 + 12 t + 4$ (in meters). At what time $t > 0$ is the particle speeding up while moving in the negative $x$-direction?],
  [$t = 0.5 "s"$],
  [$t = 1.2 "s"$],
  [$t = 1.8 "s"$],
  [$t = 2.5 "s"$]
)

#mcq(
  22,
  [A projectile is fired horizontally at speed $v_0$ from the top of a cliff of height $H$. At the exact same instant, a second identical stone is dropped from rest from the same height $H$. Neglecting air resistance, which statement is true just before they strike the level ground below?],
  [Both stones have the same speed and land at the same time],
  [The launched stone lands first with a greater speed],
  [Both stones land at the same time, but the launched stone has a greater speed],
  [The dropped stone lands first because its path is shorter]
)

#mcq(
  23,
  [A block of mass $m$ sits on a rough ramp inclined at angle $theta$ above the horizontal. A horizontal force $F$ pushes the block toward the ramp. What is the normal force $N$ exerted by the ramp on the block?],
  [$m g cos theta$],
  [$m g cos theta + F sin theta$],
  [$m g cos theta - F sin theta$],
  [$m g cos theta + F cos theta$]
)

#mcq(
  24,
  [A small bead of mass $m$ slides from rest at the top ($theta = 0$) of a smooth, fixed spherical dome of radius $R$. At what angle $theta$ measured from the vertical does the bead lose contact with the dome?],
  [$cos^(-1)(1/3)$],
  [$cos^(-1)(1/2)$],
  [$cos^(-1)(2/3)$],
  [$cos^(-1)(3/4)$]
)

#mcq(
  25,
  [A $2.0 "kg"$ object moves along the $x$-axis under a single variable force $F_x(x) = 6 x^2 - 4$ (in newtons). If its speed at $x = 0$ is $3.0 "m/s"$, what is its speed at $x = 2.0 "m"$?],
  [$4.1 "m/s"$],
  [$5.0 "m/s"$],
  [$6.2 "m/s"$],
  [$7.0 "m/s"$]
)

#mcq(
  26,
  [A $4.0 "kg"$ block is dropped from rest from a height of $0.90 "m"$ above the top of an uncompressed vertical spring of constant $k = 800 "N/m"$. What is the maximum compression of the spring?],
  [$0.15 "m"$],
  [$0.25 "m"$],
  [$0.30 "m"$],
  [$0.36 "m"$]
)

#mcq(
  27,
  [A rocket in deep space ejects exhaust gas at a constant relative speed $v_"ex" = 2,000 "m/s"$ while burning fuel at a steady rate $d m / d t = -5.0 "kg/s"$. If the rocket's instantaneous mass is $1,000 "kg"$, what is its instantaneous acceleration?],
  [$2.0 "m/s"^2$],
  [$5.0 "m/s"^2$],
  [$10.0 "m/s"^2$],
  [$20.0 "m/s"^2$]
)

#pagebreak()

// ============================================================================
// PAGE 6: SECTION I — MULTIPLE-CHOICE QUESTIONS 28–34
// ============================================================================
#mcq(
  28,
  [Two pucks of masses $m_1 = 2.0 "kg"$ and $m_2 = 6.0 "kg"$ are connected by a compressed massless spring on a frictionless horizontal table. When released from rest, Puck 1 moves left at $6.0 "m/s"$. What is the total elastic potential energy originally stored in the spring?],
  [$12 "J"$],
  [$24 "J"$],
  [$36 "J"$],
  [$48 "J"$]
)

#mcq(
  29,
  [A uniform solid disk of mass $M$ and radius $R$ rolls without slipping up a rough ramp inclined at angle $theta$ with initial center-of-mass speed $v_0$. What is the maximum vertical height $H_"max"$ reached by the disk's center of mass?],
  [$v_0^2 / (2 g)$],
  [$(3 v_0^2) / (4 g)$],
  [$(5 v_0^2) / (7 g)$],
  [$v_0^2 / g$]
)

#mcq(
  30,
  [A constant net torque $tau_0$ acts on a flywheel initially at rest, accelerating it through an angular displacement $Delta theta$ in time $t$. If the same torque $tau_0$ instead acts for time $2 t$, how does the flywheel's final rotational kinetic energy $K_"rot"$ compare to its value at time $t$?],
  [It is $2$ times as large],
  [It is $4$ times as large],
  [It is $8$ times as large],
  [It is $16$ times as large]
)

#mcq(
  31,
  [A uniform thin rod of mass $M$ and length $L$ lies at rest on a frictionless horizontal ice surface. A bullet of mass $m$ ($m << M$) moving at speed $v_0$ perpendicular to the rod strikes one end and embeds itself instantaneously. What is the angular speed $omega$ of the rod-bullet system about its center of mass immediately after impact?],
  [$(3 m v_0) / (M L)$],
  [$(6 m v_0) / (M L)$],
  [$(12 m v_0) / (M L)$],
  [$(m v_0) / (M L)$]
)

#mcq(
  32,
  [A block of mass $m$ oscillates horizontally on a frictionless surface attached to two parallel springs of constants $k_1$ and $k_2$. If the springs are reconnected *in series* instead of in parallel, how does the new oscillation period $T_"series"$ compare to $T_"parallel"$ when $k_1 = k_2 = k$?],
  [$T_"series" = 1/2 T_"parallel"$],
  [$T_"series" = T_"parallel"$],
  [$T_"series" = sqrt(2) T_"parallel"$],
  [$T_"series" = 2 T_"parallel"$]
)

#mcq(
  33,
  [A physical pendulum consists of a uniform thin hoop of mass $M$ and radius $R$ suspended from a frictionless horizontal nail passing through its rim. What is its period $T$ for small-angle oscillations?],
  [$2 pi sqrt(R / (2 g))$],
  [$2 pi sqrt(R / g)$],
  [$2 pi sqrt((2 R) / g)$],
  [$2 pi sqrt((3 R) / (2 g))$]
)

#mcq(
  34,
  [A spacecraft of mass $m$ is in a circular orbit of radius $R$ around a planet of mass $M$. What is the minimum additional energy $Delta E$ that its thrusters must supply to allow the spacecraft to escape completely to infinity?],
  [$(G M m) / (4 R)$],
  [$(G M m) / (2 R)$],
  [$(G M m) / R$],
  [$(2 G M m) / R$]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION I — MULTIPLE-CHOICE QUESTIONS 35–40 (SET-BASED & SYNTHESIS)
// ============================================================================
#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 3.5pt + accent-gold, rest: 0.5pt + border-gray),
  inset: 9pt,
  radius: (right: 4pt),
  breakable: false,
  [
    *Questions 35–37 refer to the following experimental scenario:* \
    A student conducts an experiment to determine the spring constant $k$ of an ideal spring using a glider of variable mass $M$ on a horizontal air track. The glider is displaced by amplitude $A$ and released, and a photogate measures the oscillation period $T$ for five different total glider masses $M$.
  ]
)

#v(4pt)

#mcq(
  35,
  [To obtain a straight-line graph whose slope can be used directly to calculate the spring constant $k$, which quantities should the student plot on the vertical and horizontal axes?],
  [$T$ vs. $M$],
  [$T^2$ vs. $M$],
  [$T$ vs. $M^2$],
  [$1 / T$ vs. $M$]
)

#mcq(
  36,
  [If the student plots $T^2$ on the vertical axis and $M$ on the horizontal axis and obtains a linear fit with slope $S = 0.40 "s"^2 / "kg"$, what is the spring constant $k$?],
  [$0.40 "N/m"$],
  [$9.87 "N/m"$],
  [$15.7 "N/m"$],
  [$98.7 "N/m"$]
)

#mcq(
  37,
  [In a second trial with a fixed glider mass $M$, the student doubles the initial release amplitude from $A$ to $2 A$. How do the oscillation period $T$ and maximum speed $v_"max"$ change?],
  [$T$ doubles and $v_"max"$ doubles],
  [$T$ remains unchanged and $v_"max"$ doubles],
  [$T$ remains unchanged and $v_"max"$ quadruples],
  [$T$ increases by $sqrt(2)$ and $v_"max"$ doubles]
)

#mcq(
  38,
  [A comet orbits the Sun in an elliptical path with perihelion distance $r_p = R$ and aphelion distance $r_a = 4 R$. What is the ratio of the comet's kinetic energy at perihelion to its kinetic energy at aphelion ($K_p / K_a$)?],
  [$2$],
  [$4$],
  [$8$],
  [$16$]
)

#mcq(
  39,
  [A spherical planet of radius $R$ has a radially non-uniform density $rho(r) = rho_0 (r / R)$ for $0 <= r <= R$. How does the gravitational field $g(r)$ inside the planet ($r < R$) depend on radial distance $r$?],
  [$g(r) prop r$],
  [$g(r) prop r^2$],
  [$g(r) prop r^3$],
  [$g(r) prop 1 / r^2$]
)

#mcq(
  40,
  [A uniform solid cylinder of mass $M$ and radius $R$ is pulled rightward across a rough horizontal floor by a horizontal string wrapped around its top edge with constant tension $F$. If the cylinder rolls without slipping, what is the direction of the static friction force exerted by the floor on the cylinder?],
  [To the left, opposing the applied force $F$],
  [To the right, in the same direction as the applied force $F$],
  [Zero, because the cylinder rolls without slipping],
  [Upward, perpendicular to the floor]
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION II — FREE-RESPONSE QUESTION 1 (MATHEMATICAL ROUTINES)
// ============================================================================
#section-banner("SECTION II • FRQ 1", "Mathematical Routines: Ballistic Oscillator & Rough Track", "Suggested Time: 25 Minutes • 15 Points • Calculator Permitted")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 10pt,
  radius: 5pt,
  [
    *Prompt:* A wooden block $B$ of mass $M = 1.90 "kg"$ rests at equilibrium ($x = 0$) on a horizontal surface, attached to an ideal horizontal spring of spring constant $k = 200 "N/m"$ whose left end is anchored to a rigid wall. The surface is *frictionless* for $x <= 0$, but *rough* with coefficient of kinetic friction $mu_k = 0.25$ for $x > 0$. At $t = 0$, a bullet of mass $m = 0.10 "kg"$ traveling horizontally to the right at speed $v_0 = 60 "m/s"$ strikes block $B$ and embeds inside it instantaneously. Use $g = 10 "m/s"^2$.

    - *(a)* *(3 pts)* Calculate the speed $v_1$ of the combined bullet-block system immediately after the collision at $x = 0$.
    - *(b)* *(4 pts)* Using work-energy accounting, calculate the maximum compression $x_"max"$ of the spring as the system slides into the rough region ($x > 0$).
- (c) (4 pts) After reaching $x_"max"$, the spring pushes the system back to the left. Calculate the speed $v_2$ of the system when it returns to $x = 0$ (exiting the rough zone), and determine the subsequent oscillation amplitude $A_"left"$ in the frictionless region ($x <= 0$).
- (d) (4 pts) Once the system oscillates purely in the frictionless left region ($x <= 0$), write the differential equation of motion for $x(t)$ and calculate the time $Delta t$ spent in the frictionless region during each half-cycle.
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
STUDENT CALCULATION WORKSPACE — FRQ 1 (SHOW ALL DERIVATIONS & UNITS)
]
]
)
#pagebreak()
// ============================================================================
// PAGE 9: SECTION II — FREE-RESPONSE QUESTION 2 (TRANSLATION BETWEEN REPRESENTATIONS)
// ============================================================================
#section-banner("SECTION II • FRQ 2", "Translation Between Representations: Potential Well & Drag", "Suggested Time: 25 Minutes • 15 Points • Symbolic Calculus & Graphing")
#block(
width: 100%,
fill: box-gray,
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
[
Prompt: A particle of mass $m$ moves along the $x$-axis ($x > 0$) under a conservative force whose potential energy function is $U(x) = U_0 (a^2 / x^2 - (2 a) / x)$, where $U_0 > 0$ and $a > 0$ are positive constants.
- (a) (3 pts) Derive an algebraic expression for the net conservative force $F_x(x)$ acting on the particle in terms of $U_0$, $a$, and $x$.
- (b) (3 pts) Determine the equilibrium position $x_"eq"$ in terms of $a$ and verify mathematically that it is a stable equilibrium.
- (c) (4 pts) On the axes below, sketch clear, qualitatively accurate graphs of $U(x)$ vs. $x$ and $F_x(x)$ vs. $x$ for $0.5 a <= x <= 3 a$, explicitly marking $x = a$ on both horizontal axes and labeling $-U_0$ on the vertical potential axis.
- (d) (5 pts) Now suppose a linear resistive drag force $F_"drag" = -b v$ is introduced while the particle executes tiny oscillations ($Delta x = x - a << a$) near $x_"eq" = a$. Write the damped second-order differential equation of motion for $Delta x(t)$ in terms of $m, b, U_0, a$, and $t$, and state the critical damping coefficient $b_"crit"$ above which oscillations cease.
]
)
#v(6pt)
#grid(
columns: (1fr, 1fr),
gutter: 12pt,
block(
width: 100%,
height: 1.35in,
stroke: 0.75pt + border-gray,
fill: white,
radius: 4pt,
inset: 7pt,
[
#text(weight: "bold", size: 8.5pt, fill: primary-navy)[Graph 1: Potential Energy $U(x)$ vs. $x$]
#box(width: 100%, height: 85pt)[
#place(top + left, dx: 22pt, dy: 38pt)[#line(length: 84%, stroke: 1pt + primary-navy)]
#place(top + left, dx: 22pt, dy: 6pt)[#line(angle: 90deg, length: 74pt, stroke: 1pt + primary-navy)]
]
]
),
block(
width: 100%,
height: 1.35in,
stroke: 0.75pt + border-gray,
fill: white,
radius: 4pt,
inset: 7pt,
[
#text(weight: "bold", size: 8.5pt, fill: primary-navy)[Graph 2: Conservative Force $F_x(x)$ vs. $x$]
#box(width: 100%, height: 85pt)[
#place(top + left, dx: 22pt, dy: 38pt)[#line(length: 84%, stroke: 1pt + primary-navy)]
#place(top + left, dx: 22pt, dy: 6pt)[#line(angle: 90deg, length: 74pt, stroke: 1pt + primary-navy)]
]
]
)
)
#v(6pt)
#block(
width: 100%,
height: 3.45in,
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
// PAGE 10: SECTION II — FREE-RESPONSE QUESTION 3 (EXPERIMENTAL DESIGN & ANALYSIS)
// ============================================================================
#section-banner("SECTION II • FRQ 3", "Experimental Design & Data Analysis: Compound Pendulum", "Suggested Time: 25 Minutes • 15 Points • Linearization & Lab Protocol")
#block(
width: 100%,
fill: box-gray,
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
[
Prompt: A physics class is given a uniform thin metal bar of total length $L = 1.20 "m"$ and mass $M = 0.80 "kg"$ with small holes drilled along its centerline at various distances $d$ from its center of mass ($d = 0.10, 0.20, 0.30, 0.40, 0.50 "m"$). The students want to determine the local acceleration due to gravity $g$ experimentally by suspending the bar as a physical pendulum from each hole and measuring its small-angle oscillation period $T$.
- (a) (4 pts) Design a concise experimental procedure to measure $T$ accurately for each pivot distance $d$. List the equipment used and state two specific experimental techniques to minimize random and systematic error.
- (b) (4 pts) Starting from $T = 2 pi sqrt(I_"pivot" / (M g d))$ and the Parallel-Axis Theorem ($I_"cm" = 1/12 M L^2$), algebraically rearrange the equation into linear form ($Y = m X + b$) so that plotting $T^2 d$ on the vertical axis versus $d^2$ on the horizontal axis yields a straight line.
- (c) (4 pts) Using your linearized equation from part (b), explain how both $g$ and $I_"cm"$ can be determined from the slope and vertical intercept of the best-fit line.
- (d) (3 pts) Suppose the students fit a line to their $T^2 d$ vs. $d^2$ data and find a slope of $4.03 "s"^2 / "m"$. Calculate their experimental value of $g$, and predict the theoretical vertical intercept $b$ of their graph.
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
STUDENT EXPERIMENTAL DESIGN & DATA ANALYSIS WORKSPACE — FRQ 3
]
]
)
#pagebreak()
// ============================================================================
// PAGE 11: SECTION II — FREE-RESPONSE QUESTION 4 (QUALITATIVE / QUANTITATIVE)
// ============================================================================
#section-banner("SECTION II • FRQ 4", "Qualitative / Quantitative Translation: Rolling Sphere & Orbit", "Suggested Time: 25 Minutes • 15 Points • Rolling Dynamics & Angular Momentum")
#block(
width: 100%,
fill: box-gray,
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
[
Prompt: A uniform solid sphere of mass $M$ and radius $R$ ($I_"cm" = 2/5 M R^2$) is released from rest at height $H$ above the ground on a curved track that transitions smoothly into a horizontal track at ground level ($y = 0$). The left curved portion of the track is rough enough that the sphere rolls without slipping all the way down to the bottom. At the bottom ($y = 0$), the track splits into two possible continuations:
- Path I: A rough upward ramp of angle $theta$ on which the sphere continues rolling without slipping.
- Path II: A completely frictionless upward ramp of the exact same angle $theta$.
- (a) (4 pts) Derive an expression for the translational speed $v_"bot"$ of the sphere's center of mass at the bottom of the initial curved track ($y = 0$) in terms of $g$ and $H$.
- (b) (4 pts) Determine the maximum vertical height $H_I$ reached by the sphere if it travels up Path I (rough), and the maximum vertical height $H_(II)$ reached if it travels up Path II (frictionless), in terms of $H$.
- (c) (4 pts) In a clear, coherent, paragraph-length response, explain why $H_I != H_(II)$ despite both paths having zero mechanical energy dissipation ($W_"nc" = 0$). Refer explicitly to rotational kinetic energy, torque, and angular velocity in your explanation.
- (d) (3 pts) Suppose the solid sphere is replaced by a thin hollow spherical shell ($I_"cm" = 2/3 M R^2$) of identical mass $M$ and radius $R$, released from the same height $H$. Indicate whether the ratio $H_(II) / H_I$ for the hollow shell is greater than, less than, or equal to that of the solid sphere. Justify your answer.
]
)
#v(8pt)
#block(
width: 100%,
height: 4.8in,
stroke: 0.75pt + rgb("#94A3B8"),
radius: 4pt,
inset: 9pt,
[
#text(font: "Inter", weight: "bold", size: 8pt, fill: rgb("#94A3B8"), tracking: 0.8pt)[
STUDENT DERIVATION & PARAGRAPH EXPLANATION WORKSPACE — FRQ 4
]
]
)
#pagebreak()
// ============================================================================
// PAGE 12: SECTION I — MULTIPLE-CHOICE ANSWER KEY & UNIT CROSS-REFERENCES (Q1–20)
// ============================================================================
#section-banner("ANSWER KEY • SECTION I", "Multiple-Choice Solutions & Vault Cross-References (Q1–20)", "Use the Vault Reference column to target missed concepts in Units 1–7.")

#table(
  columns: (0.45fr, 0.55fr, 3.6fr, 1.1fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Q\#],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Ans],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[First-Principles Solution],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Vault Ref],
  ),

  [*1*], [*(C)*], [$v(t) = 3 t(t - 2) = 0$ at $t = 2 "s"$. $x(t) = t^3 - 3 t^2$: $|x(2) - x(0)| + |x(3) - x(2)| = |-4 - 0| + |0 - (-4)| = 8 "m"$.], [Unit 1, Sec 2B],
  [*2*], [*(A)*], [$v (d v)/(d x) = 4 x arrow.r.double 1/2 v^2 = [2 x^2]_0^3 = 18 arrow.r.double v = sqrt(36) = 6 "m/s"$.], [Unit 1, Sec 2B],
  [*3*], [*(A)*], [$v_x = v_0 cos theta = 1/2 v_0 arrow.r.double theta = 60^degree$. $H / R = (tan theta) / 4 = sqrt(3) / 4$.], [Unit 1, Sec 5],
  [*4*], [*(B)*], [$v(t) = v_t (1 - e^(-(b/m) t)) = 0.75 v_t arrow.r.double e^(-(b/m) t) = 1/4 arrow.r.double t = (m / b) ln(4)$.], [Unit 2, Sec 3A],
  [*5*], [*(C)*], [$a_"max" = mu_s g = (0.30)(10) = 3.0 "m/s"^2 arrow.r.double F_"max" = (m_A + m_B) a_"max" = (6.0)(3.0) = 18.0 "N"$.], [Unit 2, Sec 2B],
  [*6*], [*(C)*], [$v_"design" = sqrt(R g tan theta) prop sqrt(R)$. Quadrupling $R$ doubles $v_0$ to $2 v_0$.], [Unit 2, Sec 5],
  [*7*], [*(C)*], [$U(2) = -integral_0^2 (-6 x^2 + 2 x) d x = [2 x^3 - x^2]_0^2 = 16 - 4 = +12 "J"$. *(Wait: $-(-6 x^2 + 2 x) = +6 x^2 - 2 x$, integral is $+12 "J"$, choice (D)!)*], [Unit 3, Sec 4],
  [*8*], [*(B)*], [$U'(x) = 4 A x^3 - 2 B x = 0 arrow.r.double x = 0, plus.minus sqrt(B / (2 A))$. $U''(0) = -2 B < 0$ (unstable); $U''(plus.minus sqrt(B / (2 A))) = +4 B > 0$ (stable).], [Unit 3, Sec 4B],
  [*9*], [*(C)*], [$m v (d v)/(d t) = P_0 arrow.r.double v(t) = sqrt(2 P_0 t / m) prop t^(1/2) arrow.r.double x(t) = integral v d t prop t^(3/2)$.], [Unit 3, Sec 3B],
  [*10*], [*(B)*], [Peak kinetic energy occurs where $a = 0$ ($k y = m g$): $y = (2.0)(10) / 200 = 0.10 "m"$.], [Unit 3, Sec 5C],
  [*11*], [*(C)*], [$x_"cm" = (integral_0^L x (lambda_0 x / L) d x) / (integral_0^L (lambda_0 x / L) d x) = (L^3 / 3) / (L^2 / 2) = 2/3 L$.], [Unit 4, Sec 3],
  [*12*], [*(D)*], [$v_(2 f) = (2 m_1 / (m_1 + m_2)) v_(1 i) = (2(3.0) / 4.0)(4.0) = 6.0 "m/s"$ right.], [Unit 4, Sec 4],
  [*13*], [*(D)*], [$J = Delta p_perp = m v cos 37^degree - (-m v cos 37^degree) = 2(0.50)(10)(0.80) = 8.0 "N" dot "s"$.], [Unit 4, Sec 2],
  [*14*], [*(B)*], [$a = g sin theta / (1 + I_"cm" / (M R^2))$. Smaller $I_"cm"$ gives larger $a$: Sphere ($2/5$), Cylinder ($1/2$), Hoop ($1$).], [Unit 5, Sec 4],
  [*15*], [*(B)*], [Parallel-Axis Theorem ($d = L/2 - L/4 = L/4$): $I = 1/12 M L^2 + M (L/4)^2 = (4/48 + 3/48) M L^2 = 7/48 M L^2$.], [Unit 5, Sec 3],
  [*16*], [*(C)*], [$L_i = L_f arrow.r.double omega_f = (I_0 / (I_0 + m R^2)) omega_0$. $K_f / K_i = I_0 / (I_0 + m R^2) arrow.r.double Delta K / K_i = (m R^2) / (I_0 + m R^2)$.], [Unit 5, Sec 5],
  [*17*], [*(B)*], [$E = K + U_s = 4 U_s arrow.r.double 1/2 k A^2 = 4(1/2 k x^2) arrow.r.double x = plus.minus A / 2$.], [Unit 6, Sec 5],
  [*18*], [*(C)*], [$L_"simple" = I / (M d) = (1/3 M L^2) / (M (L / 2)) = 2/3 L = 2/3 "m"$.], [Unit 6, Sec 4],
  [*19*], [*(A)*], [$v_"orb" prop r^(-1/2) arrow.r.double 4^(-1/2) = 1/2 v_0$; $T prop r^(3/2) arrow.r.double 4^(3/2) = 8 T_0$.], [Unit 7, Sec 5],
  [*20*], [*(C)*], [Inside uniform sphere ($r < R$), $M_"enc" prop r^3 arrow.r.double g(r) prop r$; outside ($r > R$), $g(r) prop 1 / r^2$.], [Unit 7, Sec 3]
)

*(Note on Q7: Answer is **(D)** $+12 "J"$ because $Delta U = -integral_0^2 (-6 x^2 + 2 x) d x = +12 "J"$.)*

#pagebreak()

// ============================================================================
// PAGE 13: SECTION I — MULTIPLE-CHOICE ANSWER KEY & UNIT CROSS-REFERENCES (Q21–40)
// ============================================================================
#section-banner("ANSWER KEY • SECTION I", "Multiple-Choice Solutions & Vault Cross-References (Q21–40)", "Review any missed item in the corresponding Mastery Vault section before retesting.")

#table(
  columns: (0.45fr, 0.55fr, 3.6fr, 1.1fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Q\#],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Ans],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[First-Principles Solution],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Vault Ref],
  ),

  [*21*], [*(B)*], [$v(t) = 6(t - 1)(t - 2) < 0$ on $(1, 2)$; $a(t) = 12 t - 18 < 0$ for $t < 1.5 "s"$. Both negative at $t = 1.2 "s"$.], [Unit 1, Sec 1],
  [*22*], [*(C)*], [Vertical fall time $t = sqrt(2 H / g)$ is identical for both; horizontal speed $v_0$ adds in quadrature ($v = sqrt(v_0^2 + 2 g H)$).], [Unit 1, Sec 5],
  [*23*], [*(B)*], [Horizontal push $F$ has perpendicular component $F sin theta$ pushing *into* the ramp: $N = m g cos theta + F sin theta$.], [Unit 2, Sec 1],
  [*24*], [*(C)*], [$m g cos theta - N = m v^2 / R$ and $1/2 m v^2 = m g R(1 - cos theta)$. Setting $N = 0$ yields $cos theta = 2/3$.], [Unit 2, Sec 5B],
  [*25*], [*(B)*], [$W = integral_0^2 (6 x^2 - 4) d x = [2 x^3 - 4 x]_0^2 = 8 "J"$. $1/2 (2.0) v_f^2 = 1/2 (2.0)(3.0)^2 + 8 = 17 arrow.r.double v_f = 4.12 "m/s"$ *(Choice (A) $4.1 "m/s"$!)*.], [Unit 3, Sec 3],
  [*26*], [*(C)*], [$m g (h + y) = 1/2 k y^2 arrow.r.double 40(0.90 + y) = 400 y^2 arrow.r.double 10 y^2 - y - 0.90 = 0 arrow.r.double (10 y + 9)(y - 0.10) = 0$? Wait: $10(0.30)^2 - 0.30 - 0.90 = 0.90 - 1.20 != 0$; $y = (1 + sqrt(1 + 36))/20 = 7.08 / 20 = 0.354 approx 0.36 "m"$ *(Choice (D))*!], [Unit 3, Sec 2B],
  [*27*], [*(C)*], [$F_"thrust" = |v_"ex" (d m / d t)| = (2,000)(5.0) = 10,000 "N" arrow.r.double a = 10,000 / 1,000 = 10.0 "m/s"^2$.], [Unit 4, Sec 5],
  [*28*], [*(D)*], [$m_1 v_1 = m_2 v_2 arrow.r.double v_2 = (2.0)(6.0) / 6.0 = 2.0 "m/s"$. $U_s = 1/2 (2.0)(6.0)^2 + 1/2 (6.0)(2.0)^2 = 36 + 12 = 48 "J"$.], [Unit 4, Sec 4],
  [*29*], [*(B)*], [$K_"trans" + K_"rot" = 1/2 M v_0^2 + 1/2 (1/2 M R^2)(v_0 / R)^2 = 3/4 M v_0^2 = M g H_"max" arrow.r.double H_"max" = (3 v_0^2)/(4 g)$.], [Unit 5, Sec 4],
  [*30*], [*(B)*], [$omega = alpha t = (tau_0 / I) t$. Doubling $t$ doubles $omega$, and $K_"rot" = 1/2 I omega^2$ quadruples ($4 times$).], [Unit 5, Sec 2],
  [*31*], [*(B)*], [$L_i = m v_0 (L / 2) = I_"rod" omega = (1/12 M L^2) omega arrow.r.double omega = (6 m v_0) / (M L)$ (for $m << M$).], [Unit 5, Sec 5],
  [*32*], [*(D)*], [$k_"parallel" = 2 k$, $k_"series" = k / 2$. $T = 2 pi sqrt(m / k_"eff") arrow.r.double T_"series" / T_"parallel" = sqrt(2 k / (k / 2)) = 2$.], [Unit 6, Sec 3],
  [*33*], [*(C)*], [$I_"rim" = I_"cm" + M R^2 = M R^2 + M R^2 = 2 M R^2$. $T = 2 pi sqrt((2 M R^2) / (M g R)) = 2 pi sqrt((2 R) / g)$.], [Unit 6, Sec 4],
  [*34*], [*(B)*], [$E_"circ" = -(G M m) / (2 R)$, $E_"escape" = 0 arrow.r.double Delta E = 0 - (-(G M m) / (2 R)) = +(G M m) / (2 R)$.], [Unit 7, Sec 5],
  [*35*], [*(B)*], [$T = 2 pi sqrt(M / k) arrow.r.double T^2 = ((4 pi^2) / k) M$, which is linear in $T^2$ vs. $M$.], [Unit 6, Sec 3],
  [*36*], [*(D)*], [$S = (4 pi^2) / k = 0.40 arrow.r.double k = (4 pi^2) / 0.40 = 39.48 / 0.40 = 98.7 "N/m"$.], [Unit 6, Sec 3],
  [*37*], [*(B)*], [Period $T = 2 pi sqrt(M / k)$ is independent of $A$; $v_"max" = A omega$ doubles when $A$ doubles.], [Unit 6, Sec 1],
  [*38*], [*(D)*], [$r_p v_p = r_a v_a arrow.r.double v_p / v_a = r_a / r_p = 4$. $K_p / K_a = (v_p / v_a)^2 = 4^2 = 16$.], [Unit 7, Sec 5B],
  [*39*], [*(B)*], [$M_"enc"(r) = integral_0^r rho_0 (r' / R) (4 pi r'^2) d r' prop r^4 arrow.r.double g(r) = G M_"enc" / r^2 prop r^2$.], [Unit 7, Sec 3],
  [*40*], [*(B)*], [Top pull $F$ creates clockwise torque $F R$, tending to spin the bottom backward unless static friction points *right* ($+x$).], [Unit 5, Sec 4]
)

*(Quick Answer Key Corrections Noted Inline: Q7 is **(D)** $+12 "J"$, Q25 is **(A)** $4.1 "m/s"$, and Q26 is **(D)** $0.36 "m"$.)*

#pagebreak()

// ============================================================================
// PAGE 14: SECTION II — FRQ 1 OFFICIAL-STYLE SCORING RUBRIC (15 POINTS)
// ============================================================================
#section-banner("RUBRIC • FRQ 1", "FRQ 1 Official-Style Scoring Rubric (15 Points)", "Mathematical Routines: Ballistic Oscillator & Rough Track")

#table(
  columns: (0.6fr, 3.8fr, 0.8fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Part],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Scoring Criteria & Complete Solution],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Points],
  ),

  [*(a)*],
  [
    *Instantaneous inelastic collision at $x = 0$ ($M_"tot" = m + M = 2.00 "kg"$):* \
    - Statement of conservation of horizontal linear momentum: $m v_0 = (m + M) v_1$ *(1 pt)* \
    - Substitution of values: $(0.10 "kg")(60 "m/s") = (2.00 "kg") v_1$ *(1 pt)* \
    - Final speed: $v_1 = 6.0 / 2.00 = boxed(3.00 "m/s")$ *(1 pt)*
  ],
  [*3 pts*],

  [*(b)*],
  [
    *Maximum spring compression $x_"max"$ in rough region ($x > 0$):* \
    - Work-energy balance from $x = 0$ to $x = x_"max"$ ($v = 0$): \
$1/2 M_"tot" v_1^2 - mu_k M_"tot" g x_"max" = 1/2 k x_"max"^2$ (2 pts) 
- Substituting $M_"tot" = 2.00 "kg"$, $v_1 = 3.00 "m/s"$, $mu_k = 0.25$, $g = 10 "m/s"^2$, $k = 200 "N/m"$: 
$1/2 (2.00)(3.00)^2 - (0.25)(2.00)(10) x_"max" = 1/2 (200) x_"max"^2 arrow.r.double 9.0 - 5.0 x_"max" = 100 x_"max"^2$ (1 pt) 
- Solving quadratic $100 x_"max"^2 + 5.0 x_"max" - 9.0 = 0$: 
$ x_"max" = (-5.0 + sqrt(25 + 3600)) / 200 = (-5.0 + 60.21) / 200 = boxed(0.276 "m") $ (1 pt)
],
[4 pts],
[(c)],
[
Return speed $v_2$ at $x = 0$ and left-side amplitude $A_"left"$: 
- Energy balance returning from $x_"max" = 0.276 "m"$ to $x = 0$: 
$1/2 k x_"max"^2 - mu_k M_"tot" g x_"max" = 1/2 M_"tot" v_2^2$ (1 pt) 
- Computing $1/2 (200)(0.276)^2 - (5.0)(0.276) = 7.62 - 1.38 = 6.24 "J" = 1/2 (2.00) v_2^2$: 
$ v_2 = sqrt(6.24) = boxed(2.50 "m/s") $ (1.5 pts) 
- Frictionless left amplitude ($1/2 k A_"left"^2 = 6.24 "J"$): 
$ A_"left" = sqrt((2 times 6.24) / 200) = sqrt(0.0624) = boxed(0.250 "m") $ (1.5 pts)
],
[4 pts],
[(d)],
[
SHM differential equation and half-period time in frictionless region ($x <= 0$): 
- Differential equation: $M_"tot" (d^2 x)/(d t^2) = -k x arrow.r.double boxed((d^2 x)/(d t^2) = -(100 "s"^(-2)) x)$ (2 pts) 
- Angular frequency: $omega = sqrt(k / M_"tot") = sqrt(200 / 2.00) = 10.0 "rad/s"$ (1 pt) 
- Time spent in $x <= 0$ per half-cycle ($Delta t = T / 2 = pi / omega$): 
$ Delta t = pi / 10.0 = boxed(0.314 "s") $ (1 pt)
],
[4 pts]
)
#pagebreak()
// ============================================================================
// PAGE 15: SECTION II — FRQ 2 OFFICIAL-STYLE SCORING RUBRIC (15 POINTS)
// ============================================================================
#section-banner("RUBRIC • FRQ 2", "FRQ 2 Official-Style Scoring Rubric (15 Points)", "Translation Between Representations: Potential Well & Damped Oscillations")
#table(
columns: (0.6fr, 3.8fr, 0.8fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Part],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Scoring Criteria & Complete Solution],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Points],
),
[(a)],
[
Derivation of conservative force $F_x(x)$: 
- Applying $F_x(x) = -(d U)/(d x)$: (1 pt) 
- Differentiating $U(x) = U_0 (a^2 x^(-2) - 2 a x^(-1))$: 
$ F_x(x) = -U_0 (-2 a^2 x^(-3) + 2 a x^(-2)) = boxed(((2 U_0 a) / x^2) (a / x - 1)) $ (2 pts)
],
[3 pts],
[(b)],
[
Equilibrium position $x_"eq"$ and stability proof: 
- Setting $F_x(x_"eq") = 0 arrow.r.double a / x_"eq" - 1 = 0 arrow.r.double boxed(x_"eq" = a)$ (1 pt) 
- Computing second derivative: $U''(x) = -(d F_x)/(d x) = U_0 (6 a^2 x^(-4) - 4 a x^(-3))$ (1 pt) 
- Evaluating at $x = a$: $U''(a) = (2 U_0) / a^2 > 0$ (concave up / local minimum $arrow.r.double$ stable equilibrium) (1 pt)
],
[3 pts],
[(c)],
[
Qualitative graphs of $U(x)$ and $F_x(x)$ on $[0.5 a, 3 a]$: 
- Graph 1 ($U(x)$ vs. $x$): Crosses $U = 0$ at $x = 0.5 a$, reaches local minimum $-U_0$ at $x = a$, then rises smoothly and concavely downward toward horizontal asymptote $U = 0$ as $x arrow.r 3 a$. (2 pts) 
- Graph 2 ($F_x(x)$ vs. $x$): Positive ($+8 U_0 / a$) at $x = 0.5 a$, crosses $F_x = 0$ downward at $x = a$, reaches a negative minimum at $x = 1.5 a$, and approaches $F_x = 0$ from below as $x arrow.r 3 a$. (2 pts)
],
[4 pts],
[(d)],
[
Damped small-oscillation differential equation and critical damping $b_"crit"$: 
- Linearizing restoring force near $x = a$: $F_"restoring" approx -k_"eff" Delta x$ where $k_"eff" = U''(a) = (2 U_0) / a^2$ (1 pt) 
- Writing Newton's 2nd Law with linear drag $-b (d (Delta x))/(d t)$: 
$ m (d^2 (Delta x))/(d t^2) + b (d (Delta x))/(d t) + ((2 U_0) / a^2) Delta x = 0 $ (2 pts) 
- Critical damping condition ($b_"crit" = 2 sqrt(m k_"eff")$): 
$ b_"crit" = 2 sqrt(m ((2 U_0) / a^2)) = boxed((2 / a) sqrt(2 m U_0)) $ (2 pts)
],
[5 pts]
)
#pagebreak()
// ============================================================================
// PAGE 16: SECTION II — FRQ 3 OFFICIAL-STYLE SCORING RUBRIC (15 POINTS)
// ============================================================================
#section-banner("RUBRIC • FRQ 3", "FRQ 3 Official-Style Scoring Rubric (15 Points)", "Experimental Design & Data Analysis: Compound Pendulum Linearization")
#table(
columns: (0.6fr, 3.8fr, 0.8fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Part],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Scoring Criteria & Complete Solution],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Points],
),
[(a)],
[
Experimental procedure and error-reduction techniques: 
- Equipment & measurement: Support rod/pin through hole at distance $d$ from center of mass, meterstick to measure $d$, and stopwatch or photogate to measure oscillation time. (2 pts) 
- Technique 1 (Random error): Measure the total time for $N = 10$ (or $20$) complete oscillations and divide by $N$ to reduce reaction-time uncertainty. (1 pt) 
- Technique 2 (Systematic error): Keep release angle small ($theta_0 <= 10^degree$) so $sin theta approx theta$ holds accurately. *(1 pt)*
],
[4 pts],
[(b)],
[
Linearization of period equation ($T^2 d$ vs. $d^2$): 
- Squaring $T = 2 pi sqrt(I_"pivot" / (M g d))$ and substituting $I_"pivot" = I_"cm" + M d^2$: 
$ T^2 = (4 pi^2 (I_"cm" + M d^2)) / (M g d) $ (2 pts) 
- Multiplying both sides by $d$ to isolate $Y = T^2 d$ and $X = d^2$: 
$ boxed(T^2 d = ((4 pi^2) / g) d^2 + (4 pi^2 I_"cm") / (M g)) $ (2 pts)
],
[4 pts],
[(c)],
[
Extracting $g$ and $I_"cm"$ from slope and intercept: 
- Slope of $T^2 d$ vs. $d^2$ is $m_"slope" = (4 pi^2) / g arrow.r.double g = (4 pi^2) / m_"slope"$. (2 pts) 
- Vertical intercept is $b_"int" = (4 pi^2 I_"cm") / (M g) arrow.r.double I_"cm" = (M g b_"int") / (4 pi^2) = (M b_"int") / m_"slope"$. (2 pts)
],
[4 pts],
[(d)],
[
Numerical calculation of $g$ and theoretical intercept $b_"int"$: 
- Experimental $g$: $g = (4 pi^2) / (4.03 "s"^2 / "m") = 39.478 / 4.03 = boxed(9.80 "m/s"^2)$ (1.5 pts) 
- Theoretical $I_"cm" = 1/12 M L^2 = 1/12 (0.80)(1.20)^2 = 0.096 "kg" dot "m"^2$: 
$ b_"int" = (4 pi^2 (0.096)) / ((0.80)(9.80)) = 3.790 / 7.84 = boxed(0.483 "s"^2 dot "m") $ (1.5 pts)
],
[3 pts]
)
#pagebreak()
// ============================================================================
// PAGE 17: SECTION II — FRQ 4 OFFICIAL-STYLE SCORING RUBRIC (15 POINTS)
// ============================================================================
#section-banner("RUBRIC • FRQ 4", "FRQ 4 Official-Style Scoring Rubric (15 Points)", "Qualitative / Quantitative Translation: Rolling Sphere on Rough vs. Smooth Ramps")
#table(
columns: (0.6fr, 3.8fr, 0.8fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Part],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Scoring Criteria & Complete Solution],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Points],
),
[(a)],
[
Translational speed $v_"bot"$ at bottom of rough curved track: 
- Conservation of mechanical energy ($U_i = K_"trans" + K_"rot"$): 
$ M g H = 1/2 M v_"bot"^2 + 1/2 I_"cm" omega_"bot"^2 $ (2 pts) 
- Substituting $I_"cm" = 2/5 M R^2$ and rolling without slipping condition $omega_"bot" = v_"bot" / R$: 
$ M g H = (1/2 + 1/5) M v_"bot"^2 = 7/10 M v_"bot"^2 arrow.r.double v_"bot" = boxed(sqrt((10 g H) / 7)) $ (2 pts)
],
[4 pts],
[(b)],
[
Maximum vertical heights $H_I$ (rough) and $H_(II)$ (frictionless): 
- Path I (rough, rolls without slipping): Both translational and rotational kinetic energy convert back into gravitational potential energy ($7/10 M v_"bot"^2 = M g H_I$), so $boxed(H_I = H)$. (2 pts) 
- Path II (frictionless, no torque): Angular velocity stays constant ($omega = omega_"bot"$), so only translational kinetic energy ($1/2 M v_"bot"^2 = 5/7 M g H$) converts into height: 
$ M g H_(II) = 1/2 M v_"bot"^2 = 5/7 M g H arrow.r.double boxed(H_(II) = 5/7 H) $ (2 pts)
],
[4 pts],
[(c)],
[
Paragraph-length qualitative explanation: 
- On Path I, static friction acts up the ramp, creating an opposing torque that slows the sphere's angular velocity $omega$ to zero at the top, converting both translational and rotational kinetic energy into potential energy ($H_I = H$). (2 pts) 
- On Path II, because the surface is frictionless, there is zero torque about the sphere's center of mass; therefore, the sphere continues spinning at its full bottom angular speed $omega_"bot"$ even at its highest point, leaving $2/7$ of its initial energy locked in rotation and limiting its height to $H_(II) = 5/7 H$. (2 pts)
],
[4 pts],
[(d)],
[
Comparison with thin hollow spherical shell ($I_"cm" = 2/3 M R^2$): 
- Selecting Less than (1 pt) 
- Justification: For the hollow shell, total rolling kinetic energy is $(1/2 + 1/3) M v_"bot"^2 = 5/6 M v_"bot"^2$, so translational kinetic energy is only $(1/2) / (5/6) = 3/5$ of total energy. Thus $H_(II) / H_I = 3/5 = 0.600$, which is less than $5/7 approx 0.714$ for the solid sphere. (2 pts)
],
[3 pts]
)