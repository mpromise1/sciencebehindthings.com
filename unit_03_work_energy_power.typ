// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 3: WORK, ENERGY & POWER MASTERY VAULT
// Pages 1–6: Cover, Decision Matrix, Hidden Clue Decoder & Work-Power Calculus
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Unit 3 Mastery Vault* #h(1fr) *Work, Energy & Power*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Helvetica Neue", "Arial"),
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 7pt)

#set par(leading: 0.65em, justify: false)

// --- Color Palette ---
#let navy = rgb("#0F172A")
#let slate-dark = rgb("#1E293B")
#let slate-muted = rgb("#475569")
#let accent-blue = rgb("#1D4ED8")
#let accent-light = rgb("#EFF6FF")
#let border-gray = rgb("#CBD5E1")
#let warn-amber = rgb("#B45309")
#let warn-bg = rgb("#FFFBEB")

// --- Reusable Helper Functions ---
#let boxed(..args) = box(
  stroke: 0.85pt + navy,
  inset: (x: 5pt, y: 4pt),
  baseline: 25%,
  fill: white
)[$#args.pos().join(", ")$]

#let section-banner(num, title, subtitle) = {
  block(
    width: 100%,
    fill: navy,
    inset: (x: 12pt, y: 9pt),
    radius: 4pt,
    breakable: false,
    [
      #text(fill: rgb("#93C5FD"), size: 8.5pt, weight: "bold")[SECTION #num]
      #v(-3pt)
      #text(fill: white, size: 14pt, weight: "bold")[#title]
      #if subtitle != "" [
        #v(-2pt)
        #text(fill: rgb("#E2E8F0"), size: 9pt)[#subtitle]
      ]
    ]
  )
  v(6pt)
}

#let callout(title, body, bg: accent-light, border: accent-blue) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3.5pt + border, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
    inset: 10pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(weight: "bold", fill: border, size: 9.5pt)[#title]
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: COVER PAGE
// ============================================================================
#align(center)[
  #v(0.45in)
  #block(
    fill: accent-light,
    stroke: 1pt + accent-blue,
    inset: (x: 14pt, y: 5pt),
    radius: 20pt,
    text(fill: accent-blue, weight: "bold", size: 9pt)[AP PHYSICS C: MECHANICS • UNIT 3 VAULT]
  )
  #v(14pt)
  #text(size: 28pt, weight: "bold", fill: navy)[
    Work, Energy & Power:\
    The First-Principles Mastery Vault
  ]
  #v(8pt)
  #text(size: 12pt, fill: slate-muted)[
    Line Integrals, Work-Kinetic Energy Theorem, Potential Energy Curves,\
    and Non-Conservative Energy Accounting
  ]
  #v(22pt)
  #line(length: 40%, stroke: 2pt + accent-blue)
  #v(22pt)
]

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 1pt + border-gray,
  inset: 16pt,
  radius: 6pt,
  [
    #text(size: 12pt, weight: "bold", fill: navy)[What Is Inside This 20-Page Workbook]
    #v(6pt)
    - *Section 1 (Page 2): Energy vs. Forces Master Decision Matrix* — How to spot when scalar energy shortcuts bypass messy vector kinematics and curved-track accelerations.
    - *Section 2 (Pages 3–4): Hidden Clue Word-Problem Decoder* — Translating AP exam phrasing into exact energy boundaries, reference heights ($U_g = 0$), and non-conservative work terms.
    - *Section 3 (Pages 5–6): Work Line Integrals & Instantaneous Power* — Evaluating $W = integral arrow(F) dot d arrow(r)$ for variable forces, non-linear springs, and $P = arrow(F) dot arrow(v)$.
    - *Section 4 (Pages 7–10): Conservative Forces & Potential Energy Curves* — Extracting force from $F_x = -(d U)/(d x)$, classifying stable vs. unstable equilibrium points, and reading turning points.
    - *Section 5 (Pages 11–13): Multi-Stage Conservation & Friction/Spring Systems* — Vertical loops, spring-launchers, and thermal energy dissipation ($Delta E_"mech" = W_"nc"$).
    - *Section 6 (Pages 14–20): Top 7 Score Killers & 4 AP-Style FRQs with Rubrics* — Timed exam workspaces paired with official-style point-by-point grading rubrics.
  ]
)

#v(14pt)

#callout(
  "How to Use This Vault Effectively",
  [
    Forces are vectors that depend on instantaneous path geometry; *work and energy are scalars* that connect initial and final states directly. Whenever an AP Physics C problem involves curved tracks, variable springs, or speed as a function of position, bypass $sum arrow(F) = m arrow(a)$ and write a complete energy balance first. Core equations use *SI metric units* ($"J"$, $"W"$, $"N/m"$), with occasional US imperial comparisons ($"ft" dot "lbf"$, $"HP"$) noted for intuition.
  ]
)

#v(1fr)
#align(center)[
  #text(size: 9.5pt, weight: "bold", fill: navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8.5pt, fill: slate-muted)[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: SECTION 1 — ENERGY VS. FORCES MASTER DECISION MATRIX
// ============================================================================
#section-banner("1", "Energy vs. Forces Master Decision Matrix", "Use this 4-step protocol to choose the fastest, lowest-error solution path.")

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #callout(
      "Step 1: Choose Energy Over Forces When...",
      [
        Switch immediately to the Work-Energy Theorem whenever:
        - The path is *curved* (roller-coaster loops, pendulums, bowls) where normal force $N$ and acceleration vary continuously.
        - The prompt links *speed $v$ directly to position $x$ or height $h$* without asking for elapsed time $t$.
        - A *spring* compresses or stretches over a distance $Delta x$.
      ]
    )
  ],
  [
    #callout(
      "Step 2: Choose Forces Over Energy When...",
      [
        Stay with Newton's Second Law ($sum arrow(F) = m arrow(a)$) whenever:
        - The prompt asks for *elapsed time $t$* or *acceleration $a$* at a specific instant.
        - You must find the *normal force $N$* or *string tension $T$* at the top/bottom of a circular loop (often a 2-step combo: Energy gives $v^2$, then $sum F_r = m v^2 \/ r$ gives $N$ or $T$).
      ]
    )
  ]
)

#v(10pt)

#text(size: 11pt, weight: "bold", fill: navy)[The Three Core Energy Equations: Operational Exam Definitions]
#v(4pt)

#table(
  columns: (1.5fr, 2.2fr, 2.3fr),
  inset: 8pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Principle],
  text(fill: white, weight: "bold")[Mathematical Form],
  text(fill: white, weight: "bold")[Exam Application & System Rule],

  [*Work-Kinetic Energy Theorem*],
  [$W_"net" = sum W_i = Delta K = K_f - K_i$],
  [Applies to a *single rigid particle* (no internal potential energy). Every force—gravity, springs, friction, tension—goes on the left as work.],

  [*General Mechanical Energy Balance*],
  [$K_i + U_i + W_"nc" = K_f + U_f$\ *(or $Delta E_"mech" = W_"nc"$)*],
  [Applies to a *multi-body system* (e.g., block + Earth + spring). Gravity and spring forces live inside $U$; only external/non-conservative forces appear in $W_"nc"$.],

  [*Conservation of Mechanical Energy*],
  [$K_i + U_i = K_f + U_f$\ *(when $W_"nc" = 0$)*],
  [Valid *only* when non-conservative forces (friction, air drag, external pushes) do zero net work. Never use across an inelastic collision!]
)

#v(10pt)

#text(size: 11pt, weight: "bold", fill: navy)[Scenario-to-Equation Decision Matrix]
#v(4pt)

#table(
  columns: (1.8fr, 1.4fr, 2.8fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { accent-blue } else { white },
  text(fill: white, weight: "bold")[Problem Scenario],
  text(fill: white, weight: "bold")[System Choice],
  text(fill: white, weight: "bold")[Exact Governing Setup],

  [Block slides down a smooth curved ramp of height $h$],
  [*Block + Earth*],
  [$m g h = 1/2 m v_f^2 arrow.r v_f = sqrt(2 g h)$ *(path shape is irrelevant)*],

  [Block slides down a rough ramp of length $L$ and angle $theta$],
  [*Block + Earth*],
  [$m g (L sin theta) - mu_k (m g cos theta) L = 1/2 m v_f^2$],

  [Block compresses a horizontal spring ($k$) by $x$ on a rough floor],
  [*Block + Spring*],
  [$1/2 m v_0^2 - mu_k m g x = 1/2 k x^2$ *(friction acts across the full distance $x$)*],

  [Block drops height $h$ onto a vertical spring and compresses it by $y$],
  [*Block + Earth + Spring*],
  [$m g (h + y) = 1/2 k y^2$ *(total vertical drop is $h + y$, not just $h$!)*]
)

#v(8pt)
#callout(
  "AP Grader Rule: Never Double-Count Gravity or Springs",
  [
    If you define your system as *Block + Earth*, gravitational work is already included inside $Delta U_g = m g Delta y$—do *not* also add $+m g h$ as external work $W_"ext"$. Similarly, if the spring is inside your system, include $1/2 k x^2$ in $U_s$ and omit $-1/2 k x^2$ from $W_"nc"$.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 3: SECTION 2 — HIDDEN CLUE WORD-PROBLEM DECODER
// ============================================================================
#section-banner("2", "Hidden Clue Word-Problem Decoder", "Translate verbal AP Physics C qualifiers directly into mathematical energy constraints.")

#text(size: 9.5pt, fill: slate-muted)[
  AP Physics C prompts hide boundary speeds, zero-work forces, and energy loss terms inside standard phrasing. Use this table before setting up your conservation equation.
]
#v(6pt)
#table(
columns: (1.7fr, 2.0fr, 2.3fr),
inset: 7.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Exam Phrase / Keyword],
text(fill: white, weight: "bold")[Physical Meaning],
text(fill: white, weight: "bold")[Mathematical Translation],
["Released from rest"\ or "starts at rest"],
[Zero initial translational and rotational kinetic energy],
[$v_i = 0 arrow.r K_i = 0$],
["Maximum compression"\ or "comes momentarily to rest"],
[Instantaneous velocity drops to zero at the turning point],
[$v_f = 0 arrow.r K_f = 0$ (all mechanical energy is stored in $U$)],
["Frictionless track"\ or "smooth curved surface"],
[Normal force $arrow(N)$ is always perpendicular to displacement $d arrow(r)$],
[$W_N = integral arrow(N) dot d arrow(r) = 0$ and $W_f = 0 arrow.r Delta E_"mech" = 0$],
["Barely makes it over the hill" (fixed track)],
[Speed approaches zero right at the crest of height $H$],
[$v_"top" = 0$ (valid ONLY for a solid track or rod, NOT a loop-the-loop!)],
["Barely completes a vertical circular loop" of radius $R$],
[Normal force/tension drops to zero at the top ($h = 2R$)],
[$N = 0 arrow.r m g = (m v_"top"^2)/R arrow.r v_"top" = sqrt(g R)$ (NOT $v_"top" = 0$!)],
["Moves at constant speed" up a rough incline],
[Zero net work and zero change in kinetic energy],
[$Delta K = 0 arrow.r W_"applied" + W_g + W_f = 0$],
["Non-linear spring" obeying $F(x) = -k_1 x - k_2 x^3$],
[Hooke's Law $1/2 k x^2$ does NOT apply; must integrate],
[$U_s(x) = -integral_0^x F(x') d x' = 1/2 k_1 x^2 + 1/4 k_2 x^4$],
["Mechanical energy dissipated"\ or "thermal energy generated"],
[Energy removed from mechanical system by kinetic friction],
[$E_"thermal" = |W_f| = f_k d = mu_k N d = E_("mech", i) - E_("mech", f)$],
["Equilibrium position" on a potential energy graph $U(x)$],
[Net conservative force vanishes at local extrema],
[$F_x = -(d U)/(d x) = 0$ (horizontal tangent line on $U(x)$)],
["Turning point" on a potential energy graph $U(x)$],
[Total energy equals potential energy; kinetic energy vanishes],
[$U(x_"turn") = E_"total" arrow.r K = 0$ (particle reverses direction)]
)
#v(10pt)
#callout(
"Units Sanity Check: Metric (SI) vs. Imperial Intuition",
[
In AP Physics C, work and energy are always measured in joules ($1 "J" = 1 "N" dot "m" = 1 "kg" dot "m"^2 / "s"^2$) and power in watts ($1 "W" = 1 "J/s"$). For physical intuition: lifting a $1 "kg"$ mass by $1 "m"$ requires $9.8 "J"$ (about $7.23 "ft" dot "lbf"$), and $1 "horsepower (HP)" approx 746 "W"$. Always convert to joules, watts, meters, and seconds before computing integrals.
]
)
#pagebreak()
// ============================================================================
// PAGE 4: WORKED TRANSLATION EXAMPLES (SYSTEM BOUNDARIES & LOOP TRAPS)
// ============================================================================
#section-banner("2B", "Worked Translation Examples", "Avoiding the top two energy traps: vertical spring drops and loop-the-loop crests.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Example 3.1: Block Dropped Onto a Vertical Spring (Total Drop Trap)]
#v(4pt)
Prompt: A $2.0 "kg"$ block is released from rest at a height $h = 0.80 "m"$ above the top end of an uncompressed vertical spring of constant $k = 400 "N/m"$. Find the maximum compression $y_"max"$ of the spring. Use $g = 10 "m/s"^2$.
#v(6pt)
Solution:
1. Set $U_g = 0$ at the lowest point (when the spring is compressed by $y_"max"$):
- Initial height above the lowest point is $y_i = h + y_"max"$.
- Both initial and final speeds are zero ($K_i = 0, K_f = 0$).
2. Write Conservation of Mechanical Energy ($U_(g,i) = U_(s,f)$):
$ m g (h + y_"max") = 1/2 k y_"max"^2 $
3. Substitute values ($m = 2.0 "kg"$, $g = 10 "m/s"^2$, $h = 0.80 "m"$, $k = 400 "N/m"$):
$ (2.0)(10)(0.80 + y_"max") = 1/2 (400) y_"max"^2 arrow.r 16 + 20 y_"max" = 200 y_"max"^2 $
4. Rearrange into standard quadratic form ($10 y_"max"^2 - y_"max" - 0.80 = 0$) and solve:
$ y_"max" = (1 + sqrt(1 + 4(10)(0.80))) / (20) = (1 + sqrt(33)) / 20 = (1 + 5.74) / 20 = boxed(0.337 "m") $
(Note: The negative root $-0.237 "m"$ corresponds to maximum upward rebound if attached, so we reject it.)
]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Example 3.2: Minimum Release Height for a Vertical Loop-the-Loop]
#v(4pt)
Prompt: A small bead of mass $m$ slides from rest down a frictionless ramp of height $H$ into a vertical circular loop of radius $R$. Find the minimum release height $H_"min"$ so the bead completes the loop without losing contact at the top.
#v(6pt)
Solution:
1. Decode the critical condition at the top of the loop ($h_"top" = 2R$):
- "Without losing contact" means $N = 0$ at the apex, leaving gravity alone to supply centripetal force:
$ sum F_r = m g = (m v_"top"^2)/R arrow.r v_"top"^2 = g R $
2. Apply Conservation of Mechanical Energy from release ($y_i = H, v_i = 0$) to apex ($y_f = 2R$):
$ m g H = m g (2R) + 1/2 m v_"top"^2 $
3. Substitute $v_"top"^2 = g R$ and cancel $m g$:
$ m g H_"min" = 2 m g R + 1/2 m (g R) = 5/2 m g R arrow.r H_"min" = boxed(2.5 R) $
]
)
#v(8pt)
#callout(
"Why Maximum Speed in Example 3.1 Does NOT Occur at First Contact",
[
When the falling block first touches the spring ($y = 0$), gravity ($m g = 20 "N"$) still exceeds the upward spring force ($k y = 0$), so the block continues accelerating downward until $k y = m g$ ($y = 20 / 400 = 0.05 "m"$). Peak kinetic energy occurs at this equilibrium point, not at first contact!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 5: SECTION 3 — WORK LINE INTEGRALS & DOT PRODUCTS
// ============================================================================
#section-banner("3", "Work Calculus: Dot Products & Line Integrals", "Evaluating work for constant vectors, variable 1D forces, and 2D/3D paths.")
#text(size: 9.5pt)[
Work is the scalar transfer of energy caused by a force acting through a spatial displacement. When force varies in magnitude or direction, work must be computed as a definite integral along the path.
]
#v(6pt)
#table(
columns: (1.5fr, 2.2fr, 2.3fr),
inset: 8pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Force Regime],
text(fill: white, weight: "bold")[Mathematical Formula],
text(fill: white, weight: "bold")[Key Sign & Geometric Rules],
[Constant Force Vector ($arrow(F)$) & Straight Path ($Delta arrow(r)$)],
[$W = arrow(F) dot Delta arrow(r) = F Delta r cos theta$\ $= F_x Delta x + F_y Delta y + F_z Delta z$],
[- $0^degree <= theta < 90^degree arrow.r W > 0$ (adds $K$)\ - $theta = 90^degree arrow.r W = 0$ (perpendicular)\ - $90^degree < theta <= 180^degree arrow.r W < 0$ (removes $K$)],
[Variable 1D Force $F_x(x)$],
[$W = integral_(x_i)^(x_f) F_x(x) , d x$],
[Equals the signed area under a Force vs. Position ($F_x$-$x$) graph between $x_i$ and $x_f$.],
[General 3D Variable Force $arrow(F)(x, y, z)$],
[$W = integral_A^B arrow(F) dot d arrow(r)$\ $= integral (F_x d x + F_y d y + F_z d z)$],
[Integrate each component against its matching differential ($d x$, $d y$, $d z$) along the path.]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.3: 2D Line Integral & Vector Dot Product]
#v(4pt)
Prompt: A $3.0 "kg"$ particle moves in the $x y$-plane from the origin $(0, 0)$ to $(2.0 "m", 4.0 "m")$ while acted upon by a position-dependent force $arrow(F)(x, y) = (6 x^2) hat(i) + (4 y) hat(j)$ (in newtons). If the particle starts from rest, find the total work done by $arrow(F)$ and the particle's final speed $v_f$.
#v(6pt)
Solution:
1. Write the differential displacement vector $d arrow(r) = d x , hat(i) + d y , hat(j)$ and take the dot product:
$ arrow(F) dot d arrow(r) = (6 x^2) d x + (4 y) d y $
2. Integrate each independent coordinate from initial to final limits:
$ W = integral_0^(2.0) 6 x^2 , d x + integral_0^(4.0) 4 y , d y = [ 2 x^3 ]_0^(2.0) + [ 2 y^2 ]_0^(4.0) $
$ W = 2(2.0)^3 + 2(4.0)^2 = 16 "J" + 32 "J" = boxed(48 "J") $
3. *Apply the Work-Kinetic Energy Theorem ($W_"net" = 1/2 m v_f^2 - 0$):*
$ 48 "J" = 1/2 (3.0 "kg") v_f^2 arrow.r v_f = sqrt((2 times 48) / 3.0) = sqrt(32) approx boxed(5.66 "m/s") $
]
)
#v(8pt)
#callout(
"Ideal vs. Non-Linear Spring Work",
[
- Ideal Hooke's Law Spring ($F_s = -k x$): Work done by the spring from $x_i$ to $x_f$ is $W_s = -integral_(x_i)^(x_f) k x , d x = -1/2 k (x_f^2 - x_i^2)$. Work done by an external agent to stretch it slowly is $+1/2 k (x_f^2 - x_i^2)$.
- Stiffening Spring ($F_s = -k x - beta x^3$): Never use $1/2 k x^2$! Integrate directly: $U_s(x) = integral_0^x (k x' + beta x'^3) d x' = 1/2 k x^2 + 1/4 beta x^4$.
]
)
#pagebreak()
// ============================================================================
// PAGE 6: INSTANTANEOUS & AVERAGE POWER (P = dW/dt = F · v)
// ============================================================================
#section-banner("3B", "Mechanical Power: Rate of Energy Transfer", "Linking force, velocity, and work-energy calculus via P = dW/dt = F · v.")
#grid(
columns: (1fr, 1fr),
gutter: 12pt,
[
#callout(
      [Average Power ($P_"avg"$)],
      [
        Total work done (or energy transferred) divided by the elapsed time interval $Delta t$:
        $ P_"avg" = (W)/(Delta t) = (Delta E)/(Delta t) $
        - *SI Unit:* $1 "Watt (W)" = 1 "J/s" = 1 "kg" dot "m"^2 / "s"^3$.
      ]
    )
],
[
#callout(
"Instantaneous Power ($P(t)$)",
[
Time derivative of work, equal to the dot product of instantaneous force and velocity:
$ P(t) = (d W)/(d t) = arrow(F) dot arrow(v) = F v cos theta $
- Integrating power over time recovers work: $W = integral_(t_1)^(t_2) P(t) , d t$.
]
)
]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.4: Constant-Power Acceleration Calculus]
#v(4pt)
Prompt: An electric vehicle of mass $m$ starts from rest ($v(0) = 0$) on a level road and accelerates under a constant net mechanical power output $P_0$. Derive expressions for its speed $v(t)$ and position $x(t)$ as functions of time $t$.
#v(6pt)
Solution:
1. Relate instantaneous power $P_0$ to acceleration via $P_0 = F v = m (d v)/(d t) v$:
$ m v (d v)/(d t) = P_0 $
2. Separate variables and integrate from $v = 0$ at $t = 0$:
$ integral_0^v m v' , d v' = integral_0^t P_0 , d t' arrow.r 1/2 m v^2 = P_0 t $
3. Solve for $v(t)$:
$ v(t) = boxed(sqrt((2 P_0 t) / m)) $
(Crucial Insight: Under constant power, speed grows as $t^(1/2)$ and acceleration $a(t) = d v / d t prop t^(-1/2)$ decreases as speed rises!)
4. Integrate $v(t)$ from $0$ to $t$ to obtain position $x(t)$:
$ x(t) = integral_0^t sqrt((2 P_0) / m) t'^(1/2) , d t' = sqrt((2 P_0) / m) [ 2/3 t'^(3/2) ]_0^t = boxed(2/3 sqrt((2 P_0) / m) t^(3/2)) $
]
)
#v(8pt)
#block(
width: 100%,
fill: rgb("#F8FAFC"),
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
[
#text(weight: "bold", fill: navy, size: 10pt)[Terminal Climbing Speed & Maximum Vehicle Speed Under Constant Power]
#v(4pt)
- Climbing a Rough Incline ($theta$) at Constant Speed $v_"max"$:
Since $a = 0$, the engine force balances gravity and friction: $F_"engine" = m g sin theta + mu_k m g cos theta$.
$ P_0 = F_"engine" v_"max" arrow.r v_"max" = boxed((P_0) / (m g (sin theta + mu_k cos theta))) $
- Top Speed on Level Ground Against Quadratic Drag ($F_d = c v^2$):
At top speed ($a = 0$), $F_"engine" = c v_"max"^2$, so $P_0 = (c v_"max"^2) v_"max" = c v_"max"^3 arrow.r v_"max" = (P_0 / c)^(1/3)$.
]
)
#pagebreak()
// ============================================================================
// PAGE 7: SECTION 4 — CONSERVATIVE FORCES & POTENTIAL ENERGY FUNCTIONS
// ============================================================================
#section-banner("4", "Conservative Forces & Potential Energy Calculus", "Deriving U(r) from F(r), extracting forces via gradients, and testing path independence.")

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #callout(
      [Conservative Forces ($W_"closed" = 0$)],
      [
        Work depends *only* on initial and final positions, never on the path taken:
        - $integral_A^B arrow(F)_c dot d arrow(r)$ is path-independent.
        - Over any closed loop: $integral.cont arrow(F)_c dot d arrow(r) = 0$.
        - Examples: Gravity, ideal/non-linear springs, electrostatic forces.
      ]
    )
  ],
  [
    #callout(
      [Non-Conservative Forces ($W_"nc" != 0$)],
      [
        Work depends explicitly on path length and history:
        - Over a closed loop, $integral.cont arrow(F)_"nc" dot d arrow(r) != 0$.
        - Cannot be represented by a potential energy function $U(x)$.
        - Examples: Kinetic friction, air drag, tension, propulsion.
      ]
    )
  ]
)

#v(10pt)

#text(size: 11pt, weight: "bold", fill: navy)[Bidirectional Calculus Link Between Force $arrow(F)$ and Potential Energy $U$]
#v(4pt)

#table(
  columns: (1.6fr, 2.2fr, 2.2fr),
  inset: 8pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Direction],
  text(fill: white, weight: "bold")[1D Formula],
  text(fill: white, weight: "bold")[3D Vector Gradient Form],

  [*From Force to Potential Energy*],
  [$Delta U = U(x_f) - U(x_i) = -integral_(x_i)^(x_f) F_x(x) , d x$],
  [$Delta U = -integral_A^B arrow(F)_c dot d arrow(r)$],

  [*From Potential Energy to Force*],
  [$F_x(x) = -(d U)/(d x)$ *(negative slope of $U$-$x$)*],
  [$arrow(F)_c = -nabla U = -((partial U)/(partial x) hat(i) + (partial U)/(partial y) hat(j) + (partial U)/(partial z) hat(k))$]
)

#v(10pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.5: Potential Energy Function & Equilibrium from a Variable Force]
    #v(4pt)
    *Prompt:* A particle moves along the $x$-axis under a single conservative force $F_x(x) = -4 x + x^3$ (in newtons, with $x$ in meters). Define $U(0) = 0$.
    - *(a)* Derive the potential energy function $U(x)$.
    - *(b)* Find all equilibrium positions and classify each as stable or unstable.
    #v(6pt)
    *Solution:*
    1. *Integrate $U(x) - U(0) = -integral_0^x F_x(x') , d x'$:*
       $ U(x) = -integral_0^x (-4 x' + x'^3) d x' = [ 2 x'^2 - 1/4 x'^4 ]_0^x = boxed(2 x^2 - 1/4 x^4 "J") $
    2. *Find equilibrium points where $F_x(x) = -(d U)/(d x) = 0$:*
       $ -4 x + x^3 = 0 arrow.r x(x^2 - 4) = 0 arrow.r x = 0, quad x = +2 "m", quad x = -2 "m" $
    3. *Classify stability using the second derivative test ($(d^2 U)/(d x^2) = -(d F_x)/(d x) = 4 - 3 x^2$):*
       - At $x = 0$: $U''(0) = +4 > 0$ (concave up / local minimum) $arrow.r$ *Stable equilibrium*.
       - At $x = plus.minus 2 "m"$: $U''(plus.minus 2) = 4 - 3(4) = -8 < 0$ (concave down / local maximum) $arrow.r$ *Unstable equilibrium*.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION 4B — READING POTENTIAL ENERGY CURVES U(x)
// ============================================================================
#section-banner("4B", "Potential Energy Curves U(x) & Turning Points", "Extracting force direction, kinetic energy, escape thresholds, and oscillation bounds.")

#text(size: 9.5pt)[
  On an AP Physics C $U(x)$ vs. $x$ graph, total mechanical energy $E_"total"$ is a horizontal line (when $W_"nc" = 0$). Because $K = E_"total" - U(x) >= 0$, the particle is strictly confined to regions where $U(x) <= E_"total"$.
]
#v(6pt)

#table(
  columns: (1.6fr, 2.0fr, 2.4fr),
  inset: 7.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Graph Feature on $U(x)$],
  text(fill: white, weight: "bold")[Mathematical Condition],
  text(fill: white, weight: "bold")[Physical Behavior of Particle],

  [*Positive Slope* ($d U / d x > 0$)],
  [$F_x = -(d U)/(d x) < 0$],
  [Net force points in the *$-x$ direction* (downhill along $U(x)$).],

  [*Negative Slope* ($d U / d x < 0$)],
  [$F_x = -(d U)/(d x) > 0$],
  [Net force points in the *$+x$ direction* (downhill along $U(x)$).],

  [*Local Minimum* (Potential Well)],
  [$(d U)/(d x) = 0$ and $(d^2 U)/(d x^2) > 0$],
  [*Stable Equilibrium:* Small displacements create a restoring force back toward $x_"eq"$ (SHM for tiny oscillations!).],

  [*Local Maximum* (Potential Barrier)],
  [$(d U)/(d x) = 0$ and $(d^2 U)/(d x^2) < 0$],
  [*Unstable Equilibrium:* Any tiny nudge accelerates the particle away from $x_"eq"$.],

  [*Inflection / Flat Region*],
  [$(d U)/(d x) = 0$ and $(d^2 U)/(d x^2) = 0$],
  [*Neutral Equilibrium:* Particle remains at rest wherever placed ($F_x = 0$ across an interval).],

  [*Intersection $U(x) = E_"total"$*],
  [$K = E_"total" - U(x) = 0$],
  [*Turning Point:* Speed drops to zero; force $F_x = -U'(x)$ reverses the particle's velocity.],

  [*Forbidden Region $U(x) > E_"total"$*],
  [$K = E_"total" - U(x) < 0$ (impossible)],
  [Classically inaccessible region; particle cannot cross barrier unless $E_"total" > U_"peak"$.]
)

#v(10pt)

#callout(
  [Small-Oscillation Frequency Inside Any Potential Well $U(x)$],
  [
    Near any stable equilibrium point $x_0$ where $U'(x_0) = 0$ and $U''(x_0) > 0$, Taylor-expanding $U(x)$ gives $U(x) approx U(x_0) + 1/2 U''(x_0)(x - x_0)^2$. Comparing this to a Hooke's Law spring ($1/2 k_"eff" Delta x^2$) reveals an effective spring constant $k_"eff" = U''(x_0)$, yielding a small-amplitude SHM angular frequency:
    $ omega = sqrt((U''(x_0)) / m), quad T = 2 pi sqrt(m / (U''(x_0))) $
  ]
)

#v(8pt)
#callout(
  [AP Exam Trap: Confusing $U(x) = 0$ with $F_x(x) = 0$],
  [
    The vertical value of $U(x)$ depends on an arbitrary reference zero and *does not* determine force! A particle can have $U(x_0) = -50 "J"$ and still be in equilibrium if the *slope* $d U / d x = 0$, or have $U(x) = 0$ while experiencing a huge force if the curve crosses the $x$-axis steeply.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 9: WORKED EXAMPLE 3.6 — LENNARD-JONES / MOLECULAR POTENTIAL WELL
// ============================================================================
#section-banner("4C", "Worked Potential Well Analysis", "Mastering the classic AP Physics C inverse-power potential energy problem.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.6: Two-Atom Interaction Potential $U(r)$]
    #v(4pt)
    *Prompt:* The potential energy between two atoms separated by distance $r$ is modeled by $U(r) = A / r^(12) - B / r^6$, where $A$ and $B$ are positive constants.
    - *(a)* Derive the radial force $F_r(r)$ acting between the atoms.
    - *(b)* Find the equilibrium separation $r_0$ and the minimum potential energy $U(r_0)$ (binding energy).
    - *(c)* If the atoms have reduced mass $m$ and sit at rest at $r_0$, what minimum kinetic energy $K_"escape"$ must be supplied to separate them completely ($r arrow.r infinity$)?
    #v(6pt)
    *Solution:*
    1. *Differentiate $F_r(r) = -(d U)/(d r)$:*
       $ F_r(r) = -(d)/(d r) (A r^(-12) - B r^(-6)) = -(-12 A r^(-13) + 6 B r^(-7)) = boxed((12 A) / r^(13) - (6 B) / r^7) $
       *(Sign check: For very small $r$, $+12 A / r^(13)$ dominates so $F_r > 0$ (strong repulsion); for large $r$, $-6 B / r^7$ dominates so $F_r < 0$ (weak attraction).)*
    2. *Set $F_r(r_0) = 0$ to find equilibrium separation $r_0$:*
       $ (12 A) / r_0^(13) = (6 B) / r_0^7 arrow.r r_0^6 = (12 A) / (6 B) = (2 A) / B arrow.r r_0 = boxed(((2 A) / B)^(1/6)) $
    3. *Substitute $r_0^6 = 2 A / B$ into $U(r_0)$ to find the well depth:*
       $ U(r_0) = (A) / (r_0^6)^2 - (B) / r_0^6 = (A) / (4 A^2 / B^2) - (B) / (2 A / B) = (B^2) / (4 A) - (B^2) / (2 A) = boxed(-(B^2) / (4 A)) $
    4. *Find escape energy to reach $r arrow.r infinity$ where $U(infinity) = 0$ and $K_f = 0$:*
       $ K_"escape" + U(r_0) = 0 + 0 arrow.r K_"escape" = -U(r_0) = boxed(+(B^2) / (4 A)) $
  ]
)

#v(10pt)

#callout(
  [Algebra Shortcut for Negative-Exponent Derivatives],
  [
    Before differentiating rational expressions like $U(r) = A / r^(12) - B / r^6$, rewrite every denominator as a negative power ($A r^(-12) - B r^(-6)$) and apply the power rule $(d)/(d r)(r^(-n)) = -n r^(-n-1)$. Do not use the quotient rule—it wastes valuable exam time and invites sign errors.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 10: PATH INDEPENDENCE & CURL TEST IN 2D FORCE FIELDS
// ============================================================================
#section-banner("4D", "2D Conservative Force Fields & Path Independence", "Testing whether a 2D force vector is conservative and finding U(x, y).")

#text(size: 9.5pt)[
  In two dimensions, a smooth force field $arrow(F)(x, y) = F_x(x, y) hat(i) + F_y(x, y) hat(j)$ is conservative if and only if its mixed partial derivatives match:
]
#v(4pt)

#callout(
  [The 2D Conservative Force Test (Exact Differential Condition)],
  [
    $ (partial F_x) / (partial y) = (partial F_y) / (partial x) $
    - If equal everywhere: $arrow(F)$ is *conservative*, work between $(x_1, y_1)$ and $(x_2, y_2)$ is identical along *any* curve, and $U(x, y)$ exists.
- If unequal: $arrow(F)$ is non-conservative, and work must be evaluated along the exact specified curve $y(x)$ or parametric path $(x(t), y(t))$.
]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.7: Testing Path Independence & Constructing $U(x, y)$]
#v(4pt)
Prompt: A particle moves in the $x y$-plane under $arrow(F)(x, y) = (2 x y + 3) hat(i) + (x^2 - 4 y) hat(j)$ (in newtons).
- (a) Prove that $arrow(F)$ is conservative.
- (b) Find the potential energy function $U(x, y)$ given $U(0, 0) = 0$.
- (c) Calculate the work done by $arrow(F)$ as the particle travels from $(0, 0)$ to $(2 "m", 3 "m")$ along the parabola $y = 3/4 x^2$.
#v(6pt)
Solution:
1. Verify $(partial F_x)/(partial y) = (partial F_y)/(partial x)$:
$ (partial)/(partial y)(2 x y + 3) = 2 x, quad (partial)/(partial x)(x^2 - 4 y) = 2 x quad arrow.r.double quad "Equal! Force is conservative." $
2. Construct $U(x, y)$ by integrating $F_x = -(partial U)/(partial x)$ and $F_y = -(partial U)/(partial y)$:
- Integrate $-F_x$ with respect to $x$ (treating $y$ as constant):
$ U(x, y) = -integral (2 x y + 3) d x = -x^2 y - 3 x + g(y) $
- Differentiate with respect to $y$ and match to $-F_y = -x^2 + 4 y$:
$ (partial U)/(partial y) = -x^2 + g'(y) = -x^2 + 4 y arrow.r g'(y) = 4 y arrow.r g(y) = 2 y^2 + C $
- Apply $U(0, 0) = 0 arrow.r C = 0$:
$ U(x, y) = boxed(-x^2 y - 3 x + 2 y^2 "J") $
3. Compute work directly from $W = -Delta U = U(0, 0) - U(2, 3)$ (bypassing the parabola!):
$ U(2, 3) = -(2)^2 (3) - 3(2) + 2(3)^2 = -12 - 6 + 18 = 0 "J" arrow.r W = 0 - 0 = boxed(0 "J") $
]
)
#pagebreak()
// ============================================================================
// PAGE 11: SECTION 5 — MULTI-STAGE CONSERVATION & FRICTION SYSTEMS
// ============================================================================
#section-banner("5", "Multi-Stage Systems & Non-Conservative Friction", "Accounting for thermal dissipation, rough inclines, and spring-block chains.")
#text(size: 9.5pt)[
When kinetic friction acts across a distance $d$, mechanical energy decreases by $Delta E_"mech" = W_f = -f_k d = -mu_k N d$. Track every energy bucket from initial state $i$ to final state $f$ in a single equation:
]
#v(4pt)
#callout(
[Master Energy Accounting Equation],
[
$ K_i + U_(g,i) + U_(s,i) + W_"ext" - f_k d = K_f + U_(g,f) + U_(s,f) $
- Important: On an incline of angle $theta$, $N = m g cos theta$ (unless an external force has a vertical component!). Never write $f_k = mu_k m g$ on a ramp.
]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.8: Spring Launcher, Rough Patch & Curved Ramp]
#v(4pt)
Prompt: A $0.50 "kg"$ block is pushed against a horizontal spring ($k = 500 "N/m"$) on a frictionless table, compressing it by $x_0 = 0.20 "m"$. Upon release, the block slides across a horizontal rough patch of length $d = 1.2 "m"$ ($mu_k = 0.25$) and then climbs a frictionless curved ramp. Find:
- (a) The speed $v_1$ of the block immediately after leaving the rough patch.
- (b) The maximum vertical height $h_"max"$ the block reaches on the frictionless ramp.
#v(6pt)
Solution:
1. Apply Energy Balance from release ($x_0 = 0.20 "m", v_0 = 0$) to exit of rough patch:
$ 1/2 k x_0^2 - mu_k m g d = 1/2 m v_1^2 $
2. Compute initial spring energy and friction loss (using $g = 10 "m/s"^2$):
$ U_(s,i) = 1/2 (500)(0.20)^2 = 10.0 "J", quad |W_f| = (0.25)(0.50)(10)(1.2) = 1.50 "J" $
3. Solve for $v_1$:
$ 10.0 - 1.50 = 1/2 (0.50) v_1^2 arrow.r 8.50 = 0.25 v_1^2 arrow.r v_1 = sqrt(34) approx boxed(5.83 "m/s") $
4. Climb the frictionless ramp ($1/2 m v_1^2 = m g h_"max"$):
$ 8.50 "J" = (0.50 "kg")(10 "m/s"^2) h_"max" arrow.r h_"max" = (8.50) / (5.0) = boxed(1.70 "m") $
]
)
#v(8pt)
#callout(
[Common Friction Mistake: Forgetting Friction Inside the Spring Zone],
[
If the spring itself rests on a rough floor ($mu_k > 0$), friction acts while the spring decompresses from $x_0$ to $0$. In that case, the block travels distance $x_0 + d$ over the rough surface, so $|W_f| = mu_k m g (x_0 + d)$!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 12: COUPLED ATWOOD & VARIABLE NORMAL FORCE FRICTION
// ============================================================================
#section-banner("5B", "Coupled Systems & Position-Varying Friction", "Applying energy methods to multi-body Atwood machines and changing normal forces.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.9: Coupled Block-Incline System with Friction]
#v(4pt)
Prompt: Block $A$ ($m_A = 4.0 "kg"$) rests on a rough incline ($theta = 30^degree$, $mu_k = 0.20$) and is connected by a light string over an ideal frictionless pulley to a hanging block $B$ ($m_B = 5.0 "kg"$). The system is released from rest. Find the speed $v$ of both blocks after block $B$ has fallen $h = 2.0 "m"$. Use $g = 10 "m/s"^2$.
#v(6pt)
Solution:
1. Treat $A + B + "Earth"$ as a single system (string tension $T$ is internal and cancels out!):
- As $B$ descends by $h = 2.0 "m"$, $A$ slides *up* the incline by distance $d = h = 2.0 "m"$, gaining vertical height $Delta y_A = h sin 30^degree = (2.0)(0.50) = 1.0 "m"$.
- Both blocks share the exact same final speed $v$.
2. *Write the system mechanical energy balance ($Delta K + Delta U_g = W_f$):*
$ 1/2 (m_A + m_B) v^2 + m_A g (h sin 30^degree) - m_B g h = -mu_k (m_A g cos 30^degree) h $
3. *Substitute numerical values:*
- $Delta K = 1/2 (4.0 + 5.0) v^2 = 4.5 v^2$
- $Delta U_g = (4.0)(10)(1.0) - (5.0)(10)(2.0) = 40 - 100 = -60 "J"$
- $W_f = -(0.20)(4.0)(10)(0.866)(2.0) = -13.86 "J"$
4. Solve for $v$:
$ 4.5 v^2 - 60 = -13.86 arrow.r 4.5 v^2 = 46.14 arrow.r v = sqrt((46.14) / (4.5)) approx boxed(3.20 "m/s") $
]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.10: Friction with Position-Dependent Coefficient $mu_k(x)$]
#v(4pt)
Prompt: A $2.0 "kg"$ puck slides along a horizontal track at $v_0 = 6.0 "m/s"$ and enters a rough zone at $x = 0$ where the coefficient of kinetic friction increases linearly with position: $mu_k(x) = 0.10 x$ (with $x$ in meters). How far $x_"stop"$ does the puck slide before coming to rest? Use $g = 10 "m/s"^2$.
#v(6pt)
Solution:
1. *Because $f_k(x) = mu_k(x) m g$ varies with $x$, integrate $W_f = -integral_0^(x_"stop") f_k(x) , d x$:*
$ W_f = -integral_0^(x_"stop") (0.10 x) m g , d x = -0.10 m g [ 1/2 x^2 ]_0^(x_"stop") = -0.05 m g x_"stop"^2 $
2. Apply the Work-Kinetic Energy Theorem ($W_f = 0 - 1/2 m v_0^2$):
$ -0.05 m g x_"stop"^2 = -1/2 m v_0^2 arrow.r x_"stop"^2 = (v_0^2) / (0.10 g) = (6.0^2) / ((0.10)(10)) = 36 arrow.r x_"stop" = boxed(6.0 "m") $
]
)
#pagebreak()
// ============================================================================
// PAGE 13: OSCILLATING SPRING-BLOCK & MAXIMUM SPEED CALCULUS
// ============================================================================
#section-banner("5C", "Spring-Incline Systems & Maximum Speed Calculus", "Finding peak speed positions via dK/dx = 0 (net force = 0) and full oscillation endpoints.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.11: Block Released on a Frictionless Incline Against a Spring]
#v(4pt)
Prompt: A $3.0 "kg"$ block is released from rest on a frictionless $30^degree$ incline at a distance $L = 1.5 "m"$ up the ramp from the free end of an uncompressed spring ($k = 300 "N/m"$). Use $g = 10 "m/s"^2$.
- (a) At what spring compression $x_"peak"$ does the block reach its maximum speed, and what is $v_"max"$?
- (b) What is the maximum compression $x_"max"$ of the spring?
#v(6pt)
Solution:
1. (a) Maximum speed occurs where $d v / d x = 0 arrow.r a = 0 arrow.r sum F_"parallel" = 0$:
$ m g sin 30^degree - k x_"peak" = 0 arrow.r x_"peak" = (m g sin 30^degree) / k = ((3.0)(10)(0.50)) / 300 = boxed(0.050 "m") $
Now conserve energy from release ($v = 0$) to $x_"peak" = 0.050 "m"$ (total ramp slide $= L + x_"peak" = 1.55 "m"$):
$ m g (L + x_"peak") sin 30^degree = 1/2 m v_"max"^2 + 1/2 k x_"peak"^2 $
$ (3.0)(10)(1.55)(0.50) = 1.5 v_"max"^2 + 1/2 (300)(0.050)^2 arrow.r 23.25 = 1.5 v_"max"^2 + 0.375 $
$ v_"max" = sqrt((22.875) / (1.5)) = sqrt(15.25) approx boxed(3.91 "m/s") $
2. (b) Maximum compression $x_"max"$ occurs where $v = 0$ (total vertical drop $= (L + x_"max") sin 30^degree$):
$ m g (L + x_"max") sin 30^degree = 1/2 k x_"max"^2 arrow.r 15 (1.5 + x_"max") = 150 x_"max"^2 $
$ 10 x_"max"^2 - x_"max" - 1.5 = 0 arrow.r x_"max" = (1 + sqrt(1 + 60)) / (20) = (1 + 7.81) / 20 = boxed(0.441 "m") $
]
)
#v(10pt)
#callout(
[Universal Calculus Rule for Maximum Kinetic Energy],
[
Because $(d K)/(d x) = F_"net, x"$, kinetic energy always reaches its local maximum where net tangential force equals zero ($F_"net" = 0$), never where a spring first touches a moving mass!
]
)
#pagebreak()
// ============================================================================
// PAGE 14: SECTION 6 — TOP 7 AP EXAM SCORE KILLERS & DIAGNOSTIC CHECKLIST
// ============================================================================
#section-banner("6", "Top 7 Score Killers & Pre-Exam Diagnostic Checklist", "Eliminate the most common AP Physics C work-energy point deductions before exam day.")

#table(
  columns: (0.4fr, 1.8fr, 2.2fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[\#],
  text(fill: white, weight: "bold")[Common Exam Mistake],
  text(fill: white, weight: "bold")[Exact Fix & Rule],

  [*1*],
  [Using $v_"top" = 0$ at the crest of a *loop-the-loop*],
  [On a track or string loop of radius $R$, losing contact means $N = 0$ (or $T = 0$), giving $v_"top" = sqrt(g R)$ and $H_"min" = 2.5 R$. Only a rigid rod or solid hill allows $v_"top" = 0$.],

  [*2*],
  [Omitting spring compression $y$ from gravitational drop $m g (h + y)$],
  [When a mass drops height $h$ onto a vertical spring and compresses it by $y$, total vertical displacement is $h + y$. Set $U_g = 0$ at the *lowest* compressed point.],

  [*3*],
  [Using $f_k = mu_k m g$ on an incline or under angled pulling forces],
  [Friction depends on normal force $N$, not weight! On a ramp of angle $theta$, $N = m g cos theta$; with an angled pull $F sin phi$, $N = m g - F sin phi$.],

  [*4*],
  [Applying conservation of mechanical energy across an *inelastic collision*],
  [Inelastic impacts dissipate mechanical energy as heat/sound. Always split into two phases: *momentum* during impact, then *energy* afterward.],

  [*5*],
  [Using $U_s = 1/2 k x^2$ for a *non-linear spring* ($F_s = -k_1 x - k_2 x^3$)],
  [$1/2 k x^2$ applies *only* to linear Hooke's Law springs. Always integrate $U_s(x) = -integral_0^x F_s(x') , d x'$.],

  [*6*],
  [Confusing $U(x) = 0$ with equilibrium $F_x(x) = 0$ on potential energy graphs],
  [Equilibrium occurs where the *slope* vanishes ($d U \/ d x = 0$), not where the curve crosses the horizontal axis.],

  [*7*],
  [Assuming maximum speed occurs when a falling mass *first touches* a spring],
  [Peak speed occurs where net force vanishes ($k y_"peak" = m g$), *below* the initial contact point.]
)

#v(10pt)

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  breakable: false,
  [
    #text(weight: "bold", fill: navy, size: 10.5pt)[Pre-Exam Unit 3 Readiness Checklist (Verify All 6 Before Testing)]
    #v(4pt)
    - $square$ I can evaluate line integrals $W = integral arrow(F) dot d arrow(r)$ for 2D vector forces and variable springs.
    - $square$ I can derive $v(t)$ and $x(t)$ under constant power $P_0 = m v (d v \/ d t)$ via separation of variables.
    - $square$ I can extract $F_x = -(d U)/(d x)$, classify equilibria via $U''(x)$, and compute small-oscillation frequency $omega = sqrt(U''(x_0) \/ m)$.
    - $square$ I can test a 2D force field for path independence using $(partial F_x)/(partial y) = (partial F_y)/(partial x)$ and construct $U(x, y)$.
    - $square$ I can write complete multi-stage energy balances ($K_i + U_i + W_"nc" = K_f + U_f$) without double-counting gravity or spring work.
    - $square$ I can combine conservation of energy with circular dynamics ($sum F_r = m v^2 \/ R$) to find normal force or tension at any angle.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 15: TIMED EXAM PRACTICE — FRQ 1 & FRQ 2 WORKSPACES
// ============================================================================
#section-banner("6B", "Timed AP-Style Free-Response Practice (Part 1)", "Complete FRQ 1 and FRQ 2 under timed conditions (15 minutes each) before checking Page 16.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 10pt,
  radius: 5pt,
  breakable: false,
  [
    #text(weight: "bold", fill: navy, size: 10.5pt)[FRQ 1: Non-Linear Spring Launcher & Rough Horizontal Track (15 Points)]
    #v(3pt)
    A block of mass $m = 0.40 "kg"$ is pressed against a non-linear horizontal spring on a frictionless launcher platform, compressing it by $x_0 = 0.50 "m"$. When compressed by distance $x$, the spring exerts a restoring force of magnitude $F_s(x) = k_1 x + k_2 x^3$, where $k_1 = 80 "N/m"$ and $k_2 = 160 "N/m"^3$. The block is released from rest at $x = x_0$, leaves the spring at $x = 0$, slides across a rough horizontal section of length $d = 2.0 "m"$ ($mu_k = 0.25$), and then ascends a frictionless incline of angle $theta = 30^degree$. Use $g = 10 "m/s"^2$.
    #v(4pt)
    - *(a)* Derive an algebraic expression for the elastic potential energy $U_s(x)$ stored in the spring, then calculate $U_s(0.50 "m")$. *(4 pts)*
    - *(b)* Calculate the speed $v_1$ of the block immediately after crossing the rough section. *(4 pts)*
    - *(c)* Calculate the maximum distance $L$ the block travels up the $30^degree$ incline before momentarily stopping. *(4 pts)*
    - *(d)* If $k_2$ were doubled while keeping $x_0 = 0.50 "m"$ fixed, would the block's launch speed increase, decrease, or remain the same? Justify your answer qualitatively without recalculating. *(3 pts)*
    #v(6pt)
    #rect(width: 100%, height: 1.4in, stroke: 0.5pt + border-gray, fill: rgb("#FAFAFA"))[
      #place(top + left, dx: 6pt, dy: 5pt, text(size: 8pt, fill: slate-muted)[Student Workspace — FRQ 1])
    ]
  ]
)

#v(10pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 10pt,
  radius: 5pt,
  breakable: false,
  [
    #text(weight: "bold", fill: navy, size: 10.5pt)[FRQ 2: Diatomic Potential Well & Small Oscillations (15 Points)]
    #v(3pt)
    A particle of mass $m$ moves along the $x$-axis ($x > 0$) under a conservative force whose potential energy function is given by $U(x) = U_0 ((a / x)^2 - (2 a) / x)$, where $U_0 > 0$ and $a > 0$ are positive constants.
    #v(4pt)
    - *(a)* Derive an expression for the force $F_x(x)$ acting on the particle in terms of $U_0$, $a$, and $x$. *(3 pts)*
    - *(b)* Determine the equilibrium position $x_"eq"$ in terms of $a$, and prove mathematically whether it is stable or unstable. *(4 pts)*
    - *(c)* Derive an expression for the angular frequency $omega$ of small-amplitude oscillations about $x_"eq"$ in terms of $U_0$, $m$, and $a$. *(4 pts)*
    - *(d)* Suppose the particle is released from rest at $x_i = 0.75 a$. Determine its maximum speed $v_"max"$ and the outer turning point $x_"turn"$ of its motion. *(4 pts)*
    #v(6pt)
    #rect(width: 100%, height: 1.4in, stroke: 0.5pt + border-gray, fill: rgb("#FAFAFA"))[
      #place(top + left, dx: 6pt, dy: 5pt, text(size: 8pt, fill: slate-muted)[Student Workspace — FRQ 2])
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 16: AP READER GRADING RUBRICS — FRQ 1 & FRQ 2
// ============================================================================
#section-banner("6C", "Official-Style Scoring Rubrics: FRQ 1 & FRQ 2", "Grade your work strictly line-by-line against AP Reader point criteria.")

#text(weight: "bold", fill: accent-blue, size: 10pt)[FRQ 1 Scoring Rubric (15 Points Total)]
#v(3pt)
#table(
  columns: (0.45fr, 3.6fr, 1.15fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Solution Derivation & Required Equations],
  text(fill: white, weight: "bold")[Point Breakdown],

  [*(a)*],
  [$U_s(x) = integral_0^x (k_1 x' + k_2 x'^3) d x' = 1/2 k_1 x^2 + 1/4 k_2 x^4$.\
   At $x_0 = 0.50 "m"$: $U_s = 1/2 (80)(0.50)^2 + 1/4 (160)(0.50)^4 = 10.0 + 2.50 = boxed(12.5 "J")$.],
  [*+2 pts* Integral setup & symbolic $U_s(x)$\ *+2 pts* Substitution & $12.5 "J"$],

  [*(b)*],
  [$U_s(0.50) - mu_k m g d = 1/2 m v_1^2 arrow.r 12.5 - (0.25)(0.40)(10)(2.0) = 1/2 (0.40) v_1^2$.\
   $12.5 - 2.0 = 0.20 v_1^2 arrow.r v_1^2 = 52.5 arrow.r v_1 = boxed(7.25 "m/s")$.],
  [*+2 pts* Energy balance with $-mu_k m g d$\ *+2 pts* $v_1 = 7.25 "m/s"$],

  [*(c)*],
  [$1/2 m v_1^2 = m g (L sin 30^degree) arrow.r 10.5 "J" = (0.40)(10)(0.50 L) = 2.0 L arrow.r L = boxed(5.25 "m")$.],
  [*+2 pts* $Delta y = L sin 30^degree$\ *+2 pts* $L = 5.25 "m"$],

  [*(d)*],
  [*Increase.* Doubling $k_2$ increases the area under $F_s(x)$ over $[0, x_0]$, storing more initial elastic potential energy $U_s(x_0)$ and yielding greater kinetic energy at $x = 0$.],
  [*+1 pt* "Increase"\ *+2 pts* Work/energy justification]
)

#v(8pt)

#text(weight: "bold", fill: accent-blue, size: 10pt)[FRQ 2 Scoring Rubric (15 Points Total)]
#v(3pt)
#table(
  columns: (0.45fr, 3.6fr, 1.15fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Solution Derivation & Required Equations],
  text(fill: white, weight: "bold")[Point Breakdown],

  [*(a)*],
  [$F_x(x) = -(d U)/(d x) = -U_0 (-2 a^2 x^(-3) + 2 a x^(-2)) = boxed((2 U_0 a) / x^2 ((a / x) - 1))$.],
  [*+1 pt* $F_x = -d U \/ d x$\ *+2 pts* Correct derivative & signs],

  [*(b)*],
  [Set $F_x(x_"eq") = 0 arrow.r a / x_"eq" - 1 = 0 arrow.r x_"eq" = boxed(a)$.\
   $U''(x) = U_0 (6 a^2 x^(-4) - 4 a x^(-3)) arrow.r U''(a) = (2 U_0)/a^2 > 0$ (concave up $arrow.r$ *stable*).],
  [*+2 pts* $x_"eq" = a$\ *+2 pts* $U''(a) > 0$ stability proof],

  [*(c)*],
  [Effective spring constant $k_"eff" = U''(a) = (2 U_0) / a^2$.\
   $omega = sqrt(k_"eff" / m) = boxed(sqrt((2 U_0) / (m a^2)))$.],
  [*+2 pts* $k_"eff" = U''(a)$\ *+2 pts* $omega = sqrt(2 U_0 \/ m a^2)$],

  [*(d)*],
  [$E_"total" = U(0.75 a) = U_0 ((4/3)^2 - 2(4/3)) = U_0 (16/9 - 8/3) = -8/9 U_0$.\
At $x_"eq" = a$, $U(a) = -U_0$, so $K_"max" = E_"total" - U(a) = +1/9 U_0 arrow.r v_"max" = boxed(sqrt((2 U_0) / (9 m)))$.
Outer turning point: $U(x_"turn") = -8/9 U_0 arrow.r (a/x)^2 - 2(a/x) + 8/9 = 0 arrow.r (a/x - 4/3)(a/x - 2/3) = 0 arrow.r x_"turn" = boxed(1.5 a)$.],
[+2 pts $v_"max" = sqrt(2 U_0 / 9 m)$\ +2 pts $x_"turn" = 1.5 a$]
)
#pagebreak()
// ============================================================================
// PAGE 17: TIMED EXAM PRACTICE — FRQ 3 & FRQ 4 WORKSPACES
// ============================================================================
#section-banner("6D", "Timed AP-Style Free-Response Practice (Part 2)", "Complete FRQ 3 and FRQ 4 under timed conditions (15 minutes each) before checking Page 18.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
breakable: false,
[
#text(weight: "bold", fill: navy, size: 10.5pt)[FRQ 3: Variable-Power Rocket Sled & Quadratic Air Drag (15 Points)]
#v(3pt)
An experimental test sled of mass $m = 500 "kg"$ starts from rest ($v(0) = 0$) on a long horizontal frictionless test track. Its propulsion system delivers a time-varying net mechanical power $P(t) = P_0 t$, where $P_0 = 4.0 times 10^4 "W/s"$.
#v(4pt)
- (a) Derive an expression for the sled's speed $v(t)$ as a function of time $t$, then calculate $v(5.0 "s")$. (5 pts)
- (b) Derive an expression for the sled's horizontal displacement $x(t)$, then calculate $x(5.0 "s")$. (4 pts)
- (c) Derive an expression for the net horizontal propulsion force $F(t)$ as a function of time $t$. (3 pts)
- (d) In a second trial on a different track, the sled travels at constant speed $v_c = 40 "m/s"$ against a quadratic drag force $F_d = c v^2$ with $c = 1.25 "N" dot "s"^2 / "m"^2$. Calculate the required engine power $P_"req"$. (3 pts)
#v(6pt)
#rect(width: 100%, height: 1.4in, stroke: 0.5pt + border-gray, fill: rgb("#FAFAFA"))[
#place(top + left, dx: 6pt, dy: 5pt, text(size: 8pt, fill: slate-muted)[Student Workspace — FRQ 3])
]
]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
breakable: false,
[
#text(weight: "bold", fill: navy, size: 10.5pt)[FRQ 4: Vertical Circular Track with Rough Bottom Segment (15 Points)]
#v(3pt)
A small block of mass $m = 0.20 "kg"$ is released from rest at height $H = 2.5 "m"$ on a frictionless curved ramp. At the bottom of the ramp, it crosses a flat rough horizontal section of length $d = 1.5 "m"$ ($mu_k = 0.20$) before entering a frictionless vertical circular loop of radius $R = 0.60 "m"$. Use $g = 10 "m/s"^2$.
#v(4pt)
- (a) Calculate the speed $v_B$ of the block immediately after crossing the flat rough section. (4 pts)
- (b) Calculate the speed $v_"top"$ of the block at the very top of the vertical loop ($h = 2 R$). (4 pts)
- (c) Calculate the magnitude of the normal force $N_"top"$ exerted by the track on the block at the top of the loop. (4 pts)
- (d) Determine the maximum coefficient of kinetic friction $mu_"max"$ on the $1.5 "m"$ flat section for which the block still completes the loop without losing contact. (3 pts)
#v(6pt)
#rect(width: 100%, height: 1.4in, stroke: 0.5pt + border-gray, fill: rgb("#FAFAFA"))[
#place(top + left, dx: 6pt, dy: 5pt, text(size: 8pt, fill: slate-muted)[Student Workspace — FRQ 4])
]
]
)
#pagebreak()
// ============================================================================
// PAGE 18: AP READER GRADING RUBRICS — FRQ 3 & FRQ 4
// ============================================================================
#section-banner("6E", "Official-Style Scoring Rubrics: FRQ 3 & FRQ 4", "Compare your derivations and self-score across all four FRQs (60 points total).")
#text(weight: "bold", fill: accent-blue, size: 10pt)[FRQ 3 Scoring Rubric (15 Points Total)]
#v(3pt)
#table(
columns: (0.45fr, 3.6fr, 1.15fr),
inset: 6pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[Solution Derivation & Required Equations],
text(fill: white, weight: "bold")[Point Breakdown],
[(a)],
[$Delta K = integral_0^t P(t') , d t' arrow.r 1/2 m v^2 = integral_0^t P_0 t' , d t' = 1/2 P_0 t^2 arrow.r v(t) = boxed(sqrt(P_0 / m) , t)$.
At $t = 5.0 "s"$: $v(5.0) = sqrt((4.0 times 10^4) / 500) (5.0) = sqrt(80)(5.0) approx boxed(44.7 "m/s")$.],
[+3 pts Integral setup & symbolic $v(t)$\ +2 pts $v(5.0) = 44.7 "m/s"$],
[(b)],
[$x(t) = integral_0^t sqrt(P_0 / m) , t' , d t' = boxed(1/2 sqrt(P_0 / m) , t^2)$.
At $t = 5.0 "s"$: $x(5.0) = 1/2 sqrt(80) (5.0)^2 = 12.5 sqrt(80) approx boxed(111.8 "m")$.],
[+2 pts Symbolic $x(t)$\ +2 pts $x(5.0) = 111.8 "m"$],
[(c)],
[$a(t) = (d v)/(d t) = sqrt(P_0 / m) arrow.r F(t) = m a(t) = boxed(sqrt(m P_0)) = 4,472 "N"$ (constant force!).],
[+1 pt $a = d v / d t$\ +2 pts $F = sqrt(m P_0)$],
[(d)],
[$P_"req" = F_d v_c = (c v_c^2) v_c = c v_c^3 = (1.25)(40)^3 = 1.25 (64,000) = boxed(8.0 times 10^4 "W")$ ($80 "kW"$).],
[+1 pt $P = c v_c^3$\ +2 pts $8.0 times 10^4 "W"$]
)
#v(8pt)
#text(weight: "bold", fill: accent-blue, size: 10pt)[FRQ 4 Scoring Rubric (15 Points Total)]
#v(3pt)
#table(
columns: (0.45fr, 3.6fr, 1.15fr),
inset: 6pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[Solution Derivation & Required Equations],
text(fill: white, weight: "bold")[Point Breakdown],
[(a)],
[$m g H - mu_k m g d = 1/2 m v_B^2 arrow.r v_B = sqrt(2 g (H - mu_k d))$.
$v_B = sqrt(2(10)(2.5 - 0.20(1.5))) = sqrt(20(2.2)) = sqrt(44) approx boxed(6.63 "m/s")$.],
[+2 pts Energy loss setup\ +2 pts $v_B = 6.63 "m/s"$],
[(b)],
[$1/2 m v_B^2 = m g (2 R) + 1/2 m v_"top"^2 arrow.r v_"top"^2 = v_B^2 - 4 g R = 44 - 4(10)(0.60) = 20$.
$v_"top" = sqrt(20) approx boxed(4.47 "m/s")$.],
[+2 pts $Delta U_g = 2 m g R$\ +2 pts $v_"top" = 4.47 "m/s"$],
[(c)],
[$sum F_r = N_"top" + m g = (m v_"top"^2)/R arrow.r N_"top" = (0.20)(20) / 0.60 - (0.20)(10) = 6.67 - 2.00 = boxed(4.67 "N")$.],
[+2 pts Radial 2nd Law\ +2 pts $N_"top" = 4.67 "N"$],
[(d)],
[Critical condition $N_"top" = 0 arrow.r v_"top"^2 = g R = 6.0 "m"^2/"s"^2$.
$m g H - mu_"max" m g d = 2 m g R + 1/2 m g R = 2.5 m g R arrow.r 2.5 - 1.5 mu_"max" = 2.5(0.60) = 1.5$.
$1.5 mu_"max" = 1.0 arrow.r mu_"max" = 2/3 approx boxed(0.667)$.],
[+1 pt $v_"top"^2 = g R$\ +2 pts $mu_"max" = 0.667$]
)
#v(8pt)
#callout(
[Self-Scoring Benchmark (60 Points Total Across FRQs 1–4)],
[
- 48–60 pts (80–100%): AP Score 5 pace — ready for mixed mechanics exams.
- 36–47 pts (60–79%): AP Score 4 pace — review missed calculus signs or system boundaries.
- Below 36 pts: Re-work Examples 3.1–3.11 before attempting Unit 4 (Linear Momentum).
]
)
#pagebreak()
// ============================================================================
// PAGE 19: STUDENT FAQ & CONCEPTUAL CLARIFICATIONS
// ============================================================================
#section-banner("6F", "Student FAQ & Conceptual Clarifications", "Clear answers to the most frequent student questions on Work, Energy & Power.")
#callout(
[Q1: Can kinetic energy ever be negative? What about potential energy?],
[
Kinetic energy ($K = 1/2 m v^2$) can never be negative because mass $m$ and $v^2$ are both non-negative. Potential energy ($U$) can be positive, negative, or zero depending on where you define $U = 0$ (for example, $U_g = -G M m / r < 0$ in gravitation and $U(r_0) < 0$ in bound molecular wells). Only changes $Delta U$ affect physical motion.
]
)
#v(8pt)
#callout(
[Q2: Why does static friction do zero work on a car accelerating without slipping?],
[
At the bottom of a rolling tire, the instantaneous velocity of the contact patch relative to the road is zero ($d arrow(r)_"contact" = 0$). Because work is $d W = arrow(f)_s dot d arrow(r)_"contact" = 0$, static friction redirects internal engine torque into forward kinetic energy without dissipating mechanical energy as heat!
]
)
#v(8pt)
#callout(
[Q3: When do I use $W = F d cos theta$ instead of $W = integral F(x) , d x$?],
[
Use $W = F d cos theta$ only when both the magnitude $F$ and the angle $theta$ between $arrow(F)$ and the straight-line displacement remain strictly constant. If force varies with position ($F(x)$), or if the object moves along a curved path where the angle changes continuously, you must integrate $W = integral arrow(F) dot d arrow(r)$.
]
)
#v(8pt)
#callout(
[Q4: Why is tension internal in an Atwood machine, yet external if I analyze one block alone?],
[
If your system includes both blocks + the inextensible string, tension pulls equally and oppositely on the two ends ($+T d x$ on one block and $-T d x$ on the other), so net tension work is identically zero ($W_T = 0$). If you isolate one block alone, tension crosses the system boundary and must be included in $W_"nc"$.
]
)
#pagebreak()
// ============================================================================
// PAGE 20: UNIT 3 SUMMARY FORMULA REFERENCE SHEET
// ============================================================================
#section-banner("6G", "Unit 3 Master Formula & Equation Reference", "One-page tear-out summary of every calculus definition and theorem in Work, Energy & Power.")
#table(
columns: (1.7fr, 2.3fr, 2.0fr),
inset: 7.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Concept],
text(fill: white, weight: "bold")[Core Equation],
text(fill: white, weight: "bold")[Notes & Exam Conditions],
[Work (Constant Force)],
[$W = arrow(F) dot Delta arrow(r) = F Delta r cos theta$],
[Scalar in Joules ($1 "J" = 1 "N" dot "m"$); $W = 0$ if $theta = 90^degree$.],
[Work (Variable Force)],
[$W = integral_A^B arrow(F) dot d arrow(r) = integral_(x_i)^(x_f) F_x(x) , d x$],
[Signed area under $F_x$ vs. $x$ curve.],
[Work-Kinetic Energy Theorem],
[$W_"net" = Delta K = 1/2 m v_f^2 - 1/2 m v_i^2$],
[Applies to single rigid body; includes all forces.],
[Gravitational Potential Energy],
[$Delta U_g = m g Delta y$ (near Earth)],
[Valid for constant $g$; choose $U_g = 0$ at lowest point.],
[Elastic Potential Energy],
[$U_s = 1/2 k x^2$ (Hooke's Law)],
[For non-linear $F_s(x)$, use $U_s = -integral_0^x F_s(x') , d x'$.],
[Mechanical Energy Balance],
[$K_i + U_i + W_"nc" = K_f + U_f$],
[$W_"nc" = -f_k d$ when kinetic friction acts over distance $d$.],
[Force from Potential Energy],
[$F_x = -(d U)/(d x), quad arrow(F)_c = -nabla U$],
[Stable eq.: $U' = 0, U'' > 0$; Unstable eq.: $U' = 0, U'' < 0$.],
[Small Oscillations in Well],
[$omega = sqrt((U''(x_"eq")) / m), quad T = 2 pi sqrt(m / (U''(x_"eq")))$],
[Valid for tiny displacements around a local minimum of $U(x)$.],
[2D Conservative Force Test],
[$(partial F_x)/(partial y) = (partial F_y)/(partial x)$],
[Guarantees path independence and existence of $U(x, y)$.],
[Average & Instantaneous Power],
[$P_"avg" = W / (Delta t), quad P(t) = (d W)/(d t) = arrow(F) dot arrow(v)$],
[SI Unit: Watt ($1 "W" = 1 "J/s"$); $1 "HP" approx 746 "W"$.]
)
#v(12pt)
#align(center)[
#text(weight: "bold", fill: navy, size: 10pt)[End of Unit 3: Work, Energy & Power Mastery Vault] 
#text(size: 8.5pt, fill: slate-muted)[Proceed to Unit 4: Systems of Particles, Center of Mass & Linear Momentum]
]