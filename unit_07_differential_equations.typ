// ============================================================================
// AP CALCULUS AB & BC — UNIT 07 MASTERY VAULT
// Unit 07: Differential Equations (unit_07_differential_equations.typ)
// Chunk 1A (Pages 1–2): Cover Page & Master Differential Equations Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 07* #h(1fr) *Differential Equations*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 07 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 07 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 28pt, fill: primary-navy, hyphenate: false)[
  UNIT 07: DIFFERENTIAL EQUATIONS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Slope Fields, Separation of Variables, Euler's Method & Logistic Growth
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[6–12%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight (AB & BC)] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Guaranteed 5–6 point Separation FRQ every May]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[5-Step Lock] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Separation Rubric] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Zero points awarded if variables are not separated]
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
  UNIT 07 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Differential Equations Decision Matrix & 10-Phrase Decoder:* Classifying slope fields, separation of variables, Euler's Method, and logistic models.],
  [*Pages 4–5*], [*Section 1 — Slope Fields & Verifying Solutions:* Sketching tangent segments, matching differential equations to slope fields, and implicit concavity.],
  [*Pages 6–7*], [*Section 2 — Separation of Variables & Exponential Models:* Earning all 5 AP Reader rubric points, domain restrictions, and Newton's Law of Cooling.],
  [*Pages 8–9*], [*Section 3 (BC Exclusive) — Euler's Method & Logistic Growth + Top 7 Score Killers:* Step-by-step Euler tables and carrying-capacity inflection proofs.],
  [*Pages 10–14*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level slope field, separation, Euler, and logistic FRQ practice.]
)

#v(1fr)
#callout(
  "The Golden Rule of Separation of Variables: Separate FIRST or Earn 0/5 Points!",
  [
    On AP Calculus Free-Response Questions, Separation of Variables is typically worth *5 or 6 points*—and the AP Reader rubric explicitly states: *"0 out of 5 points if there is no separation of variables."* Always get all $y$-terms with $d y$ on the left and all $x$-terms with $d x$ on the right *before* integrating either side!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER DIFFERENTIAL EQUATIONS SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Differential Equations Setup Decision Matrix", "How to classify any differential equation and select the exact solution method in 15 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Differential Equation Type],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Method],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Equation & Execution Rule],
  ),

  [*Product/Ratio Form* $(d y)/(d x) = g(x) h(y)$],
  [Separation of Variables],
  [Divide by $h(y)$ and multiply by $d x$: $integral (1 / h(y)) d y = integral g(x) d x$; add $+ C$ immediately upon integrating!],

  [*Rate Proportional to Amount* $(d y)/(d t) = k y$],
  [Exponential Growth / Decay],
  [Direct general solution: $y(t) = y_0 e^(k t)$ ($k > 0$ growth, $k < 0$ decay).],

  [*Slope Field Sketching or Matching*],
  [Zero-Slope & Variable Dependence Check],
  [Check where $(d y)/(d x) = 0$ (horizontal dashes), where $(d y)/(d x)$ is undefined, and whether slopes depend only on $x$ or only on $y$.],

  [*Numerical Step Approximation* (BC)],
  [Euler's Method ($Delta x = h$)],
  [Start at $(x_0, y_0)$ and repeat $y_(n+1) = y_n + (d y)/(d x)|_((x_n, y_n)) dot Delta x$ for each step.],

  [*Carrying-Capacity Growth* (BC)],
  [Logistic Differential Equation],
  [$(d P)/(d t) = k P (1 - P / L)$: limiting capacity $lim_(t arrow.r infinity) P(t) = L$; fastest growth ($P'' = 0$) occurs at $P = L / 2$.]
)

#v(8pt)

#callout(
  "Why You Should Solve for +C Immediately After Integrating (Before Solving for y)",
  [
    In Separation of Variables, plug in the initial condition $(x_0, y_0)$ *right after integrating both sides*—before taking exponentials, square roots, or reciprocals! Solving for $C$ early prevents algebra mistakes with $plus.minus$ signs and $e^C$ constants. Also check the sign of your initial $y_0$ when resolving $|y| = A e^(g(x))$ or $y = plus.minus sqrt(...)$!
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 07 Hidden-Clue Word-Problem Translations", "Decode College Board differential equation, slope field, Euler, and logistic phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Rate of change of $y$ is proportional to $y$"*], [$(d y)/(d t) = k y arrow.r.double y(t) = y_0 e^(k t)$ (exponential growth/decay).],

  [*"Rate of cooling is proportional to temperature difference $T - T_"env"$ "*], [Newton's Law of Cooling: $(d T)/(d t) = -k (T - T_"env") arrow.r.double T(t) = T_"env" + (T_0 - T_"env") e^(-k t)$.],

  [*"Find the particular solution $y = f(x)$ with $f(x_0) = y_0$"*], [Separate variables, integrate both sides with $+ C$, plug in $(x_0, y_0)$ to find $C$, and isolate $y = f(x)$.],

  [*"Verify that $y = f(x)$ is a solution to the differential equation"*], [Compute $f'(x)$ and substitute *both* $f(x)$ and $f'(x)$ into the differential equation to show equality (do not integrate!).],

  [*"Slope field dashes are identical along every horizontal line"*], [$(d y)/(d x)$ depends *only on $y$* (autonomous ODE: $(d y)/(d x) = f(y)$, no $x$ in the formula).],

  [*"Slope field dashes are identical along every vertical line"*], [$(d y)/(d x)$ depends *only on $x$* ($(d y)/(d x) = f(x)$, no $y$ in the formula).],

  [*"Determine concavity of solution curve $y = f(x)$ at $(x_0, y_0)$"*], [Differentiate $(d y)/(d x)$ implicitly wrt $x$ to find $(d^2 y)/(d x^2)$ and evaluate at $(x_0, y_0)$.],

  [*"Use Euler's Method with two equal steps to approximate $f(b)$" (BC)*], [Step size $Delta x = (b - a) / 2$; repeat $y_(n+1) = y_n + f'(x_n, y_n) Delta x$ twice.],

  [*"Population grows logistically with carrying capacity $L$" (BC)*], [$(d P)/(d t) = k P (1 - P / L)$ (also written $(k / L) P (L - P)$); $lim_(t arrow.r infinity) P(t) = L$ for any $P_0 > 0$.],

  [*"When is the logistic population growing fastest?" (BC)*], [At half the carrying capacity: $P = L / 2$ (where $(d^2 P)/(d t^2) = 0$ and $(d P)/(d t) = (k L) / 4$).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — SLOPE FIELDS & IMPLICIT SECOND DERIVATIVES
// ============================================================================
#section-banner("SECTION 1 • SLOPE FIELDS & CONCAVITY", "Slope Fields, Solution Verification & Concavity Analysis", "Matching differential equations to slope fields and proving concavity via d^2y/dx^2.")

#callout(
  "4-Point Visual Checklist for Matching Slope Fields on AP Multiple Choice",
  [
    1. *Zero Slopes ($(d y)/(d x) = 0$):* Locate all horizontal tangent dashes (e.g., along $y = x$, $x = 0$, or $y = 2$).
    2. *Undefined Slopes:* Look for missing dashes or vertical slopes where the denominator equals $0$.
    3. *Variable Dependence:* Identical rows $arrow.r$ function of $y$ only; identical columns $arrow.r$ function of $x$ only.
    4. *Quadrant Sign Check:* Pick one test point like $(1, 1)$ or $(-1, 2)$ and verify whether the dash tilts up ($+$) or down ($-$).
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Slope Field Evaluation & Concavity Proof at a Point]
    #v(3pt)
    *Problem:* Consider the differential equation $(d y)/(d x) = (2 x - y) / 2$.
    - *(a)* Find the slope of the solution curve passing through $(1, -2)$ and $(2, 4)$.
    - *(b)* Derive $(d^2 y)/(d x^2)$ in terms of $x$ and $y$, and determine whether the particular solution passing through $(1, -2)$ is concave up or concave down at $(1, -2)$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    - *(a) Pointwise Slopes:*
      - At $(1, -2)$: $(d y)/(d x) |_(1, -2) = (2(1) - (-2)) / 2 = 4 / 2 = boxed(2)$.
      - At $(2, 4)$: $(d y)/(d x) |_(2, 4) = (2(2) - 4) / 2 = boxed(0)$ (horizontal tangent dash!).
    - *(b) Second Derivative via Implicit Differentiation wrt $x$:*
      $ (d^2 y)/(d x^2) = d / (d x) [x - 1/2 y] = 1 - 1/2 (d y)/(d x) = 1 - 1/2 ((2 x - y) / 2) = boxed(1 - (2 x - y) / 4) $
      - Evaluate at $(1, -2)$: $(d^2 y)/(d x^2) |_(1, -2) = 1 - (2(1) - (-2)) / 4 = 1 - 1 = 0$ — or check $(0, -2)$ where $(d y)/(d x) = 1$ and $(d^2 y)/(d x^2) = 1 - 1/2(1) = +1/2 > 0$ (*concave up*).
  ]
)

#pagebreak()
// ============================================================================
// PAGE 5: SECTION 2 — PART A: SEPARATION OF VARIABLES (5-POINT AP PROTOCOL)
// ============================================================================
#section-banner("SECTION 2 • PART A", "Separation of Variables: The 5-Point AP Reader Protocol", "Separating dy and dx, integrating with +C, resolving absolute values, and isolating y = f(x).")

#callout(
  "How AP Readers Grade a 5-Point Separation of Variables FRQ",
  [
    - *Point 1 (Separation):* Algebraically separate all $y$-terms with $d y$ and all $x$-terms with $d x$ ($0/5$ points if not separated!).
    - *Points 2 & 3 (Antiderivatives):* Correctly integrate the left-hand $y$-integral ($1$ pt) and right-hand $x$-integral ($1$ pt).
    - *Point 4 (Constant of Integration + Initial Condition):* Write $+ C$ immediately upon integrating and substitute $(x_0, y_0)$ to find $C$.
    - *Point 5 (Solve for $y = f(x)$ + Domain):* Isolate $y$ explicitly, selecting the correct $+$ or $-$ branch matching $y_0$.
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Particular Solution With Negative Initial Value & Domain Check]
    #v(3pt)
    *Problem:* Find the particular solution $y = f(x)$ to the differential equation $(d y)/(d x) = (2 x) / (y - 1)$ with initial condition $f(2) = -3$, and state the domain on which the solution is valid.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    1. *Separate Variables ($y$ with $d y$, $x$ with $d x$):*
       $ (y - 1) d y = 2 x d x $
    2. *Integrate Both Sides & Include $+ C$ Immediately:*
       $ integral (y - 1) d y = integral 2 x d x arrow.r.double 1/2 y^2 - y = x^2 + C $
    3. *Substitute Initial Condition $(2, -3)$ Immediately to Find $C$:*
       $ 1/2 (-3)^2 - (-3) = (2)^2 + C arrow.r.double 9/2 + 3 = 4 + C arrow.r.double 15/2 = 4 + C arrow.r.double C = 7 / 2 $
    4. *Isolate $y$ Using Quadratic Formula or Completing the Square:*
       $ y^2 - 2 y = 2 x^2 + 7 arrow.r.double (y - 1)^2 = 2 x^2 + 8 arrow.r.double y - 1 = plus.minus sqrt(2 x^2 + 8) $
    5. *Select Correct Sign Branch Matching $y(2) = -3 < 1$:*
       - Since $y(2) = -3$ requires $1 - sqrt(16) = 1 - 4 = -3$, choose the *negative* square root:
         $ y = f(x) = boxed(1 - sqrt(2 x^2 + 8)), quad "valid for all } x in (-infinity, infinity)" $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 6: SECTION 2 — PART B: EXPONENTIAL MODELS & NEWTON'S LAW OF COOLING
// ============================================================================
#section-banner("SECTION 2 • PART B", "Exponential Growth/Decay & Newton's Law of Cooling", "Modeling proportional rates and solving shifted exponential cooling differential equations.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.2: Newton's Law of Cooling Derivation & Half-Difference Shortcut]
    #v(3pt)
        *Problem:* A cup of coffee at $95^degree"C"$ is placed in a room kept at constant ambient temperature $20^degree"C"$. The temperature $T(t)$ (in $degree"C"$) satisfies $(d T)/(d t) = -k (T - 20)$. After $5$ minutes, the coffee cools to $70^degree"C"$. Find $T(t)$ and the temperature at $t = 15$ minutes.
    #v(3pt)
    *Step-by-Step Solution:*
    1. *Separate Variables & Integrate ($T > 20$):*
       $ (d T) / (T - 20) = -k d t arrow.r.double ln |T - 20| = -k t + C arrow.r.double T(t) = 20 + A e^(-k t) $
    2. *Apply Initial Condition $T(0) = 95$:*
       $ 95 = 20 + A e^0 arrow.r.double A = 75 arrow.r.double T(t) = 20 + 75 e^(-k t) $
    3. *Use $T(5) = 70$ to Solve for $e^(-5 k)$ (Keep $e^(-5 k)$ Intact!):*
       $ 70 = 20 + 75 e^(-5 k) arrow.r.double 50 = 75 e^(-5 k) arrow.r.double e^(-5 k) = 50 / 75 = 2 / 3 $
    4. *Evaluate $T(15)$ Using Exponent Laws ($e^(-15 k) = (e^(-5 k))^3$):*
       $ T(15) = 20 + 75 (2 / 3)^3 = 20 + 75 (8 / 27) = 20 + 200 / 9 = boxed(380 / 9 ^degree"C" approx 42.22^degree"C") $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 7: SECTION 3 (BC EXCLUSIVE) — EULER'S METHOD & LOGISTIC GROWTH MODELS
// ============================================================================
#section-banner("SECTION 3 • BC EXCLUSIVE", "Euler's Method & Logistic Differential Equations", "Executing multi-step numerical approximations and mastering carrying-capacity logistic models.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Euler's Method Step-by-Step Formula]
        #v(3pt)
        Given $(d y)/(d x) = F(x, y)$, initial point $(x_0, y_0)$, and step size $Delta x = (x_"target" - x_0) / n$:
        $ x_(k+1) = x_k + Delta x $
        $ y_(k+1) = y_k + F(x_k, y_k) dot Delta x $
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Logistic Differential Equation Properties]
        #v(3pt)
        $ (d P)/(d t) = k P (1 - P / L) quad arrow.r.double quad P(t) = L / (1 + A e^(-k t)) $
        - *Carrying Capacity:* $lim_(t arrow.r infinity) P(t) = L$ (for all $P_0 > 0$).
        - *Fastest Growth ($P'' = 0$):* Occurs at $P = L / 2$, with max rate $(d P)/(d t)_"max" = (k L) / 4$.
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1 (BC): Two-Step Euler's Method & Logistic Carrying Capacity]
    #v(3pt)
    *Part A (Euler's Method):* Let $y = f(x)$ satisfy $(d y)/(d x) = 2 x - y$ with $f(1) = 3$. Use Euler's Method with two equal steps to approximate $f(2)$.
    - *Step Size:* $Delta x = (2 - 1) / 2 = 0.5$.
    - *Step 1 ($x_0 = 1, y_0 = 3 arrow.r x_1 = 1.5$):*
      $ m_0 = 2(1) - 3 = -1 arrow.r.double y_1 = 3 + (-1)(0.5) = 2.5 $
    - *Step 2 ($x_1 = 1.5, y_1 = 2.5 arrow.r x_2 = 2.0$):*
      $ m_1 = 2(1.5) - 2.5 = 0.5 arrow.r.double y_2 = 2.5 + (0.5)(0.5) = boxed(2.75) $
    #v(4pt)
    *Part B (Logistic Growth):* A fish population satisfies $(d P)/(d t) = 0.4 P - 0.0005 P^2$ with $P(0) = 120$.
    - *Factor into standard form $(d P)/(d t) = k P (1 - P / L)$:*
            $ (d P)/(d t) = 0.4 P (1 - P / 800) arrow.r.double "Carrying capacity " L = boxed(800), quad "Intrinsic rate " k = boxed(0.4) $
    - *Fastest population growth occurs when $P = 800 / 2 = boxed(400)$, at rate $(d P)/(d t) = 0.4(400)(1/2) = boxed(80 "fish/yr")$.*
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: TOP 7 UNIT 07 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 07 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency separation of variables, slope field, Euler, and logistic errors.")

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
  [Integrating $(d y)/(d x) = x + y$ without separating variables],
  [AP Readers award *0 out of 5 points* if variables are not separated via multiplication/division.],
  [Only separate products/ratios $(d y)/(d x) = g(x) h(y)$; never separate sums by subtracting $y d x$.],

  [*2*],
  [Adding $+ C$ *after* exponentiating ($y = e^(x^2) + C$ instead of $C e^(x^2)$)],
  [Exponentiating $ln |y| = x^2 + C$ gives $|y| = e^(x^2 + C) = e^C e^(x^2) = A e^(x^2)$, a *multiplier*!],
  [Always write $+ C$ immediately on the integration line and plug in $(x_0, y_0)$ right away.],

  [*3*],
  [Choosing $+sqrt(...)$ when the initial condition has $y_0 < 0$],
  [$sqrt(u)$ is always non-negative, so it cannot equal a negative initial value $y(x_0) = -3$.],
  [Check $y(x_0)$ after taking $plus.minus sqrt(...)$ and keep the $-$ sign whenever $y_0 < 0$.],

  [*4*],
  [Forgetting $(d y)/(d x)$ when differentiating $(d y)/(d x)$ implicitly to find $(d^2 y)/(d x^2)$],
  [Because $y$ is a function of $x$, differentiating $y$ wrt $x$ produces $(d y)/(d x)$, not $1$.],
  [Substitute the original expression for $(d y)/(d x)$ into $(d^2 y)/(d x^2)$ at the end.],

  [*5*],
  [In Euler's Method, using the *new* $x_(k+1)$ instead of the *current* $x_k$ for slope],
  [Each Euler step uses the tangent slope at the *start* of that subinterval $(x_k, y_k)$.],
  [Build a 4-column table $(x_k, y_k, m_k, Delta y = m_k Delta x)$ so you never mix indices.],

  [*6*],
  [Forgetting to factor out $k P$ in logistic equations before reading $L$],
  [In $(d P)/(d t) = 0.2 P - 0.001 P^2$, carrying capacity is $0.2 / 0.001 = 200$, not $0.001$!],
  [Always factor into $(d P)/(d t) = k P (1 - P / L)$ first so $L$ is clearly visible.],

  [*7*],
  [Confusing logistic inflection time $t$ with inflection population $P = L / 2$],
  [Fastest growth occurs when *population* reaches $P = L / 2$, not at $t = L / 2$.],
  [Plug $P = L / 2$ into $P(t)$ if asked for the *time* $t$ of maximum growth rate.]
)

#pagebreak()
// ============================================================================
// PAGE 9: TIMED AP FREE-RESPONSE QUESTION 1 (SEPARATION OF VARIABLES & CONCAVITY)
// ============================================================================
#section-banner("UNIT 07 • FRQ 1", "Separation of Variables, Slope Analysis & Second-Derivative Concavity", "Suggested Time: 15 Minutes • 15 Points • #1 AP Calculus AB & BC FRQ Staple")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the differential equation $(d y)/(d x) = (2 x - 2) / y^2$ for $y != 0$. Let $y = f(x)$ be the particular solution to the differential equation with the initial condition $f(3) = 2$.

    - *(a)* *(4 pts)* Write an equation for the line tangent to the graph of $f$ at $x = 3$, and use it to approximate $f(3.2)$.
    - *(b)* *(4 pts)* Find $(d^2 y)/(d x^2)$ in terms of $x$ and $y$. Determine whether the graph of $f$ is concave up or concave down at $(3, 2)$, and state whether your approximation in part (a) is an overestimate or underestimate.
    - *(c)* *(5 pts)* Find the particular solution $y = f(x)$ with initial condition $f(3) = 2$.
    - *(d)* *(2 pts)* State the domain of the particular solution $y = f(x)$ found in part (c).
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
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 2 (CONTEXTUAL SEPARATION MODEL)
// ============================================================================
#section-banner("UNIT 07 • FRQ 2", "Contextual Differential Equation: Heating & Cooling Rate Model", "Suggested Time: 15 Minutes • 15 Points • Separation of Variables & Limit Behavior")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A metal ingot is removed from a furnace and placed in a cooling bath. At time $t >= 0$ minutes, the temperature $H$ (in degrees Celsius) of the ingot is modeled by the differential equation:
    $ (d H)/(d t) = -1/4 (H - 30) $
    where $H(0) = 230$ degrees Celsius.

    - *(a)* *(4 pts)* Use the line tangent to the graph of $H$ at $t = 0$ to approximate the temperature of the ingot at time $t = 2$ minutes.
    - *(b)* *(3 pts)* Find $(d^2 H)/(d t^2)$ in terms of $H$, and use $(d^2 H)/(d t^2)$ to explain why the graph of $H$ is concave up for all $t >= 0$.
    - *(c)* *(6 pts)* Find the particular solution $H = H(t)$ to the differential equation with initial condition $H(0) = 230$.
    - *(d)* *(2 pts)* Evaluate $lim_(t arrow.r infinity) H(t)$ and interpret its physical meaning in the context of the problem.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 3 (BC — EULER'S METHOD & SEPARATION)
// ============================================================================
#section-banner("UNIT 07 • FRQ 3 (BC)", "Euler's Method Approximation vs. Exact Particular Solution", "Suggested Time: 15 Minutes • 15 Points • AP Calculus BC Numerical & Analytical")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the differential equation $(d y)/(d x) = x (y - 1)$ with the initial condition $f(0) = 4$, where $y = f(x)$ is the particular solution.

    - *(a)* *(5 pts)* Use Euler's Method, starting at $x = 0$ with two steps of equal size, to approximate $f(1)$. Show the computation for each step clearly.
    - *(b)* *(6 pts)* Find the exact particular solution $y = f(x)$ to the differential equation $(d y)/(d x) = x (y - 1)$ with $f(0) = 4$.
    - *(c)* *(2 pts)* Compute the exact value of $f(1)$ from part (b) and find the approximation error $|f(1) - y_"Euler"|$.
    - *(d)* *(2 pts)* Explain why Euler's Method underestimated $f(1)$ on $[0, 1]$ using the concavity of $f(x)$.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 4 (BC — LOGISTIC GROWTH MODEL)
// ============================================================================
#section-banner("UNIT 07 • FRQ 4 (BC)", "Logistic Differential Equation, Inflection Rate & Particular Solution", "Suggested Time: 15 Minutes • 15 Points • AP Calculus BC Logistic Mastery")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* A wildlife sanctuary introduces an endangered bird species into a protected wetland. The bird population $P(t)$ at time $t >= 0$ years satisfies the logistic differential equation:
    $ (d P)/(d t) = 0.3 P - 0.0006 P^2 $
    with initial population $P(0) = 100$ birds.

    - *(a)* *(3 pts)* State the carrying capacity $L$ of the wetland, and evaluate $lim_(t arrow.r infinity) P(t)$ and $lim_(t arrow.r infinity) (d P)/(d t)$.
    - *(b)* *(4 pts)* Find the population $P$ at which the growth rate $(d P)/(d t)$ is greatest, and calculate that maximum growth rate (with units).
    - *(c)* *(4 pts)* Find $(d^2 P)/(d t^2)$ in terms of $P$, and verify that $(d^2 P)/(d t^2) = 0$ at the population found in part (b).
    - *(d)* *(4 pts)* Using the standard logistic solution formula $P(t) = L / (1 + A e^(-k t))$, determine the constants $L, A$, and $k$ for $P(0) = 100$, and find the exact time $t$ when the population reaches $250$ birds.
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
#section-banner("READER RUBRICS • PART 1", "Unit 07 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Slope at $(3, 2)$: $(d y)/(d x) = (2(3) - 2) / 2^2 = 4 / 4 = 1$. Tangent line: $boxed(y - 2 = 1(x - 3))$ *(2 pts)*; approximation: $f(3.2) approx 2 + 1(0.2) = boxed(2.2)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $(d^2 y)/(d x^2) = (y^2 (2) - (2 x - 2)(2 y y')) / y^4$. At $(3, 2)$ with $y' = 1$: $(4(2) - 4(4)(1)) / 16 = -8 / 16 = boxed(-1 / 2) < 0$ (*concave down*, so $2.2$ is an *overestimate*) *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Separate: $y^2 d y = (2 x - 2) d x arrow.r.double 1/3 y^3 = x^2 - 2 x + C$ *(3 pts)*. Plug in $(3, 2)$: $8 / 3 = 9 - 6 + C arrow.r.double C = -1 / 3$. Solve: $y^3 = 3 x^2 - 6 x - 1 arrow.r.double boxed(y = (3 x^2 - 6 x - 1)^(1/3))$ *(2 pts)*
  ],
  [*5 pts*],
  [*(d)*],
  [
    - Requires $y != 0 arrow.r.double 3 x^2 - 6 x - 1 != 0 arrow.r.double x != 1 plus.minus 2 / sqrt(3)$. Connected interval containing $x = 3$: $boxed((1 + 2 / sqrt(3), infinity))$ *(2 pts)*
  ],
  [*2 pts*]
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
    - Slope at $t = 0$: $(d H)/(d t) = -1/4 (230 - 30) = -50 ^degree"C/min"$. Tangent line $H(t) approx 230 - 50 t arrow.r.double H(2) approx 230 - 100 = boxed(130 ^degree"C")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $(d^2 H)/(d t^2) = -1/4 (d H)/(d t) = (-1/4)(-1/4 (H - 30)) = boxed(1/16 (H - 30))$. Since $H > 30$ for all $t >= 0$, $(d^2 H)/(d t^2) > 0$, so $H$ is *concave up* *(3 pts)*
  ],
  [*3 pts*],
  [*(c)*],
  [
    - Separate: $(d H)/(H - 30) = -1/4 d t arrow.r.double ln|H - 30| = -1/4 t + C$. Using $H(0) = 230$: $C = ln 200 arrow.r.double boxed(H(t) = 30 + 200 e^(-t / 4))$ *(6 pts)*
  ],
  [*6 pts*],
  [*(d)*],
  [
    - $lim_(t arrow.r infinity) H(t) = 30 + 0 = boxed(30 ^degree"C")$: the ingot's temperature approaches the $30 ^degree"C"$ cooling bath temperature over time *(2 pts)*
  ],
  [*2 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 08
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 07 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Step size $Delta x = 0.5$. Step 1 ($x_0 = 0, y_0 = 4$): $m_0 = 0(3) = 0 arrow.r.double y_1 = 4 + 0(0.5) = 4$. Step 2 ($x_1 = 0.5, y_1 = 4$): $m_1 = 0.5(3) = 1.5 arrow.r.double y_2 = 4 + 1.5(0.5) = boxed(4.75)$ *(5 pts)*
  ],
  [*5 pts*],
  [*(b)*],
  [
    - Separate: $(d y)/(y - 1) = x d x arrow.r.double ln|y - 1| = 1/2 x^2 + C$. Using $f(0) = 4$: $ln 3 = C arrow.r.double boxed(f(x) = 1 + 3 e^(x^2 / 2))$ *(6 pts)*
  ],
  [*6 pts*],
  [*(c)*],
  [
    - Exact $f(1) = 1 + 3 e^(1/2) approx 5.946$; error $= |(1 + 3 e^(1/2)) - 4.75| = boxed(3 e^(1/2) - 3.75 approx 1.196)$ *(2 pts)*
  ],
  [*2 pts*],
  [*(d)*],
  [
    - $f''(x) = 3 e^(x^2 / 2)(1 + x^2) > 0$ on $[0, 1]$, so $f$ is *concave up* and Euler tangent steps lie below the curve (*underestimate*) *(2 pts)*
  ],
  [*2 pts*]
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
    - Factor $(d P)/(d t) = 0.3 P (1 - P / 500) arrow.r.double boxed(L = 500 "birds")$, $lim_(t arrow.r infinity) P(t) = boxed(500)$, $lim_(t arrow.r infinity) (d P)/(d t) = boxed(0)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(b)*],
  [
    - Fastest growth at $P = L / 2 = boxed(250 "birds")$; max rate $= 0.3(250)(1 - 250 / 500) = boxed(37.5 "birds/year")$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $(d^2 P)/(d t^2) = (0.3 - 0.0012 P)(d P)/(d t) = boxed(0.3 (1 - P / 250)(0.3 P - 0.0006 P^2))$; plugging in $P = 250$ gives $1 - 250 / 250 = boxed(0)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $L = 500, k = 0.3$, and $100 = 500 / (1 + A) arrow.r.double A = 4$. Setting $500 / (1 + 4 e^(-0.3 t)) = 250 arrow.r.double 4 e^(-0.3 t) = 1 arrow.r.double boxed(t = (ln 4) / 0.3 "years")$ *(4 pts)*
  ],
  [*4 pts*]
)

#v(6pt)
#callout(
  "Unit 07 Complete (60 Rubric Points) • Bridge to Unit 08: Applications of Integration",
  [
    In Unit 07, you solved differential equations for unknown functions. In *Unit 08: Applications of Integration*, we apply definite integrals to geometry and kinematics — computing *Average Value*, *Area Between Curves* ($d x$ and $d y$ slicing), *Volumes by Cross-Sections, Disks & Washers*, and *Arc Length (BC)*!
  ]
)
