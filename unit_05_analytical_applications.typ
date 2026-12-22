// ============================================================================
// AP CALCULUS AB & BC — UNIT 05 MASTERY VAULT
// Unit 05: Analytical Applications of Differentiation
// Chunk 1A (Pages 1–2): Cover Page & Master Analytical Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus AB & BC — Unit 05* #h(1fr) *Analytical Applications of Differentiation*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 05 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 05 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS AB & BC MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 05: ANALYTICAL APPLICATIONS OF DERIVATIVES
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: MVT Proofs, Candidates Test, Graph-of-f' Analysis & Optimization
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[15–18%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight (AB)] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[8–11% on BC • #1 highest-weighted unit on AB]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[Graph of f'] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[#1 AP FRQ Archetype] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Extrema, concavity & inflection proofs from f']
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
  UNIT 05 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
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
  [*Pages 2–3*], [*Analytical Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing between MVT, Candidates Test, 1st/2nd Derivative Tests, and Optimization.],
  [*Pages 4–5*], [*Section 1 — Mean Value Theorem (MVT) & Candidates Test:* Exact AP Reader MVT hypothesis scripts and closed-interval absolute extrema tables.],
  [*Pages 6–7*], [*Section 2 — Curve Sketching & Reading the Graph of `f'(x)`:* Connecting signs and slopes of `f'` to extrema, concavity, and inflection points of `f`.],
  [*Pages 8–9*], [*Section 3 — Applied Optimization + Top 7 Unit 05 Score Killers:* Constraint elimination, endpoint verification, and eliminating sign-chart-only traps.],
  [*Pages 10–14*], [*4 Timed AP-Style Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level graph-of-`f'`, MVT, and optimization FRQ practice + keys.]
)

#v(1fr)
#callout(
  "The Golden Rule of AP Calculus FRQ Justifications: Never Just Draw a Sign Chart!",
  [
    AP Calculus Readers give *zero justification points* for a standalone `+ / -` number line! Every sign chart is scratchwork only—you must translate it into words referencing $f'$ or $f''$:
    - *Local Max at $x = c$:* *"$f$ has a relative maximum at $x = c$ because $f'(x)$ changes sign from positive to negative at $x = c$."*
    - *Inflection Point at $x = c$:* *"$f$ has a point of inflection at $x = c$ because $f''(x)$ changes sign (or $f'(x)$ changes from increasing to decreasing) at $x = c$."*
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER ANALYTICAL APPLICATIONS SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Analytical Applications Setup Decision Matrix", "How to select the exact theorem or derivative test and write full-credit justifications.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Question Type],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Required Theorem / Test],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Hypotheses & Full-Credit Conclusion],
  ),

  [*Guarantee $f'(c) = (f(b) - f(a)) / (b - a)$*],
  [Mean Value Theorem (MVT)],
  [State *$f$ is continuous on $[a, b]$ and differentiable on $(a, b)$*; conclude there exists $c in (a, b)$ with $f'(c) = (f(b) - f(a)) / (b - a)$.],

  [*Absolute Max or Min on Closed $[a, b]$*],
  [Extreme Value Theorem + Candidates Test],
  [State *$f$ is continuous on $[a, b]$*; build a table evaluating $f(x)$ at endpoints $a, b$ AND all critical points ($f'(x) = 0$ or DNE).],

  [*Local Max or Min at Critical Point $c$*],
  [First Derivative Test],
  [Show $f'(x)$ changes sign from $+$ to $-$ (local max) or $-$ to $+$ (local min) at $x = c$.],

  [*Local Extremum When Only $f'(c)$ & $f''(c)$ Are Known*],
  [Second Derivative Test],
  [Show $f'(c) = 0$ AND $f''(c) < 0$ (concave down $arrow.r.double$ local max) or $f''(c) > 0$ (concave up $arrow.r.double$ local min).],

  [*Find Inflection Points From Graph of $f'(x)$*],
  [Slope Extremum of $f'(x)$],
  [Locate where $f'(x)$ changes from *increasing to decreasing* or *decreasing to increasing* (local extrema of $f'$).],

  [*Maximize/Minimize Area, Volume, or Cost*],
  [Applied Optimization + Domain Verification],
  [Write primary objective $Q$, use constraint to eliminate extra variable to $Q(x)$, find $Q'(x) = 0$, and verify max/min via Candidates Test or 2nd Derivative Test.]
)

#v(8pt)

#callout(
  "Why Differentiability Implies Continuity on MVT & Candidates Test Problems",
  [
    If an AP problem states *"$f$ is twice-differentiable"* or *"$f$ is differentiable for all real numbers"*, you immediately get continuity for free! Always write: *"Since $f$ is differentiable on $[a, b]$, $f$ is also continuous on $[a, b]$"* so you satisfy both hypotheses of the Mean Value Theorem and Extreme Value Theorem.
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 05 Hidden-Clue Word-Problem Translations", "Decode College Board MVT, Candidates Test, concavity, and optimization phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Critical number (or critical point) of $f$"*], [Interior domain value $c$ where $f'(c) = 0$ OR $f'(c)$ does not exist (endpoints are *not* critical numbers).],

  [*"$f$ is increasing on $[a, b]$"*], [$f'(x) > 0$ on $(a, b)$ (include endpoints in closed interval $[a, b]$ if $f$ is continuous at $a$ and $b$!).],

  [*"$f$ is concave up on $(a, b)$"*], [$f''(x) > 0$ on $(a, b)$, equivalently $f'(x)$ is *strictly increasing* on $(a, b)$.],

  [*"Point of inflection of the graph of $f$"*], [Point $(c, f(c))$ where $f''(x)$ *changes sign* (merely $f''(c) = 0$ is *not* enough—check $f(x) = x^4$!).],

  [*"Absolute maximum value of $f$ on $[a, b]$"*], [The *output $y$-value* $f(c)$ (not the $x$-coordinate!) from the Candidates Test table.],

  [*"Where does $f$ attain its absolute minimum?"*], [The *input $x$-value* $c$ where the smallest $f(c)$ occurs in the Candidates Test table.],

  [*"Show there exists $c in (a, b)$ with $f'(c) = k$"*], [Compute secant slope $(f(b) - f(a)) / (b - a) = k$ and invoke the *Mean Value Theorem* (verify continuity + differentiability).],

  [*"Show there exists $c in (a, b)$ with $f''(c) = 0$"*], [Apply MVT (or Rolle's Theorem) to *$f'(x)$*: show $f'(a) = f'(b)$ and $f'$ is differentiable on $(a, b)$.],

  [*"Rectangle inscribed under curve $y = g(x)$"*], [Symmetric base $2 x$ and height $g(x)$ (for even $g(x)$): maximize area $A(x) = 2 x g(x)$.],

  [*"Closest point on curve $y = g(x)$ to $(x_0, y_0)$"*], [Minimize squared distance $D(x) = (x - x_0)^2 + (g(x) - y_0)^2$ (eliminates square roots!).]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — PART A: MEAN VALUE THEOREM & ROLLE'S THEOREM PROOFS
// ============================================================================
#section-banner("SECTION 1 • PART A", "Mean Value Theorem (MVT) & Rolle's Theorem Proofs", "Constructing air-tight AP Reader existence proofs for f'(c) and f''(c).")

#callout(
  "Mean Value Theorem (MVT) Statement & Hypotheses",
  [
    If $f$ is *continuous on the closed interval $[a, b]$* AND *differentiable on the open interval $(a, b)$*, then there exists at least one number $c in (a, b)$ such that:
    $ f'(c) = (f(b) - f(a)) / (b - a) quad arrow.r.double quad f(b) - f(a) = f'(c)(b - a) $
    *(Special Case — Rolle's Theorem: If additionally $f(a) = f(b)$, then there exists $c in (a, b)$ with $f'(c) = 0$.)*
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Tabular MVT Proof & Second-Derivative Rolle's Proof]
    #v(3pt)
    *Problem:* A twice-differentiable function $g$ satisfies $g(1) = 4$, $g(3) = 10$, $g(5) = 16$, and $g'(2) = 3$.
    - *(a)* Prove that there is at least one $c_1 in (1, 3)$ such that $g'(c_1) = 3$.
    - *(b)* Prove that there is at least one $c_2 in (2, 5)$ such that $g''(c_2) = 0$.
    #v(3pt)
    *Complete AP Reader Solution:*
    - *(a) MVT on $[1, 3]$:* Because $g$ is twice-differentiable, $g$ is *continuous on $[1, 3]$ and differentiable on $(1, 3)$*. By the Mean Value Theorem, there exists $c_1 in (1, 3)$ such that:
      $ g'(c_1) = (g(3) - g(1)) / (3 - 1) = (10 - 4) / 2 = boxed(3) $
    - *(b) MVT on $[3, 5]$ followed by Rolle's Theorem on $g'$:* First, by MVT on $[3, 5]$, there exists $c_3 in (3, 5)$ with $g'(c_3) = (g(5) - g(3)) / (5 - 3) = (16 - 10) / 2 = 3$. Since $g'$ is differentiable on $(2, c_3)$ and continuous on $[2, c_3]$ with $g'(2) = 3 = g'(c_3)$, by Rolle's Theorem (or MVT applied to $g'$), there exists $c_2 in (2, c_3) subset.eq (2, 5)$ such that $boxed(g''(c_2) = 0)$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 1 — PART B: CANDIDATES TEST FOR ABSOLUTE EXTREMA
// ============================================================================
#section-banner("SECTION 1 • PART B", "Absolute Extrema on Closed Intervals: The Candidates Test", "Finding guaranteed global maxima and minima by comparing critical points against endpoints.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.2: Closed-Interval Candidates Test With Fractional Exponent]
    #v(3pt)
    *Problem:* Find the absolute maximum value and absolute minimum value of $f(x) = 3 x^(2/3) - 2 x$ on the closed interval $[-1, 8]$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    1. *Verify Hypothesis:* $f$ is continuous on the closed interval $[-1, 8]$, so the Extreme Value Theorem guarantees an absolute maximum and absolute minimum.
    2. *Find All Critical Numbers ($f'(x) = 0$ or $f'(x)$ DNE):*
       $ f'(x) = 3 (2 / 3) x^(-1/3) - 2 = 2 / x^(1/3) - 2 = (2 - 2 x^(1/3)) / x^(1/3) $
       - *Numerator $= 0$:* $2 - 2 x^(1/3) = 0 arrow.r.double x^(1/3) = 1 arrow.r.double x = 1 in (-1, 8)$.
       - *Denominator $= 0$ ($f'$ DNE):* $x^(1/3) = 0 arrow.r.double x = 0 in (-1, 8)$. *(Never forget DNE critical points!)*
    3. *Evaluate $f(x)$ at Both Endpoints ($-1, 8$) and Both Critical Points ($0, 1$):*
       #align(center)[
         #table(
           columns: 5,
           inset: 5pt,
           stroke: 0.6pt + border-gray,
           [*Candidate $x$*], [$-1$ (endpoint)], [$0$ (critical, $f'$ DNE)], [$1$ (critical, $f' = 0$)], [$8$ (endpoint)],
           [*Value $f(x)$*], [$3(1) - 2(-1) = 5$], [$3(0) - 0 = 0$], [$3(1) - 2(1) = 1$], [$3(4) - 16 = -4$],
         )
       ]
    4. *State Final Output Values Explicitly:*
       - *Absolute maximum value:* $boxed(5)$ (attained at $x = -1$).
       - *Absolute minimum value:* $boxed(-4)$ (attained at $x = 8$).
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 2 — PART A: FIRST & SECOND DERIVATIVE TESTS & INFLECTION POINTS
// ============================================================================
#section-banner("SECTION 2 • PART A", "First & Second Derivative Tests and Points of Inflection", "Classifying local extrema and proving concavity changes without sign-chart errors.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. First Derivative Test (Sign Change of $f'$)]
        #v(3pt)
        At a critical point $c$ where $f$ is continuous:
        - *$f'$ changes $+$ to $-$:* Local *maximum* at $x = c$.
        - *$f'$ changes $-$ to $+$:* Local *minimum* at $x = c$.
        - *$f'$ keeps same sign:* Neither (e.g., $x^3$ at $0$).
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Second Derivative Test ($f'(c) = 0$)]
        #v(3pt)
        When $f'(c) = 0$ and $f''(c)$ exists:
        - *$f''(c) < 0$ (concave down):* Local *maximum*.
        - *$f''(c) > 0$ (concave up):* Local *minimum*.
        - *$f''(c) = 0$:* Test is *inconclusive* — revert to First Derivative Test!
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Inflection Points & Second Derivative Test on $f(x) = x^4 - 4 x^3$]
    #v(3pt)
    *Problem:* Let $f(x) = x^4 - 4 x^3$. Find all local extrema and all points of inflection, justifying each answer.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    1. *First Derivative & Critical Numbers:*
       $ f'(x) = 4 x^3 - 12 x^2 = 4 x^2 (x - 3) = 0 arrow.r.double x = 0 " and " x = 3 $
    2. *Second Derivative & Potential Inflection Numbers:*
       $ f''(x) = 12 x^2 - 24 x = 12 x (x - 2) = 0 arrow.r.double x = 0 " and " x = 2 $
    3. *Classify Critical Points ($x = 0, 3$):*
       - At $x = 3$: $f'(3) = 0$ and $f''(3) = 12(3)(1) = +36 > 0$. By the *Second Derivative Test*, $f$ has a *local minimum* at $boxed((3, -27))$.
       - At $x = 0$: $f''(0) = 0$ (inconclusive!), so check sign of $f'(x) = 4 x^2 (x - 3)$: for $x < 0$, $f'(x) < 0$; for $0 < x < 3$, $f'(x) < 0$. Since $f'$ does *not* change sign at $x = 0$, there is *no local extremum* at $x = 0$.
    4. *Verify Inflection Points ($f''(x) = 12 x(x - 2)$ must change sign!):*
       - $f''(x) > 0$ on $(-infinity, 0)$, $f''(x) < 0$ on $(0, 2)$, and $f''(x) > 0$ on $(2, infinity)$.
       - Because $f''(x)$ changes sign at both $x = 0$ and $x = 2$, $f$ has points of inflection at $boxed((0, 0) " and " (2, -16))$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: SECTION 2 — PART B: READING THE GRAPH OF f'(x) (AP FRQ TRANSLATION MAP)
// ============================================================================
#section-banner("SECTION 2 • PART B", "Reading the Graph of f'(x): The #1 AP Calculus FRQ Archetype", "Translating features of the derivative graph y = f'(x) into properties of the original function f.")

#table(
  columns: (2.0fr, 2.0fr, 2.0fr),
  inset: 5.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Property of Original $f(x)$],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Visual Feature on Graph of $f'(x)$],
    text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Full-Credit AP Reader Justification],
  ),

  [*$f$ is increasing on $[a, b]$*],
  [Graph of $f'$ is *above the $x$-axis* ($f'(x) > 0$)],
  [*$f$ is increasing on $[a, b]$ because $f'(x) > 0$ on $(a, b)$.*],

  [*$f$ is decreasing on $[a, b]$*],
  [Graph of $f'$ is *below the $x$-axis* ($f'(x) < 0$)],
  [*$f$ is decreasing on $[a, b]$ because $f'(x) < 0$ on $(a, b)$.*],

  [*$f$ has a local maximum at $x = c$*],
  [$f'$ crosses the $x$-axis from *above to below*],
  [*$f$ has a relative maximum at $x = c$ because $f'(x)$ changes sign from $+$ to $-$ at $x = c$.*],

  [*$f$ has a local minimum at $x = c$*],
  [$f'$ crosses the $x$-axis from *below to above*],
  [*$f$ has a relative minimum at $x = c$ because $f'(x)$ changes sign from $-$ to $+$ at $x = c$.*],

  [*$f$ is concave up on $(a, b)$*],
  [Graph of $f'$ is *rising / increasing* ($f''(x) > 0$)],
  [*$f$ is concave up on $(a, b)$ because $f'(x)$ is increasing on $(a, b)$.*],

  [*$f$ has an inflection point at $x = c$*],
  [Graph of $f'$ has a *peak or valley* (local extremum of $f'$)],
  [*$f$ has an inflection point at $x = c$ because $f'(x)$ changes from increasing to decreasing (or vice versa) at $x = c$.*]
)

#pagebreak()
// ============================================================================
// PAGE 8: SECTION 3 — APPLIED OPTIMIZATION BLUEPRINT
// ============================================================================
#section-banner("SECTION 3 • APPLIED OPTIMIZATION", "Applied Optimization: Constraint Elimination & Verification", "Maximizing and minimizing geometric, cost, and distance functions with full AP justification.")

#callout(
  "The 4-Step Applied Optimization Execution Protocol",
  [
    1. *Write Primary Objective & Constraint Equations:* Identify the quantity to maximize/minimize (e.g., $A = x y$) and the fixed constraint equation (e.g., $2 x + y = 100$).
    2. *Reduce to a Single-Variable Function & State Domain:* Solve the constraint for one variable and substitute into the objective to get $Q(x)$ on $[a, b]$ (or $(0, infinity)$).
    3. *Find Critical Numbers ($Q'(x) = 0$ or DNE):* Solve for $x$ inside the feasible domain.
    4. *Verify Global Extremum Explicitly:* AP Readers *require* proof that your critical point is a true global max/min—use the *Candidates Test* (if closed $[a, b]$) or show *$Q'(x) > 0$ for $x < c$ and $Q'(x) < 0$ for $x > c$* (if open interval).
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Maximum Area Rectangle Inscribed Under $y = 12 - x^2$]
    #v(3pt)
    *Problem:* A rectangle has its base on the $x$-axis and its upper two vertices on the parabola $y = 12 - x^2$ ($y >= 0$). Find the dimensions and maximum possible area of the rectangle, justifying that your answer is an absolute maximum.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    1. *Objective & Constraint:* By symmetry, let the right upper vertex be $(x, y)$ with $0 <= x <= sqrt(12) = 2 sqrt(3)$. Width is $2 x$ and height is $y = 12 - x^2$:
       $ A(x) = 2 x (12 - x^2) = 24 x - 2 x^3, quad 0 <= x <= 2 sqrt(3) $
    2. *Critical Number ($A'(x) = 0$):*
       $ A'(x) = 24 - 6 x^2 = 0 arrow.r.double x^2 = 4 arrow.r.double x = 2 in (0, 2 sqrt(3)) $
    3. *Verify Absolute Maximum via Closed-Interval Candidates Test:*
       - At $x = 0$: $A(0) = 0$
       - At $x = 2$: $A(2) = 2(2)(12 - 4) = 4(8) = 32$
       - At $x = 2 sqrt(3)$: $A(2 sqrt(3)) = 0$
    4. *Final Answer:* Dimensions are $boxed("width " 2 x = 4 " by height " y = 8)$, yielding maximum area $boxed(32)$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 9: TOP 7 UNIT 05 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 05 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency MVT, Candidates Test, graph-of-f', and optimization mistakes.")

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
  [Drawing only a `+ / -` sign chart with no verbal explanation],
  [AP Readers award *0 justification points* for unlabeled sign charts.],
  [Write a complete sentence referencing sign changes of $f'(x)$ or $f''(x)$.],

  [*2*],
  [Forgetting to test *endpoints* in Candidates Test for absolute extrema],
  [Global extrema on closed $[a, b]$ frequently occur at $x = a$ or $x = b$.],
  [Always evaluate $f(x)$ in a table containing both endpoints AND all critical points.],

  [*3*],
  [Claiming $x = c$ is an inflection point solely because $f''(c) = 0$],
  [$f(x) = x^4$ has $f''(0) = 0$, yet $f''(x) = 12 x^2 >= 0$ never changes sign!],
  [Prove $f''(x)$ *changes sign* (or $f'$ changes increasing/decreasing) at $x = c$.],

  [*4*],
  [Using vague pronouns like *"it changes sign"* or *"the slope is positive"*],
  [Readers cannot tell whether *"it"* refers to $f$, $f'$, or $f''$, costing the point.],
  [Name the exact function every time: *"$f'(x)$ changes from positive to negative..."*],

  [*5*],
  [Invoking MVT without verifying *both* continuity on $[a, b]$ and differentiability on $(a, b)$],
  [Missing either hypothesis forfeits the MVT justification point on FRQs.],
  [Write: *"Since $f$ is continuous on $[a, b]$ and differentiable on $(a, b)$, by MVT..."*],

  [*6*],
  [Forgetting critical numbers where $f'(c)$ is *undefined* (denominator $= 0$)],
  [Cusps and vertical tangents like $x^(2/3)$ at $x = 0$ are valid extrema candidates.],
  [Set *both* numerator $= 0$ and denominator $= 0$ in $f'(x)$ when listing candidates.],

  [*7*],
  [In Optimization, solving $Q'(x) = 0$ without proving it is a max or min],
  [A critical number could be a local min, local max, or neither.],
  [Always add a Candidates Test table or 1st/2nd Derivative Test verification sentence.]
)

#pagebreak()
// ============================================================================
// PAGE 10: TIMED AP FREE-RESPONSE QUESTION 1 (READING THE GRAPH OF f'(x))
// ============================================================================
#section-banner("UNIT 05 • FRQ 1", "Graphical Derivative Analysis: Extrema, Concavity & Inflection", "Suggested Time: 15 Minutes • 15 Points • #1 AP Calculus FRQ Archetype")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $f$ be a continuous function defined on the closed interval $[-4, 6]$. The derivative $f'(x)$ is piecewise linear with corners at $x = -2, 0, 2, 4$, connecting the key points $(-4, 2)$, $(-2, 0)$, $(0, -3)$, $(2, 0)$, $(4, 4)$, and $(6, 1)$.

    - *(a)* *(4 pts)* Find all open intervals on which $f$ is *increasing*, and find all open intervals on which $f$ is *decreasing*. Justify your answers using $f'(x)$.
    - *(b)* *(4 pts)* Find the $x$-coordinate of each relative maximum and relative minimum of $f$ on $(-4, 6)$. Justify each classification using $f'(x)$.
    - *(c)* *(4 pts)* Find all $x$-coordinates of the points of inflection of the graph of $f$ on $(-4, 6)$. Justify your answer.
    - *(d)* *(3 pts)* Find all open intervals on which the graph of $f$ is *both* decreasing and concave up. Justify your answer.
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
// PAGE 11: TIMED AP FREE-RESPONSE QUESTION 2 (CANDIDATES TEST & MVT PROOF)
// ============================================================================
#section-banner("UNIT 05 • FRQ 2", "Closed-Interval Candidates Test, MVT & Second Derivative Test", "Suggested Time: 15 Minutes • 15 Points • Analytical Function Behavior")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the function $g(x) = x e^(-x / 2)$ defined on the closed interval $[-1, 5]$.

    - *(a)* *(4 pts)* Find $g'(x)$ and determine all critical numbers of $g$ in the open interval $(-1, 5)$.
    - *(b)* *(4 pts)* Using the Candidates Test, find the absolute maximum value and absolute minimum value of $g(x)$ on $[-1, 5]$.
    - *(c)* *(4 pts)* Compute $g''(x)$ and find the $x$-coordinate of the point of inflection of the graph of $g$, justifying that $g''(x)$ changes sign there.
    - *(d)* *(3 pts)* Explain why the Mean Value Theorem guarantees at least one number $c in (0, 2)$ such that $g'(c) = 1 / e$.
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
// PAGE 12: TIMED AP FREE-RESPONSE QUESTION 3 (APPLIED OPTIMIZATION)
// ============================================================================
#section-banner("UNIT 05 • FRQ 3", "Applied Optimization: Open-Top Box & Minimum Distance", "Suggested Time: 15 Minutes • 15 Points • Constraint Elimination & Verification")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Part I: An open-top rectangular storage box with a square base of side length $x$ and height $h$ must have a fixed volume of $32 "m"^3$. Part II: Separately, consider the parabola $y = 4 - x^2$ and the point $P = (0, 2)$.

    - *(a)* *(4 pts)* For the open-top box in Part I, express the total exterior surface area $S(x)$ (base plus four sides) strictly as a function of $x > 0$.
    - *(b)* *(4 pts)* Find the dimensions $x$ and $h$ that minimize the surface area $S(x)$ in Part I, and use the Second Derivative Test to justify that your answer yields a global minimum on $(0, infinity)$.
    - *(c)* *(4 pts)* For Part II, set up the squared-distance function $D(x)$ from any point $(x, 4 - x^2)$ on the parabola to $P = (0, 2)$.
    - *(d)* *(3 pts)* Find the coordinates $(x, y)$ of all points on the parabola $y = 4 - x^2$ that are closest to $(0, 2)$.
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
// PAGE 13: TIMED AP FREE-RESPONSE QUESTION 4 (TABULAR MVT & DERIVATIVE TESTS)
// ============================================================================
#section-banner("UNIT 05 • FRQ 4", "Tabular MVT, Rolle's Theorem & Second Derivative Test", "Suggested Time: 15 Minutes • 15 Points • AP Exam Table Justification Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $f$ be a twice-differentiable function defined for all real numbers. Selected values of $f, f'$, and $f''$ are given in the table below:

    #align(center)[
      #table(
        columns: 6,
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        [*$x$*], [0], [2], [4], [6], [8],
        [*$f(x)$*], [3], [9], [1], [1], [7],
        [*$f'(x)$*], [4], [0], [-5], [0], [6],
        [*$f''(x)$*], [-1], [-3], [0], [4], [2],
      )
    ]

    - *(a)* *(4 pts)* Classify whether $f$ has a relative maximum, relative minimum, or neither at $x = 2$ and at $x = 6$. Justify each answer using the Second Derivative Test.
    - *(b)* *(4 pts)* Prove that there must be at least one value $c_1 in (0, 8)$ such that $f'(c_1) = 1 / 2$.
    - *(c)* *(4 pts)* Prove that there must be at least one value $c_2 in (2, 6)$ such that $f''(c_2) = 0$.
    - *(d)* *(3 pts)* Let $h(x) = [f(x)]^2$. Determine whether $h$ is increasing or decreasing at $x = 4$, and determine whether the graph of $h$ is concave up or concave down at $x = 4$.
  ]
)

#v(8pt)
#block(
  width: 100%,
  height: 4.3in,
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
// PAGE 14: OFFICIAL-STYLE SCORING RUBRICS (FRQs 1 & 2)
// ============================================================================
#section-banner("READER RUBRICS • PART 1", "Unit 05 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - *Increasing on $(-4, -2)$ and $(2, 6)$* because $f'(x) > 0$ on these intervals *(2 pts)*. *Decreasing on $(-2, 2)$* because $f'(x) < 0$ on $(-2, 2)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - *Relative maximum at $x = -2$* because $f'(x)$ changes sign from $+$ to $-$ at $x = -2$ *(2 pts)*. *Relative minimum at $x = 2$* because $f'(x)$ changes sign from $-$ to $+$ at $x = 2$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - *Inflection points at $x = 0$ and $x = 4$* because $f'(x)$ changes from decreasing to increasing at $x = 0$ and from increasing to decreasing at $x = 4$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - *Open interval $(0, 2)$* because $f'(x) < 0$ ($f$ is decreasing) AND $f'(x)$ is increasing ($f''(x) > 0$, so $f$ is concave up) on $(0, 2)$ *(3 pts)*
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
    - $g'(x) = 1 dot e^(-x / 2) + x (-1 / 2 e^(-x / 2)) = e^(-x / 2)(1 - x / 2) = 0 arrow.r.double boxed(x = 2)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Candidates table: $g(-1) = -e^(1/2) approx -1.649$, $g(2) = 2 e^(-1) = 2 / e approx 0.736$, $g(5) = 5 e^(-5/2) approx 0.410$. *Absolute max value:* $boxed(2 / e)$; *Absolute min value:* $boxed(-sqrt(e))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $g''(x) = -1/2 e^(-x / 2)(1 - x / 2) + e^(-x / 2)(-1 / 2) = e^(-x / 2)(x / 4 - 1) = 0 arrow.r.double boxed(x = 4)$. Since $g''(x) < 0$ for $x < 4$ and $g''(x) > 0$ for $x > 4$, $g''$ changes sign at $x = 4$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Since $g$ is differentiable (hence continuous) on $[0, 2]$, by MVT there exists $c in (0, 2)$ with $g'(c) = (g(2) - g(0)) / (2 - 0) = (2 / e - 0) / 2 = boxed(1 / e)$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 15: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & BRIDGE TO UNIT 06
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 05 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - Constraint $x^2 h = 32 arrow.r.double h = 32 / x^2$; surface area $S(x) = x^2 + 4 x h = x^2 + 4 x (32 / x^2) = boxed(x^2 + 128 / x)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $S'(x) = 2 x - 128 / x^2 = 0 arrow.r.double x^3 = 64 arrow.r.double boxed(x = 4 "m")$, $boxed(h = 32 / 16 = 2 "m")$ *(2 pts)*. $S''(x) = 2 + 256 / x^3 > 0$ for all $x > 0$, so $S(x)$ is concave up everywhere on $(0, infinity)$ and $(4, 2)$ yields a global minimum *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $D(x) = (x - 0)^2 + ((4 - x^2) - 2)^2 = x^2 + (2 - x^2)^2 = boxed(x^4 - 3 x^2 + 4)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $D'(x) = 4 x^3 - 6 x = 2 x (2 x^2 - 3) = 0 arrow.r.double x = 0, plus.minus sqrt(3 / 2)$. Comparing $D(0) = 4$ vs. $D(plus.minus sqrt(3 / 2)) = 9 / 4 - 9 / 2 + 4 = 7 / 4$, closest points are $boxed((sqrt(3 / 2), 5 / 2) " and " (-sqrt(3 / 2), 5 / 2))$ *(3 pts)*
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
    - At $x = 2$: $f'(2) = 0$ and $f''(2) = -3 < 0 arrow.r.double$ *relative maximum* by Second Derivative Test *(2 pts)*. At $x = 6$: $f'(6) = 0$ and $f''(6) = 4 > 0 arrow.r.double$ *relative minimum* *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Since $f$ is differentiable (hence continuous) on $[0, 8]$, by MVT there exists $c_1 in (0, 8)$ with $f'(c_1) = (f(8) - f(0)) / (8 - 0) = (7 - 3) / 8 = boxed(1 / 2)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Since $f'$ is differentiable on $(2, 6)$ and continuous on $[2, 6]$ with $f'(2) = 0$ and $f'(6) = 0$, by Rolle's Theorem (or MVT on $f'$) there exists $c_2 in (2, 6)$ with $f''(c_2) = (0 - 0) / 4 = boxed(0)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $h'(4) = 2 f(4) f'(4) = 2(1)(-5) = -10 < 0$ (*decreasing*) *(1.5 pts)*; $h''(4) = 2 [f'(4)]^2 + 2 f(4) f''(4) = 2(-5)^2 + 2(1)(0) = +50 > 0$ (*concave up*) *(1.5 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "Unit 05 Complete (60 Rubric Points) • Bridge to Unit 06: Integration & Accumulation of Change",
  [
    In Units 02–05, you differentiated functions to find instantaneous rates of change. In *Unit 06: Integration & Accumulation of Change*, we reverse differentiation via **Riemann Sums**, the **Fundamental Theorem of Calculus (Parts 1 & 2)**, **$u$-Substitution**, and BC-exclusive **Integration by Parts & Partial Fractions**!
  ]
)
