// ============================================================================
// AP CALCULUS BC — UNIT 10 MASTERY VAULT (BC EXCLUSIVE CAPSTONE)
// Unit 10: Infinite Sequences & Series (unit_10_infinite_sequences_series.typ)
// Chunk 1A (Pages 1–2): Cover Page & Master Convergence Test Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Calculus BC — Unit 10 (BC Exclusive)* #h(1fr) *Infinite Sequences & Series*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 10 • Page #counter(page).display("1 of 1", both: true)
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
// PAGE 1: UNIT 10 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP CALCULUS BC EXCLUSIVE CAPSTONE VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 10: INFINITE SEQUENCES & SERIES
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Convergence Tests, Power Series, Taylor/Maclaurin Series & Error Bounds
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[17–18%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP BC Exam Weight] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Guaranteed FRQ #6 on every AP Calculus BC exam]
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
        #text(size: 18pt, weight: "bold", fill: accent-gold)[Taylor & Lagrange] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Series & Error Bounds] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Exact interval of convergence + error proofs]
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
  UNIT 10 CONTENT ROADMAP & COLLEGE BOARD BC CED ALIGNMENT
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
  [*Pages 2–3*], [*Convergence Decision Matrix & 10-Phrase Word-Problem Decoder:* Choosing the fastest convergence test in 10 seconds and decoding series phrasing.],
  [*Pages 4–5*], [*Section 1 — Geometric Series, p-Series, Integral & Comparison Tests:* Exact geometric sums `a / (1 - r)` and Limit Comparison proofs.],
  [*Pages 6–7*], [*Section 2 — Ratio Test, Alternating Series Test & Error Bound:* Conditional vs. absolute convergence and alternating remainder `|R_N| <= b_(N+1)`.],
  [*Pages 8–9*], [*Section 3 — Power Series, Taylor/Maclaurin Series & Lagrange Error + Top 7 Score Killers:* Interval of convergence endpoints and error bounds.],
  [*Pages 10–14*], [*4 Timed AP BC Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level FRQ #6 Taylor series, interval, and Lagrange error practice.]
)

#v(1fr)
#callout(
  "The Golden Rule of Infinite Series: The nth-Term Test ONLY Proves Divergence!",
  [
    Always check $lim_(n arrow.r infinity) a_n$ first—but remember the asymmetric logic:
    - If $lim_(n arrow.r infinity) a_n != 0$, the series *immediately diverges* by the $n$th-Term Test for Divergence.
    - If $lim_(n arrow.r infinity) a_n = 0$, the $n$th-Term Test is *completely inconclusive* (e.g., $sum 1 / n$ has terms $arrow.r 0$ yet diverges!). Never write *"converges by the nth-term test"*!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER CONVERGENCE TEST SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Infinite Series Convergence Decision Matrix", "How to classify any series structure and select the fastest convergence test in 10 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Series Structure],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Best Test],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Convergence / Divergence Criterion],
  ),

  [*Terms Do Not Approach Zero* ($lim a_n != 0$)],
  [$n$th-Term Test],
  [If $lim_(n arrow.r infinity) a_n != 0$, series *diverges* immediately (never proves convergence!).],

  [*Constant Ratio* $sum a r^n$],
  [Geometric Series],
  [Converges to $a / (1 - r)$ (where $a$ is the *first term*) iff $|r| < 1$; diverges if $|r| >= 1$.],

  [*Single Power* $sum 1 / n^p$],
  [$p$-Series Test],
  [Converges iff $p > 1$; diverges if $p <= 1$ ($p = 1$ is the divergent Harmonic Series).],

  [*Rational or Radical Algebraic Terms*],
  [Limit Comparison Test],
  [Compare $a_n$ with dominant power $b_n = 1 / n^p$: if $lim_(n arrow.r infinity) a_n / b_n = c$ ($0 < c < infinity$), both behave identically!],

  [*Factorials ($n!$), Exponentials ($r^n$), or Power Series*],
  [Ratio Test ($L = lim |a_(n+1) / a_n|$)],
  [Converges absolutely if $L < 1$; diverges if $L > 1$; inconclusive if $L = 1$ (use $p$-series or Comparison).],

  [*Alternating Signs* $sum (-1)^n b_n$ ($b_n > 0$)],
  [Alternating Series Test (AST)],
  [Converges if (1) $b_(n+1) <= b_n$ (decreasing) AND (2) $lim_(n arrow.r infinity) b_n = 0$.]
)

#v(8pt)

#callout(
  "Four Essential Benchmark Maclaurin Series (Centered at x = 0 — Memorize Cold!)",
  [
    - $1 / (1 - x) = 1 + x + x^2 + x^3 + dots.h = sum_(n=0)^infinity x^n$ #h(2em) *(Interval of convergence: $-1 < x < 1$)*
    - $e^x = 1 + x + x^2 / 2! + x^3 / 3! + dots.h = sum_(n=0)^infinity x^n / n!$ #h(2.3em) *(Converges for all $x in (-infinity, infinity)$)*
    - $sin x = x - x^3 / 3! + x^5 / 5! - dots.h = sum_(n=0)^infinity ((-1)^n x^(2 n + 1)) / (2 n + 1)!$ #h(1.1em) *(Converges for all $x in (-infinity, infinity)$)*
    - $cos x = 1 - x^2 / 2! + x^4 / 4! - dots.h = sum_(n=0)^infinity ((-1)^n x^(2 n)) / (2 n)!$ #h(1.5em) *(Converges for all $x in (-infinity, infinity)$)*
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
// ============================================================================
// PAGE 3: TOP 10 HIDDEN-CLUE WORD-PROBLEM TRANSLATIONS
// ============================================================================
#section-banner("STRATEGY TOOL 2", "Top 10 Unit 10 Hidden-Clue Word-Problem Translations", "Decode College Board BC series convergence, radius, Taylor, and error phrasing on sight.")

#table(
  columns: (2.2fr, 3.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP BC Exam Phrase],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Mathematical Translation],
  ),

  [*"Find the sum of the infinite series"*], [Must be either a *Geometric Series* ($a / (1 - r)$) or a *Telescoping Series* (partial sums cancel!).],

  [*"Series converges conditionally"*], [$sum a_n$ converges (usually by Alternating Series Test), while $sum |a_n|$ *diverges* (e.g., $sum (-1)^n / n$).],

  [*"Series converges absolutely"*], [$sum |a_n|$ converges (which automatically guarantees $sum a_n$ converges too!).],

  [*"Radius of convergence $R$ of power series centered at $c$"*], [Apply Ratio Test $lim |a_(n+1) / a_n| < 1$ to get $|x - c| < R$ (if limit $= 0$, $R = infinity$; if $infinity$, $R = 0$).],

  [*"Interval of convergence of power series"*], [Start with $(c - R, c + R)$ AND *test both endpoints $x = c - R$ and $x = c + R$ individually*!],

  [*"$n$th-degree Taylor polynomial $P_n(x)$ centered at $x = c$"*], [$P_n(x) = sum_(k=0)^n (f^((k))(c)) / k! (x - c)^k$ (note: degree $n$ means highest power is $(x - c)^n$, not $n$ terms!).],

  [*"Coefficient of $(x - c)^k$ in Taylor series for $f$"*], [$a_k = f^((k))(c) / k!$ (so $f^((k))(c) = k! dot a_k$ — instant way to extract high-order derivatives!).],

  [*"Alternating series error bound after $N$ terms"*], [If AST conditions hold, $|S - S_N| <= b_(N+1)$ (magnitude of the *first omitted term*!).],

  [*"Lagrange error bound for $P_n(x)$ at $x = b$"*], [$|f(b) - P_n(b)| <= (M |b - c|^(n+1)) / (n + 1)!$, where $M = max |f^((n+1))(z)|$ between $c$ and $b$.],

  [*"Power series for $f'(x)$ or $integral_0^x f(t) d t$"*], [Differentiate or integrate term-by-term; *radius of convergence $R$ stays identical*!]
)

#pagebreak()

// ============================================================================
// PAGE 4: SECTION 1 — GEOMETRIC SERIES, p-SERIES, INTEGRAL & COMPARISON TESTS
// ============================================================================
#section-banner("SECTION 1 • POSITIVE-TERM TESTS", "Geometric Series, p-Series, Integral Test & Limit Comparison", "Evaluating exact geometric sums and proving convergence via comparison with p-series.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 1.1: Shifted-Index Geometric Sum & Limit Comparison Test Proof]
    #v(3pt)
    *Part A (Geometric Series Starting at $n = 2$):* Determine whether $sum_(n=2)^infinity (3 dot 2^(n + 1)) / 5^n$ converges, and if so, find its exact sum.
    - *Identify first term $a$ (plug in starting index $n = 2$!) and common ratio $r$:*
      $ a = (3 dot 2^3) / 5^2 = 24 / 25, quad quad r = 2 / 5 $
    - *Check $|r| < 1$ and compute exact sum:* Since $|r| = 2 / 5 < 1$, the geometric series converges to:
      $ S = a / (1 - r) = (24 / 25) / (1 - 2 / 5) = (24 / 25) / (3 / 5) = boxed(8 / 5) $
    #v(4pt)
    *Part B (Limit Comparison Test Proof):* Determine whether $sum_(n=1)^infinity (4 n + 1) / sqrt(n^5 + 3 n^2 + 2)$ converges or diverges.
    - *Step 1 (Extract dominant power):* Numerator behaves like $n^1$ and denominator behaves like $sqrt(n^5) = n^(5/2)$, so compare with $b_n = n / n^(5/2) = 1 / n^(3/2)$ (a convergent $p$-series since $p = 3 / 2 > 1$).
    - *Step 2 (Compute limit of ratio $a_n / b_n$):*
      $ lim_(n arrow.r infinity) ((4 n + 1) / sqrt(n^5 + 3 n^2 + 2)) / (1 / n^(3/2)) = lim_(n arrow.r infinity) (4 n^(5/2) + n^(3/2)) / sqrt(n^5 + 3 n^2 + 2) = 4 / 1 = 4 $
    - *Step 3 (State conclusion explicitly):* Since $0 < 4 < infinity$ and $sum_(n=1)^infinity 1 / n^(3/2)$ converges ($p = 3/2 > 1$), the given series *converges* by the Limit Comparison Test.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 5: SECTION 2 — RATIO TEST, ALTERNATING SERIES & ERROR BOUND
// ============================================================================
#section-banner("SECTION 2 • RATIO & ALTERNATING TESTS", "Ratio Test, Conditional vs. Absolute Convergence & AST Error Bound", "Testing factorial/exponential series, classifying conditional convergence, and bounding remainders.")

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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[1. Conditional vs. Absolute Hierarchy]
        #v(3pt)
        1. Test $sum |a_n|$ first (using Ratio, $p$-Series, or Comparison).
        2. If $sum |a_n|$ converges $arrow.r$ *Converges Absolutely* (done!).
        3. If $sum |a_n|$ diverges, test $sum a_n$ via AST: if $sum a_n$ converges $arrow.r$ *Converges Conditionally*; else *Diverges*.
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
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[2. Alternating Series Remainder Bound]
        #v(3pt)
        For $S = sum_(n=1)^infinity (-1)^(n-1) b_n$ where $b_n > 0$, $b_(n+1) <= b_n$, and $lim_(n arrow.r infinity) b_n = 0$:
        $ |S - S_N| = |R_N| <= b_(N + 1) $
        - Error is strictly bounded by the *first omitted term*!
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
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 2.1: Conditional Convergence & Alternating Series Error Bound]
    #v(3pt)
    *Problem:* Consider the alternating series $S = sum_(n=1)^infinity ((-1)^(n + 1)) / (2 n + 1)$.
    - *(a)* Determine whether the series converges absolutely, converges conditionally, or diverges. Justify your answer.
    - *(b)* Approximate $S$ using the first three terms ($S_3$), and use the Alternating Series Error Bound to prove that $|S - S_3| < 1 / 8$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    - *(a) Absolute vs. Conditional Classification:*
      - *Test absolute convergence:* $sum_(n=1)^infinity |a_n| = sum_(n=1)^infinity 1 / (2 n + 1)$ diverges by the Limit Comparison Test with the harmonic series $sum 1 / n$ ($lim_(n arrow.r infinity) (1/(2 n + 1)) / (1/n) = 1 / 2 > 0$). Thus the series does *not* converge absolutely.
      - *Apply Alternating Series Test (AST) to $b_n = 1 / (2 n + 1)$:*
        1. $b_(n+1) = 1 / (2 n + 3) < 1 / (2 n + 1) = b_n$ for all $n >= 1$ (terms are positive and decreasing).
        2. $lim_(n arrow.r infinity) 1 / (2 n + 1) = 0$.
      - *Conclusion:* By the AST, the series converges, so it *converges conditionally*.
    - *(b) Partial Sum $S_3$ & Error Bound:*
      - $S_3 = 1 / 3 - 1 / 5 + 1 / 7 = (35 - 21 + 15) / 105 = boxed(29 / 105)$.
      - By the Alternating Series Error Bound, $|S - S_3| <= b_4 = 1 / (2(4) + 1) = 1 / 9 < 1 / 8$.
  ]
)

#pagebreak()
// ============================================================================
// PAGE 6: SECTION 3 — POWER SERIES, TAYLOR POLYNOMIALS & LAGRANGE ERROR BOUND
// ============================================================================
#section-banner("SECTION 3 • POWER & TAYLOR SERIES", "Interval of Convergence, Taylor Series & Lagrange Error Bound", "Testing power-series endpoints, building Taylor series by substitution, and bounding remainders.")

#callout(
  "3-Step Interval of Convergence & Lagrange Error Bound Protocol (AP BC FRQ #6 Staple)",
  [
    1. *Find Radius $R$ via Ratio Test:* Set $lim_(n arrow.r infinity) |a_(n+1)(x - c)^(n+1) / (a_n (x - c)^n)| < 1$ to obtain $|x - c| < R$.
    2. *Test BOTH Endpoints Separately ($x = c - R$ and $x = c + R$):* Plug each endpoint into the original series and apply $p$-series, AST, or $n$th-Term Test to decide brackets `[` vs. parentheses `(`.
    3. *Lagrange Error Bound:* $|R_n(x)| = |f(x) - P_n(x)| <= (M |x - c|^(n + 1)) / (n + 1)!$, where $M >= max |f^((n+1))(z)|$ for all $z$ between $c$ and $x$.
  ]
)

#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: primary-navy, size: 9.8pt)[Worked Example 3.1: Power Series Interval of Convergence With Endpoint Checks]
    #v(3pt)
    *Problem:* Find the radius of convergence $R$ and the exact interval of convergence of $sum_(n=1)^infinity ((x - 3)^n) / (n dot 2^n)$.
    #v(3pt)
    *Step-by-Step AP Reader Solution:*
    1. *Apply the Ratio Test:*
       $ lim_(n arrow.r infinity) |((x - 3)^(n + 1)) / ((n + 1) 2^(n + 1)) dot (n dot 2^n) / ((x - 3)^n)| = |x - 3| / 2 lim_(n arrow.r infinity) n / (n + 1) = |x - 3| / 2 < 1 $
       - Thus $|x - 3| < 2$, giving radius $boxed(R = 2)$ and open interval $(1, 5)$.
    2. *Test Left Endpoint $x = 1$:*
       $ sum_(n=1)^infinity ((-2)^n) / (n dot 2^n) = sum_(n=1)^infinity ((-1)^n) / n $
       - Converges by the Alternating Series Test (Alternating Harmonic Series) $arrow.r.double$ *include $x = 1$*.
    3. *Test Right Endpoint $x = 5$:*
       $ sum_(n=1)^infinity (2^n) / (n dot 2^n) = sum_(n=1)^infinity 1 / n $
       - Diverges ($p$-series with $p = 1$, Harmonic Series) $arrow.r.double$ *exclude $x = 5$*.
    4. *Final Interval of Convergence:* $boxed([1, 5))$.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: TOP 7 UNIT 10 SCORE KILLERS & PRE-EXAM DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("EXAM READINESS", "Top 7 Unit 10 Score Killers & Pre-Exam Checklist", "Eliminate the highest-frequency convergence test, power series, Taylor, and error bound errors.")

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
  [Claiming a series *converges* because $lim_(n arrow.r infinity) a_n = 0$],
  [$lim a_n = 0$ is necessary for convergence, *never* sufficient ($sum 1/n$ diverges!).],
  [Only use the $n$th-Term Test to prove *divergence* when $lim_(n arrow.r infinity) a_n != 0$.],

  [*2*],
  [Using the Ratio Test to check power-series endpoints ($L = 1$)],
  [The Ratio Test is *always inconclusive* ($L = 1$) at both endpoints $x = c plus.minus R$.],
  [Substitute $x = c - R$ and $x = c + R$ into the series and use $p$-series, AST, or Comparison.],

  [*3*],
  [Using $a / (1 - r)$ with $n = 0$ numerator when the geometric series starts at $n = 1$ or $n = 2$],
  [$a$ in $a / (1 - r)$ must be the *actual first term* of the series, not the $n = 0$ formula!],
  [Plug the bottom index ($n = n_"start"$) into the summand to get $a$ before dividing by $(1 - r)$.],

  [*4*],
  [Forgetting $k!$ in the denominator of Taylor coefficients $(f^((k))(c) / k!)(x - c)^k$],
  [Omitting $k!$ produces incorrect coefficients for every derivative of order $k >= 2$.],
  [Write the skeleton $f(c) + f'(c)(x-c) + (f''(c)/2!)(x-c)^2 + (f'''(c)/3!)(x-c)^3$ first.],

  [*5*],
  [Writing a Taylor polynomial $P_3(x)$ with $+ dots.h$ at the end],
  [A Taylor *polynomial* $P_n(x)$ is a finite sum; adding $+ dots.h$ turns it into an infinite *series*!],
  [Stop cleanly at $(x - c)^n$ for $P_n(x)$; include $+ dots.h$ only when asked for the *Taylor series*.],

  [*6*],
  [Using $(n + 1)!$ with the *current* degree $n$ instead of $n + 1$ in Lagrange Error Bound],
  [For degree-$n$ polynomial $P_n(x)$, the remainder uses the *next* derivative order $n + 1$.],
  [Match all three indices in Lagrange Error: $M_(n+1) |x - c|^(n+1) / (n + 1)!$.],

  [*7*],
  [Dropping the alternating sign $(-1)^n$ when asked for the *error bound* vs. *actual remainder*],
  [An error *bound* is always positive ($|R_N| <= b_(N+1)$); omitting sign is fine for magnitude.],
  [Take the positive magnitude of the first omitted term for Alternating Series Error Bound.]
)

#pagebreak()
// ============================================================================
// PAGE 8: TIMED AP BC FREE-RESPONSE QUESTION 1 (TAYLOR SERIES & LAGRANGE ERROR)
// ============================================================================
#section-banner("UNIT 10 • FRQ 1 (BC)", "Taylor Polynomials, Series Operations & Lagrange Error Bound", "Suggested Time: 15 Minutes • 15 Points • #1 AP Calculus BC FRQ #6 Archetype")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Let $f$ be a function that has derivatives of all orders for all real numbers $x$. Assume that $f(1) = 4$, $f'(1) = -3$, $f''(1) = 6$, and $f'''(1) = -12$.

    - *(a)* *(4 pts)* Write the third-degree Taylor polynomial $P_3(x)$ for $f$ about $x = 1$, and use $P_3(x)$ to approximate $f(1.2)$.
    - *(b)* *(4 pts)* Write the second-degree Taylor polynomial $Q_2(x)$ for $g(x) = f'(x)$ about $x = 1$, and use it to approximate $f'(1.2)$.
    - *(c)* *(4 pts)* Suppose that $|f^((4))(x)| <= 48$ for all $x in [1, 1.5]$. Use the Lagrange Error Bound to show that $|f(1.2) - P_3(1.2)| <= 0.0032$.
    - *(d)* *(3 pts)* Let $h(x) = integral_1^x f(t) d t$. Write the fourth-degree Taylor polynomial $T_4(x)$ for $h$ about $x = 1$.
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
// PAGE 9: TIMED AP BC FREE-RESPONSE QUESTION 2 (INTERVAL OF CONVERGENCE)
// ============================================================================
#section-banner("UNIT 10 • FRQ 2 (BC)", "Power Series Radius, Interval of Convergence & Term-by-Term Calculus", "Suggested Time: 15 Minutes • 15 Points • Ratio Test & Endpoint Rigor")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the function $f$ defined by the power series:
    $ f(x) = sum_(n=1)^infinity ((-1)^(n - 1) (x + 2)^n) / (n dot 3^n) $
    for all $x$ in the interval of convergence.

    - *(a)* *(5 pts)* Find the radius of convergence $R$ and the exact interval of convergence of the power series for $f$. Show the convergence test at *both* endpoints clearly.
    - *(b)* *(4 pts)* Write the first four nonzero terms and the general term of the power series for $f'(x)$, and find the exact sum $f'(-1)$.
    - *(c)* *(3 pts)* Use the Alternating Series Error Bound with the first three terms of $f(-1)$ to bound the error $|f(-1) - S_3|$.
    - *(d)* *(3 pts)* Identify the closed-form elementary function equal to $f(x)$ on its interval of convergence (Hint: integrate $f'(x)$).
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
// PAGE 10: TIMED AP BC FREE-RESPONSE QUESTION 3 (MACLAURIN SUBSTITUTION & LIMITS)
// ============================================================================
#section-banner("UNIT 10 • FRQ 3 (BC)", "Maclaurin Series Substitution, Integration & Limit Evaluation", "Suggested Time: 15 Minutes • 15 Points • Manipulating Benchmark Series")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Consider the function $g(x) = (1 - cos(2 x)) / x^2$ for $x != 0$, and $g(0) = 2$.

    - *(a)* *(4 pts)* Starting from the Maclaurin series for $cos u$, write the first four nonzero terms and the general term of the Maclaurin series for $g(x)$.
    - *(b)* *(4 pts)* Use your series from part (a) to evaluate $g^((4))(0)$ and $g^((5))(0)$ without differentiating $g(x)$ four times.
    - *(c)* *(4 pts)* Write the first three nonzero terms and the general term of the Maclaurin series for $G(x) = integral_0^x g(t) d t$.
    - *(d)* *(3 pts)* Use the Maclaurin series for $e^(-x^2)$ to approximate $integral_0^(1/2) e^(-x^2) d x$ using the first two nonzero terms, and show that the error is less than $1 / 320$.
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
// PAGE 11: TIMED AP BC FREE-RESPONSE QUESTION 4 (CONVERGENCE TEST SUITE)
// ============================================================================
#section-banner("UNIT 10 • FRQ 4 (BC)", "Infinite Series Convergence Tests & Exact Geometric Sums", "Suggested Time: 15 Minutes • 15 Points • Full AP Reader Test Justification")

#block(
  width: 100%,
  fill: box-gray,
  stroke: 0.75pt + border-gray,
  inset: 9.5pt,
  radius: 5pt,
  [
    *Prompt:* Determine whether each of the following four infinite series converges absolutely, converges conditionally, or diverges. Name the test(s) used and verify all required hypotheses clearly:

    - *(a)* *(4 pts)* $sum_(n=1)^infinity ((-1)^n 3^(n + 1)) / 4^(n - 1)$ (also find its exact sum if it converges).
    - *(b)* *(4 pts)* $sum_(n=1)^infinity ((-1)^n) / sqrt(n + 3)$
    - *(c)* *(4 pts)* $sum_(n=1)^infinity (n^2 dot 5^n) / (2 n)!$
    - *(d)* *(3 pts)* $sum_(n=2)^infinity 1 / (n (ln n)^2)$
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
#section-banner("READER RUBRICS • PART 1", "Unit 10 Official-Style Scoring Rubrics (FRQs 1 & 2)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - $P_3(x) = 4 - 3(x - 1) + (6 / 2!)(x - 1)^2 + (-12 / 3!)(x - 1)^3 = boxed(4 - 3(x - 1) + 3(x - 1)^2 - 2(x - 1)^3)$ *(2 pts)*; $P_3(1.2) = 4 - 0.6 + 0.12 - 0.016 = boxed(3.504)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Differentiate $P_3(x)$: $Q_2(x) = boxed(-3 + 6(x - 1) - 6(x - 1)^2)$ *(2 pts)*; $Q_2(1.2) = -3 + 1.2 - 0.24 = boxed(-2.04)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $|f(1.2) - P_3(1.2)| <= (48 |1.2 - 1|^4) / 4! = (48 (0.0016)) / 24 = 2(0.0016) = boxed(0.0032)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Integrate $P_3(t)$ from $1$ to $x$: $T_4(x) = boxed(4(x - 1) - 3/2 (x - 1)^2 + (x - 1)^3 - 1/2 (x - 1)^4)$ *(3 pts)*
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
    - Ratio Test gives $|x + 2| / 3 < 1 arrow.r.double boxed(R = 3)$ *(2 pts)*. At $x = -5$: $sum (-1)^(2 n - 1) / n = -sum 1 / n$ (*diverges*, harmonic). At $x = 1$: $sum (-1)^(n - 1) / n$ (*converges*, AST). Interval: $boxed((-5, 1])$ *(3 pts)*
  ],
  [*5 pts*],
  [*(b)*],
  [
    - $f'(x) = 1/3 - (x + 2)/9 + (x + 2)^2 / 27 - (x + 2)^3 / 81 + dots.h + ((-1)^(n-1) (x + 2)^(n-1)) / 3^n$ *(2 pts)*. Geometric sum at $x = -1$ ($a = 1/3, r = -1/3$): $f'(-1) = (1/3) / (1 + 1/3) = boxed(1 / 4)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $f(-1) = 1/3 - 1/18 + 1/81 - dots.h$; error $|f(-1) - S_3| <= b_4 = 1 / (4 dot 3^4) = boxed(1 / 324)$ *(3 pts)*
  ],
  [*3 pts*],
  [*(d)*],
  [
    - $f'(x) = (1/3) / (1 + (x + 2)/3) = 1 / (x + 5) arrow.r.double f(x) = ln(x + 5) + C$. Since $f(-2) = 0$, $C = -ln 3 arrow.r.double boxed(f(x) = ln((x + 5) / 3))$ *(3 pts)*
  ],
  [*3 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 13: OFFICIAL-STYLE SCORING RUBRICS (FRQs 3 & 4) & FULL-COURSE WRAP-UP
// ============================================================================
#section-banner("READER RUBRICS • PART 2", "Unit 10 Official-Style Scoring Rubrics (FRQs 3 & 4)", "Step-by-step solutions and AP Reader point allocations (30 Points).")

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
    - $1 - cos(2 x) = (2 x)^2 / 2! - (2 x)^4 / 4! + (2 x)^6 / 6! - dots.h arrow.r.double g(x) = boxed(2 - 2/3 x^2 + 4/45 x^4 - 2/315 x^6 + dots.h + ((-1)^(n-1) 2^(2 n) x^(2 n - 2)) / (2 n)!)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - Match $g^((4))(0) / 4! = 4 / 45 arrow.r.double boxed(g^((4))(0) = 96 / 45 = 32 / 15)$ *(2 pts)*; odd power coefficient is $0 arrow.r.double boxed(g^((5))(0) = 0)$ *(2 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - $G(x) = boxed(2 x - 2/9 x^3 + 4/225 x^5 - dots.h + ((-1)^(n-1) 2^(2 n) x^(2 n - 1)) / ((2 n - 1)(2 n)!))$ *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - $integral_0^(1/2) (1 - x^2 + x^4 / 2 - dots.h) d x approx [x - 1/3 x^3]_0^(1/2) = 1/2 - 1/24 = boxed(11 / 24)$; error $< [x^5 / 10]_0^(1/2) = 1 / (10 dot 32) = boxed(1 / 320)$ *(3 pts)*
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
    - Geometric series with first term $a = (-1)^1 (3^2) / 4^0 = -9$ and common ratio $r = -3 / 4$. Since $|r| = 3 / 4 < 1$, *converges absolutely* to $S = -9 / (1 - (-3/4)) = -9 / (7/4) = boxed(-36 / 7)$ *(4 pts)*
  ],
  [*4 pts*],
  [*(b)*],
  [
    - $sum 1 / sqrt(n + 3)$ diverges by Limit Comparison with $p$-series $sum 1 / n^(1/2)$ ($p = 1/2 <= 1$). Since $b_n = 1 / sqrt(n + 3)$ is decreasing and $lim_(n arrow.r infinity) b_n = 0$, *converges conditionally* by AST *(4 pts)*
  ],
  [*4 pts*],
  [*(c)*],
  [
    - Ratio Test: $lim_(n arrow.r infinity) (((n+1)^2 5^(n+1)) / (2 n + 2)! dot (2 n)! / (n^2 5^n)) = lim_(n arrow.r infinity) (5 (n+1)^2) / (n^2 (2 n + 2)(2 n + 1)) = 0 < 1 arrow.r.double$ *converges absolutely* *(4 pts)*
  ],
  [*4 pts*],
  [*(d)*],
  [
    - Integral Test ($f(x) = 1 / (x (ln x)^2)$ positive, continuous, decreasing for $x >= 2$): $lim_(b arrow.r infinity) integral_2^b (d x) / (x (ln x)^2) = lim_(b arrow.r infinity) [-1 / ln x]_2^b = 1 / ln 2 < infinity arrow.r.double$ *converges absolutely* *(3 pts)*
  ],
  [*3 pts*]
)

#v(6pt)
#callout(
  "AP Calculus BC & AB 10-Unit Mastery Vault Complete (600 Total Rubric Points Across 40 FRQs)!",
  [
    You have completed all 10 units of the *Science Behind Things AP Calculus Mastery Vault*: *Units 01–08* cover 100% of *AP Calculus AB* (32 FRQs / 480 rubric points), and *Units 01–10* cover 100% of *AP Calculus BC* (40 FRQs / 600 rubric points). Every major College Board theorem, derivation, and free-response archetype is now in your toolkit!
  ]
)
