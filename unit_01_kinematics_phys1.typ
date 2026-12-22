// ============================================================================
// AP PHYSICS 1 — UNIT 01 MASTERY VAULT (ALGEBRA & TRIG-BASED)
// Unit 01: Kinematics (unit_01_kinematics_phys1.typ)
// Chunk 1A (Pages 1–2): Cover Page & Master Kinematics Setup Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics 1 — Unit 01* #h(1fr) *Kinematics (1D & 2D Motion)*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 01 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 01 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS 1 MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 28pt, fill: primary-navy, hyphenate: false)[
  UNIT 01: KINEMATICS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Motion Graphs, Constant-Acceleration Equations, Projectiles & Relative Motion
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[10–15%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Foundation for Forces, Energy, Momentum & Rotation]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[AP Style] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Qualitative + Quantitative] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Paragraph-length justifications + Experimental Design]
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
  UNIT 01 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Kinematics Setup Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing missing-variable kinematic equations and decoding AP Physics 1 phrasing.],
  [*Pages 4–5*], [*Section 1 — Graphical Kinematics (`x-t`, `v-t`, `a-t`) & Free Fall:* Slope/area relationships, speeding up vs. slowing down, and multi-stage motion.],
  [*Pages 6–7*], [*Section 2 — 2D Projectile Motion & Vector Decomposition:* Horizontal vs. parabolic launches, trajectory symmetry, and landing-speed synthesis.],
  [*Pages 8–9*], [*Section 3 — Relative Motion, Experimental Design & Top 7 Score Killers:* Reference frames, photogate/motion-sensor lab design, and sign-error traps.],
  [*Pages 10–14*], [*4 Timed AP Physics 1 Free-Response Questions & Official-Style Rubrics:* 60 points including Qualitative/Quantitative Translation & Paragraph Response.]
)

#v(1fr)
#callout(
  "The Golden Rule of 2D Projectiles: Time (t) Is the ONLY Bridge Between X and Y!",
  [
    Horizontal motion ($a_x = 0$) and vertical motion ($a_y = -g = -9.8 "m/s"^2$) are *100% independent* except for the shared flight time $t$:
    - *Horizontal ($x$-axis):* Constant velocity $v_x = v_0 cos theta = "constant"$, so $Delta x = v_(x 0) t$.
    - *Vertical ($y$-axis):* Constant downward acceleration $a_y = -g$, so $v_y = v_(y 0) - g t$ and $Delta y = v_(y 0) t - 1/2 g t^2$.
    - *Never* plug $v_0$ directly into a vertical equation or $g$ into a horizontal equation!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER KINEMATICS SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master 1D & 2D Kinematics Setup Decision Matrix", "How to select the exact missing-variable equation or graphical rule in 10 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Given / Missing Variable],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Best Equation / Rule],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Formula & Execution Shortcut],
  ),

  [*Missing Displacement $Delta x$* (Given $v_0, v, a, t$)],
  [Velocity-Time Equation],
  [$v = v_0 + a t$ (derived directly from constant-acceleration slope $a = (v - v_0) / t$).],

  [*Missing Final Velocity $v$* (Given $v_0, a, t, Delta x$)],
  [Position-Time Equation],
  [$Delta x = v_0 t + 1/2 a t^2$ (area of rectangle $v_0 t$ plus triangle $1/2 (a t) t$ under $v$-$t$ graph!).],

  [*Missing Time $t$* (Given $v_0, v, a, Delta x$)],
  [Timeless Velocity-Squared],
  [$v^2 = v_0^2 + 2 a Delta x$ (essential for stopping distances and max projectile height where $v_y = 0$!).],

  [*Missing Acceleration $a$* (Given $v_0, v, t, Delta x$)],
  [Average Velocity Trapezoid],
  [$Delta x = 1/2 (v_0 + v) t$ (valid *only* when acceleration $a$ is constant!).],

  [*Position-Time ($x$-$t$) Graph*],
  [Slope & Concavity],
  [Slope $= v$ (instantaneous velocity); curve opening up ($smile$) means $a > 0$; opening down ($frown$) means $a < 0$.],

  [*Velocity-Time ($v$-$t$) Graph*],
  [Slope & Signed Area],
  [Slope $= a$; signed area between curve and $t$-axis $= Delta x$ (displacement); total $|"area"| = "distance"$.]
)

#v(8pt)

#callout(
  "Why AP Physics 1 Loves Symbolic Derivation Before Plugging In Numbers",
  [
    On AP Physics 1 Free-Response Questions, 70%+ of the points are awarded for *symbolic algebraic expressions* (e.g., deriving $Delta x = v_0 sqrt(2 H / g)$ in terms of $v_0, H$, and physical constants $g$) and *prop reasoning* (e.g., *"If $H$ is quadrupled, how does range $Delta x$ change?"*). Always keep symbols until the very last step!
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 AP Physics 1 Hidden-Clue Word-Problem Translations", "Decode College Board kinematics, free-fall, projectile, and graph phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Physics 1 Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Physical & Mathematical Translation],
  ),

  [*"Starts from rest"*], [Initial velocity $v_0 = 0$ (simplifies $Delta x = 1/2 a t^2$ and $v^2 = 2 a Delta x$).],

  [*"Comes to a stop / comes to rest"*], [Final velocity $v = 0$ (use $0 = v_0^2 + 2 a Delta x$ to find stopping distance $Delta x = -v_0^2 / (2 a)$).],

  [*"Dropped from height $H$"*], [Initial velocity $v_(y 0) = 0$ and vertical displacement $Delta y = -H$ (taking upward as $+y$).],

  [*"Launched horizontally with speed $v_0$"*], [Launch angle $theta = 0^degree$: $v_(x 0) = v_0$ and *initial vertical velocity $v_(y 0) = 0$*!],

  [*"At the highest point (apex) of a projectile's path"*], [Vertical velocity $v_y = 0$, while horizontal velocity is still $v_x = v_0 cos theta$ and $a_y = -g != 0$!],

  [*"Lands at the same vertical height from which it was launched"*], [Vertical displacement $Delta y = 0$, symmetric flight time $t_"total" = (2 v_0 sin theta) / g$, and $v_(y,"final") = -v_(y 0)$.],

  [*"Object is speeding up"*], [Velocity $v$ and acceleration $a$ point in the *same direction* (both $+$ or both $-$).],

  [*"Object is slowing down"*], [Velocity $v$ and acceleration $a$ point in *opposite directions* (one $+$ and one $-$).],

  [*"Object reverses direction"*], [Velocity $v(t)$ crosses $0$ and *changes sign* (from $+$ to $-$ or $-$ to $+$).],

  [*"Average speed vs. average velocity on $[t_1, t_2]$"*], [$"Avg speed" = ("Total distance") / Delta t$; $"Avg velocity" = (Delta x) / Delta t = (x(t_2) - x(t_1)) / (t_2 - t_1)$.]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: GRAPHICAL KINEMATICS (x-t, v-t, a-t)
// ============================================================================
#section-banner("SECTION 1 • PART A", "Graphical Kinematics: Slopes, Signed Areas & Motion Translation", "Translating between position-time, velocity-time, and acceleration-time graphs.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Moving Down the Graph Chain (Slopes)]
        #v(3pt)
        - *Slope of $x$-$t$ graph* $= v(t)$ (instantaneous velocity).
        - *Slope of $v$-$t$ graph* $= a(t)$ (instantaneous acceleration).
        - *Curved $x$-$t$ graph* means non-zero acceleration; *straight $v$-$t$ line* means constant acceleration.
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Moving Up the Graph Chain (Areas)]
        #v(3pt)
        - *Signed Area under $a$-$t$ graph* $= Delta v = v(t_2) - v(t_1)$.
        - *Signed Area under $v$-$t$ graph* $= Delta x = x(t_2) - x(t_1)$.
        - *Unsigned Area $|"Area"|$ under $v$-$t$* $=$ total distance traveled.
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Multi-Stage Velocity-Time ($v$-$t$) Graph Analysis]
    #v(3pt)
    *Problem:* A cart starts at $x(0) = 4.0 "m"$ and moves along a straight track with a piecewise-linear velocity-time graph connecting $(0, 0)$, $(2, 6)$, $(5, 6)$, $(8, 0)$, and $(10, -4)$ (where $v$ is in $"m/s"$ and $t$ is in $"s"$).
    - *(a)* Find the acceleration of the cart on each segment and identify when the cart is speeding up vs. slowing down.
    - *(b)* Find the cart's final position $x(10)$ and total distance traveled during $0 <= t <= 10 "s"$.
    #v(3pt)
    *Step-by-Step First-Principles Solution:*
    - *(a) Segment Accelerations & Speed Sign Analysis:*
      - $[0, 2] "s"$: $a = (6 - 0)/(2 - 0) = +3.0 "m/s"^2$ ($v > 0, a > 0 arrow.r$ *speeding up*).
      - $[2, 5] "s"$: $a = (6 - 6)/(5 - 2) = 0 "m/s"^2$ (constant velocity $6.0 "m/s"$).
      - $[5, 8] "s"$: $a = (0 - 6)/(8 - 5) = -2.0 "m/s"^2$ ($v > 0, a < 0 arrow.r$ *slowing down* to rest at $t = 8 "s"$).
      - $[8, 10] "s"$: $a = (-4 - 0)/(10 - 8) = -2.0 "m/s"^2$ ($v < 0, a < 0 arrow.r$ *speeding up* in the negative direction!).
    - *(b) Signed Displacement vs. Total Distance via Geometric Areas:*
      - Positive trapezoid area on $[0, 8] "s"$: $A_1 = 1/2 (8 + 3)(6) = +33.0 "m"$.
      - Negative triangle area on $[8, 10] "s"$: $A_2 = 1/2 (2)(-4) = -4.0 "m"$.
      - Net displacement $Delta x = 33.0 - 4.0 = +29.0 "m" arrow.r.double x(10) = 4.0 + 29.0 = boxed(33.0 "m")$.
      - Total distance traveled $= |A_1| + |A_2| = 33.0 + 4.0 = boxed(37.0 "m")$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: VERTICAL FREE FALL & TWO-OBJECT CATCH-UP
// ============================================================================
#section-banner("SECTION 1 • PART B", "Vertical Free Fall & Two-Object Catch-Up Kinematics", "Setting up consistent coordinate axes and solving simultaneous position equations.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Stone Thrown Upward From a Cliff Edge (Upward $= +y$, $g = 10 "m/s"^2$)]
    #v(3pt)
    *Problem:* A student stands on the edge of a $45 "m"$ tall cliff and throws a stone straight upward with initial speed $v_0 = 20 "m/s"$. Using $g = 10 "m/s"^2$ and taking upward as the positive $y$-direction with $y_0 = 0$ at the cliff edge:
    - *(a)* Find the maximum height above the ground reached by the stone.
    - *(b)* Find the total time elapsed until the stone strikes the ground at $y = -45 "m"$, and its impact speed.
    #v(3pt)
    *Step-by-Step Solution:*
    - *(a) Maximum Height Above Cliff ($v_y = 0$ at apex):*
      $ v_y^2 = v_0^2 - 2 g Delta y_"up" arrow.r.double 0 = (20)^2 - 2(10) Delta y_"up" arrow.r.double Delta y_"up" = 400 / 20 = 20 "m" $
      - Height above ground $= 45 "m" + 20 "m" = boxed(65 "m")$.
    - *(b) Total Flight Time & Impact Velocity ($y(t) = -45 "m"$):*
      $ y(t) = v_0 t - 1/2 g t^2 arrow.r.double -45 = 20 t - 5 t^2 arrow.r.double 5 t^2 - 20 t - 45 = 0 arrow.r.double t^2 - 4 t - 9 = 0 $
      - By quadratic formula ($t > 0$): $t = (4 + sqrt(16 + 36)) / 2 = 2 + sqrt(13) approx boxed(5.61 "s")$.
      - Impact velocity: $v_y = 20 - 10(2 + sqrt(13)) = -10 sqrt(13) "m/s" arrow.r.double "Impact speed" = boxed(10 sqrt(13) "m/s" approx 36.1 "m/s")$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: 2D PROJECTILE MOTION & VECTOR DECOMPOSITION
// ============================================================================
#section-banner("SECTION 2 • PART A", "2D Projectile Motion: Horizontal vs. Angled Launches", "Separating x and y components, solving shared flight time t, and computing impact speed.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Horizontal ($x$) Equations ($a_x = 0$)]
        #v(3pt)
        - *Initial component:* $v_(x 0) = v_0 cos theta$
        - *Velocity at any $t$:* $v_x(t) = v_0 cos theta$ (constant!)
        - *Horizontal range:* $Delta x = (v_0 cos theta) t$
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Vertical ($y$) Equations ($a_y = -g$)]
        #v(3pt)
        - *Initial component:* $v_(y 0) = v_0 sin theta$
        - *Velocity at any $t$:* $v_y(t) = v_0 sin theta - g t$
        - *Vertical position:* $Delta y = (v_0 sin theta) t - 1/2 g t^2$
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Horizontal Cliff Launch vs. Angled Ground Launch]
    #v(3pt)
    *Part A (Horizontal Launch From Cliff):* A ball rolls off a horizontal table of height $H$ with horizontal speed $v_0$. Derive symbolic expressions for: *(i)* time to reach the floor, *(ii)* horizontal landing distance $R$, and *(iii)* total impact speed $v_"impact"$ just before hitting the floor.
    - *(i) Vertical fall ($v_(y 0) = 0, Delta y = -H$):*
      $ -H = 0 - 1/2 g t^2 arrow.r.double t^2 = (2 H) / g arrow.r.double boxed(t = sqrt((2 H) / g)) $
    - *(ii) Horizontal range ($Delta x = v_(x 0) t$):*
      $ R = v_0 t = boxed(v_0 sqrt((2 H) / g)) $
    - *(iii) Total impact speed (Pythagorean combination of $v_x$ and $v_y$!):*
      - Since $v_x = v_0$ and $v_y^2 = 0 + 2 g H = 2 g H$:
        $ v_"impact" = sqrt(v_x^2 + v_y^2) = boxed(sqrt(v_0^2 + 2 g H)) $
    #v(4pt)
    *Part B (Proportional Reasoning — #1 AP Physics 1 MCQ & FRQ Skill):* If the table height $H$ is *quadrupled* ($4 H$) while launch speed $v_0$ stays constant, how does the horizontal range $R$ change?
    - Since $R prop sqrt(H)$, replacing $H arrow.r 4 H$ multiplies $R$ by $sqrt(4) = boxed(2)$ (*range doubles*).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: SYMMETRIC LEVEL-GROUND TRAJECTORY PROOFS
// ============================================================================
#section-banner("SECTION 2 • PART B", "Symmetric Level-Ground Projectiles & Complementary Angles", "Deriving time of flight, peak height, and maximum range on flat ground.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Level-Ground Launch Derivations ($Delta y = 0$)]
    #v(3pt)
    *Problem:* A soccer ball is kicked from level ground with initial speed $v_0$ at angle $theta$ above the horizontal. Derive symbolic expressions in terms of $v_0, theta$, and $g$ for: *(a)* total flight time $T$, *(b)* maximum height $H_"max"$, and *(c)* horizontal range $R$.
    #v(3pt)
    *Step-by-Step First-Principles Derivations:*
    - *(a) Total Flight Time ($Delta y = 0$ at $t = T > 0$):*
      $ 0 = (v_0 sin theta) T - 1/2 g T^2 = T (v_0 sin theta - 1/2 g T) arrow.r.double boxed(T = (2 v_0 sin theta) / g) $
    - *(b) Maximum Height ($v_y = 0$ at apex):*
      $ 0 = (v_0 sin theta)^2 - 2 g H_"max" arrow.r.double boxed(H_"max" = (v_0^2 sin^2 theta) / (2 g)) $
    - *(c) Horizontal Range ($R = v_x T$ using $2 sin theta cos theta = sin(2 theta)$):*
      $ R = (v_0 cos theta) ((2 v_0 sin theta) / g) = boxed((v_0^2 sin(2 theta)) / g) $
      - *Key AP Takeaways:* Maximum range on level ground occurs at $theta = 45^degree$ ($sin 90^degree = 1$), and complementary angles ($30^degree$ and $60^degree$) produce *identical* horizontal ranges!
  ]
)

#pagebreak()
// ============================================================================
// PAGE 8: SECTION 3 — RELATIVE MOTION & EXPERIMENTAL DESIGN LAB PROTOCOL
// ============================================================================
#section-banner("SECTION 3 • RELATIVE MOTION & LABS", "Relative Velocity Frames & Experimental Design Protocol", "Adding reference-frame vectors and designing linearized kinematics experiments for AP FRQs.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Relative Velocity Chain Rule]
        #v(3pt)
        $ arrow(v)_(A / C) = arrow(v)_(A / B) + arrow(v)_(B / C) $
        - *Subscript Check:* Inner subscripts ($B$ and $B$) cancel cleanly, leaving outer subscripts $A / C$!
        - *Reverse Frame:* $arrow(v)_(B / A) = -arrow(v)_(A / B)$.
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. AP Experimental Design Linearization]
        #v(3pt)
        - To find $g$ from $H = 1/2 g t^2$: plot *$H$ vs. $t^2$* so slope $= 1/2 g arrow.r.double g = 2 dot "slope"$.
        - Always name the *measuring instrument* (meterstick, photogate, stopwatch) and *reduce random error* via multiple trials.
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Boat Crossing a River & Dropped-Ball Reference Frames]
    #v(3pt)
    *Part A (2D River Crossing):* A boat can travel at $v_(B / W) = 5.0 "m/s"$ in still water. It heads straight north across a $60 "m"$ wide river flowing east at $v_(W / G) = 3.0 "m/s"$.
    - *Crossing Time (Depends ONLY on north component $v_y = 5.0 "m/s"$!):*
      $ t_"cross" = (60 "m") / (5.0 "m/s") = boxed(12 "s") $
    - *Downstream Drift & Ground Speed:*
      $ Delta x_"east" = (3.0 "m/s")(12 "s") = boxed(36 "m"), quad v_(B / G) = sqrt(5.0^2 + 3.0^2) = boxed(sqrt(34) "m/s" approx 5.83 "m/s") $
    #v(4pt)
    *Part B (Reference Frame Insight):* A passenger inside a train moving at constant velocity $v_"train" = 25 "m/s"$ drops a ball from height $1.25 "m"$.
    - *Train Frame:* Ball falls straight down ($Delta x' = 0$) in $t = sqrt(2(1.25) / 10) = 0.50 "s"$.
    - *Ground Frame:* Ball follows a parabolic arc with $v_(x 0) = 25 "m/s"$, landing $25(0.50) = 12.5 "m"$ ahead—directly beneath the passenger's hand!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TOP 7 UNIT 01 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 AP Physics 1 Unit 01 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency kinematics, graph, and projectile errors before exam day.")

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
  [Saying acceleration $a = 0$ at the top of a vertical throw or projectile apex],
  [Velocity $v_y = 0$ instantaneously, but gravity still pulls downward at $a_y = -g$!],
  [Separate $v_y = 0$ (instantaneous stop) from $a_y = -g$ (constant throughout flight).],

  [*2*],
  [Claiming an object is "slowing down" whenever $a < 0$],
  [If $v < 0$ (moving left/down) and $a < 0$, the object is actually *speeding up*!],
  [Compare signs of $v$ and $a$: same sign = speeding up; opposite signs = slowing down.],

  [*3*],
  [Plugging total launch speed $v_0$ into vertical equations without $sin theta$],
  [Mixes horizontal and vertical components into a single 1D formula.],
  [Draw a right triangle immediately: $v_(x 0) = v_0 cos theta$ and $v_(y 0) = v_0 sin theta$.],

  [*4*],
  [Forgetting $v_(y 0) = 0$ on a horizontal launch ($v_0$ completely horizontal)],
  [Plugging $v_0$ into $v_(y 0)$ creates an artificial vertical throw.],
  [Write $v_(x 0) = v_0$ and $v_(y 0) = 0$ at the top of every horizontal-launch problem.],

  [*5*],
  [Reporting only $v_y$ as the impact speed of a projectile instead of $sqrt(v_x^2 + v_y^2)$],
  [A projectile still has horizontal velocity $v_x = v_(x 0)$ when it hits the ground.],
  [Always combine both components via Pythagorean theorem: $v = sqrt(v_x^2 + v_y^2)$.],

  [*6*],
  [Confusing $x$-$t$ graph slope with $v$-$t$ graph slope],
  [Slope of $x$-$t$ is velocity $v$; slope of $v$-$t$ is acceleration $a$.],
  [Check the vertical axis label first before taking a slope or area.],

  [*7*],
  [Using constant-acceleration equations when acceleration $a(t)$ is changing],
  [The four kinematic equations assume constant slope on a $v$-$t$ graph.],
  [When $a$ varies, use $v$-$t$ area/slope geometry rather than $Delta x = v_0 t + 1/2 a t^2$.]
)

#pagebreak()
// ============================================================================
// PAGE 10: TIMED AP PHYSICS 1 FRQ 1 (QUALITATIVE / QUANTITATIVE PROJECTILES)
// ============================================================================
#section-banner("UNIT 01 • FRQ 1", "Qualitative/Quantitative Translation: Horizontal Cliff Launch", "Suggested Time: 15 Minutes • 15 Points • AP Physics 1 Symbolic & Proportional Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Two identical spheres, Sphere A and Sphere B, are launched horizontally from the edge of a cliff of height $H$ above flat ground. Sphere A is launched with horizontal speed $v_0$, and Sphere B is launched simultaneously with horizontal speed $2 v_0$. Air resistance is negligible.

    - *(a)* *(4 pts)* Derive symbolic expressions in terms of $H, v_0$, and physical constants ($g$) for the time $t_A$ it takes Sphere A to hit the ground and its horizontal landing distance $x_A$.
    - *(b)* *(4 pts)* Determine the ratio $t_B / t_A$ of the flight times and the ratio $x_B / x_A$ of the horizontal landing distances. Justify both ratios physically.
    - *(c)* *(4 pts)* Derive a symbolic expression for the landing speed $v_"B,land"$ of Sphere B just before impact, and determine whether $v_"B,land"$ is equal to, greater than, or less than $2 v_"A,land"$.
    - *(d)* *(3 pts)* Suppose instead that Sphere A is launched from height $H$ with speed $v_0$, and Sphere C is launched horizontally from height $4 H$ with speed $v_0$. Find the ratio $x_C / x_A$ of their horizontal ranges.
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
// PAGE 11: TIMED AP PHYSICS 1 FRQ 2 (MULTI-STAGE MOTION & CATCH-UP KINEMATICS)
// ============================================================================
#section-banner("UNIT 01 • FRQ 2", "Multi-Stage Velocity-Time Graph & Two-Car Catch-Up Problem", "Suggested Time: 15 Minutes • 15 Points • Graphical Area & Algebraic Systems")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Car A starts from rest at $x = 0$ at $t = 0$ and accelerates uniformly at $a_A = 4.0 "m/s"^2$ for $5.0 "s"$, then travels at constant velocity thereafter. Car B passes $x = 0$ at $t = 0$ traveling in the same direction at a constant speed of $v_B = 15 "m/s"$.

    - *(a)* *(4 pts)* Calculate the speed of Car A at $t = 5.0 "s"$ and its position $x_A(5.0)$ at $t = 5.0 "s"$. Which car is ahead at $t = 5.0 "s"$?
    - *(b)* *(4 pts)* Determine the exact time $t > 5.0 "s"$ at which Car A catches up to Car B, and find the common position $x$ where they meet.
    - *(c)* *(4 pts)* Sketch or describe the velocity-time ($v$-$t$) graphs for both Car A and Car B on $0 <= t <= 10 "s"$, explaining how the intersection of the two curves differs from the catch-up time in part (b).
    - *(d)* *(3 pts)* Calculate the average velocity of Car A during the entire interval $0 <= t <= 10 "s"$.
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
// PAGE 12: TIMED AP PHYSICS 1 FRQ 3 (EXPERIMENTAL DESIGN — MEASURING g)
// ============================================================================
#section-banner("UNIT 01 • FRQ 3", "Experimental Design: Measuring Free-Fall Acceleration g", "Suggested Time: 15 Minutes • 15 Points • AP Physics 1 Lab Procedure & Linearization")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* You are given a small steel sphere, a meterstick, a digital stopwatch (or photogate timer), and a clamp stand, and are asked to experimentally determine the local acceleration due to gravity $g$ using free-fall kinematics.

    - *(a)* *(4 pts)* List the specific quantities you will measure, the equipment used to measure each quantity, and a step-by-step experimental procedure that reduces random measurement uncertainty.
    - *(b)* *(4 pts)* State which two quantities should be plotted on the vertical and horizontal axes to produce a linear graph whose slope can be used to find $g$, and write the algebraic relationship between $g$ and the graph's slope.
    - *(c)* *(4 pts)* Suppose a student drops the sphere from rest at heights $H = 0.45 "m", 0.80 "m", 1.25 "m", 1.80 "m"$ and measures fall times $t = 0.30 "s", 0.40 "s", 0.50 "s", 0.60 "s"$. Compute the experimental value of $g$ from the linearized slope.
    - *(d)* *(3 pts)* If a student accidentally gives the sphere a small *downward* push instead of releasing it from rest ($v_(y 0) > 0$), explain whether the calculated value of $g$ from $2 H / t^2$ would be too high, too low, or unchanged.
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
// PAGE 13: TIMED AP PHYSICS 1 FRQ 4 (PARAGRAPH-LENGTH RESPONSE — TRAJECTORIES)
// ============================================================================
#section-banner("UNIT 01 • FRQ 4", "Paragraph-Length Response: Angled Projectile Symmetry & Apex Physics", "Suggested Time: 15 Minutes • 15 Points • AP Physics 1 Paragraph Justification Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A projectile is launched from level ground with initial speed $v_0 = 30 "m/s"$ at an angle of $theta = 30^degree$ above the horizontal. Using $g = 10 "m/s"^2$ and neglecting air resistance:

    - *(a)* *(4 pts)* Calculate the initial horizontal velocity $v_(x 0)$, initial vertical velocity $v_(y 0)$, maximum height $H_"max"$, and total horizontal range $R$.
    - *(b)* *(4 pts)* Find the speed and direction (angle below horizontal) of the projectile at $t = 2.5 "s"$.
    - *(c)* *(4 pts)* *Paragraph-Length Response:* In a clear, coherent, paragraph-length response that may also contain equations and drawings, explain why a second identical projectile launched at $theta = 60^degree$ with the same speed $v_0 = 30 "m/s"$ reaches a *greater* maximum height yet lands at the *exact same* horizontal range $R$ on level ground.
    - *(d)* *(3 pts)* Compare the acceleration vector of the projectile at $t = 0.5 "s"$ (rising), at the apex ($t = 1.5 "s"$), and at $t = 2.5 "s"$ (falling).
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
      STUDENT CALCULATION & PARAGRAPH WORKSPACE — FRQ 4
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "AP Physics 1 Unit 01 Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Vertical fall $H = 1/2 g t_A^2 arrow.r.double boxed(t_A = sqrt((2 H) / g))$ *(2 pts)*; horizontal range $x_A = v_0 t_A = boxed(v_0 sqrt((2 H) / g))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Both spheres have $v_(y 0) = 0$ and fall height $H$ with acceleration $g$, so $t_B = t_A arrow.r.double boxed(t_B / t_A = 1)$ *(2 pts)*. Since $x_B = (2 v_0) t_B = 2 x_A$, $boxed(x_B / x_A = 2)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $v_"B,land" = sqrt((2 v_0)^2 + 2 g H) = boxed(sqrt(4 v_0^2 + 2 g H))$ *(2 pts)*. Since $sqrt(4 v_0^2 + 2 g H) < sqrt(4 v_0^2 + 8 g H) = 2 sqrt(v_0^2 + 2 g H) = 2 v_"A,land"$, $v_"B,land"$ is *less than* $2 v_"A,land"$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Since $x = v_0 sqrt((2 H) / g) prop sqrt(H)$, quadrupling $H arrow.r 4 H$ gives $boxed(x_C / x_A = sqrt(4) = 2)$ *(3 pts)*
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
    - $v_A(5) = 0 + 4.0(5.0) = boxed(20 "m/s")$; $x_A(5) = 1/2(4.0)(5.0)^2 = boxed(50 "m")$ *(2 pts)*. Car B is at $x_B(5) = 15(5.0) = 75 "m"$, so *Car B is ahead* by $25 "m"$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - For $t > 5$: $x_A(t) = 50 + 20(t - 5)$ and $x_B(t) = 15 t$. Set equal: $50 + 20 t - 100 = 15 t arrow.r.double 5 t = 50 arrow.r.double boxed(t = 10 "s")$ at $boxed(x = 150 "m")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $v$-$t$ curves intersect at $t = 3.75 "s"$ ($4 t = 15$), which is merely when both cars have the *same instantaneous speed*—Car A does not catch Car B until their *areas* under $v$-$t$ match at $t = 10 "s"$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $v_"avg" = (x_A(10) - x_A(0)) / 10 = (150 - 0) / 10 = boxed(15 "m/s")$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 15: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 02
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "AP Physics 1 Unit 01 Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Measure drop height $H$ with a *meterstick* and fall time $t$ with a *photogate/stopwatch* across at least 4–5 distinct heights, recording 3+ trials per height to average out reaction-time uncertainty *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Plot *$H$ (vertical) vs. $t^2$ (horizontal)* (or $2 H$ vs. $t^2$) *(2 pts)*. Since $H = (1/2 g) t^2$, the slope equals $1/2 g$, so $boxed(g = 2 dot "slope")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Values of $t^2$ are $0.09, 0.16, 0.25, 0.36 "s"^2$: $"slope" = (1.80 - 0.45) / (0.36 - 0.09) = 1.35 / 0.27 = 5.0 "m/s"^2 arrow.r.double boxed(g = 2(5.0) = 10.0 "m/s"^2)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - *Too high:* A downward initial push ($v_(y 0) > 0$) makes the sphere cover height $H$ in a *smaller* fall time $t$, which makes $2 H / t^2$ artificially larger than true $g$ *(3 pts)*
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
    - $v_(x 0) = 30 cos 30^degree = boxed(15 sqrt(3) "m/s" approx 26.0 "m/s")$; $v_(y 0) = 30 sin 30^degree = boxed(15 "m/s")$ *(2 pts)*; $H_"max" = 15^2 / (2(10)) = boxed(11.25 "m")$; $t_"tot" = 3.0 "s" arrow.r.double R = boxed(45 sqrt(3) "m" approx 77.9 "m")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - At $t = 2.5 "s"$, $v_x = 15 sqrt(3) "m/s"$ and $v_y = 15 - 10(2.5) = -10 "m/s"$: $v = sqrt(675 + 100) = boxed(sqrt(775) "m/s" approx 27.8 "m/s")$ at $theta = arctan(10 / (15 sqrt(3))) approx boxed(21.0^degree "below horizontal")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Launching at $60^degree$ gives a larger vertical component $v_(y 0) = v_0 sin 60^degree > v_0 sin 30^degree$, which increases both maximum height ($H_"max" prop v_(y 0)^2$) and total flight time ($T = 2 v_(y 0) / g$). However, $60^degree$ also gives a proply smaller horizontal velocity $v_(x 0) = v_0 cos 60^degree$, and because $R = v_(x 0) T = (v_0^2 sin(2 theta)) / g$ with $sin(120^degree) = sin(60^degree)$, the longer air time exactly compensates for the slower horizontal speed, yielding the identical range $R$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - At all three instants ($0.5 "s", 1.5 "s", 2.5 "s"$), the acceleration vector is *constant*: $boxed(arrow(a) = 10 "m/s"^2 "straight downward")$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 01 Complete (60 Rubric Points) • Bridge to Unit 02: Force & Translational Dynamics",
  [
    In Unit 01, you described *how* objects move. In *Unit 02: Force & Translational Dynamics*, we uncover *why* objects accelerate — mastering *Free-Body Diagrams (FBDs)*, *Newton's 1st, 2nd & 3rd Laws*, *Inclined Planes & Pulley Systems*, *Static/Kinetic Friction*, *Universal Gravitation*, and *Uniform Circular Motion*!
  ]
)
