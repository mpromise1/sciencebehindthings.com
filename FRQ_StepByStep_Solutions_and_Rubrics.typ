// ============================================================================
// AP PHYSICS C: MECHANICS — PHASE 2: EXAM SIMULATION & FRQ MASTERY BANK
// File 3: FRQ_StepByStep_Solutions_and_Rubrics.typ
// Chunk 1 (Pages 1–7): Cover & Official-Style Rubrics for FRQs 1–11
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — FRQ Solutions & Scoring Rubrics* #h(1fr) *315-Point Official-Style Grading Key*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Rubric Key • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.52em, justify: false)
#set block(spacing: 6pt)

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

#let rubric-block(num, unit_tag, title, rows) = {
  block(
    width: 100%,
    breakable: false,
    [
      #block(
        width: 100%,
        fill: box-gray,
        stroke: (left: 3.5pt + accent-gold, top: 0.6pt + border-gray, right: 0.6pt + border-gray),
        inset: (x: 9pt, y: 5.5pt),
        radius: (top-right: 4pt),
        [
          #grid(
            columns: (1fr, auto),
            [#text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[FRQ #num Rubric: #title]],
            [#text(font: "Inter", weight: "bold", size: 8pt, fill: accent-gold)[#unit_tag • 15 Points]]
          )
        ]
      )
      #v(-6pt)
      #table(
        columns: (0.45fr, 3.85fr, 0.7fr),
        inset: 5pt,
        stroke: 0.6pt + border-gray,
        fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
        table.header(
          text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Part],
          text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Step-by-Step Solution & AP Reader Point Criteria],
          text(font: "Inter", weight: "bold", size: 8pt, fill: white)[Points],
        ),
        ..rows
      )
    ]
  )
}

// ============================================================================
// PAGE 1: COVER & AP READER SCORING STANDARDS
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 9.5pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS • PHASE 2
]
#v(0.2em)
#text(font: "Inter", weight: "black", size: 25pt, fill: primary-navy, hyphenate: false)[
  FRQ SOLUTIONS & SCORING RUBRICS
]
#v(0.15em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  Complete 315-Point Official-Style Grading Key for All 21 Free-Response Problems
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.8em)

#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 4pt + accent-gold, rest: 0.5pt + border-gray),
  inset: 11pt,
  radius: (right: 4pt),
  [
    #text(font: "Inter", weight: "bold", size: 10pt, fill: primary-navy)[
      HOW AP PHYSICS C READERS GRADE YOUR FREE-RESPONSE SOLUTIONS
    ]
    #v(4pt)
    - *Method Points Are Independent of Arithmetic:* Even if you make an early algebra or calculator error, AP Readers award full credit for subsequent parts as long as your physics setup and propagation from your earlier result are consistent ("consistency points").
    - *Always Start With a Fundamental Equation:* Writing $sum arrow(F) = m arrow(a)$, $Delta K = W_"net"$, or $L_i = L_f$ explicitly before substituting problem-specific variables earns the setup point immediately.
    - *Units & Significant Figures:* Include standard SI units on all numerical final answers (2–3 significant digits). Missing or incorrect units on a final numerical result typically costs 1 point per question.
  ]
)

#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10.5pt, fill: primary-navy)[
  315-POINT BENCHMARK SCALE ACROSS ALL 21 FRQs
]
#v(4pt)

#table(
  columns: (1.3fr, 1.2fr, 3.5fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if y == 1 { rgb("#FEF3C7") } else { white },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Total Raw Score],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[AP Score Pace],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Diagnostic Action Plan],
  ),
  [*245 – 315 pts* (78%+)], [*5* (Mastery)], [Exam-ready across calculus, multi-body, and lab linearization prompts; proceed to timed Full-Length Practice Exams 1 & 2.],
  [*190 – 244 pts* (60–77%)], [*4* (Strong)], [Solid conceptual command; review missed integration limits, sign conventions, and non-zero intercept explanations.],
  [*140 – 189 pts* (44–59%)], [*3* (Passing)], [Revisit the Hidden Clue Decoders and Top 7 Score Killers in your weakest two units before taking full mock exams.],
  [*0 – 139 pts* (\<44%)], [*1–2* (Building)], [Work through the Mastery Vault worked examples line-by-line before re-attempting the 21-problem bank.]
)

#v(1fr)
#align(center)[
  #text(size: 9pt, weight: "bold", fill: primary-navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8pt, fill: rgb("#64748B"))[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: UNIT 01 RUBRICS — FRQs 1 & 2
// ============================================================================
#section-banner("UNIT 01 RUBRICS", "Kinematics Solutions & Point Breakdowns (FRQs 1–3)", "Differential kinematics, chain-rule deceleration, 2D projectile intercept & ramp linearization.")

#rubric-block(
  1,
  "UNIT 01 • CALCULUS",
  "Position-Dependent Deceleration & Non-Uniform Jerk",
  (
    [*(a)*],
    [
      - Integrating $a_1(t) = 6.0 t - 1.5 t^2$ with $v_1(0) = 0$: $v_1(t) = integral_0^t (6.0 t' - 1.5 t'^2) d t' = 3.0 t^2 - 0.50 t^3$ *(1.5 pts)* \
      - Integrating $v_1(t)$ with $x_1(0) = 0$: $x_1(t) = integral_0^t (3.0 t'^2 - 0.50 t'^3) d t' = t^3 - 0.125 t^4$ *(1.5 pts)* \
      - Evaluating at $t = 4.0 "s"$: $v_1(4.0) = 3(16) - 0.5(64) = boxed(16.0 "m/s")$; $x_1(4.0) = 64 - 0.125(256) = boxed(32.0 "m")$ *(1 pt)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Setting $a_1(t) = 0$ for $t > 0$: $6.0 t - 1.5 t^2 = 1.5 t (4.0 - t) = 0 arrow.r.double t_"max" = boxed(4.0 "s")$ *(2 pts)* \
      - At $t = 3.0 "s"$: $v_1(3.0) = +13.5 "m/s" > 0$ and $a_1(3.0) = +4.5 "m/s"^2 > 0$. Because $v$ and $a$ have the *same sign*, the vehicle is *speeding up*. *(2 pts)*
    ],
    [*4 pts*],

    [*(c)*],
    [
      - Separating variables in $v (d v)/(d x') = -k x'$: $integral_(16.0)^v v' d v' = -integral_0^(x') 2.0 x'' d x'' arrow.r.double 1/2 (v^2 - 256) = -x'^2$ *(2 pts)* \
      - Speed function: $v_2(x') = boxed(sqrt(256 - 2 x'^2) "m/s")$ *(1 pt)* \
      - Setting $v_2(x'_"stop") = 0$: $2 x'_"stop"^2 = 256 arrow.r.double x'_"stop" = sqrt(128) = boxed(11.3 "m")$ *(1 pt)*
    ],
    [*4 pts*],

    [*(d)*],
    [
      - Recognizing $a_2 = -k x'$ is SHM with $omega = sqrt(k) = sqrt(2.0) = 1.414 "rad/s"$, so braking takes one quarter-period: \
        $t_"brake" = T / 4 = pi / (2 sqrt(2.0)) = 1.11 "s"$ *(2 pts)* \
      - Total elapsed time: $t_"total" = 4.0 + 1.11 = boxed(5.11 "s")$ *(1 pt)*
    ],
    [*3 pts*]
  )
)

#v(6pt)

#rubric-block(
  2,
  "UNIT 01 • 2D VECTORS",
  "Intercepting Projectile & Relative Wind Drift",
  (
    [*(a)*],
    [
      - Vertical free fall ($H = 1/2 g t_"land"^2$): $45 = 1/2 (10) t_"land"^2 arrow.r.double t_"land" = boxed(3.0 "s")$ *(1.5 pts)* \
      - Horizontal range: $x_"land" = v_0 t_"land" = (20 "m/s")(3.0 "s") = boxed(60.0 "m")$ *(1.5 pts)*
    ],
    [*3 pts*],

    [*(b)*],
    [
      - Velocity components at $t = 3.0 "s"$: $v_x = 20 "m/s"$, $v_y = -g t_"land" = -30 "m/s"$ *(2 pts)* \
      - Speed: $v = sqrt(20^2 + (-30)^2) = sqrt(1300) = boxed(36.1 "m/s")$; Angle: $theta = arctan(30 / 20) = boxed(56.3^degree " below horizontal")$ *(2 pts)*
    ],
    [*4 pts*],

    [*(c)*],
    [
      - Rover travels leftward from $D = 80 "m"$ to $x_"land" = 60 "m"$ ($Delta x_r = -20 "m"$) in $3.0 "s"$: \
        $-20 = 1/2 a_r (3.0)^2 arrow.r.double a_r = boxed(-4.44 "m/s"^2)$ *(2 pts)* \
      - Rover velocity at impact: $v_(r, x) = a_r t = (-4.44)(3.0) = -13.3 "m/s"$. \
        Relative velocity: $arrow(v)_"cap/rover" = (20 - (-13.3)) hat(i) - 30 hat(j) = boxed(33.3 hat(i) - 30.0 hat(j) "m/s")$ *(2 pts)*
    ],
    [*4 pts*],

    [*(d)*],
    [
      - Flight time remains $t_"land" = 3.0 "s"$. With $a_x = -2.0 "m/s"^2$: \
Use code with caution.
$x'_"land" = v_0 t + 1/2 a_x t^2 = (20)(3.0) + 1/2 (-2.0)(3.0)^2 = 60 - 9.0 = boxed(51.0 "m")$ (4 pts)
],
[4 pts]
)
)
#pagebreak()
// ============================================================================
// PAGE 3: UNIT 01 (FRQ 3) & UNIT 02 (FRQ 4) RUBRICS
// ============================================================================
#rubric-block(
3,
"UNIT 01 • LAB DESIGN",
"Measuring Launch Speed & g via Horizontal Ramp Trajectory",
(
[(a)],
[
- Equipment: Meterstick (for $h, H, R$), plumb bob (to mark table edge on floor), and carbon/white paper on floor to record impact marks. (2 pts) 
- Error reduction: Release marble from rest at least 5 distinct heights $h$ with 3 trials each to average $R$, and use a level to ensure horizontal launch at the table edge. (2 pts)
],
[4 pts],
[(b)],
[
- Rolling energy down ramp ($I_"cm" = 2/5 m r^2$): $m g h = 1/2 m v_0^2 + 1/2 (2/5 m r^2)(v_0 / r)^2 = 7/10 m v_0^2 arrow.r.double v_0^2 = (10 g h) / 7$ (2 pts) 
- Projectile fall time $t = sqrt((2 H) / g)$ and range $R = v_0 t$: 
$R = sqrt((10 g h) / 7) sqrt((2 H) / g) = boxed(sqrt((20 H h) / 7))$ (2 pts)
],
[4 pts],
[(c)],
[
- Squaring both sides gives linear form $R^2 = ((20 H) / 7) h$, plotting $R^2$ vs. $h$ with slope $m_"slope" = boxed((20 H) / 7)$ (4 pts)
],
[4 pts],
[(d)],
[
- Rolling resistance or slight air drag dissipates a small amount of mechanical energy $E_"loss" = m g h_0$, requiring a minimum release height $h_0 > 0$ just to reach the table edge ($v_0 = 0$). (3 pts)
],
[3 pts]
)
)
#v(6pt)
#section-banner("UNIT 02 RUBRICS", "Forces & Drag Solutions & Point Breakdowns (FRQs 4–6)", "Upward linear drag ODEs, movable pulley constraints & conical pendulum linearization.")
#rubric-block(
4,
"UNIT 02 • CALCULUS",
"Upward Launch with Linear Air Resistance",
(
[(a)],
[
- Both gravity ($-m g$) and upward-moving drag ($-b v$) act downward: $m (d v)/(d t) = -m g - b v arrow.r.double boxed((d v)/(d t) = -(g + (b / m) v))$ (2 pts) 
- Initial acceleration ($v(0) = 30 "m/s"$): $a(0) = -(10 + (0.25 / 0.50)(30)) = boxed(-25.0 "m/s"^2)$ (1 pt)
],
[3 pts],
[(b)],
[
- Separating variables with limits ($v_0 = 30$ to $v$, $0$ to $t$): 
$ integral_(30)^v (d v')/(g + (b/m) v') = -integral_0^t d t' arrow.r.double (m / b) ln((g + (b/m) v)/(g + (b/m) v_0)) = -t $ (3 pts) 
- Solving for $v(t)$ ($g = 10$, $b/m = 0.50 "s"^(-1)$, $v_0 = 30$): 
$ v(t) = (v_0 + (m g)/b) e^(-(b/m) t) - (m g)/b = boxed(50 e^(-0.50 t) - 20 "m/s") $ (2 pts)
],
[5 pts],
[(c)],
[
- Setting $v(t_"peak") = 0$: $50 e^(-0.50 t_"peak") = 20 arrow.r.double e^(-0.50 t_"peak") = 0.40$ (2 pts) 
- $t_"peak" = -2.0 ln(0.40) = 2.0 ln(2.5) = boxed(1.83 "s")$ (2 pts)
],
[4 pts],
[(d)],
[
- During ascent, drag and gravity add ($|a_"up"| > g$), whereas during descent drag opposes gravity ($|a_"down"| < g$), resulting in a lower average speed on the way down and a longer descent time. (2 pts) 
- Terminal speed ($b v_t = m g$): $v_t = (m g) / b = ((0.50)(10)) / 0.25 = boxed(20.0 "m/s")$ (1 pt)
],
[3 pts]
)
)
#pagebreak()
// ============================================================================
// PAGE 4: UNIT 02 (FRQs 5 & 6) RUBRICS
// ============================================================================
#rubric-block(
5,
"UNIT 02 • MULTI-BODY",
"Three-Block Movable Pulley & Rough Table System",
(
[(a)],
[
- Block $A$: Downward $m_A arrow(g)$, upward $arrow(N)$, rightward tension $arrow(T)$, leftward friction $arrow(f)_k$ (no components). (1.5 pts) 
- Block $B$: Downward $m_B arrow(g)$ and upward total pulley tension $2 arrow(T)$ (or two upward $arrow(T)$ arrows). (1.5 pts)
],
[3 pts],
[(b)],
[
- Rope length $L = (D - x_A) + 2 y_B + "const" = "const" arrow.r.double Delta x_A = 2 Delta y_B arrow.r.double boxed(a_A = 2 a_B)$ (3 pts)
],
[3 pts],
[(c)],
[
- Static threshold check: If stationary, $2 T = m_B g = 60 "N" arrow.r.double T = 30 "N"$, which exceeds $f_"s, max" = mu_s m_A g = (0.35)(4.0)(10) = 14.0 "N"$ (slides!). (1 pt) 
- Equations of motion ($f_k = mu_k m_A g = (0.20)(40) = 8.0 "N"$): 
Block $A$: $T - 8.0 = 4.0 a_A = 8.0 a_B$; Block $B$: $60 - 2 T = 6.0 a_B$ (2 pts) 
- Solving: $60 - 2(8.0 + 8.0 a_B) = 6.0 a_B arrow.r.double 44 = 22 a_B arrow.r.double a_B = boxed(2.00 "m/s"^2)$, $a_A = boxed(4.00 "m/s"^2)$, $T = boxed(24.0 "N")$ (2 pts)
],
[5 pts],
[(d)],
[
- When $m_C = 2.0 "kg"$ rides on $A$ ($M_"top" = 4.0 + 2.0 = 6.0 "kg"$, $f_k = (0.20)(60) = 12.0 "N"$): 
$60 - 2(12.0 + 12.0 a_B) = 6.0 a_B arrow.r.double 36 = 30 a_B arrow.r.double a_B = 1.20 "m/s"^2 arrow.r.double a_A = 2.40 "m/s"^2$ (2 pts) 
- No-slip on $C$: $m_C a_A <= mu_"s, top" m_C g arrow.r.double mu_"s, top" = a_A / g = 2.40 / 10 = boxed(0.240)$ (2 pts)
],
[4 pts]
)
)
#v(6pt)
#rubric-block(
6,
"UNIT 02 • LAB DESIGN",
"Conical Pendulum Determination of g",
(
[(a)],
[
- Vertical: $T cos theta = m g$; Radial ($r = L sin theta$): $T sin theta = m omega^2 (L sin theta) arrow.r.double T = m omega^2 L$ (2 pts) 
- Substituting $T = m omega^2 L$ into vertical balance: $m omega^2 L cos theta = m g arrow.r.double boxed(omega^2 = g / (L cos theta))$ (2 pts)
],
[4 pts],
[(b)],
[
- Linear form: $omega^2 = (g / L)(1 / cos theta) + 0$, plotting $omega^2$ vs. $1 / cos theta$ gives slope $m_"slope" = boxed(g / L)$ and intercept $b = boxed(0)$. (4 pts)
],
[4 pts],
[(c)],
[
- Experimental $g$: $g = m_"slope" L = (9.85 "rad"^2 / "s"^2)(1.00 "m") = boxed(9.85 "m/s"^2)$ (2 pts) 
- Minimum spin ($cos theta <= 1$): $omega_"min" = sqrt(g / L) = sqrt(9.85) = boxed(3.14 "rad/s")$ (2 pts)
],
[4 pts],
[(d)],
[
- Both remain unchanged. Mass $m$ cancels out completely in $m omega^2 L cos theta = m g$, so neither the slope $g / L$ nor $omega_"min" = sqrt(g / L)$ depends on stopper mass. (3 pts)
],
[3 pts]
)
)
#pagebreak()
// ============================================================================
// PAGE 5: UNIT 03 RUBRICS — FRQs 7 & 8
// ============================================================================
#section-banner("UNIT 03 RUBRICS", "Work, Energy & Power Solutions & Point Breakdowns (FRQs 7–9)", "2D conservative force fields, constant power, anharmonic wells & friction-spring labs.")
#rubric-block(
7,
"UNIT 03 • CALCULUS",
"2D Conservative Force Field & Constant-Power Ascent",
(
[(a)],
[
- Checking mixed partials: $(partial F_x)/(partial y) = (partial)/(partial y)(3 x^2 y - 4 x) = 3 x^2$ and $(partial F_y)/(partial x) = (partial)/(partial x)(x^3 + 6 y^2) = 3 x^2$. Equal everywhere $arrow.r.double$ conservative. (3 pts)
],
[3 pts],
[(b)],
[
- Integrating $-F_x$: $U(x, y) = -integral (3 x^2 y - 4 x) d x = -x^3 y + 2 x^2 + g(y)$ (2 pts) 
- Matching $(partial U)/(partial y) = -x^3 + g'(y) = -F_y = -x^3 - 6 y^2 arrow.r.double g(y) = -2 y^3 + C$. With $U(0, 0) = 0$: 
$ boxed(U(x, y) = -x^3 y + 2 x^2 - 2 y^3 "J") $ (2 pts)
],
[4 pts],
[(c)],
[
- Work done: $W = U(0, 0) - U(2, 1) = 0 - [-(8)(1) + 2(4) - 2(1)] = 0 - (-2) = boxed(+2.0 "J")$ (2 pts) 
- Final speed ($1/2 m v^2 = W$): $v = sqrt((2(2.0)) / 2.0) = boxed(1.41 "m/s")$ (2 pts)
],
[4 pts],
[(d)],
[
- Constant power ($m v (d v)/(d t) = P_0$): $v(t) = sqrt((2 P_0 t) / m) = sqrt((2(36) t) / 2.0) = 6 t^(1/2)$ (2 pts) 
- Integrating for position: $x(t) = integral_0^t 6 t'^(1/2) d t' = boxed(4.0 t^(3/2) "m")$; at $t = 3.0 "s"$: $x(3.0) = 4.0(3.0)^(3/2) = boxed(20.8 "m")$ (2 pts)
],
[4 pts]
)
)
#v(6pt)
#rubric-block(
8,
"UNIT 03 • POTENTIAL WELL",
"Anharmonic Potential Energy Well & Spring-Ramp Chain",
(
[(a)],
[
- $F_x(x) = -(d U)/(d x) = -(8 x^3 - 32 x) = boxed(32 x - 8 x^3 "N")$ (3 pts)
],
[3 pts],
[(b)],
[
- Setting $F_x(x) = 8 x(4 - x^2) = 0 arrow.r.double x = 0, plus.minus 2.0 "m"$ (2 pts) 
- Second derivative $U''(x) = 24 x^2 - 32$: 
$U''(0) = -32 < 0$ (unstable); $U''(plus.minus 2.0) = 24(4) - 32 = +64 > 0$ (stable). (2 pts)
],
[4 pts],
[(c)],
[
- Effective spring constant $k_"eff" = U''(2.0) = 64 "N/m"$: 
$omega = sqrt(k_"eff" / m) = sqrt(64 / 0.50) = sqrt(128) = boxed(11.3 "rad/s")$ (4 pts)
],
[4 pts],
[(d)],
[
- Total energy at $x_0 = 1.0 "m"$: $E = U(1.0) = 2(1) - 16(1) + 32 = 18.0 "J"$. At stable well bottom $x = 2.0 "m"$, $U(2.0) = 2(16) - 16(4) + 32 = 0 "J"$. 
$K_"max" = 18.0 - 0 = 18.0 "J" arrow.r.double v_"max" = sqrt((2(18.0)) / 0.50) = boxed(8.49 "m/s")$ (2 pts) 
- Barrier height at $x = 0$ is $U(0) = 32 "J"$. Since $E = 18.0 "J" < 32 "J"$, the particle cannot cross $x = 0$. (2 pts)
],
[4 pts]
)
)
#pagebreak()
// ============================================================================
// PAGE 6: UNIT 03 (FRQ 9) & UNIT 04 (FRQ 10) RUBRICS
// ============================================================================
#rubric-block(
9,
"UNIT 03 • LAB DESIGN",
"Non-Linear Spring Constant & Friction Dissipation Lab",
(
[(a)],
[
- Energy balance: $1/2 k x^2 = mu_k m g D arrow.r.double boxed(D = (k / (2 mu_k m g)) x^2)$, so slope $m_"slope" = k / (2 mu_k m g)$ and $b = 0$. (4 pts)
],
[4 pts],
[(b)],
[
- Use a meterstick/ruler to measure compression $x$ and sliding distance $D$ from $x = 0$ to the block's front edge; test at least 5 compressions $x$ with 3 trials each to average $D$ and release cleanly without pushing. (4 pts)
],
[4 pts],
[(c)],
[
- From photogate launch ($1/2 k x^2 = 1/2 m v_0^2$): $k = (m v_0^2) / x^2 = ((0.25)(2.0)^2) / (0.10)^2 = boxed(100 "N/m")$ (2 pts) 
- From slope $m_"slope" = k / (2 mu_k m g) = 80$: 
$mu_k = k / (2 m_"slope" m g) = 100 / (2(80)(0.25)(10)) = 100 / 400 = boxed(0.250)$ (2 pts)
],
[4 pts],
[(d)],
[
- With friction inside the spring zone, $1/2 k x^2 = mu_k m g (x + D) arrow.r.double D = (k / (2 mu_k m g)) x^2 - x$. Plotting $D$ vs. $x^2$ gives $D = m_"slope" x^2 - sqrt(x^2)$, which starts below the origin and curves slightly upward (concave up) toward the original slope at large $x$. (3 pts)
],
[3 pts]
)
)
#v(6pt)
#section-banner("UNIT 04 RUBRICS", "Linear Momentum Solutions & Point Breakdowns (FRQs 10–12)", "2D plate center-of-mass integrals, glancing elastic collisions & ballistic pendulum labs.")
#rubric-block(
10,
"UNIT 04 • CALCULUS",
"Non-Uniform Triangular Plate Center of Mass & Variable Impulse",
(
[(a)],
[
- Strip mass $d m = sigma y(x) d x = sigma (H / L) x d x$. Total mass $M = integral_0^L sigma (H / L) x d x = boxed(1/2 sigma L H)$ (2 pts) 
- $x_"cm" = 1 / M integral_0^L x (sigma (H / L) x d x) = (2 / (L H)) (H / L) (L^3 / 3) = boxed(2/3 L = 2.00 "m")$ (2 pts)
],
[4 pts],
[(b)],
[
- Using vertical strip centroids $y_"strip" = 1/2 y(x) = (H / (2 L)) x$: 
$y_"cm" = 1 / M integral_0^L ((H x) / (2 L)) (sigma (H / L) x d x) = (2 / (L H)) (H^2 / (2 L^2)) (L^3 / 3) = boxed(1/3 H = 0.50 "m")$ (4 pts)
],
[4 pts],
[(c)],
[
- Impulse $J = integral_0^(T_0) F_0 sin((pi t)/T_0) d t = F_0 (T_0 / pi) [-cos((pi t)/T_0)]_0^(T_0) = (2 F_0 T_0) / pi$ (2 pts) 
- Numerical values: $J = (2(20)(0.50)) / pi = boxed(6.37 "N" dot "s")$; $v_f = J / M = 6.37 / 4.0 = boxed(1.59 "m/s")$ (2 pts)
],
[4 pts],
[(d)],
[
- Average force: $F_"avg" = J / T_0 = 6.37 / 0.50 = boxed(12.7 "N")$ (3 pts)
],
[3 pts]
)
)
#pagebreak()
// ============================================================================
// PAGE 7: UNIT 04 (FRQ 11) RUBRIC
// ============================================================================
#rubric-block(
11,
"UNIT 04 • 2D COLLISIONS",
"Two-Dimensional Glancing Elastic Collision & Zero-Momentum Frame",
(
[(a)],
[
- Momentum conservation ($m_A = m_B = m$): $arrow(v)(A, i) = arrow(v)(A, f) + arrow(v)(B, f)$. Squaring both sides gives $v(A, i)^2 = v_(A, f)^2 + v_(B, f)^2 + 2 arrow(v)(A, f) dot arrow(v)(B, f)$. (2 pts) 
- Kinetic energy conservation ($1/2 m v_(A, i)^2 = 1/2 m v_(A, f)^2 + 1/2 m v_(B, f)^2$) forces $arrow(v)(A, f) dot arrow(v)(B, f) = 0$ ($90^degree$ separation), so $theta_B = 90^degree - 37^degree = boxed(53^degree " south of east")$. (2 pts)
],
[4 pts],
[(b)],
[
- Perpendicular momentum balance ($v_(A, f) sin 37^degree = v_(B, f) sin 53^degree$) and parallel balance ($v_(A, f) cos 37^degree + v_(B, f) cos 53^degree = 5.0$): 
$v_(A, f) = v_(A, i) cos 37^degree = (5.0)(0.80) = boxed(4.00 "m/s")$ (2 pts) 
- $v_(B, f) = v_(A, i) sin 37^degree = (5.0)(0.60) = boxed(3.00 "m/s")$ (2 pts)
],
[4 pts],
[(c)],
[
- Because net external horizontal force is zero, $arrow(v)"cm"$ is identical before and after impact: 
$arrow(v)"cm" = (m_A v_(A, i) + 0) / (m_A + m_B) = ((2.0)(5.0)) / 4.0 = boxed(2.50 "m/s east")$ (4 pts)
],
[4 pts],
[(d)],
[
- Before impact: $v'(A, i) = 5.0 - 2.50 = 2.50 "m/s"$ (east) and $v'(B, i) = 0 - 2.50 = -2.50 "m/s"$ (speed $boxed(2.50 "m/s")$ each). (1.5 pts) 
- In an elastic collision, speeds in the CM frame are unchanged after impact, so both pucks still move at speed $boxed(2.50 "m/s")$ in opposite directions! (1.5 pts)
],
[3 pts]
)
)
#pagebreak()
// ============================================================================
// PAGE 8: UNIT 04 (FRQ 12) & UNIT 05 (FRQ 13) RUBRICS
// ============================================================================
#rubric-block(
  12,
  "UNIT 04 • LAB DESIGN",
  "Ballistic Pendulum Mass Ratio & Kinetic Energy Loss Lab",
  (
    [*(a)*],
    [
      - Inelastic impact momentum conservation: $m v_0 = (m + M) v_"after" arrow.r.double v_"after" = (m / (m + M)) v_0$ *(2 pts)* \
      - Post-impact mechanical energy conservation ($1/2 (m + M) v_"after"^2 = (m + M) g L (1 - cos theta_"max")$): \
        $ v_0 = boxed(((m + M) / m) sqrt(2 g L (1 - cos theta_"max"))) $ *(2 pts)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Rewriting $(m + M) / m = 1 + M / m$ and dividing both sides by $sqrt(2 g L (1 - cos theta_"max"))$: \
        $ boxed(1 / sqrt(1 - cos theta_"max") = (sqrt(2 g L) / v_0) (M / m) + sqrt(2 g L) / v_0) $ *(2 pts)* \
      - Identifying slope $m_"slope" = boxed(sqrt(2 g L) / v_0)$ and vertical intercept $b = boxed(sqrt(2 g L) / v_0)$. *(2 pts)*
    ],
    [*4 pts*],

    [*(c)*],
    [
      - Setting slope equal to $0.447$ ($g = 10 "m/s"^2$, $L = 1.00 "m"$): \
        $ v_0 = sqrt(2(10)(1.00)) / 0.447 = sqrt(20) / 0.447 = 4.472 / 0.447 = boxed(10.0 "m/s") $ *(4 pts)*
    ],
    [*4 pts*],

    [*(d)*],
    [
      - Fraction of kinetic energy lost in a completely inelastic hit with a stationary target: \
        $ (Delta K) / K_i = M / (m + M) = 0.95 / (0.050 + 0.95) = boxed(0.95 " (95%)") $ *(3 pts)*
    ],
    [*3 pts*]
  )
)

#v(6pt)
#section-banner("UNIT 05 RUBRICS", "Rotational Dynamics Solutions & Point Breakdowns (FRQs 13–15)", "Non-uniform rod inertia integrals, massive pulley Atwood machines & flywheel labs.")

#rubric-block(
  13,
  "UNIT 05 • CALCULUS",
  "Non-Uniform Rod Moment of Inertia & Unwinding Spool",
  (
    [*(a)*],
    [
      - Integrating mass density: $M = integral_0^L lambda_0 (1 + (2 x) / L) d x = lambda_0 [x + x^2 / L]_0^L = 2 lambda_0 L$ *(2 pts)* \
      - Numerical total mass ($lambda_0 = 0.80 "kg/m"$, $L = 1.5 "m"$): $M = 2(0.80)(1.5) = boxed(2.40 "kg")$ *(2 pts)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Setting up $I_0 = integral_0^L x^2 lambda_0 (1 + (2 x) / L) d x = lambda_0 integral_0^L (x^2 + (2 x^3) / L) d x$ *(2 pts)* \
      - Evaluating integral: $I_0 = lambda_0 [x^3 / 3 + x^4 / (2 L)]_0^L = 5/6 lambda_0 L^3 = boxed(5/12 M L^2)$ *(2 pts)* \
      - Numerical value: $I_0 = 5/12 (2.40)(1.5)^2 = boxed(2.25 "kg" dot "m"^2)$ *(1 pt)*
    ],
    [*5 pts*],

    [*(c)*],
    [
      - Finding center of mass $x_"cm" = (1 / M) integral_0^L x lambda(x) d x = (1 / (2 L)) (L^2 / 2 + 2 L^2 / 3) = 7/12 L = 0.875 "m"$. \
      - Rotational 2nd Law at horizontal release ($tau_0 = M g x_"cm" = I_0 alpha_0$): \
        $ alpha_0 = (M g x_"cm") / I_0 = ((2.40)(10)(0.875)) / 2.25 = 21.0 / 2.25 = boxed(9.33 "rad/s"^2) $ *(3 pts)*
    ],
    [*3 pts*],

    [*(d)*],
    [
      - Energy conservation from horizontal to vertical ($Delta y_"cm" = x_"cm" = 0.875 "m"$): \
        $ M g x_"cm" = 1/2 I_0 omega_"vert"^2 arrow.r.double omega_"vert" = sqrt((2 M g x_"cm") / I_0) = sqrt((2(21.0)) / 2.25) = boxed(4.32 "rad/s") $ *(3 pts)*
    ],
    [*3 pts*]
  )
)

#pagebreak()

// ============================================================================
// PAGE 9: UNIT 05 (FRQs 14 & 15) RUBRICS
// ============================================================================
#rubric-block(
  14,
  "UNIT 05 • MULTI-BODY",
  "Massive Pulley Atwood Machine & Rolling-to-Sliding Transition",
  (
    [*(a)*],
    [
      - *Block 1:* Downward $m_1 arrow(g)$, upward $arrow(N)$, rightward $arrow(T)_1$, leftward $arrow(f)_k$. *(1.5 pts)* \
      - *Block 2:* Downward $m_2 arrow(g)$, upward $arrow(T)_2$. *(1 pt)* \
      - *Pulley:* Leftward $arrow(T)_1$ at top edge, downward $arrow(T)_2$ at right edge, axle forces $arrow(F)_"axle"$ and $M_p arrow(g)$ at center. *(1.5 pts)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Equations of motion ($f_k = mu_k m_1 g = (0.20)(3.0)(10) = 6.0 "N"$, $I_p = 1/2 M_p R^2$): \
        Block 1: $T_1 - f_k = m_1 a$; Block 2: $m_2 g - T_2 = m_2 a$; Pulley: $(T_2 - T_1) R = (1/2 M_p R^2)(a / R)$ *(3 pts)* \
      - Summing to eliminate $T_1, T_2$: $m_2 g - f_k = (m_1 + m_2 + 1/2 M_p) a$: \
        $ a = (50 - 6.0) / (3.0 + 5.0 + 2.0) = 44.0 / 10.0 = boxed(4.40 "m/s"^2) $ *(2 pts)*
    ],
    [*5 pts*],

    [*(c)*],
    [
      - $T_1 = f_k + m_1 a = 6.0 + (3.0)(4.40) = boxed(19.2 "N")$; \
        $T_2 = m_2 (g - a) = (5.0)(10 - 4.40) = boxed(28.0 "N")$ ($T_2 > T_1$ verified!). *(3 pts)*
    ],
    [*3 pts*],

    [*(d)*],
    [
      - System energy conservation ($m_2 g h - f_k h = 1/2 (m_1 + m_2 + 1/2 M_p) v^2$): \
        $ (50 - 6.0)(1.6) = 1/2 (10.0) v^2 arrow.r.double 70.4 = 5.0 v^2 arrow.r.double v = sqrt(14.08) = boxed(3.75 "m/s") $ *(3 pts)*
    ],
    [*3 pts*]
  )
)

#v(6pt)

#rubric-block(
  15,
  "UNIT 05 • LAB DESIGN",
  "Determining Rotational Inertia of a Flywheel via Falling Mass",
  (
    [*(a)*],
    [
      - Hanging mass: $m g - T = m a arrow.r.double T = m(g - a)$. Flywheel torque ($a = alpha r$): $T r - tau_f = I alpha$ *(2 pts)* \
      - Combining: $m(g - a) r - tau_f = I alpha arrow.r.double boxed(m g r = I alpha + tau_f + m a r)$ *(2 pts)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Neglecting $m a r$ gives linear equation $m g r = I alpha + tau_f$, plotting $m g r$ vs. $alpha$ yields slope $m_"slope" = boxed(I)$ and vertical intercept $b = boxed(tau_f)$. *(4 pts)*
    ],
    [*4 pts*],

    [*(c)*],
    [
      - Reading directly from best-fit parameters: $I = boxed(0.185 "kg" dot "m"^2)$ and $tau_f = boxed(0.060 "N" dot "m")$. *(4 pts)*
    ],
    [*4 pts*],

    [*(d)*],
    [
      - Because $m a r = (m r^2) alpha$, requiring $m r^2 << I$ (i.e., $m << I / r^2$) ensures the rotational inertia contribution of the hanging mass is negligible compared to $I$ of the flywheel. *(3 pts)*
    ],
    [*3 pts*]
  )
)

#pagebreak()

// ============================================================================
// PAGE 10: UNIT 06 RUBRICS — FRQs 16 & 17
// ============================================================================
#section-banner("UNIT 06 RUBRICS", "Simple Harmonic Motion Solutions & Point Breakdowns (FRQs 16–18)", "Archimedes buoyancy oscillators, inelastic SHM collisions & torsional pendulum labs.")

#rubric-block(
  16,
  "UNIT 06 • CALCULUS",
  "Floating Cylinder Buoyancy Oscillator & Phase Kinematics",
  (
    [*(a)*],
    [
      - At displacement $y$ downward, submerged volume is $V_"sub" = A(h_"eq" + y)$. Net downward force: \
        $ F_"net" = M g - rho A (h_"eq" + y) g = M g - rho A h_"eq" g - rho A g y = -rho A g y $ *(2 pts)* \
      - Differential equation: $M (d^2 y)/(d t^2) = -rho A g y arrow.r.double boxed((d^2 y)/(d t^2) = -((rho A g) / M) y)$ *(2 pts)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Matches standard SHM ODE $(d^2 y)/(d t^2) = -omega^2 y$ with positive restoring constant $(rho A g) / M$: \
        $ omega = boxed(sqrt((rho A g) / M)), quad T = (2 pi) / omega = boxed(2 pi sqrt(M / (rho A g))) $ *(4 pts)*
    ],
    [*4 pts*],

    [*(c)*],
    [
      - Computing $omega = sqrt(((1,000)(0.025)(10)) / 2.0) = sqrt(125) = 11.18 "rad/s"$. Released from rest at $+y_0 = +0.080 "m"$ ($phi = 0$): \
        $ boxed(y(t) = 0.080 cos(11.2 t) "m"), quad boxed(v(t) = -0.894 sin(11.2 t) "m/s") $ *(4 pts)*
    ],
    [*4 pts*],

    [*(d)*],
    [
      - Speed at $y = +0.040 "m"$: $v = omega sqrt(y_0^2 - y^2) = sqrt(125) sqrt(0.080^2 - 0.040^2) = sqrt(125 times 0.0048) = boxed(0.775 "m/s")$ *(3 pts)*
    ],
    [*3 pts*]
  )
)

#v(6pt)

#rubric-block(
  17,
  "UNIT 06 • MULTI-BODY",
  "Two-Spring Coupled Cart & Inelastic Clay Impact",
  (
    [*(a)*],
    [
      - Both springs oppose displacement in parallel ($F_"net" = -(k_1 + k_2) x$), so $k_"eff" = 120 + 180 = boxed(300 "N/m")$ *(2 pts)* \
      - Period: $T_1 = 2 pi sqrt(M / k_"eff") = 2 pi sqrt(1.50 / 300) = 2 pi sqrt(0.0050) = boxed(0.444 "s")$ *(2 pts)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Angular frequency $omega_1 = sqrt(300 / 1.50) = sqrt(200) = 14.14 "rad/s"$. \
      - Maximum speed: $v_"max" = A_1 omega_1 = (0.20)(14.14) = boxed(2.83 "m/s")$ *(4 pts)*
    ],
    [*4 pts*],

    [*(c)*],
    [
      - Horizontal momentum conservation at $x = 0$ ($M_"new" = 1.50 + 0.50 = 2.00 "kg"$): \
        $M v_"max" = M_"new" v_2 arrow.r.double v_2 = (1.50 / 2.00)(2.828) = 2.121 "m/s"$ *(1.5 pts)* \
      - New frequency: $omega_2 = sqrt(k_"eff" / M_"new") = sqrt(300 / 2.00) = sqrt(150) = boxed(12.2 "rad/s")$ *(1 pt)* \
      - New amplitude: $A_2 = v_2 / omega_2 = 2.121 / sqrt(150) = boxed(0.173 "m")$ *(1.5 pts)*
    ],
    [*4 pts*],

    [*(d)*],
    [
      - Energy lost: $Delta E = 1/2 k_"eff" A_1^2 - 1/2 k_"eff" A_2^2 = 1/2 (300)(0.20^2 - 0.1732^2) = 6.00 - 4.50 = boxed(1.50 "J")$ *(3 pts)*
    ],
    [*3 pts*]
  )
)

#pagebreak()

// ============================================================================
// PAGE 11: UNIT 06 (FRQ 18) & UNIT 07 (FRQ 19) RUBRICS
// ============================================================================
#rubric-block(
  18,
  "UNIT 06 • LAB DESIGN",
  "Measuring Torsional Constant kappa via Inertia Disks",
  (
    [*(a)*],
    [
      - Torsional period $T = 2 pi sqrt((I_0 + I_"add") / kappa)$. Squaring gives linear form: \
        $ boxed(T^2 = ((4 pi^2) / kappa) I_"add" + (4 pi^2 I_0) / kappa) $ *(4 pts)*
    ],
    [*4 pts*],

    [*(b)*],
    [
      - Slope is $m_"slope" = (4 pi^2) / kappa arrow.r.double kappa = (4 pi^2) / m_"slope"$. \
      - Vertical intercept is $b = (4 pi^2 I_0) / kappa arrow.r.double I_0 = (kappa b) / (4 pi^2) = b / m_"slope"$. *(4 pts)*
    ],
    [*4 pts*],

    [*(c)*],
    [
      - $kappa = (4 pi^2) / 158 = 39.478 / 158 = boxed(0.250 "N" dot "m/rad")$; \
Use code with caution.
$I_0 = b / m_"slope" = 0.790 / 158 = boxed(0.00500 "kg" dot "m"^2)$ (4 pts)
],
[4 pts],
[(d)],
[
- By the Parallel-Axis Theorem ($I_"off-center" = I_"ring" + M d^2$), placing the ring off-center increases total rotational inertia, causing the measured period $T$ to increase. (3 pts)
],
[3 pts]
)
)
#v(6pt)
#section-banner("UNIT 07 RUBRICS", "Gravitation & Orbits Solutions & Point Breakdowns (FRQs 19–21)", "Non-uniform core Shell Theorem integrals, Hohmann transfers & exoplanet transit labs.")
#rubric-block(
19,
"UNIT 07 • CALCULUS",
"Exponential-Core Planet Density & Interior Escape Speed",
(
[(a)],
[
- Integrating shells: $M_"enc"(r) = integral_0^r 4 pi r'^2 rho_0 (1 - (3 r')/(4 R)) d r' = boxed(4 pi rho_0 r^3 (1/3 - (3 r)/(16 R)))$ (2 pts) 
- Total mass at $r = R$: $M = 4 pi rho_0 R^3 (1/3 - 3/16) = 4 pi rho_0 R^3 (7/48) = boxed((7 pi rho_0 R^3) / 12)$ (2 pts)
],
[4 pts],
[(b)],
[
- Inside ($0 < r <= R$): $g_"in"(r) = (G M_"enc"(r)) / r^2 = boxed(4 pi G rho_0 r (1/3 - (3 r)/(16 R)))$ (1.5 pts) 
- Outside ($r >= R$): $g_"out"(r) = (G M) / r^2 = boxed((7 pi G rho_0 R^3) / (12 r^2))$ (1.5 pts)
],
[3 pts],
[(c)],
[
- Surface potential: $V_g(R) = -(G M) / R = -(7 pi G rho_0 R^2) / 12$ (1 pt) 
- Integrating inward ($V_g(0) - V_g(R) = integral_R^0 g_"in"(r) d r = -integral_0^R 4 pi G rho_0 (r/3 - (3 r^2)/(16 R)) d r$): 
$ V_g(0) - V_g(R) = -4 pi G rho_0 (R^2 / 6 - R^2 / 16) = -(5 pi G rho_0 R^2) / 12 $ (2 pts) 
- $V_g(0) = -(7 pi G rho_0 R^2) / 12 - (5 pi G rho_0 R^2) / 12 = boxed(-pi G rho_0 R^2)$ (1 pt)
],
[4 pts],
[(d)],
[
- Zero-energy escape from center ($1/2 m v_"esc, center"^2 + m V_g(0) = 0$): 
$ v_"esc, center" = sqrt(-2 V_g(0)) = boxed(R sqrt(2 pi G rho_0)) $ (4 pts)
],
[4 pts]
)
)
#pagebreak()
// ============================================================================
// PAGE 12: UNIT 07 (FRQs 20 & 21) RUBRICS
// ============================================================================
#rubric-block(
20,
"UNIT 07 • ORBITAL MECHANICS",
"Elliptical Hohmann Capture & Two-Asteroid Head-On Impact",
(
[(a)],
[
- Semi-major axis: $a = (r_p + r_a) / 2 = (R + 4 R) / 2 = 2.5 R = 2.5(6.0 times 10^6) = boxed(1.50 times 10^7 "m")$ (2 pts) 
- Kepler's 3rd Law ($G M = (6.67 times 10^(-11))(6.0 times 10^(24)) = 4.00 times 10^(14) "m"^3/"s"^2$): 
$ T = 2 pi sqrt(a^3 / (G M)) = 2 pi sqrt((1.50 times 10^7)^3 / (4.00 times 10^(14))) = 2 pi sqrt(8.438 times 10^6) = boxed(1.83 times 10^4 "s") $ (2 pts)
],
[4 pts],
[(b)],
[
- Vis-viva at periapsis ($r_p = R$): $v_p = sqrt(G M (2 / R - 1 / (2.5 R))) = sqrt((1.6 G M) / R) = sqrt((1.6)(4.00 times 10^(14)) / (6.0 times 10^6)) = boxed(1.03 times 10^4 "m/s")$ (2 pts) 
- Angular momentum ($r_a v_a = r_p v_p$): $v_a = v_p / 4 = boxed(2.58 times 10^3 "m/s")$ (2 pts)
],
[4 pts],
[(c)],
[
- Circular speed at $R$: $v_"circ" = sqrt((G M) / R) = sqrt((4.00 times 10^(14)) / (6.0 times 10^6)) = 8.16 times 10^3 "m/s"$. 
Speed reduction: $Delta v = v_p - v_"circ" = 1.033 times 10^4 - 8.165 times 10^3 = boxed(2.16 times 10^3 "m/s")$ (2 pts) 
- Retro-rocket work ($W_"retro" = Delta K = 1/2 m (v_"circ"^2 - v_p^2)$): 
$ W_"retro" = 1/2 (500)((8.165 times 10^3)^2 - (1.033 times 10^4)^2) = boxed(-1.00 times 10^(10) "J") $ (2 pts)
],
[4 pts],
[(d)],
[
- Before burn: $E_"ellipse" = -(G M m) / (2 a) = -(G M m) / (5 R)$. After burn: $E_"circ" = -(G M m) / (2 R)$. Because $E_"circ"$ is more negative than $E_"ellipse"$, total mechanical energy decreases by $(3 G M m) / (10 R) = 1.00 times 10^(10) "J"$. (3 pts)
],
[3 pts]
)
)
#v(6pt)
#rubric-block(
21,
"UNIT 07 • LAB DESIGN",
"Determining Exoplanet Star Mass from Transit Orbital Data",
(
[(a)],
[
- Setting $(G M_"star" m) / r^2 = m ((2 pi r) / T)^2 / r arrow.r.double boxed(T^2 = ((4 pi^2) / (G M_"star")) r^3)$, so slope $m_"slope" = boxed((4 pi^2) / (G M_"star"))$. (4 pts)
],
[4 pts],
[(b)],
[
- $T$ vs. $r$ is a non-linear power curve ($T prop r^(3/2)$) whose curvature cannot be verified visually with a straight ruler, whereas $T^2$ vs. $r^3$ tests the inverse-square law directly via linearity and isolates $M_"star"$ in a single constant slope. Vertical/horizontal error bars show measurement uncertainty so the best-fit line passes through the uncertainty boxes. (4 pts)
],
[4 pts],
[(c)],
[
- $M_"star" = (4 pi^2) / (G m_"slope") = 39.478 / ((6.67 times 10^(-11))(1.48 times 10^(-19))) = boxed(4.00 times 10^(30) "kg") = boxed(2.0 M_"Sun")$ (4 pts)
],
[4 pts],
[(d)],
[
- Apply Kepler's 3rd Law to the moon's orbit around the planet ($T_"moon"^2 = ((4 pi^2) / (G M_"planet")) r_"moon"^3$); solving $M_"planet" = (4 pi^2 r_"moon"^3) / (G T_"moon"^2)$ yields the planet's mass independently of the star! (3 pts)
],
[3 pts]
)
)