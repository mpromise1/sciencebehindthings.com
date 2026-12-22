// ============================================================================
// AP PHYSICS C: MECHANICS — PHASE 2: EXAM SIMULATION & FRQ MASTERY BANK
// File 1: Lab_Design_and_Linearization_Playbook.typ (6 Pages)
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Phase 2 Mastery Bank* #h(1fr) *Lab Design & Linearization Playbook*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Playbook • Page #counter(page).display("1 of 1", both: true)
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

#let callout(title, body, bg: box-gray, border: accent-gold) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3.5pt + border, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
    inset: 8.5pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(font: "Inter", weight: "bold", fill: primary-navy, size: 9pt)[#title]
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: PLAYBOOK COVER & THE 4-STEP AP EXPERIMENTAL DESIGN PROTOCOL
// ============================================================================
#v(0.6em)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS • PHASE 2
]
#v(0.2em)
#text(font: "Inter", weight: "black", size: 24pt, fill: primary-navy, hyphenate: false)[
  LAB DESIGN & LINEARIZATION PLAYBOOK
]
#v(0.15em)
#text(font: "New Computer Modern", style: "italic", size: 11.5pt, fill: rgb("#475569"))[
  The Complete Field Guide to Experimental FRQs, Axis Linearization & Error Analysis
]
#v(0.5em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.7em)

#callout(
  "Why Experimental Design FRQs Are the Easiest 15 Points on the AP Exam",
  [
    Every AP Physics C: Mechanics exam includes a dedicated *Experimental Design & Analysis FRQ* (worth 25% of your Section II score). AP Readers grade these prompts using a predictable 4-part checklist: *(1) Equipment & Measurable Quantities*, *(2) Step-by-Step Procedure & Error Control*, *(3) Axis Linearization ($Y = m X + b$)*, and *(4) Slope/Intercept Parameter Extraction*. Master this 6-page playbook and you will never drop points on a lab question.
  ]
)

#v(0.5em)
#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy)[
  THE 4-STEP AP EXPERIMENTAL DESIGN PROTOCOL
]
#v(3pt)

#table(
  columns: (0.5fr, 1.5fr, 4.0fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Step],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Rubric Category],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Grading Requirements & Must-Include Phrases],
  ),

  [*1*],
  [*Define Variables & Instruments*],
  [Explicitly identify the *independent variable* (what you vary), *dependent variable* (what you measure), and *control variables* (held constant). Name a specific, realistic lab instrument for every direct measurement (e.g., *meterstick* for $L$, *digital balance* for $m$, *photogate* or *motion sensor* for $v$ or $T$). Never claim to "measure force directly" unless using a spring scale or force sensor.],

  [*2*],
  [*Write a Repeatable Procedure*],
  [State clearly: *"Measure [dependent variable] for at least 5–6 distinct values of [independent variable]."* Include *two concrete error-reduction rules*: (1) *"Perform 3 trials at each setting and average to reduce random error,"* and (2) a physics-specific control (e.g., *"keep release angle $theta_0 <= 10^degree$,"* *"time 10 full oscillations and divide by 10,"* or *"release from rest without pushing"*).],

  [*3*],
  [*Linearize the Governing Equation*],
  [Never plot a curved relationship ($T$ vs. $sqrt(L)$ or $v^2$ vs. $x$) if asked for a linear graph—algebraically rearrange the physics equation into $Y = m X + b$ where $Y$ and $X$ are combinations of *measured quantities* and the slope $m$ contains the unknown constant.],

  [*4*],
  [*Extract Unknowns & Diagnose Outliers*],
  [Set your algebraic slope expression $m_"theory"$ equal to the numerical best-fit line slope $m_"graph"$ (never use a single data point $(x_i, y_i)$ to compute slope!). Explain physical causes of non-zero intercepts or systematic shifts (e.g., kinetic friction, air drag, or rotational inertia of a pulley).]
)

#v(0.5em)
#callout(
  "AP Grader Rule: Never Compute Slope From One Data Point",
  [
    When asked how to find $g$ or $k$ from a linear graph, always state: *"Draw a line of best fit through the data points, pick two widely separated points ON THE BEST-FIT LINE (not raw data points) to calculate slope $m = (Delta Y) / (Delta X)$, and set $m$ equal to [theoretical slope expression]."* Using a single data pair automatically loses the best-fit analysis point!
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()

// ============================================================================
// PAGE 2: MASTER LINEARIZATION CONVERSION TABLE (ALL 7 UNITS)
// ============================================================================
#section-banner("SECTION 2", "Master Linearization Conversion Table", "How to transform every classic non-linear AP Physics C equation into Y = m X + b.")

#text(size: 9pt, fill: rgb("#475569"))[
  To linearize any physics formula, isolate the unknown constant inside the slope $m$ (or intercept $b$) so that both $Y$ and $X$ consist strictly of directly measurable quantities:
]
#v(4pt)

#table(
  columns: (1.5fr, 1.4fr, 1.0fr, 1.0fr, 1.1fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Experiment / Law],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Linearized Form ($Y = m X + b$)],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Vertical ($Y$)],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Horizontal ($X$)],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Slope ($m$) & Intercept ($b$)],
  ),

  [*Free Fall / Kinematics* \ ($h = 1/2 g t^2$)],
  [$h = (1/2 g) t^2$],
  [$h$],
  [$t^2$],
  [$m = 1/2 g arrow.r.double g = 2 m$ \ $b = 0$],

  [*Constant-Force Cart* \ ($v^2 = v_0^2 + 2 a Delta x$)],
  [$v^2 = (2 a) Delta x + v_0^2$],
  [$v^2$],
  [$Delta x$],
  [$m = 2 a arrow.r.double a = m / 2$ \ $b = v_0^2$],

  [*Quadratic Drag Terminal Speed* ($c v_t^2 = m g$)],
  [$v_t^2 = (g / c) m$],
  [$v_t^2$],
  [$m$ (mass)],
  [$m_"slope" = g / c arrow.r.double c = g / m_"slope"$ \ $b = 0$],

  [*Spring Launcher* \ ($1/2 k x^2 = 1/2 m v^2$)],
  [$v^2 = (k / m) x^2$],
  [$v^2$],
  [$x^2$],
  [$m_"slope" = k / m arrow.r.double k = m dot m_"slope"$ \ $b = 0$],

  [*Mass-Spring Period* \ ($T = 2 pi sqrt((m + m_s) / k)$)],
  [$T^2 = ((4 pi^2) / k) m + (4 pi^2 m_s) / k$],
  [$T^2$],
  [$m$ (load)],
  [$m_"slope" = (4 pi^2) / k$ \ $b = (4 pi^2 m_s) / k$],

  [*Simple Pendulum* \ ($T = 2 pi sqrt(L / g)$)],
  [$T^2 = ((4 pi^2) / g) L$],
  [$T^2$],
  [$L$],
  [$m = (4 pi^2) / g arrow.r.double g = (4 pi^2) / m$ \ $b = 0$],

  [*Physical Pendulum* \ ($T = 2 pi sqrt((I_"cm" + M d^2)/(M g d))$)],
  [$T^2 d = ((4 pi^2) / g) d^2 + (4 pi^2 I_"cm") / (M g)$],
  [$T^2 d$],
  [$d^2$],
  [$m = (4 pi^2) / g$ \ $b = (4 pi^2 I_"cm") / (M g)$],

  [*Rolling Cylinder on Ramp* \ ($a = (g sin theta) / (1 + I_"cm" / (M R^2))$)],
  [$a = (g / (1 + beta)) sin theta$ \ (where $beta = I_"cm" / (M R^2)$)],
  [$a$],
  [$sin theta$],
  [$m = g / (1 + beta)$ \ $b = 0$],

  [*Kepler's 3rd Law* \ ($T^2 = ((4 pi^2) / (G M)) r^3$)],
  [$T^2 = ((4 pi^2) / (G M)) r^3$],
  [$T^2$],
  [$r^3$],
  [$m = (4 pi^2) / (G M)$ \ $b = 0$]
)

#v(6pt)
#callout(
  "Alternative Power-Law Trick: Log-Log Linearization (ln Y vs. ln X)",
  [
    When an empirical power law has an *unknown exponent* $n$ (such as $T = C L^n$ or $F_d = k v^n$), take the natural logarithm of both sides:
    $ ln(T) = n ln(L) + ln(C) $
    Plotting $ln(T)$ on the vertical axis vs. $ln(L)$ on the horizontal axis yields a straight line whose *slope is the exact exponent $n$* and whose *vertical intercept is $ln(C)$*!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 3: INTERPRETING NON-ZERO INTERCEPTS & UNCERTAINTY PROPAGATION
// ============================================================================
#section-banner("SECTION 3", "Non-Zero Intercepts, Systematic Shifts & Uncertainty Rules", "Diagnosing why real lab best-fit lines miss the origin and propagating experimental error.")
#text(size: 9.2pt)[
On AP Physics C Experimental FRQs, Part (d) frequently asks: "The student's best-fit line has a small non-zero vertical intercept. Identify a physical cause in the apparatus that explains this intercept." Use this diagnostic matrix:
]
#v(4pt)
#table(
columns: (1.5fr, 1.5fr, 3.0fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Lab Setup & Graph],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Observed Shift],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Exact Physical Explanation (AP Rubric Ready)],
),
[$T^2$ vs. $m$ \ (Vertical Spring Oscillator)],
[Positive $y$-intercept ($b > 0$ at $m = 0$)],
[The spring itself has non-negligible mass $m_"spring"$ (effective oscillating mass is $m + 1/3 m_"spring"$), so $b = (4 pi^2 m_"eff") / k > 0$.],
[$T^2$ vs. $L_"string"$ \ (Simple Pendulum)],
[Positive $y$-intercept ($b > 0$ at $L_"string" = 0$)],
[Student measured string length $L_"string"$ instead of distance to the center of mass of the bob ($L_"total" = L_"string" + R_"bob"$), adding offset $b = (4 pi^2 R_"bob") / g$.],
[$v^2$ vs. $x^2$ \ (Horizontal Spring Launch)],
[Negative $y$-intercept ($b < 0$)],
[Kinetic friction dissipates mechanical energy ($1/2 k x^2 - f_k d = 1/2 m v^2$), shifting the vertical intercept downward by $b = -(2 f_k d) / m$.],
[$a$ vs. $sin theta$ \ (Block Sliding Down Ramp)],
[Negative $y$-intercept ($b < 0$)],
[Kinetic friction opposes motion ($a = g sin theta - mu_k g cos theta$), producing an approximate negative vertical offset $b approx -mu_k g$ for small angles.],
[Atwood $a$ vs. $(m_2 - m_1)$ \ ($M_"tot" = m_1 + m_2$ fixed)],
[Slope is smaller than $g / M_"tot"$],
[The pulley has non-zero rotational inertia $I_"pulley"$, increasing system inertia to $M_"tot" + I_"pulley" / R^2$ and reducing the slope to $g / (M_"tot" + I / R^2)$.]
)
#v(8pt)
#grid(
columns: (1fr, 1fr),
gutter: 12pt,
[
#callout(
"Quick Uncertainty & Percent Error Rules",
[
- Percent Error (vs. Accepted Value):
$ "% Error" = (|"Experimental" - "Accepted"|) / "Accepted" times 100% $
- Power Scaling Uncertainty ($Z = A^n$):
$ (Delta Z) / Z = |n| (Delta A) / A $
(e.g., if $L$ has $2%$ error and $g = 4 pi^2 L / T^2$, $L$ contributes $2%$ error while $T$ with $1%$ error contributes $2 times 1% = 2%$ error!)
]
)
],
[
#callout(
"Choosing Graph Scale & Best-Fit Lines",
[
- Label both axes with variable name + SI units (e.g., Period Squared, T^2 (s^2)).
- Choose uniform grid scales so plotted points span at least 50% of both axes (never compress points into a tiny corner!).
- Draw a single straight ruler line with roughly equal points above and below—never "connect the dots" zigzag style.
]
)
]
)
#pagebreak()
// ============================================================================
// PAGE 4: WORKED LAB WALKTHROUGH 1 — NON-LINEAR SPRING & QUADRATIC DRAG
// ============================================================================
#section-banner("SECTION 4", "Worked Lab Walkthrough 1: Non-Linear Spring & Drag", "Linearizing multi-term equations and extracting parameters from real sample data.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9.5pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 10pt)[Walkthrough 4.1: Stiffening Non-Linear Spring ($F(x) = k_1 x + k_2 x^3$)]
#v(3pt)
Scenario: A student hangs known masses $m$ from a non-linear elastic polymer band and measures static stretch $x$. The restoring force obeys $F(x) = k_1 x + k_2 x^3$.
- (a) Rearrange the equilibrium equation $m g = k_1 x + k_2 x^3$ into linear form $Y = m_"slope" X + b$.
- (b) Explain how to find both $k_1$ and $k_2$ from the linear graph.
#v(4pt)
Model Solution:
1. Divide both sides by $x$ to isolate $x^2$ as the horizontal variable:
$ (m g) / x = k_2 x^2 + k_1 $
- Plot $Y = (m g) / x$ (in $"N/m"$) on the vertical axis vs. $X = x^2$ (in $"m"^2$) on the horizontal axis.
2. Read off parameters from the best-fit line:
- The slope equals $boxed(k_2)$ (in $"N/m"^3$).
- The vertical intercept ($x^2 = 0$) equals $boxed(k_1)$ (in $"N/m"$).
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9.5pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 10pt)[Walkthrough 4.2: Coffee-Filter Terminal Speed ($F_"drag" = c v^2$)]
#v(3pt)
Scenario: Students drop stacks of $N$ nested coffee filters (each of mass $m_0 = 1.50 "g" = 0.00150 "kg"$, total mass $M = N m_0$) from a $3.0 "m"$ balcony and measure terminal speed $v_t$ using a motion detector ($g = 9.8 "m/s"^2$).
#v(4pt)
#table(
columns: (1.2fr, 1fr, 1fr, 1fr, 1fr, 1fr),
inset: 5pt,
stroke: 0.5pt + border-gray,
align: center,
fill: (_, y) => if y == 0 { box-gray } else { white },
[Number of Filters $N$], [1], [2], [3], [4], [5],
[Terminal Speed $v_t$ ($"m/s"$)], [1.10], [1.56], [1.91], [2.20], [2.46],
[Linearized $v_t^2$ ($"m"^2/"s"^2$)], [1.21], [2.43], [3.65], [4.84], [6.05]
)
#v(4pt)
Model Analysis:
1. At terminal speed, $c v_t^2 = N m_0 g arrow.r.double v_t^2 = ((m_0 g) / c) N$. Plotting $v_t^2$ vs. $N$ gives a straight line through the origin.
2. Using two points on the best-fit line, $(0, 0)$ and $(5, 6.05 "m"^2/"s"^2)$:
$ "Slope" = (6.05 - 0) / (5 - 0) = 1.21 "m"^2 / "s"^2 $
3. Set slope equal to $(m_0 g) / c$:
$ c = (m_0 g) / "Slope" = ((0.00150 "kg")(9.8 "m/s"^2)) / (1.21 "m"^2 / "s"^2) = boxed(0.0121 "kg/m") $
]
)
#pagebreak()
// ============================================================================
// PAGE 5: WORKED LAB WALKTHROUGH 2 — COMPOUND PENDULUM & ROLLING INERTIA
// ============================================================================
#section-banner("SECTION 5", "Worked Lab Walkthrough 2: Rotational & Pendulum Labs", "Determining rotational inertia I_cm experimentally without knowing mass or geometry.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9.5pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 10pt)[Walkthrough 5.1: Measuring $I_"cm"$ of an Irregular Rigid Body via Physical Pendulum]
#v(3pt)
Scenario: An aerospace engineer needs to determine the rotational inertia $I_"cm"$ of a non-uniform composite strut of total mass $M = 2.40 "kg"$. First, she balances the strut on a knife-edge to locate its center of mass. Next, she suspends it from pivot holes at distances $d$ from the center of mass and records the small-angle period $T$.
#v(4pt)
Step-by-Step Derivation:
1. Start with the physical pendulum period and apply the Parallel-Axis Theorem ($I_"pivot" = I_"cm" + M d^2$):
$ T = 2 pi sqrt((I_"cm" + M d^2) / (M g d)) $
2. Square both sides and multiply through by $d$:
$ T^2 d = ((4 pi^2) / g) d^2 + (4 pi^2 I_"cm") / (M g) $
3. Plot $Y = T^2 d$ vs. $X = d^2$:
- Suppose the linear fit yields slope $m_"slope" = 4.02 "s"^2 / "m"$ and vertical intercept $b_"int" = 0.335 "s"^2 dot "m"$.
- Notice that $I_"cm" = (M g b_"int") / (4 pi^2) = (M b_"int") / m_"slope"$ (even without assuming $g$!):
$ I_"cm" = ((2.40 "kg")(0.335 "s"^2 dot "m")) / (4.02 "s"^2 / "m") = boxed(0.200 "kg" dot "m"^2) $
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9.5pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 10pt)[Walkthrough 5.2: Identifying a Mystery Rolling Object on an Incline]
#v(3pt)
Scenario: A sealed cylinder of outer radius $R$ and mass $M$ rolls without slipping from rest down a ramp of length $L$ inclined at varying angles $theta$. A photogate at the bottom measures final translational speed $v_f$.
#v(4pt)
Linearization & Identification:
1. Apply energy conservation ($M g L sin theta = 1/2 M v_f^2 + 1/2 I_"cm" (v_f / R)^2 = 1/2 M (1 + beta) v_f^2$, where $beta = I_"cm" / (M R^2)$):
$ v_f^2 = ((2 g L) / (1 + beta)) sin theta $
2. Plot $Y = v_f^2$ vs. $X = sin theta$:
- Measure slope $m_"slope" = (2 g L) / (1 + beta) arrow.r.double beta = (2 g L) / m_"slope" - 1$.
- Match $beta$ to geometry: $beta approx 0.40$ ($2/5$, solid sphere); $beta approx 0.50$ ($1/2$, solid cylinder); $beta approx 1.00$ ($1$, thin hollow hoop).
]
)
#pagebreak()
// ============================================================================
// PAGE 6: EXPERIMENTAL DESIGN PRACTICE DRILL + SCORING RUBRIC
// ============================================================================
#section-banner("SECTION 6", "Experimental Design Practice Drill & Scoring Rubric", "Test your mastery on a 15-point AP-style lab prompt and check the reader rubric below.")
#block(
width: 100%,
fill: box-gray,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.5pt)[Lab Drill Prompt: Measuring Kinetic Friction via Variable-Angle Ramp (15 Points)]
#v(2pt)
A student is given a wooden block of known mass $m$, a long wooden board whose inclination angle $theta$ can be adjusted and measured with a digital inclinometer, a meterstick, and a stopwatch. The student wants to determine the coefficient of kinetic friction $mu_k$ between the block and the board by releasing the block from rest at a fixed distance $L$ up the board and timing its slide to the bottom for various angles $theta$ steep enough that the block accelerates downward.
- (a) (3 pts) State two specific experimental techniques the student should use to minimize timing uncertainty and ensure consistent initial conditions.
- (b) (4 pts) Derive an expression for the block's acceleration $a$ in terms of $L$ and slide time $t$, and relate $a$ to $g, theta$, and $mu_k$.
- (c) (4 pts) Rearrange your equation from part (b) into linear form $Y = m_"slope" X + b$ so that plotting $a / cos theta$ on the vertical axis versus $tan theta$ on the horizontal axis yields a straight line. Identify the physical meaning of the slope and vertical intercept.
- (d) (4 pts) A student's best-fit line of $a / cos theta$ vs. $tan theta$ has slope $9.75 "m/s"^2$ and vertical intercept $-2.73 "m/s"^2$. Calculate the experimental values of $g$ and $mu_k$.
]
)
#v(6pt)
#text(weight: "bold", fill: primary-navy, size: 9.5pt)[Official-Style Scoring Rubric (15 Points Total)]
#v(3pt)
#table(
columns: (0.55fr, 3.85fr, 0.8fr),
inset: 6pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
table.header(
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Part],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Scoring Criteria & Complete Solution],
text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Points],
),
[(a)],
[
- Timing precision: Perform at least 3–5 trials at each angle and average $t$ (or use a longer slide distance $L$ so reaction-time error $Delta t / t$ is minimized). (1.5 pts) 
- Initial condition control: Mark a clear starting line at distance $L$ and release the block cleanly from rest without pushing, ensuring the board surface is wiped clean between runs. (1.5 pts)
],
[3 pts],
[(b)],
[
- Kinematics from rest ($L = 1/2 a t^2$): $a = (2 L) / t^2$ (2 pts) 
- Newton's 2nd Law down the incline ($m g sin theta - mu_k m g cos theta = m a$): 
$ a = g (sin theta - mu_k cos theta) $ (2 pts)
],
[4 pts],
[(c)],
[
- Dividing both sides of $a = g (sin theta - mu_k cos theta)$ by $cos theta$: 
$ boxed(a / cos theta = g tan theta - mu_k g) $ (2 pts) 
- Identifying slope $m_"slope" = g$ and vertical intercept $b = -mu_k g$ (2 pts)
],
[4 pts],
[(d)],
[
- Acceleration due to gravity: $g = m_"slope" = boxed(9.75 "m/s"^2)$ (2 pts) 
- Coefficient of kinetic friction: $-mu_k g = -2.73 "m/s"^2 arrow.r.double mu_k = 2.73 / 9.75 = boxed(0.280)$ (2 pts)
],
[4 pts]
)