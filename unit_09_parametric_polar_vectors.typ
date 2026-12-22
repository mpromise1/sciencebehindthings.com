// ============================================================================
// AP CALCULUS BC — UNIT 09 MASTERY VAULT (BC EXCLUSIVE)
// Unit 09: Parametric Equations, Polar Coordinates & Vector-Valued Functions
// Chunk 1A (Pages 1–2): Cover Page & Master Parametric/Polar Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus BC — Unit 09 (BC Exclusive)* #h(1fr) *Parametric, Polar & Vector Calculus*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 09 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 09 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS BC EXCLUSIVE MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 26pt, fill: primary-navy, hyphenate: false)[
  UNIT 09: PARAMETRIC, POLAR & VECTOR CALCULUS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Parametric Tangents & d^2y/dx^2, 2D Vector Motion & Polar Areas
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[11–12%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP BC Exam Weight] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Guaranteed FRQ #2 on every AP Calculus BC exam]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[1/2 r^2 d theta] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Polar Sector Area] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Angular wedge slicing — never rectangular dx]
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
  UNIT 09 CONTENT ROADMAP & COLLEGE BOARD BC CED ALIGNMENT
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
  [*Pages 2–3*], [*Parametric, Polar & Vector Decision Matrix + 10-Phrase Decoder:* Selecting slope, second derivative, speed, arc length, and polar sector integrals.],
  [*Pages 4–5*], [*Section 1 — Parametric Calculus (`x(t), y(t)`):* First derivative `dy/dx`, second derivative `(d/dt(dy/dx)) / (dx/dt)`, horizontal/vertical tangents, & arc length.],
  [*Pages 6–7*], [*Section 2 — Vector-Valued Functions & 2D Planar Motion:* Velocity/acceleration vectors, speed `|v(t)|`, total distance, and component-wise FTC accumulation.],
  [*Pages 8–9*], [*Section 3 — Polar Coordinates, Polar Slopes & Polar Area + Top 7 Score Killers:* Converting `x = r cos theta, y = r sin theta` and nested polar area regions.],
  [*Pages 10–14*], [*4 Timed AP BC Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level parametric, vector motion, and polar area FRQ practice + keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of Parametric Second Derivatives: Divide by dx/dt a SECOND Time!",
  [
    The #1 BC Calculus trap is computing $(d^2 y)/(d x^2)$ as $(y''(t)) / (x''(t))$ — which is completely false! Because $(d y)/(d x)$ is still a function of parameter $t$, applying the Chain Rule wrt $x$ requires dividing by $(d x)/(d t)$ again:
    $ (d^2 y)/(d x^2) = (d / (d t) [(d y)/(d x)]) / ((d x)/(d t)) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER PARAMETRIC, POLAR & VECTOR SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Parametric, Polar & Vector Setup Decision Matrix", "How to select the exact derivative, speed, arc length, or polar sector integral in 15 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Curve / Motion Type],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Target Quantity],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Formula & Execution Rule],
  ),

  [*Parametric Curve* $(x(t), y(t))$],
  [Tangent Slope $(d y)/(d x)$],
  [$(d y)/(d x) = ((d y)/(d t)) / ((d x)/(d t))$ (horizontal tangent when $y'(t) = 0, x'(t) != 0$; vertical when $x'(t) = 0, y'(t) != 0$).],

  [*Parametric Concavity*],
  [Second Derivative $(d^2 y)/(d x^2)$],
  [$(d^2 y)/(d x^2) = ((d / (d t))(d y / d x)) / ((d x)/(d t))$ (differentiate slope wrt $t$, then divide by $x'(t)$!).],

  [*2D Vector Motion* $arrow(r)(t) = chevron.l x(t), y(t) chevron.r$],
  [Velocity, Speed & Acceleration],
  [$arrow(v)(t) = chevron.l x'(t), y'(t) chevron.r$, $"speed" = ||arrow(v)(t)|| = sqrt([x'(t)]^2 + [y'(t)]^2)$, $arrow(a)(t) = chevron.l x''(t), y''(t) chevron.r$.],

  [*Parametric / Vector Path Length*],
  [Total Distance / Arc Length],
  [$L = integral_(t_1)^(t_2) sqrt([x'(t)]^2 + [y'(t)]^2) d t$ (identical formula for parametric arc length and 2D particle distance!).],

  [*Polar Curve* $r = f(theta)$],
  [Cartesian Slope $(d y)/(d x)$],
  [Parametrize $x = r(theta) cos theta$, $y = r(theta) sin theta$, then compute $(d y)/(d x) = ((d y)/(d theta)) / ((d x)/(d theta))$ via Product Rule.],

  [*Polar Region Area*],
  [Single or Nested Polar Area],
  [Single curve: $A = 1/2 integral_alpha^beta [r(theta)]^2 d theta$; between outer $R(theta)$ and inner $r(theta)$: $A = 1/2 integral_alpha^beta ([R(theta)]^2 - [r(theta)]^2) d theta$.]
)

#v(8pt)

#callout(
  "How to Find Polar Intersection Limits (alpha and beta) Without Missing Shared Points",
  [
    To find where two polar curves $r_1(theta)$ and $r_2(theta)$ intersect:
    1. Solve $r_1(theta) = r_2(theta)$ algebraically for $theta$.
    2. Always check whether *both curves pass through the pole ($r = 0$)* at *different* angles $theta_1 != theta_2$ (for example, $r = 1 + cos theta$ hits the pole at $theta = pi$, while $r = 1 - cos theta$ hits the pole at $theta = 0$)!
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 09 Hidden-Clue Word-Problem Translations", "Decode College Board BC parametric, vector motion, and polar coordinate phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP BC Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Particle is moving to the left / right at time $t$"*], [Horizontal velocity sign: $(d x)/(d t) < 0$ (left) or $(d x)/(d t) > 0$ (right).],

  [*"Particle is moving upward / downward at time $t$"*], [Vertical velocity sign: $(d y)/(d t) > 0$ (upward) or $(d y)/(d t) < 0$ (downward).],

  [*"Particle is at rest at time $t$"*], [*Both* velocity components vanish simultaneously: $(d x)/(d t) = 0$ AND $(d y)/(d t) = 0$.],

  [*"Tangent line to parametric curve is horizontal"*], [$(d y)/(d t) = 0$ while $(d x)/(d t) != 0$ (if both $= 0$, use L'Hopital on $y'(t) / x'(t)$!).],

  [*"Tangent line to parametric curve is vertical"*], [$(d x)/(d t) = 0$ while $(d y)/(d t) != 0$.],

  [*"Concavity of parametric curve at $t = t_0$"*], [Evaluate $(d^2 y)/(d x^2) = ((d / (d t))(d y / d x)) / ((d x)/(d t))$ at $t = t_0$ ($> 0$ concave up, $< 0$ concave down).],

  [*"Position vector $arrow(r)(t)$ at $t = b$ given $arrow(r)(a)$ and $arrow(v)(t)$"*], [Component-wise FTC: $x(b) = x(a) + integral_a^b x'(t) d t$ and $y(b) = y(a) + integral_a^b y'(t) d t$.],

  [*"Total distance traveled by 2D particle on $[a, b]$"*], [Integral of scalar speed: $integral_a^b sqrt([x'(t)]^2 + [y'(t)]^2) d t$.],

  [*"Rate at which distance from origin $r$ is changing on polar curve"*], [Simply $(d r)/(d t) = (d r)/(d theta) (d theta)/(d t)$ (NOT $(d y)/(d x)$!).],

  [*"Area inside $r_1(theta)$ and outside $r_2(theta)$"*], [Subtract inner sector from outer sector: $A = 1/2 integral_alpha^beta ([r_1(theta)]^2 - [r_2(theta)]^2) d theta$.]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PARAMETRIC DERIVATIVES, CONCAVITY & ARC LENGTH
// ============================================================================
#section-banner("SECTION 1 • PARAMETRIC CALCULUS", "Parametric Tangents, Second Derivatives & Arc Length", "Computing dy/dx, avoiding the d^2y/dx^2 chain trap, and integrating parametric path length.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Parametric Tangent Slope, Second Derivative $(d^2 y)/(d x^2)$ & Arc Length]
    #v(3pt)
    *Problem:* A curve is defined parametrically by $x(t) = t^2 - 4 t$ and $y(t) = t^3 - 3 t$ for all real $t$.
    - *(a)* Find $(d y)/(d x)$ in terms of $t$, and write the equation of the tangent line at $t = 1$.
    - *(b)* Find all points $(x, y)$ where the tangent line is horizontal or vertical.
    - *(c)* Derive $(d^2 y)/(d x^2)$ in terms of $t$ and determine concavity at $t = 1$.
    - *(d)* Set up and evaluate the arc length of the curve $x(t) = 3 cos(2 t), y(t) = 3 sin(2 t)$ on $0 <= t <= pi / 2$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    - *(a) First Derivative & Tangent Line at $t = 1$:*
      $ (d y)/(d x) = ((d y)/(d t)) / ((d x)/(d t)) = boxed((3 t^2 - 3) / (2 t - 4)) $
      - At $t = 1$: point is $(x(1), y(1)) = (-3, -2)$, and slope is $m = (3 - 3) / (2 - 4) = 0 arrow.r.double boxed(y = -2)$.
    - *(b) Horizontal & Vertical Tangents:*
      - *Horizontal ($y'(t) = 0, x'(t) != 0$):* $3 t^2 - 3 = 0 arrow.r.double t = plus.minus 1$. At $t = 1$, $(-3, -2)$; at $t = -1$, $(5, 2)$.
      - *Vertical ($x'(t) = 0, y'(t) != 0$):* $2 t - 4 = 0 arrow.r.double t = 2$. Point: $(x(2), y(2)) = boxed((-4, 2))$.
    - *(c) Second Derivative $(d^2 y)/(d x^2)$ (Differentiate $(d y)/(d x)$ wrt $t$, then divide by $x'(t)$!):*
      $ d / (d t) [(3 t^2 - 3) / (2 t - 4)] = ((2 t - 4)(6 t) - (3 t^2 - 3)(2)) / (2 t - 4)^2 = (6 t^2 - 24 t + 6) / (2 t - 4)^2 $
      $ (d^2 y)/(d x^2) = ((6 t^2 - 24 t + 6) / (2 t - 4)^2) / (2 t - 4) = boxed((6 t^2 - 24 t + 6) / (2 t - 4)^3) $
      - At $t = 1$: $(d^2 y)/(d x^2) = (6 - 24 + 6) / (-2)^3 = (-12) / (-8) = +3 / 2 > 0$ (*concave up*).
    - *(d) Circular Arc Length ($x'(t) = -6 sin(2 t)$, $y'(t) = 6 cos(2 t)$):*
      $ L = integral_0^(pi / 2) sqrt(36 sin^2(2 t) + 36 cos^2(2 t)) d t = integral_0^(pi / 2) 6 d t = boxed(3 pi) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 5: SECTION 2 — VECTOR-VALUED FUNCTIONS & 2D PLANAR PARTICLE MOTION
// ============================================================================
#section-banner("SECTION 2 • VECTOR MOTION", "Vector-Valued Functions: Velocity, Speed, Acceleration & Position", "Mastering 2D planar particle motion, scalar speed vs. velocity vectors, and FTC recovery.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Component-Wise Vector Derivatives]
        #v(3pt)
        - *Position:* $arrow(r)(t) = chevron.l x(t), y(t) chevron.r$
        - *Velocity Vector:* $arrow(v)(t) = chevron.l x'(t), y'(t) chevron.r$
        - *Acceleration Vector:* $arrow(a)(t) = chevron.l x''(t), y''(t) chevron.r$
        - *Scalar Speed:* $"speed" = ||arrow(v)(t)|| = sqrt([x'(t)]^2 + [y'(t)]^2)$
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Component-Wise Vector Integrals]
        #v(3pt)
        - *Displacement Vector on $[a, b]$:*
          $ Delta arrow(r) = chevron.l integral_a^b x'(t) d t, integral_a^b y'(t) d t chevron.r $
        - *Position at $t = b$:*
          $ arrow(r)(b) = arrow(r)(a) + Delta arrow(r) $
        - *Total Distance:* $integral_a^b sqrt([x'(t)]^2 + [y'(t)]^2) d t$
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: 2D Planar Particle Motion, Speed & Position Recovery]
    #v(3pt)
    *Problem:* A particle moves in the $x y$-plane so that at any time $t >= 0$, its velocity vector is $arrow(v)(t) = chevron.l 3 t^2 - 3, 4 t chevron.r$. At time $t = 1$, the particle is at position $(2, 5)$.
    - *(a)* Find the acceleration vector $arrow(a)(2)$ and the speed of the particle at $t = 2$.
    - *(b)* Find the position vector $arrow(r)(t)$ for all $t >= 0$, and evaluate $arrow(r)(3)$.
    - *(c)* Set up, but do not evaluate, an integral expression for the total distance traveled by the particle on $[0, 3]$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    - *(a) Acceleration & Speed at $t = 2$:*
      - Differentiate each velocity component: $arrow(a)(t) = chevron.l 6 t, 4 chevron.r arrow.r.double boxed(arrow(a)(2) = chevron.l 12, 4 chevron.r)$.
      - Velocity at $t = 2$: $arrow(v)(2) = chevron.l 3(4) - 3, 4(2) chevron.r = chevron.l 9, 8 chevron.r$.
      - Scalar speed at $t = 2$: $"speed" = sqrt(9^2 + 8^2) = sqrt(81 + 64) = boxed(sqrt(145))$.
    - *(b) Position Recovery Using $arrow(r)(1) = chevron.l 2, 5 chevron.r$:*
      - Integrate $x'(t) = 3 t^2 - 3$: $x(t) = t^3 - 3 t + C_1$. Since $x(1) = 1 - 3 + C_1 = 2 arrow.r.double C_1 = 4$, so $x(t) = t^3 - 3 t + 4$.
      - Integrate $y'(t) = 4 t$: $y(t) = 2 t^2 + C_2$. Since $y(1) = 2 + C_2 = 5 arrow.r.double C_2 = 3$, so $y(t) = 2 t^2 + 3$.
      - Position vector: $boxed(arrow(r)(t) = chevron.l t^3 - 3 t + 4, 2 t^2 + 3 chevron.r)$, and at $t = 3$: $boxed(arrow(r)(3) = chevron.l 22, 21 chevron.r)$.
    - *(c) Total Distance Integral on $[0, 3]$:*
      $ "Total Distance" = boxed(integral_0^3 sqrt((3 t^2 - 3)^2 + (4 t)^2) d t) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 3 — POLAR COORDINATES, POLAR SLOPES & POLAR SECTOR AREA
// ============================================================================
#section-banner("SECTION 3 • POLAR CALCULUS", "Polar Tangent Slopes dy/dx & Polar Sector Area Integrals", "Converting r = f(theta) to Cartesian derivatives and integrating 1/2 r^2 d theta.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Polar Tangent Slope $(d y)/(d x)$]
        #v(3pt)
        With $x = r cos theta$ and $y = r sin theta$:
        $ (d y)/(d x) = ((d r)/(d theta) sin theta + r cos theta) / ((d r)/(d theta) cos theta - r sin theta) $
        - Never confuse $(d y)/(d x)$ with $(d r)/(d theta)$!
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Polar Area & Arc Length]
        #v(3pt)
        - *Single Curve:* $A = 1/2 integral_alpha^beta [r(theta)]^2 d theta$
        - *Between Two Curves:*
          $ A = 1/2 integral_alpha^beta ([R(theta)]^2 - [r(theta)]^2) d theta $
        - *Polar Arc Length:* $L = integral_alpha^beta sqrt(r^2 + ((d r)/(d theta))^2) d theta$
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Polar Tangent Slope & Area Inside a Circle and Outside a Cardioid]
    #v(3pt)
    *Problem:* Consider the circle $r_1 = 3 cos theta$ and the cardioid $r_2 = 1 + cos theta$ in Quadrant I ($0 <= theta <= pi / 2$).
    - *(a)* Find the intersection angle $theta$ in $(0, pi / 2)$.
    - *(b)* Find the Cartesian tangent slope $(d y)/(d x)$ to the cardioid $r_2 = 1 + cos theta$ at $theta = pi / 2$.
    - *(c)* Set up and evaluate the exact area inside the circle $r_1 = 3 cos theta$ and outside the cardioid $r_2 = 1 + cos theta$ for $0 <= theta <= pi / 3$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    - *(a) Intersection:* $3 cos theta = 1 + cos theta arrow.r.double 2 cos theta = 1 arrow.r.double cos theta = 1 / 2 arrow.r.double boxed(theta = pi / 3)$.
    - *(b) Polar Tangent Slope at $theta = pi / 2$:* Here $r = 1 + cos theta$ and $(d r)/(d theta) = -sin theta$. At $theta = pi / 2$, $r = 1$ and $(d r)/(d theta) = -1$:
      $ (d y)/(d x) |_(theta = pi / 2) = ((-1)(1) + (1)(0)) / ((-1)(0) - (1)(1)) = (-1) / (-1) = boxed(1) $
    - *(c) Nested Polar Area ($0 <= theta <= pi / 3$, using $cos^2 theta = 1/2 (1 + cos 2 theta)$):*
      $ A = 1/2 integral_0^(pi / 3) [(3 cos theta)^2 - (1 + cos theta)^2] d theta = 1/2 integral_0^(pi / 3) (8 cos^2 theta - 2 cos theta - 1) d theta $
      $ = 1/2 integral_0^(pi / 3) (3 + 4 cos(2 theta) - 2 cos theta) d theta = 1/2 [3 theta + 2 sin(2 theta) - 2 sin theta]_0^(pi / 3) = boxed(pi / 2) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: TOP 7 UNIT 09 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 09 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency BC parametric, vector motion, and polar coordinate mistakes.")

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
  [Computing $(d^2 y)/(d x^2)$ as $(y''(t)) / (x''(t))$ instead of $((d / (d t))(d y / d x)) / (x'(t))$],
  [Misses the Chain Rule factor $1 / (x'(t))$ when differentiating $d y / d x$ with respect to $x$.],
  [Differentiate $d y / d x$ wrt $t$ first, then divide by $x'(t)$ a second time.],

  [*2*],
  [Forgetting the $1/2$ factor in polar area $A = 1/2 integral_alpha^beta r^2 d theta$],
  [A circular sector of angle $d theta$ has area $1/2 r^2 d theta$, not $r^2 d theta$.],
  [Write $1/2 integral$ outside the integral sign before writing $[r(theta)]^2$.],

  [*3*],
  [Using $(R - r)^2$ instead of $(R^2 - r^2)$ in nested polar area],
  [Area between two sectors is $1/2 R^2 d theta - 1/2 r^2 d theta = 1/2 (R^2 - r^2) d theta$.],
  [Square $R(theta)$ and $r(theta)$ separately before subtracting.],

  [*4*],
  [Assuming $(d y)/(d x) = (d r)/(d theta)$ on polar curves],
  [$(d r)/(d theta)$ measures rate of change of *radius* with angle, not Cartesian tangent slope.],
  [Always write $x = r cos theta, y = r sin theta$ and compute $(d y / d theta) / (d x / d theta)$.],

  [*5*],
  [Confusing *velocity vector* $chevron.l x'(t), y'(t) chevron.r$ with *scalar speed* $sqrt((x')^2 + (y')^2)$],
  [Velocity has two components; speed is a single non-negative scalar magnitude.],
  [Check whether the prompt asks for a *vector* (angle brackets) or *speed* (square root).],

  [*6*],
  [Forgetting initial position $arrow(r)(t_0)$ when finding $arrow(r)(t_1)$ from $arrow(v)(t)$],
  [Integrating velocity alone gives *displacement*, not final coordinates.],
  [Add initial coordinates: $x(t_1) = x(t_0) + integral x'(t) d t$ and $y(t_1) = y(t_0) + integral y'(t) d t$.],

  [*7*],
  [Using wrong angular limits $[0, 2 pi]$ for a rose curve or circle traversed twice],
  [Circles like $r = a cos theta$ trace their entire loop on $[0, pi]$, not $[0, 2 pi]$!],
  [Find the exact angles where $r(theta)$ starts and closes one loop before integrating.]
)

#pagebreak()
// ============================================================================
// PAGE 8: TIMED AP BC FREE-RESPONSE QUESTION 1 (2D VECTOR PARTICLE MOTION)
// ============================================================================
#section-banner("UNIT 09 • FRQ 1 (BC)", "2D Planar Vector Motion: Speed, Total Distance & Position Recovery", "Suggested Time: 15 Minutes • 15 Points • #1 AP Calculus BC FRQ #2 Archetype")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A particle moves in the $x y$-plane so that at any time $t >= 0$, its velocity vector is given by $arrow(v)(t) = chevron.l 2 t - 4, 3 e^(-t) chevron.r$. At time $t = 0$, the particle is at position $(1, 4)$.

    - *(a)* *(4 pts)* Find the acceleration vector $arrow(a)(t)$ and the speed of the particle at time $t = 2$.
    - *(b)* *(4 pts)* Find the slope $(d y)/(d x)$ of the line tangent to the path of the particle at time $t = 0$, and write the equation of that tangent line.
    - *(c)* *(4 pts)* Find the position vector $arrow(r)(t) = chevron.l x(t), y(t) chevron.r$ of the particle for any $t >= 0$, and determine the $y$-coordinate as $t arrow.r infinity$.
    - *(d)* *(3 pts)* Write, but do not evaluate, an integral expression that gives the total distance traveled by the particle on $0 <= t <= 3$.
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
      STUDENT CALCULATION WORKSPACE — FRQ 1 (BC)
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TIMED AP BC FREE-RESPONSE QUESTION 2 (PARAMETRIC CONCAVITY & ARC LENGTH)
// ============================================================================
#section-banner("UNIT 09 • FRQ 2 (BC)", "Parametric Curve Tangents, Second Derivative d^2y/dx^2 & Arc Length", "Suggested Time: 15 Minutes • 15 Points • Analytical Parametric Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the parametric curve defined by $x(t) = e^t + e^(-t)$ and $y(t) = 2 t$ for all real $t$.

    - *(a)* *(4 pts)* Find $(d y)/(d x)$ in terms of $t$, and find the equation of the tangent line at $t = ln 2$.
    - *(b)* *(4 pts)* Determine whether the curve has any vertical or horizontal tangent lines. If so, find their coordinates; if not, explain why not.
    - *(c)* *(4 pts)* Derive $(d^2 y)/(d x^2)$ in terms of $t$, and determine whether the curve is concave up or concave down at $t = ln 2$.
    - *(d)* *(3 pts)* Find the exact arc length of the parametric curve on the interval $0 <= t <= ln 3$.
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
      STUDENT CALCULATION WORKSPACE — FRQ 2 (BC)
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 10: TIMED AP BC FREE-RESPONSE QUESTION 3 (POLAR AREA & TANGENTS)
// ============================================================================
#section-banner("UNIT 09 • FRQ 3 (BC)", "Polar Curve Area, Intersection Limits & Cartesian Slopes", "Suggested Time: 15 Minutes • 15 Points • AP Exam Polar Area Classic")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the polar curves $r_1 = 2$ (a circle centered at the origin) and $r_2 = 2 + 2 sin theta$ (a cardioid) for $0 <= theta <= 2 pi$.

    - *(a)* *(3 pts)* Find all angles $theta in [0, 2 pi)$ where the circle $r_1 = 2$ and the cardioid $r_2 = 2 + 2 sin theta$ intersect.
    - *(b)* *(5 pts)* Set up and evaluate an exact integral expression for the area of the region that lies *inside* the circle $r_1 = 2$ and *outside* the cardioid $r_2 = 2 + 2 sin theta$.
    - *(c)* *(4 pts)* Find the Cartesian slope $(d y)/(d x)$ of the tangent line to the cardioid $r_2 = 2 + 2 sin theta$ at $theta = pi / 6$.
    - *(d)* *(3 pts)* A particle moves along the cardioid $r_2 = 2 + 2 sin theta$ such that $(d theta)/(d t) = 3$ radians per second. Find the rate $(d r_2)/(d t)$ at which the particle's distance from the origin is changing when $theta = pi / 3$.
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
      STUDENT CALCULATION WORKSPACE — FRQ 3 (BC)
    ]
  ]
)

#pagebreak()
// ============================================================================
// PAGE 11: TIMED AP BC FREE-RESPONSE QUESTION 4 (POLAR ROSE & HORIZONTAL TANGENTS)
// ============================================================================
#section-banner("UNIT 09 • FRQ 4 (BC)", "Polar Rose Petal Area, Horizontal Tangents & Polar Arc Length", "Suggested Time: 15 Minutes • 15 Points • Advanced Polar Calculus Synthesis")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the four-leaved rose curve defined in polar coordinates by $r = 4 sin(2 theta)$.

    - *(a)* *(4 pts)* Find the two smallest positive angles $theta_1 < theta_2$ where $r = 0$, and compute the exact area of *one single petal* of the rose $r = 4 sin(2 theta)$.
    - *(b)* *(4 pts)* Set up, but do not evaluate, an integral expression that gives the total perimeter (arc length) of all four petals of the rose $r = 4 sin(2 theta)$.
    - *(c)* *(4 pts)* Find the value of $(d y)/(d theta)$ in terms of $theta$ for $r = 4 sin(2 theta)$, and evaluate $(d y)/(d theta)$ at $theta = pi / 4$.
    - *(d)* *(3 pts)* Convert the polar equation $r = 6 sin theta$ into a Cartesian equation in $(x, y)$, and identify its geometric center and radius.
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
      STUDENT CALCULATION WORKSPACE — FRQ 4 (BC)
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 12: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 09 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 1 (BC) Scoring Rubric (15 Points Total)]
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
    - $arrow(a)(t) = boxed(chevron.l 2, -3 e^(-t) chevron.r)$ *(2 pts)*; speed at $t = 2$: $||arrow(v)(2)|| = sqrt(0^2 + (3 e^(-2))^2) = boxed(3 e^(-2))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Slope at $t = 0$: $(d y)/(d x) = (3 e^0) / (-4) = boxed(-3 / 4)$ *(2 pts)*; tangent line at $(1, 4)$: $boxed(y - 4 = (-3 / 4)(x - 1))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $x(t) = t^2 - 4 t + 1$, $y(t) = 7 - 3 e^(-t) arrow.r.double boxed(arrow(r)(t) = chevron.l t^2 - 4 t + 1, 7 - 3 e^(-t) chevron.r)$ *(3 pts)*; $lim_(t arrow.r infinity) y(t) = boxed(7)$ *(1 pt)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Total distance $= boxed(integral_0^3 sqrt((2 t - 4)^2 + 9 e^(-2 t)) d t)$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 2 (BC) Scoring Rubric (15 Points Total)]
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
    - $(d y)/(d x) = boxed(2 / (e^t - e^(-t)))$ *(2 pts)*; at $t = ln 2$, point is $(5 / 2, 2 ln 2)$ and slope is $2 / (2 - 1/2) = 4 / 3 arrow.r.double boxed(y - 2 ln 2 = (4 / 3)(x - 5 / 2))$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - No horizontal tangent ($y'(t) = 2 != 0$). Vertical tangent when $e^t - e^(-t) = 0 arrow.r.double t = 0$, giving point $boxed((2, 0))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $(d^2 y)/(d x^2) = (-2(e^t + e^(-t)) / (e^t - e^(-t))^2) / (e^t - e^(-t)) = boxed((-2(e^t + e^(-t))) / (e^t - e^(-t))^3)$; at $t = ln 2$, $(d^2 y)/(d x^2) = (-5) / (27 / 8) = -40 / 27 < 0$ (*concave down*) *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $[x'(t)]^2 + [y'(t)]^2 = (e^t - e^(-t))^2 + 4 = (e^t + e^(-t))^2 arrow.r.double L = integral_0^(ln 3) (e^t + e^(-t)) d t = [e^t - e^(-t)]_0^(ln 3) = (3 - 1/3) - 0 = boxed(8 / 3)$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 10
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 09 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 3 (BC) Scoring Rubric (15 Points Total)]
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
    - Set $2 = 2 + 2 sin theta arrow.r.double sin theta = 0 arrow.r.double boxed(theta = 0 " and " theta = pi)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - In lower half-plane ($pi <= theta <= 2 pi$), $r_2 <= 2$: $A = 1/2 integral_pi^(2 pi) [2^2 - (2 + 2 sin theta)^2] d theta = 1/2 integral_pi^(2 pi) (-8 sin theta - 4 sin^2 theta) d theta = 1/2 [8 cos theta - 2 theta + sin(2 theta)]_pi^(2 pi) = 1/2 (16 - 2 pi) = boxed(8 - pi)$ *(5 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
    - At $theta = pi / 6$, $r = 3$ and $(d r)/(d theta) = 2 cos(pi / 6) = sqrt(3)$: $(d y)/(d x) = (sqrt(3)(1/2) + 3(sqrt(3)/2)) / (sqrt(3)(sqrt(3)/2) - 3(1/2)) = (2 sqrt(3)) / 0$, so tangent line is *vertical* ($(d y)/(d x)$ undefined) *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $(d r_2)/(d t) = 2 cos(pi / 3) dot (d theta)/(d t) = 2(1/2)(3) = boxed(3 "units/s")$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(8pt)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ 4 (BC) Scoring Rubric (15 Points Total)]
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
    - $sin(2 theta) = 0 arrow.r.double theta_1 = 0, theta_2 = pi / 2$. One petal area: $A = 1/2 integral_0^(pi / 2) 16 sin^2(2 theta) d theta = 4 integral_0^(pi / 2) (1 - cos 4 theta) d theta = boxed(2 pi)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Four identical petals on $[0, pi / 2]$: $L = boxed(4 integral_0^(pi / 2) sqrt(16 sin^2(2 theta) + 64 cos^2(2 theta)) d theta)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $y = 4 sin(2 theta) sin theta arrow.r.double (d y)/(d theta) = 8 cos(2 theta) sin theta + 4 sin(2 theta) cos theta$; at $theta = pi / 4$, $(d y)/(d theta) = 0 + 4(1)(sqrt(2)/2) = boxed(2 sqrt(2))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Multiply by $r$: $r^2 = 6 r sin theta arrow.r.double x^2 + y^2 = 6 y arrow.r.double x^2 + (y - 3)^2 = 9$ (circle centered at $boxed((0, 3))$ with radius $boxed(3)$) *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 09 Complete (60 Rubric Points) • Final Capstone Bridge to Unit 10: Infinite Sequences & Series!",
  [
    In Unit 09, you mastered curves in parametric and polar coordinates. In *Unit 10: Infinite Sequences & Series* (the #1 highest-weighted BC unit at 17–18%), we master all *10 Convergence Tests*, *Alternating Series Error Bounds*, *Interval & Radius of Convergence*, *Taylor & Maclaurin Polynomials*, and the *Lagrange Error Bound*!
  ]
)
