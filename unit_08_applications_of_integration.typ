// ============================================================================
// AP CALCULUS AB & BC — UNIT 08 MASTERY VAULT
// Unit 08: Applications of Integration (unit_08_applications_of_integration.typ)
// Chunk 1A (Pages 1–2): Cover Page & Master Area/Volume Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 08* #h(1fr) *Applications of Integration*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 08 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 08 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 28pt, fill: primary-navy, hyphenate: false)[
  UNIT 08: APPLICATIONS OF INTEGRATION
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Area Between Curves, Cross-Sections, Disk/Washer Solids & Arc Length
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
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight (AB)] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[6–9% on BC • Guaranteed Area/Volume FRQ every May]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[R^2 - r^2] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Shifted-Axis Washers] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Outer minus inner radius squared — never (R - r)^2]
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
  UNIT 08 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Area/Volume Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing `dx` vs. `dy` slicing, cross-sections, shifted-axis washers, and BC arc length.],
  [*Pages 4–5*], [*Section 1 — Average Value, Kinematics Distance & Area Between Curves:* Vertical (`Top - Bottom`) vs. horizontal (`Right - Left`) slicing.],
  [*Pages 6–7*], [*Section 2 — Known Cross-Section Volumes & Disk/Washer Solids of Revolution:* Squares, semicircles, triangles, and rotations around `y = k` and `x = h`.],
  [*Pages 8–9*], [*Section 3 (BC Exclusive) — Arc Length of Smooth Curves + Top 7 Score Killers:* Simplifying `1 + [f'(x)]^2` into perfect squares and avoiding `(R - r)^2`.],
  [*Pages 10–14*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level area, cross-section, shifted-washer, and arc-length FRQs.]
)

#v(1fr)
#callout(
  "The Golden Rule of Slicing: Slice Perpendicular to the Axis (or Cross-Section Base)!",
  [
    Let the slice orientation dictate your variable of integration *before* writing any formula:
    - *Vertical Slice (width $d x$):* Everything must be in terms of *$x$* (`y = f(x)`), with $x$-limits $[a, b]$. Used for cross-sections perpendicular to the $x$-axis or rotations around horizontal lines ($y = k$).
    - *Horizontal Slice (thickness $d y$):* Everything must be in terms of *$y$* (`x = g(y)`), with $y$-limits $[c, d]$. Used for cross-sections perpendicular to the $y$-axis or rotations around vertical lines ($x = h$).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER APPLICATIONS OF INTEGRATION SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Area, Volume & Arc Length Setup Decision Matrix", "How to select the exact integral formula, slice variable, and limits in 15 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Geometric / Physical Quantity],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Integral Setup],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Formula & Execution Rule],
  ),

  [*Average Value of $f$ on $[a, b]$*],
  [Integral Divided by Width],
  [$f_"avg" = (1 / (b - a)) integral_a^b f(x) d x$ (equal to $f(c)$ for some $c in (a, b)$ by MVT for Integrals).],

  [*Total Distance Traveled on $[t_1, t_2]$*],
  [Integral of Speed $|v(t)|$],
  [$"Distance" = integral_(t_1)^(t_2) |v(t)| d t$ (vs. net displacement $= integral_(t_1)^(t_2) v(t) d t$).],

  [*Area Between Two Curves*],
  [$d x$ or $d y$ Slicing],
  [$A = integral_a^b [f_"top"(x) - g_"bot"(x)] d x$ or $A = integral_c^d [f_"right"(y) - g_"left"(y)] d y$.],

  [*Volume by Known Cross-Sections*],
  [$V = integral_a^b A(x) d x$],
  [Express base chord $s = "Top" - "Bottom"$, then plug into cross-section area formula $A(s)$ (no $pi$ unless semicircular!).],

  [*Solid of Revolution Around $y = k$*],
  [Disk or Washer ($d x$)],
  [$V = pi integral_a^b ([R(x)]^2 - [r(x)]^2) d x$, where $R(x) = |"Far" - k|$ and $r(x) = |"Near" - k|$.],

  [*Arc Length of $y = f(x)$ on $[a, b]$* (BC)],
  [Pythagorean Differential $d s$],
  [$L = integral_a^b sqrt(1 + [f'(x)]^2) d x$ (or $integral_c^d sqrt(1 + [g'(y)]^2) d y$ for $x = g(y)$).]
)

#v(8pt)

#callout(
  "Known Cross-Section Area Reference Table (Base Chord Length s)",
  [
    Once you find the slice chord length $s(x) = f_"top"(x) - g_"bot"(x)$, substitute $s$ into the exact cross-section area formula:
    - *Square:* $A(s) = s^2$ #h(2em) *Equilateral Triangle:* $A(s) = (sqrt(3) / 4) s^2$
    - *Semicircle (diameter $s$):* $A(s) = (pi / 8) s^2$ #h(1.2em) *Isosceles Right Triangle (leg $s$):* $A(s) = 1/2 s^2$ #h(1.2em) *(hypotenuse $s$):* $A(s) = 1/4 s^2$
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 08 Hidden-Clue Word-Problem Translations", "Decode College Board area, cross-section, solid of revolution, and arc-length phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Region $R$ is bounded by $y = f(x)$, $y = g(x)$, and $x = a$"*], [Find intersection points $f(x) = g(x)$ to get the second limit $b$, then integrate $|f(x) - g(x)|$.],

  [*"Curves cross inside $(a, b)$"*], [Split the area integral at the intersection point $c$ where top and bottom curves swap!],

  [*"Horizontal line $y = k$ divides region $R$ into two equal areas"*], [Set $integral_a^b [f_"top"(x) - k] d x = 1/2 "Area"(R)$ (or use $d y$ limits $[c, k]$ vs. $[k, d]$).],

  [*"Cross-sections perpendicular to the $x$-axis are squares"*], [Use $d x$ slicing with base $s(x) = "Top" - "Bottom"$: $V = integral_a^b [s(x)]^2 d x$ (*no $pi$!*).],

  [*"Cross-sections perpendicular to the $y$-axis are semicircles"*], [Use $d y$ slicing with diameter $s(y) = "Right" - "Left"$: $V = (pi / 8) integral_c^d [s(y)]^2 d y$.],

  [*"Region $R$ is revolved around horizontal line $y = k$"*], [Washer method ($d x$): $V = pi integral_a^b ([R(x)]^2 - [r(x)]^2) d x$, where $R = |"Far" - k|$, $r = |"Near" - k|$.],

  [*"Region $R$ is revolved around vertical line $x = h$"*], [Washer method ($d y$): solve both curves for $x = g(y)$, then $V = pi integral_c^d ([R(y)]^2 - [r(y)]^2) d y$.],

  [*"Position $s(t)$ given velocity $v(t)$ and initial position $s(t_0)$"*], [$s(t) = s(t_0) + integral_(t_0)^t v(u) d u$ (FTC accumulation applied to velocity).],

  [*"Total distance traveled from $t = a$ to $t = b$"*], [Split $integral_a^b |v(t)| d t$ at all zeros of $v(t)$ in $(a, b)$ and sum absolute values.],

  [*"Length of smooth curve $y = f(x)$ from $x = a$ to $x = b$" (BC)*], [$L = integral_a^b sqrt(1 + [f'(x)]^2) d x$ (look for perfect-square algebra inside the radical!).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — AVERAGE VALUE, KINEMATICS & dx vs. dy AREA
// ============================================================================
#section-banner("SECTION 1 • AREA & ACCUMULATION", "Average Value, Kinematics Distance & dx vs. dy Area Slicing", "Choosing vertical vs. horizontal slices to avoid splitting area integrals.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Vertical Slicing ($d x$)]
        #v(3pt)
        $ A = integral_a^b [f_"top"(x) - g_"bot"(x)] d x $
        - Best when one curve stays on top and one stays on bottom across $[a, b]$.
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Horizontal Slicing ($d y$)]
        #v(3pt)
        $ A = integral_c^d [x_"right"(y) - x_"left"(y)] d y $
        - Best when parabolas open sideways ($x = y^2$) or vertical slicing requires splitting into two pieces!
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Why Horizontal ($d y$) Slicing Cuts Area Work in Half]
    #v(3pt)
    *Problem:* Find the exact area of the region $R$ enclosed by the parabola $x = y^2 - 2$ and the line $y = x$ (i.e., $x = y$).
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Find Intersection Points (Equate $x$-expressions):*
       $ y^2 - 2 = y arrow.r.double y^2 - y - 2 = 0 arrow.r.double (y - 2)(y + 1) = 0 arrow.r.double y = -1 " and " y = 2 $
       - Intersection coordinates: $(-1, -1)$ and $(2, 2)$.
    2. *Compare Slicing Directions:*
       - Vertical ($d x$) slicing would require splitting at $x = -1$ into two integrals.
       - Horizontal ($d y$) slicing keeps $x_"right" = y$ on the right and $x_"left" = y^2 - 2$ on the left across the entire interval $-1 <= y <= 2$!
    3. *Integrate With Respect to $y$:*
       $ A = integral_(-1)^2 [y - (y^2 - 2)] d y = [1/2 y^2 - 1/3 y^3 + 2 y]_(-1)^2 $
       $ = (2 - 8/3 + 4) - (1/2 + 1/3 - 2) = 10/3 - (-7/6) = 27/6 = boxed(9 / 2) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 5: SECTION 2 — PART A: VOLUMES BY KNOWN CROSS-SECTIONS
// ============================================================================
#section-banner("SECTION 2 • PART A", "Volumes by Known Cross-Sections (Squares, Triangles & Semicircles)", "Slicing perpendicular to the x-axis or y-axis and integrating cross-sectional area A(x).")

#callout(
  "The 3-Step Known Cross-Section Volume Protocol",
  [
    1. *Check Perpendicular Axis:* Perpendicular to $x$-axis $arrow.r$ integrate $d x$ on $[a, b]$; perpendicular to $y$-axis $arrow.r$ integrate $d y$ on $[c, d]$.
    2. *Write Base Chord Length $s$:* For $d x$, $s(x) = f_"top"(x) - g_"bot"(x)$; for $d y$, $s(y) = x_"right"(y) - x_"left"(y)$.
    3. *Substitute $s$ Into Geometry Area Formula & Integrate:* Never multiply by $pi$ unless the cross-section is a semicircle or circle!
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Equilateral Triangle & Semicircular Cross-Sections on the Same Base]
    #v(3pt)
    *Problem:* Let $R$ be the region in the first quadrant bounded by $y = sqrt(x)$, $y = 0$, and $x = 4$. Find the volume of the solid whose base is $R$ if cross-sections perpendicular to the $x$-axis are: *(a)* equilateral triangles, and *(b)* semicircles.
    #v(3pt)
    *Step-by-Step Solution:*
    - *Base Chord Length ($0 <= x <= 4$):* $s(x) = sqrt(x) - 0 = sqrt(x)$, so $[s(x)]^2 = (sqrt(x))^2 = x$.
    - *(a) Equilateral Triangles ($A(s) = (sqrt(3) / 4) s^2$):*
      $ V = integral_0^4 (sqrt(3) / 4) [s(x)]^2 d x = (sqrt(3) / 4) integral_0^4 x d x = (sqrt(3) / 4) [1/2 x^2]_0^4 = (sqrt(3) / 4)(8) = boxed(2 sqrt(3)) $
    - *(b) Semicircles With Diameter $s(x)$ ($A(s) = (pi / 8) s^2$):*
      $ V = integral_0^4 (pi / 8) [s(x)]^2 d x = (pi / 8) integral_0^4 x d x = (pi / 8)(8) = boxed(pi) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 6: SECTION 2 — PART B: DISK & WASHER SOLIDS AROUND SHIFTED AXES
// ============================================================================
#section-banner("SECTION 2 • PART B", "Disk & Washer Solids of Revolution Around Shifted Axes", "Measuring outer radius R and inner radius r cleanly from horizontal y = k or vertical x = h.")

#callout(
  "Shifted-Axis Radius Measurement Rule: Distance = |Boundary - Axis|",
  [
    - *Rotating Around Horizontal Line $y = k$ (Integrate $d x$):*
      - Outer radius $R(x) = |"Farther curve" - k|$
      - Inner radius $r(x) = |"Closer curve" - k|$
      - $V = pi integral_a^b ([R(x)]^2 - [r(x)]^2) d x$
    - *Rotating Around Vertical Line $x = h$ (Integrate $d y$):*
      - Outer radius $R(y) = |"Farther curve" - h|$
      - Inner radius $r(y) = |"Closer curve" - h|$
      - $V = pi integral_c^d ([R(y)]^2 - [r(y)]^2) d y$
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Washer Revolution Around $y = 5$ (Above Region) vs. $y = -1$ (Below Region)]
    #v(3pt)
    *Problem:* Let $R$ be the region bounded by $y = x^2$ and $y = 4$. Set up and evaluate the volume when $R$ is revolved around: *(a)* the horizontal line $y = 5$, and *(b)* the horizontal line $y = -1$.
    #v(3pt)
    *Step-by-Step Solution:*
    - *Intersection Limits:* $x^2 = 4 arrow.r.double x = -2$ and $x = 2$ (by symmetry, $integral_(-2)^2 = 2 integral_0^2$). On $[-2, 2]$, $y = 4$ is the upper curve and $y = x^2$ is the lower curve.
    - *(a) Revolved Around $y = 5$ (Axis is ABOVE $R$, so $y = x^2$ is farther and $y = 4$ is closer!):*
      - $R(x) = 5 - x^2$ and $r(x) = 5 - 4 = 1$:
      $ V = pi integral_(-2)^2 [(5 - x^2)^2 - 1^2] d x = 2 pi integral_0^2 (24 - 10 x^2 + x^4) d x = 2 pi [24 x - (10/3) x^3 + 1/5 x^5]_0^2 = boxed((832 pi) / 15) $
    - *(b) Revolved Around $y = -1$ (Axis is BELOW $R$, so $y = 4$ is farther and $y = x^2$ is closer!):*
      - $R(x) = 4 - (-1) = 5$ and $r(x) = x^2 - (-1) = x^2 + 1$:
      $ V = pi integral_(-2)^2 [5^2 - (x^2 + 1)^2] d x = 2 pi integral_0^2 (24 - 2 x^2 - x^4) d x = 2 pi [24 x - 2/3 x^3 - 1/5 x^5]_0^2 = boxed((1088 pi) / 15) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 7: SECTION 3 (BC EXCLUSIVE) — ARC LENGTH OF SMOOTH PLANAR CURVES
// ============================================================================
#section-banner("SECTION 3 • BC EXCLUSIVE", "Arc Length of Smooth Planar Curves (ds = sqrt(dx^2 + dy^2))", "Computing exact curve lengths via perfect-square algebraic simplification inside the radical.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Function of $x$: $y = f(x)$ on $[a, b]$]
        #v(3pt)
        $ L = integral_a^b sqrt(1 + ((d y)/(d x))^2) d x $
        - Derived directly from differential triangle $d s = sqrt(d x^2 + d y^2)$.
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Function of $y$: $x = g(y)$ on $[c, d]$]
        #v(3pt)
        $ L = integral_c^d sqrt(1 + ((d x)/(d y))^2) d y $
        - Switch to $d y$ whenever $f'(x)$ has a vertical tangent at an endpoint!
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1 (BC): Exact Arc Length via the $(A - B)^2 + 4 A B = (A + B)^2$ Trick]
    #v(3pt)
    *Problem:* Find the exact arc length of the curve $y = 1/3 x^3 + 1 / (4 x)$ on the closed interval $[1, 2]$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    1. *Compute $f'(x)$ and Square It:*
       $ f'(x) = x^2 - 1 / (4 x^2) arrow.r.double [f'(x)]^2 = (x^2 - 1 / (4 x^2))^2 = x^4 - 1 / 2 + 1 / (16 x^4) $
    2. *Add $1$ and Factor Into a Perfect Square (Notice $-1/2 + 1 = +1/2$!):*
       $ 1 + [f'(x)]^2 = x^4 + 1 / 2 + 1 / (16 x^4) = (x^2 + 1 / (4 x^2))^2 $
    3. *Take the Square Root ($x^2 + 1 / (4 x^2) > 0$ on $[1, 2]$) and Integrate:*
       $ L = integral_1^2 (x^2 + 1 / (4 x^2)) d x = [1/3 x^3 - 1 / (4 x)]_1^2 = (8/3 - 1/8) - (1/3 - 1/4) = 7/3 + 1/8 = boxed(59 / 24) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: TOP 7 UNIT 08 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 08 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency area, cross-section, washer, and arc-length mistakes.")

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
  [Using $pi integral (R - r)^2 d x$ instead of $pi integral (R^2 - r^2) d x$ for washers],
  [A washer's area is outer disk minus inner hole ($pi R^2 - pi r^2$), never $pi (R - r)^2$!],
  [Square $R(x)$ and $r(x)$ *individually* before subtracting: $[R(x)]^2 - [r(x)]^2$.],

  [*2*],
  [Multiplying Known Cross-Section Volumes by $pi$],
  [$pi$ belongs *only* to circular disks/washers/semicircles—squares and triangles have no $pi$.],
  [Check cross-section shape first: square $= s^2$, equilateral triangle $= (sqrt(3)/4) s^2$.],

  [*3*],
  [Forgetting the $1/2$ factor in semicircle cross-sections ($(pi / 4) s^2$ instead of $(pi / 8) s^2$)],
  [Chord $s$ is the *diameter* ($r = s / 2$), so $1/2 pi (s / 2)^2 = (pi / 8) s^2$.],
  [Memorize $(pi / 8) s^2$ for semicircular cross-sections of diameter $s$.],

  [*4*],
  [Reversing outer $R$ and inner $r$ when the axis of revolution sits *above* the region],
  [When rotating around $y = 5$, the *lower* curve is farther from $y = 5$, so it is $R(x)$!],
  [Draw a line from the axis across the region: the second curve hit is always $R$.],

  [*5*],
  [Using $x$-limits $[a, b]$ inside a $d y$ integral (or $y$-limits inside a $d x$ integral)],
  [Differential $d y$ requires $y$-endpoints $[c, d]$ and integrand functions of $y$ only.],
  [Verify all three match: variable in integrand, differential ($d x$ or $d y$), and limits.],

  [*6*],
  [Computing net displacement $integral_a^b v(t) d t$ when asked for *total distance*],
  [Backward motion cancels forward motion unless you take absolute value $|v(t)|$.],
  [Split $integral_a^b |v(t)| d t$ at every sign-change root of $v(t)$ in $(a, b)$.],

  [*7*],
  [Forgetting the $1 +$ inside the arc-length radical $sqrt(1 + [f'(x)]^2)$ (BC)],
  [Integrating $sqrt([f'(x)]^2) = |f'(x)|$ computes vertical change, not curve length!],
  [Always write $sqrt(1 + [f'(x)]^2)$ and combine $1$ with the constant term inside.]
)

#pagebreak()
// ============================================================================
// PAGE 9: TIMED AP FREE-RESPONSE QUESTION 1 (AREA, CROSS-SECTIONS & WASHER)
// ============================================================================
#section-banner("UNIT 08 • FRQ 1", "Region Area, Known Cross-Sections & Shifted-Axis Revolution", "Suggested Time: 15 Minutes • 15 Points • #1 AP Calculus Area/Volume FRQ Classic")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $R$ be the shaded region in the first quadrant enclosed by the graphs of $f(x) = 4 - x^2$ and $g(x) = 3 x$.

    - *(a)* *(4 pts)* Find the exact area of region $R$.
    - *(b)* *(4 pts)* Region $R$ is the base of a solid. For this solid, each cross-section perpendicular to the $x$-axis is a square. Write and evaluate an integral expression that gives the volume of this solid.
    - *(c)* *(4 pts)* Write, but do not evaluate, an integral expression that gives the volume of the solid generated when region $R$ is revolved about the horizontal line $y = 6$.
    - *(d)* *(3 pts)* Write, but do not evaluate, an integral expression that gives the volume of the solid generated when region $R$ is revolved about the horizontal line $y = -2$.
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
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 2 (HORIZONTAL dy SLICING & EQUAL AREA)
// ============================================================================
#section-banner("UNIT 08 • FRQ 2", "Horizontal dy Slicing, Area Bisection & Vertical-Axis Rotation", "Suggested Time: 15 Minutes • 15 Points • Switching Between dx and dy Variables")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $S$ be the region in the first quadrant bounded by the curve $y = sqrt(x)$, the horizontal line $y = 2$, and the $y$-axis ($x = 0$).

    - *(a)* *(4 pts)* Find the exact area of region $S$ using horizontal ($d y$) slicing, and verify that vertical ($d x$) slicing gives the identical value.
    - *(b)* *(4 pts)* Find the exact volume of the solid generated when region $S$ is revolved about the $y$-axis ($x = 0$).
    - *(c)* *(4 pts)* Set up, but do not evaluate, an integral expression in terms of $y$ that gives the volume of the solid generated when region $S$ is revolved about the vertical line $x = 5$.
    - *(d)* *(3 pts)* Find the value of $k$ ($0 < k < 2$) such that the horizontal line $y = k$ divides region $S$ into two subregions of equal area.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 3 (KINEMATICS DISTANCE & AVERAGE VALUE)
// ============================================================================
#section-banner("UNIT 08 • FRQ 3", "Kinematics Displacement vs. Total Distance & Average Value", "Suggested Time: 15 Minutes • 15 Points • Integrating Velocity & MVT for Integrals")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A particle moves along a horizontal line with velocity $v(t) = 3 t^2 - 12 t + 9$ meters per second for $0 <= t <= 4$. At time $t = 0$, the particle is at position $x(0) = 5$ meters.

    - *(a)* *(4 pts)* Find the position $x(4)$ of the particle at time $t = 4$, and state the net displacement of the particle over $[0, 4]$.
    - *(b)* *(5 pts)* Find the *total distance* traveled by the particle over the interval $0 <= t <= 4$. Show the split integral setup clearly.
    - *(c)* *(3 pts)* Find the average velocity of the particle on $[0, 4]$, and find the average *speed* of the particle on $[0, 4]$.
    - *(d)* *(3 pts)* Let $f(x) = 3 x^2 + 2$ on $[1, 3]$. Find the average value $f_"avg"$ on $[1, 3]$ and determine the exact value $c in (1, 3)$ guaranteed by the Mean Value Theorem for Integrals.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 4 (BC — ARC LENGTH & CROSS-SECTIONS)
// ============================================================================
#section-banner("UNIT 08 • FRQ 4 (BC)", "Smooth Curve Arc Length & Cross-Section Volume Synthesis", "Suggested Time: 15 Minutes • 15 Points • AP Calculus BC Geometry & Calculus")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the curve $y = f(x) = ln(sec x)$ on the closed interval $[0, pi / 3]$.

    - *(a)* *(4 pts)* Show that $1 + [f'(x)]^2 = sec^2 x$ on $[0, pi / 3]$.
    - *(b)* *(4 pts)* Using your result from part (a), find the exact arc length $L$ of the curve $y = ln(sec x)$ from $x = 0$ to $x = pi / 3$.
    - *(c)* *(4 pts)* Consider a different curve $g(x) = 2/3 (x - 1)^(3/2)$ on $[1, 4]$. Find the exact arc length of $y = g(x)$ on $[1, 4]$.
    - *(d)* *(3 pts)* Let $T$ be the region bounded by $y = e^x$, $y = 0$, $x = 0$, and $x = 2$. Find the exact volume of the solid with base $T$ whose cross-sections perpendicular to the $x$-axis are semicircles with diameters lying in $T$.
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
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 08 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Intersection in Quadrant I: $4 - x^2 = 3 x arrow.r.double x^2 + 3 x - 4 = 0 arrow.r.double x = 1$. Area $= integral_0^1 (4 - x^2 - 3 x) d x = [4 x - 1/3 x^3 - 3/2 x^2]_0^1 = 4 - 1/3 - 3/2 = boxed(13 / 6)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Square base $s(x) = 4 - x^2 - 3 x$: $V = integral_0^1 (4 - x^2 - 3 x)^2 d x = integral_0^1 (16 - 24 x + x^2 + 6 x^3 + x^4) d x = [16 x - 12 x^2 + 1/3 x^3 + 3/2 x^4 + 1/5 x^5]_0^1 = boxed(181 / 30)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Around $y = 6$ (above $R$): $R(x) = 6 - 3 x$, $r(x) = 6 - (4 - x^2) = 2 + x^2$; $V = boxed(pi integral_0^1 [(6 - 3 x)^2 - (2 + x^2)^2] d x)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Around $y = -2$ (below $R$): $R(x) = (4 - x^2) - (-2) = 6 - x^2$, $r(x) = 3 x - (-2) = 3 x + 2$; $V = boxed(pi integral_0^1 [(6 - x^2)^2 - (3 x + 2)^2] d x)$ *(3 pts)*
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
    - Rewrite $x = y^2$ on $0 <= y <= 2$: $A = integral_0^2 (y^2 - 0) d y = [1/3 y^3]_0^2 = boxed(8 / 3)$. Check $d x$: $integral_0^4 (2 - sqrt(x)) d x = [2 x - 2/3 x^(3/2)]_0^4 = 8 - 16/3 = 8 / 3$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Disk method around $x = 0$ ($R(y) = y^2$): $V = pi integral_0^2 (y^2)^2 d y = pi integral_0^2 y^4 d y = pi [1/5 y^5]_0^2 = boxed((32 pi) / 5)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Washer around $x = 5$ (to the right of $S$): $R(y) = 5 - 0 = 5$, $r(y) = 5 - y^2$; $V = boxed(pi integral_0^2 [25 - (5 - y^2)^2] d y)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Half area $= 4 / 3$: $integral_0^k y^2 d y = 1/3 k^3 = 4 / 3 arrow.r.double k^3 = 4 arrow.r.double boxed(k = 4^(1/3))$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 09
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 08 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Displacement $= integral_0^4 (3 t^2 - 12 t + 9) d t = [t^3 - 6 t^2 + 9 t]_0^4 = 64 - 96 + 36 = boxed(4 "m")$; position $x(4) = 5 + 4 = boxed(9 "m")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $v(t) = 3(t - 1)(t - 3)$ changes sign at $t = 1, 3$: $"Dist" = integral_0^1 v d t - integral_1^3 v d t + integral_3^4 v d t = [t^3 - 6 t^2 + 9 t]_0^1 - [t^3 - 6 t^2 + 9 t]_1^3 + [t^3 - 6 t^2 + 9 t]_3^4 = 4 - (0 - 4) + (4 - 0) = boxed(12 "m")$ *(5 pts)*
  ],
  [*5 pts*],
  [*(c)*],
  [
    - Average velocity $= 4 / 4 = boxed(1 "m/s")$; average speed $= 12 / 4 = boxed(3 "m/s")$ *(3 pts)*
  ],
  [*3 pts*],
  [*(d)*],
  [
    - $f_"avg" = 1/2 integral_1^3 (3 x^2 + 2) d x = 1/2 [x^3 + 2 x]_1^3 = 1/2 (33 - 3) = boxed(15)$. Set $3 c^2 + 2 = 15 arrow.r.double boxed(c = sqrt(13 / 3))$ *(3 pts)*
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
    - $f'(x) = (sec x tan x) / sec x = tan x arrow.r.double 1 + [f'(x)]^2 = 1 + tan^2 x = boxed(sec^2 x)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $L = integral_0^(pi / 3) sqrt(sec^2 x) d x = integral_0^(pi / 3) sec x d x = [ln|sec x + tan x|]_0^(pi / 3) = boxed(ln(2 + sqrt(3)))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $g'(x) = (x - 1)^(1/2) arrow.r.double L = integral_1^4 sqrt(1 + (x - 1)) d x = integral_1^4 x^(1/2) d x = [2/3 x^(3/2)]_1^4 = 2/3 (8 - 1) = boxed(14 / 3)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Semicircle diameter $s(x) = e^x$: $V = (pi / 8) integral_0^2 (e^x)^2 d x = (pi / 8) integral_0^2 e^(2 x) d x = (pi / 8) [1/2 e^(2 x)]_0^2 = boxed((pi / 16)(e^4 - 1))$ *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 08 Complete (60 Rubric Points) • AP Calculus AB Core Complete & Bridge to BC Unit 09!",
  [
    Congratulations! Completing Units 01–08 covers 100% of the *AP Calculus AB* curriculum (480 rubric points across 32 FRQs). Next, we enter the two exclusive *AP Calculus BC* units — starting with *Unit 09: Parametric Equations, Polar Coordinates & Vector-Valued Functions*!
  ]
)
