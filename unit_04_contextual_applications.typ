// ============================================================================
// AP CALCULUS AB & BC — UNIT 04 MASTERY VAULT
// Unit 04: Contextual Applications of Differentiation
// Chunk 1A (Pages 1–2): Cover Page & Master Contextual Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 04* #h(1fr) *Contextual Applications of Differentiation*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 04 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 04 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 04: CONTEXTUAL APPLICATIONS OF DERIVATIVES
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Rectilinear Motion, Related Rates, Linearization & L'Hopital's Rule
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
        #text(size: 8pt, fill: rgb("#475569"))[6–9% on BC • Particle motion & related rates FRQ staples]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[4-Step Lock] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Related Rates Blueprint] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Freeze snapshot numbers ONLY after differentiating wrt t]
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
  UNIT 04 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Contextual Decision Matrix & 10-Phrase Word-Problem Decoder:* Classifying motion sign tests, conical/ladder related rates, and L'Hopital limits.],
  [*Pages 4–5*], [*Section 1 — Rectilinear Particle Motion (`s(t), v(t), a(t)`):* Velocity/acceleration signs, speeding up vs. slowing down, and direction reversals.],
  [*Pages 6–7*], [*Section 2 — Related Rates Master Blueprint:* Conical tank `r/h` similar-triangle elimination, sliding ladders, and angular rates `d theta / dt`.],
  [*Pages 8–9*], [*Section 3 — Local Linearization Concavity & L'Hopital's Rule + Top 7 Score Killers:* Over/underestimate proofs and AP Reader limit notation.],
  [*Pages 10–14*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level motion, cone/shadow, and L'Hopital FRQ practice + keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of Related Rates: Differentiate FIRST, Substitute Snapshot Values SECOND!",
  [
    The #1 Related Rates error on the AP Calculus exam is plugging instantaneous "when $r = 4$" or "when $x = 6$" numbers into your geometric formula *before* taking $d / (d t)$—which turns a changing variable into a constant whose derivative becomes $0$! Only substitute true physical constants (like a fixed $10 "ft"$ ladder length) before differentiating.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER CONTEXTUAL APPLICATIONS SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Contextual Applications Setup Decision Matrix", "How to select the exact physical equation and differentiation setup in 20 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Problem Context],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Setup],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Key Equation & AP Reader Justification],
  ),

  [*Particle Moving Along a Line* ($s(t), v(t), a(t)$)],
  [Kinematics Derivatives wrt $t$],
  [$v(t) = s'(t)$, $a(t) = v'(t) = s''(t)$, $"speed" = |v(t)|$; speeding up iff $v(t)$ and $a(t)$ share the *same sign*.],

  [*Conical Tank Filling or Draining* ($V = 1/3 pi r^2 h$)],
  [Similar Triangles ($r / h = R / H$)],
  [Eliminate the unwanted variable ($r = (R / H) h$) *before* differentiating so $V(h)$ has a single variable!],

  [*Sliding Ladder or Orthogonal Paths*],
  [Pythagorean Theorem ($x^2 + y^2 = L^2$)],
  [Differentiate wrt $t$: $2 x (d x)/(d t) + 2 y (d y)/(d t) = 0$ (note: moving toward wall/origin means rate is *negative*).],

  [*Angle of Elevation / Rotating Beam*],
  [Right-Triangle Trig ($tan theta = y / x$)],
  [Differentiate wrt $t$: $sec^2 theta (d theta)/(d t) = (1 / x) (d y)/(d t)$ (or Quotient Rule if both $x, y$ vary).],

  [*Tangent-Line Estimate Over/Under Check*],
  [Second Derivative Concavity ($f''(x)$)],
  [$f'' > 0$ (concave up) $arrow.r.double$ tangent line lies *below* curve (*underestimate*); $f'' < 0$ $arrow.r.double$ *overestimate*.],

  [*$0/0$ or $infinity / infinity$ Limit With Differentiable $f, g$*],
  [L'Hopital's Rule],
  [Show $lim f = 0$ and $lim g = 0$ separately first, then equate $lim (f / g) = lim (f' / g')$.]
)

#v(8pt)

#callout(
  "AP Reader Units & Interpretation Sentence Template (Guaranteed 1–2 Points on Every FRQ)",
  [
    Whenever an AP FRQ asks you to *"interpret the meaning of $f'(4) = -3.5$ in the context of the problem"*, always include *all four ingredients* in one sentence:
    1. *What is changing* (name the quantity, e.g., *"The volume of water in the tank"*),
    2. *Direction* (*"is decreasing"* for negative, *"is increasing"* for positive),
    3. *Magnitude + Correct Compound Units* (*"at a rate of $3.5$ liters per minute"*), and
    4. *Exact Instant* (*"at time $t = 4$ minutes"*).
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 04 Hidden-Clue Word-Problem Translations", "Decode College Board particle motion, related rates, and L'Hopital phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Particle is at rest"*], [Instantaneous velocity equals zero: $v(t) = s'(t) = 0$.],

  [*"Particle changes direction at $t = c$"*], [$v(t)$ changes sign (from $+$ to $-$ or $-$ to $+$) at $t = c$ (merely $v(c) = 0$ is not enough!).],

  [*"Particle is moving to the left / downward"*], [$v(t) < 0$; moving to the right / upward means $v(t) > 0$.],

  [*"Speed of the particle is increasing at $t = c$"*], [$v(c)$ and $a(c)$ have the *same sign* ($v(c) dot a(c) > 0$ — either both $+$ or both $-$).],

  [*"Speed of the particle is decreasing at $t = c$"*], [$v(c)$ and $a(c)$ have *opposite signs* ($v(c) dot a(c) < 0$ — one $+$ and one $-$).],

  [*"Water is leaking/draining out at $5 "cm"^3/"s"$"*], [Rate is *negative*: $(d V)/(d t) = -5 "cm"^3/"s"$ (always attach a minus sign to shrinking quantities!).],

  [*"Conical tank with radius $R$ and height $H$"*], [Similar triangles lock ratio $r / h = R / H arrow.r.double r = (R / H) h$ at every water level $h$.],

  [*"Tip of shadow moves away from lamppost"*], [Let $x$ = person's distance from post, $s$ = shadow length; tip position is $X = x + s$, so tip speed is $(d x)/(d t) + (d s)/(d t)$.],

  [*"Tangent line gives an underestimate of $f(a)$"*], [$f''(x) > 0$ (concave up) on the interval between the tangent point and $x = a$.],

  [*"Indeterminate limit $lim_(x arrow.r c) f(x) / g(x)$"*], [Verify $lim f = 0$ and $lim g = 0$ (or $plus.minus infinity$) separately, then apply L'Hopital: $lim f'(x) / g'(x)$.]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — RECTILINEAR PARTICLE MOTION (s(t), v(t), a(t))
// ============================================================================
#section-banner("SECTION 1 • PARTICLE MOTION", "Rectilinear Motion: Velocity, Acceleration & Speed Sign Tests", "Mastering AP Reader justifications for direction changes and speeding up vs. slowing down.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Kinematics Definitions]
        #v(3pt)
        - *Position:* $s(t)$ (or $x(t)$)
        - *Velocity:* $v(t) = s'(t) = (d s)/(d t)$
        - *Speed:* $|v(t)| >= 0$ (always non-negative!)
        - *Acceleration:* $a(t) = v'(t) = s''(t) = (d^2 s)/(d t^2)$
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Speeding Up vs. Slowing Down]
        #v(3pt)
        - *Speeding Up:* $v(t)$ and $a(t)$ have the *same sign* ($v(t) > 0$ and $a(t) > 0$, OR $v(t) < 0$ and $a(t) < 0$).
        - *Slowing Down:* $v(t)$ and $a(t)$ have *opposite signs* ($v(t) > 0$ and $a(t) < 0$, OR $v(t) < 0$ and $a(t) > 0$).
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Complete Particle Motion & Speeding-Up Justification]
    #v(3pt)
    *Problem:* A particle moves along the $x$-axis so that for $t >= 0$, its position is given by $x(t) = t^3 - 9 t^2 + 24 t - 5$.
    - *(a)* Find all times $t > 0$ when the particle changes direction, justifying your answer.
    - *(b)* At $t = 2.5$, is the speed of the particle increasing or decreasing? Give a reason for your answer.
    - *(c)* Find the total distance traveled by the particle during the time interval $0 <= t <= 5$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    - *(a) Velocity & Sign Chart:*
      $ v(t) = x'(t) = 3 t^2 - 18 t + 24 = 3(t^2 - 6 t + 8) = 3(t - 2)(t - 4) $
      - Setting $v(t) = 0$ gives $t = 2$ and $t = 4$.
      - Sign of $v(t)$: for $0 <= t < 2$, $v(t) > 0$; for $2 < t < 4$, $v(t) < 0$; for $t > 4$, $v(t) > 0$.
      - *Justification:* The particle changes direction at $boxed(t = 2 " and " t = 4)$ because $v(t)$ changes sign at both times.
    - *(b) Speeding Up vs. Slowing Down at $t = 2.5$:*
      - Evaluate $v(2.5) = 3(2.5 - 2)(2.5 - 4) = 3(0.5)(-1.5) = -2.25 < 0$.
      - Evaluate $a(t) = v'(t) = 6 t - 18 arrow.r.double a(2.5) = 6(2.5) - 18 = -3 < 0$.
      - *Justification:* At $t = 2.5$, the *speed is increasing* because $v(2.5) < 0$ and $a(2.5) < 0$ have the *same sign*.
    - *(c) Total Distance Traveled on $[0, 5]$ (Sum absolute changes between turning points $t = 2, 4$):*
      - $x(0) = -5$, $x(2) = 8 - 36 + 48 - 5 = 15$, $x(4) = 64 - 144 + 96 - 5 = 11$, $x(5) = 125 - 225 + 120 - 5 = 15$.
      - $"Total Distance" = |x(2) - x(0)| + |x(4) - x(2)| + |x(5) - x(4)| = |15 - (-5)| + |11 - 15| + |15 - 11| = 20 + 4 + 4 = boxed(28)$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 5: SECTION 2 — PART A: RELATED RATES — CONICAL TANKS & SIMILAR TRIANGLES
// ============================================================================
#section-banner("SECTION 2 • PART A", "Related Rates: Conical Tanks & Similar-Triangle Elimination", "Eliminating unwanted variables before differentiating and locking in exact units.")

#callout(
  "The 4-Step Related Rates Execution Protocol",
  [
    1. *Label Variables & Rates:* Assign symbols to every changing quantity, write given rates with explicit $+$ or $-$ signs, and circle the target rate (e.g., $(d h)/(d t)$).
    2. *Write Geometric Equation & Eliminate Extra Variables:* Use similar triangles or Pythagorean theorem so your equation contains *only* variables whose rates are given or sought.
    3. *Differentiate Implicitly With Respect to Time $t$:* Every variable gets a $(d / (d t))$ Chain Rule factor!
    4. *Substitute Snapshot Values & Attach Units:* Plug in instantaneous values *only after* differentiating, solve, and attach compound units.
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Inverted Conical Water Tank Draining & Filling]
    #v(3pt)
    *Problem:* An inverted right-circular conical tank has top radius $R = 4 "m"$ and height $H = 12 "m"$. Water is leaking out of the bottom vertex at a constant rate of $6 "m"^3/"min"$, while fresh water is pumped in at a constant rate of $2 "m"^3/"min"$. Find the rate at which the water level $h$ is changing when the water depth is $h = 5 "m"$.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Net Volume Rate:* $(d V)/(d t) = "rate in" - "rate out" = 2 - 6 = -4 "m"^3/"min"$.
    2. *Similar Triangles Elimination ($r / h = R / H$):*
       $ r / h = 4 / 12 = 1 / 3 arrow.r.double r = h / 3 $
    3. *Substitute $r = h / 3$ into $V = 1/3 pi r^2 h$ BEFORE Differentiating:*
       $ V = 1/3 pi (h / 3)^2 h = (pi / 27) h^3 $
    4. *Differentiate wrt $t$ & Substitute $h = 5 "m"$:*
       $ (d V)/(d t) = (pi / 27) (3 h^2) (d h)/(d t) = (pi / 9) h^2 (d h)/(d t) $
       $ -4 = (pi / 9) (5)^2 (d h)/(d t) arrow.r.double (d h)/(d t) = boxed(-36 / (25 pi) "m/min" approx -0.458 "m/min") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 6: SECTION 2 — PART B: SLIDING LADDERS & ANGULAR RATES (d theta / dt)
// ============================================================================
#section-banner("SECTION 2 • PART B", "Related Rates: Sliding Ladders, Area & Rotating Angles", "Solving Pythagorean and trigonometric rate problems with clean triangle substitution.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Sliding Ladder Base Speed, Triangle Area Rate & Angle Rate]
    #v(3pt)
    *Problem:* A $13 "ft"$ ladder leans against a vertical wall. The bottom of the ladder is pulled away from the wall along level ground at a constant rate of $(d x)/(d t) = +2 "ft/s"$. At the instant when the base is $x = 5 "ft"$ from the wall:
    - *(a)* How fast is the top of the ladder sliding down the wall ($(d y)/(d t)$)?
    - *(b)* At what rate is the area $A = 1/2 x y$ of the triangle formed by the ladder, wall, and ground changing?
    - *(c)* At what rate is the angle $theta$ between the ladder and the ground changing?
    #v(3pt)
    *Step-by-Step Solution:*
    - *Snapshot Geometry ($x = 5 "ft", L = 13 "ft"$):* By Pythagorean theorem, $y = sqrt(13^2 - 5^2) = 12 "ft"$.
    - *(a) Wall Sliding Rate ($x^2 + y^2 = 13^2$):* Differentiate wrt $t$:
      $ 2 x (d x)/(d t) + 2 y (d y)/(d t) = 0 arrow.r.double (5)(2) + (12)(d y)/(d t) = 0 arrow.r.double boxed((d y)/(d t) = -10 / 12 = -5 / 6 "ft/s") $
    - *(b) Triangle Area Rate ($A = 1/2 x y$ — Apply Product Rule wrt $t$):*
      $ (d A)/(d t) = 1/2 [(d x)/(d t) y + x (d y)/(d t)] = 1/2 [(2)(12) + (5)(-5 / 6)] = 1/2 (24 - 25 / 6) = boxed(119 / 12 "ft"^2/"s") $
    - *(c) Angle Rate ($cos theta = x / 13$ — Chosen so numerator has constant denominator $13$!):*
      $ -sin theta (d theta)/(d t) = (1 / 13) (d x)/(d t) $
      From our $5-12-13$ right triangle, $sin theta = y / 13 = 12 / 13$:
      $ -(12 / 13) (d theta)/(d t) = (1 / 13)(2) arrow.r.double boxed((d theta)/(d t) = -2 / 12 = -1 / 6 "rad/s") $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 7: SECTION 3 — LOCAL LINEARIZATION CONCAVITY & L'HOPITAL'S RULE
// ============================================================================
#section-banner("SECTION 3 • LINEARIZATION & L'HOPITAL", "Tangent Over/Underestimates & L'Hopital's Rule Rigor", "Proving tangent approximation bounds via f''(x) and earning full credit on indeterminate limits.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Overestimate vs. Underestimate Proof]
        #v(3pt)
        - *Concave Up ($f''(x) > 0$):* Graph bends *above* its tangent line, so $L(x) < f(x)$ (*Underestimate*).
        - *Concave Down ($f''(x) < 0$):* Graph bends *below* its tangent line, so $L(x) > f(x)$ (*Overestimate*).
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. L'Hopital's Rule AP Reader Protocol]
        #v(3pt)
        1. Show $lim_(x arrow.r c) f(x) = 0$ and $lim_(x arrow.r c) g(x) = 0$ (or $plus.minus infinity$) *separately*.
        2. Never write $= 0 / 0$ or $= infinity / infinity$.
        3. Apply $lim_(x arrow.r c) f(x) / g(x) = lim_(x arrow.r c) f'(x) / g'(x)$.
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Concavity Error Bound & Multi-Step L'Hopital Proof]
    #v(3pt)
    *Part A (Concavity Over/Underestimate):* Let $f(x) = ln(x + 1)$. Approximate $ln(1.2)$ using the tangent line at $x = 0$, and determine whether it is an overestimate or underestimate.
    - *Tangent line at $x = 0$:* $f(0) = 0$, $f'(x) = 1 / (x + 1) arrow.r.double f'(0) = 1$, so $L(x) = x arrow.r.double L(0.2) = boxed(0.2)$.
    - *Second derivative check:* $f''(x) = -1 / (x + 1)^2 < 0$ for all $x > -1$. Because $f$ is *concave down* ($f''(x) < 0$) on $[0, 0.2]$, the tangent line lies *above* the curve, so $0.2$ is an *overestimate* of $ln(1.2)$.
    #v(4pt)
    *Part B (L'Hopital's Rule With Separate Limit Verification):* Evaluate $lim_(x arrow.r 0) (e^(2 x) - 1 - 2 x) / x^2$.
    - *Verify indeterminate hypotheses separately:* $lim_(x arrow.r 0) (e^(2 x) - 1 - 2 x) = 1 - 1 - 0 = 0$ and $lim_(x arrow.r 0) x^2 = 0$.
    - *Apply L'Hopital's Rule twice:*
      $ lim_(x arrow.r 0) (2 e^(2 x) - 2) / (2 x) = lim_(x arrow.r 0) (4 e^(2 x)) / 2 = (4 e^0) / 2 = boxed(2) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: TOP 7 UNIT 04 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 04 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency motion, related rates, linearization, and L'Hopital errors.")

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
  [Plugging snapshot numbers into geometry *before* differentiating],
  [Turns changing quantities into constants whose time derivatives vanish ($0$).],
  [Only substitute *true physical constants* (like fixed ladder length) before taking $d / (d t)$.],

  [*2*],
  [Forgetting the negative sign on decreasing rates (draining, shrinking)],
  [Flips the sign of your final target rate (e.g., positive $d h / d t$ when draining!).],
  [Attach a minus sign immediately to any distance, radius, or volume that is *shrinking*.],

  [*3*],
  [Using Product Rule on $V = 1/3 pi r^2 h$ instead of eliminating $r$ via $r / h = R / H$],
  [Leaves unknown $d r / d t$ in the equation when only $d V / d t$ and $h$ are given.],
  [Substitute $r = (R / H) h$ into $V$ *before* differentiating so $V$ depends only on $h$.],

  [*4*],
  [Saying a particle is "speeding up because $a(t) > 0$"],
  [If $v(t) < 0$ (moving left) and $a(t) > 0$, the particle is actually *slowing down*!],
  [Always check the signs of *both* $v(t)$ and $a(t)$: same sign = speeding up.],

  [*5*],
  [Claiming a particle changes direction simply because $v(c) = 0$],
  [A particle can pause instantaneously ($v(c) = 0$) and continue in the *same* direction.],
  [Prove that $v(t)$ *changes sign* (from $+$ to $-$ or $-$ to $+$) at $t = c$.],

  [*6*],
  [Writing $= 0 / 0$ when setting up L'Hopital's Rule on AP FRQs],
  [AP Readers automatically deduct 1 point for linkage errors involving $= 0 / 0$.],
  [Write separate limits: $lim_(x arrow.r c) "num" = 0$ and $lim_(x arrow.r c) "den" = 0$.],

  [*7*],
  [Reversing concave up ($f'' > 0$) vs. concave down ($f'' < 0$) for over/underestimates],
  [Confuses curve concavity with tangent slope sign ($f'$).],
  [Sketch a quick U-shape ($f'' > 0$): tangent line sits visibly *under* the U (*underestimate*).]
)

#pagebreak()
// ============================================================================
// PAGE 9: TIMED AP FREE-RESPONSE QUESTION 1 (RECTILINEAR PARTICLE MOTION)
// ============================================================================
#section-banner("UNIT 04 • FRQ 1", "Rectilinear Particle Motion, Velocity Signs & Total Distance", "Suggested Time: 15 Minutes • 15 Points • AP Exam Particle Motion Classic")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A particle moves along the $x$-axis so that at time $t >= 0$, its position is given by $x(t) = 2 t^3 - 15 t^2 + 24 t + 10$, where $x$ is measured in meters and $t$ is measured in seconds.

    - *(a)* *(4 pts)* Find the velocity $v(t)$ and acceleration $a(t)$ of the particle at time $t$, and determine all times $t > 0$ at which the particle changes direction. Justify your answer.
    - *(b)* *(4 pts)* At time $t = 3$, is the speed of the particle increasing or decreasing? Give a reason for your answer using $v(3)$ and $a(3)$.
    - *(c)* *(4 pts)* Find the total distance traveled by the particle during the time interval $0 <= t <= 5$.
    - *(d)* *(3 pts)* Find the average velocity of the particle on $[0, 5]$, and determine whether there is any time $t in (0, 5)$ where the instantaneous velocity equals this average velocity.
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
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 2 (CONICAL TANK & SHADOW RATES)
// ============================================================================
#section-banner("UNIT 04 • FRQ 2", "Related Rates: Conical Reservoir & Moving Shadow Geometry", "Suggested Time: 15 Minutes • 15 Points • Similar Triangles & Units Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Part I: A conical paper cup has top radius $R = 3 "cm"$ and depth $H = 9 "cm"$. Water is poured into the cup at a constant rate of $4 pi "cm"^3/"s"$. Part II: Separately, a $6 "ft"$ tall student walks directly away from a $15 "ft"$ tall streetlamp at a constant speed of $5 "ft/s"$.

    - *(a)* *(4 pts)* For the conical cup in Part I, express the volume $V$ of water strictly as a function of water depth $h$, and find the rate $(d h)/(d t)$ at which the water level is rising when $h = 6 "cm"$. Include units.
    - *(b)* *(4 pts)* For the conical cup in Part I, find the rate $(d A)/(d t)$ at which the circular top surface area $A = pi r^2$ of the water is increasing when $h = 6 "cm"$. Include units.
    - *(c)* *(4 pts)* For the student in Part II, let $x$ be the student's distance from the base of the streetlamp and $s$ be the length of the student's shadow. Use similar triangles to find the rate $(d s)/(d t)$ at which the length of the shadow is growing.
    - *(d)* *(3 pts)* Find the speed at which the *tip* of the student's shadow is moving along the ground away from the streetlamp.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 3 (LINEARIZATION & L'HOPITAL)
// ============================================================================
#section-banner("UNIT 04 • FRQ 3", "Local Linearization Concavity Bounds & L'Hopital's Rule", "Suggested Time: 15 Minutes • 15 Points • AP Reader Justification & Limit Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $f$ be a twice-differentiable function such that $f(2) = 5$, $f'(2) = -3$, and $f''(x) = 4 / (x + 2)^2$ for all $x > -2$.

    - *(a)* *(4 pts)* Write an equation for the line tangent to the graph of $f$ at $x = 2$, and use it to approximate $f(2.2)$.
    - *(b)* *(4 pts)* Is your approximation for $f(2.2)$ in part (a) an *overestimate* or an *underestimate* of the true value of $f(2.2)$? Justify your answer using $f''(x)$.
    - *(c)* *(4 pts)* Using L'Hopital's Rule, evaluate $lim_(x arrow.r 2) (f(x) + 3 x - 11) / (x - 2)^2$. Show all limit hypotheses separately.
    - *(d)* *(3 pts)* Evaluate $lim_(x arrow.r 0) (sin(3 x) - 3 x) / (x^3)$ using L'Hopital's Rule.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 4 (RADAR TRACKING & ANGULAR RATE)
// ============================================================================
#section-banner("UNIT 04 • FRQ 4", "Related Rates: Orthogonal Aircraft Tracking & Elevation Angle", "Suggested Time: 15 Minutes • 15 Points • Pythagorean & Trigonometric Rates")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A radar tracking station $S$ sits on flat ground. An aircraft flies horizontally at a constant altitude of $y = 3 "km"$ directly toward the point overhead of station $S$ at a constant ground speed of $400 "km/h"$ (so its horizontal distance $x$ from the point overhead satisfies $(d x)/(d t) = -400 "km/h"$). Let $z$ be the straight-line radar distance from station $S$ to the aircraft, and let $theta$ be the angle of elevation from station $S$ to the aircraft.

    - *(a)* *(4 pts)* At the instant when the horizontal distance is $x = 4 "km"$, find the rate $(d z)/(d t)$ at which the straight-line radar distance $z$ is changing. Include units.
    - *(b)* *(4 pts)* At the same instant ($x = 4 "km"$), find the rate $(d theta)/(d t)$ (in radians per hour) at which the angle of elevation $theta$ is increasing.
    - *(c)* *(4 pts)* Suppose instead that two cars leave an intersection at the same time: Car A travels north at $60 "mph"$ and Car B travels east at $80 "mph"$. How fast is the straight-line distance between the two cars increasing $2$ hours after leaving the intersection?
    - *(d)* *(3 pts)* Interpret the physical meaning of your answer in part (a) in one complete sentence with proper units and time reference.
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
      STUDENT CALCULATION WORKSPACE — FRQ 4
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 04 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - $v(t) = 6 t^2 - 30 t + 24 = 6(t - 1)(t - 4)$, $a(t) = 12 t - 30$ *(2 pts)*. $v(t)$ changes sign from $+$ to $-$ at $t = 1$ and $-$ to $+$ at $t = 4$, so the particle changes direction at $boxed(t = 1 "s and " t = 4 "s")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $v(3) = 6(2)(-1) = -12 "m/s" < 0$ and $a(3) = 36 - 30 = +6 "m/s"^2 > 0$ *(2 pts)*. Since $v(3)$ and $a(3)$ have *opposite signs*, the *speed is decreasing* at $t = 3$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $x(0) = 10$, $x(1) = 21$, $x(4) = -6$, $x(5) = 5$: $"Distance" = |21 - 10| + |-6 - 21| + |5 - (-6)| = 11 + 27 + 11 = boxed(49 "m")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $v_"avg" = (x(5) - x(0)) / (5 - 0) = (5 - 10) / 5 = boxed(-1 "m/s")$ *(1.5 pts)*. Since $x(t)$ is differentiable on $[0, 5]$, by MVT there is at least one $t in (0, 5)$ with $v(t) = -1 "m/s"$ *(1.5 pts)*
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
    - Similar triangles $r / h = 3 / 9 = 1 / 3 arrow.r.double r = h / 3$, so $V(h) = 1/3 pi (h / 3)^2 h = (pi / 27) h^3$ *(2 pts)*. Differentiating: $4 pi = (pi / 9)(6)^2 (d h)/(d t) arrow.r.double boxed((d h)/(d t) = 1 "cm/s")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $A = pi r^2 = (pi / 9) h^2 arrow.r.double (d A)/(d t) = (2 pi / 9) h (d h)/(d t) = (2 pi / 9)(6)(1) = boxed((4 pi) / 3 "cm"^2/"s")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Similar triangles $6 / s = 15 / (x + s) arrow.r.double 6 x + 6 s = 15 s arrow.r.double s = (2 / 3) x$ *(2 pts)*. Differentiating: $(d s)/(d t) = (2 / 3)(5) = boxed(10 / 3 "ft/s")$ *(2 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Tip position $X = x + s arrow.r.double (d X)/(d t) = (d x)/(d t) + (d s)/(d t) = 5 + 10 / 3 = boxed(25 / 3 "ft/s")$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 05
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 04 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Tangent line: $y - 5 = -3(x - 2)$ *(2 pts)*; approximation: $f(2.2) approx 5 - 3(0.2) = boxed(4.4)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Since $f''(x) = 4 / (x + 2)^2 > 0$ for all $x > -2$, $f$ is *concave up* on $[2, 2.2]$; therefore the tangent line lies below the curve and $4.4$ is an *underestimate* *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $lim_(x arrow.r 2) (f(x) + 3 x - 11) = 5 + 6 - 11 = 0$ and $lim_(x arrow.r 2) (x - 2)^2 = 0$ *(1 pt)*. Applying L'Hopital twice: $lim_(x arrow.r 2) (f'(x) + 3) / (2(x - 2)) = lim_(x arrow.r 2) (f''(x)) / 2 = f''(2) / 2 = (4 / 16) / 2 = boxed(1 / 8)$ *(3 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $lim_(x arrow.r 0) (3 cos(3 x) - 3) / (3 x^2) = lim_(x arrow.r 0) (-9 sin(3 x)) / (6 x) = lim_(x arrow.r 0) (-27 cos(3 x)) / 6 = -27 / 6 = boxed(-9 / 2)$ *(3 pts)*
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
    - $x^2 + 3^2 = z^2 arrow.r.double z = 5 "km"$; $2 x (d x)/(d t) = 2 z (d z)/(d t) arrow.r.double (4)(-400) = (5)(d z)/(d t) arrow.r.double boxed((d z)/(d t) = -320 "km/h")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
      - $cot theta = x / 3$ (or $tan theta = 3 / x$): $sec^2 theta (d theta)/(d t) = (-3 / x^2)(d x)/(d t)$. With $cos theta = 4 / 5$ ($sec^2 theta = 25 / 16$): $(25 / 16)(d theta)/(d t) = (-3 / 16)(-400) = 75 arrow.r.double boxed((d theta)/(d t) = 48 "rad/h")$ *(4 pts)*

  ],
  [*4 pts*],
  [*(c)*],
  [
    - At $t = 2 "h"$, $x = 160 "mi", y = 120 "mi", z = 200 "mi"$: $z (d z)/(d t) = x (d x)/(d t) + y (d y)/(d t) arrow.r.double 200 (d z)/(d t) = (160)(80) + (120)(60) = 20000 arrow.r.double boxed((d z)/(d t) = 100 "mph")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - *"At the instant when the aircraft is $4 "km"$ horizontally from the point overhead of station $S$, the straight-line radar distance between the station and the aircraft is decreasing at a rate of $320 "km/h"$."* *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 04 Complete (60 Rubric Points) • Bridge to Unit 05: Analytical Applications of Differentiation",
  [
    In Unit 04, you used $f'$ and $f''$ to analyze motion and rates. In *Unit 05: Analytical Applications of Differentiation*, we unlock the *Mean Value Theorem (MVT)*, *First & Second Derivative Tests*, *Absolute Extrema (Candidates Test)*, *Graphing $f$ from $f'$*, and *Applied Optimization*!
  ]
)
