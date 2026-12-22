// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 5: TORQUE & ROTATIONAL DYNAMICS MASTERY VAULT
// Pages 1–6: Cover, Decision Matrix, Hidden Clue Decoder & Rotational Inertia Calculus
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Unit 5 Mastery Vault* #h(1fr) *Torque & Rotational Dynamics*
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
    inset: (x: 12pt, y: 8pt),
    radius: 4pt,
    breakable: false,
    [
      #text(fill: rgb("#93C5FD"), size: 8.5pt, weight: "bold")[SECTION #num]
      #v(-3pt)
      #text(fill: white, size: 13.5pt, weight: "bold")[#title]
      #if subtitle != "" [
        #v(-2pt)
        #text(fill: rgb("#E2E8F0"), size: 8.5pt)[#subtitle]
      ]
    ]
  )
  v(4pt)
}

#let callout(title, body, bg: accent-light, border: accent-blue) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3.5pt + border, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
    inset: 8.5pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(weight: "bold", fill: border, size: 9pt)[#title]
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
    text(fill: accent-blue, weight: "bold", size: 9pt)[AP PHYSICS C: MECHANICS • UNIT 5 VAULT]
  )
  #v(14pt)
  #text(size: 27pt, weight: "bold", fill: navy)[
    Torque & Rotational Dynamics:
    The First-Principles Mastery Vault
  ]
  #v(8pt)
  #text(size: 11.5pt, fill: slate-muted)[
    Rotational Inertia Integration, Parallel-Axis Theorem, Coupled Torque-Force\
    Systems, Rolling Without Slipping, and Angular Momentum Conservation
  ]
  #v(20pt)
  #line(length: 40%, stroke: 2pt + accent-blue)
  #v(20pt)
]

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 1pt + border-gray,
  inset: 14pt,
  radius: 6pt,
  [
    #text(size: 11.5pt, weight: "bold", fill: navy)[What Is Inside This 20-Page Workbook]
    #v(5pt)
    - *Section 1 (Page 2): Rotational Dynamics vs. Energy vs. Angular Momentum Decision Matrix* — Choosing between $sum tau = I alpha$, rotational work-energy, and $L_i = L_f$.
    - *Section 2 (Pages 3–4): Hidden Clue Word-Problem Decoder* — Translating AP exam phrasing ("massive pulley," "rolls without slipping," "hinged rod struck by putty") into exact constraints.
    - *Section 3 (Pages 5–6): Rotational Inertia Calculus ($I = integral r^2 \, d m$) & Parallel-Axis Theorem* — Integrating non-uniform rods, rings, disks, and shifting axes via $I = I_"cm" + M d^2$.
    - *Section 4 (Pages 7–9): Torque Vectors, Static Equilibrium & Coupled Atwood/Pulley Systems* — Cross products $arrow(tau) = arrow(r) times arrow(F)$ and multi-body $a = R alpha$ coupling.
    - *Section 5 (Pages 10–13): Rolling Without Slipping, Rotational Work-Power & Angular Momentum* — Ramp race shape factors, slipping-to-rolling transitions, and pivot collisions.
    - *Section 6 (Pages 14–20): Top 7 Score Killers & 4 AP-Style FRQs with Rubrics* — Timed exam workspaces paired with official-style point-by-point grading rubrics.
  ]
)

#v(12pt)

#callout(
  [How to Use This Vault Effectively],
  [
    Every translational law has an exact rotational counterpart ($m arrow.r I$, $arrow(F) arrow.r arrow(tau)$, $arrow(p) arrow.r arrow(L)$), *except* that rotational inertia $I = integral r^2 \, d m$ depends on how mass is distributed relative to the chosen axis—and a fixed pivot can exert external force without exerting torque about itself! Always declare your pivot axis and positive rotation direction (CCW vs. CW) first, work in *SI metric units* ($"kg" dot "m"^2$, $"N" dot "m"$, $"rad/s"$), and treat optional US imperial notes ($"lbf" dot "ft"$, $"HP"$) strictly as intuition aids.
  ]
)

#v(1fr)
#align(center)[
  #text(size: 9pt, weight: "bold", fill: navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8pt, fill: slate-muted)[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: SECTION 1 — ROTATIONAL DYNAMICS DECISION MATRIX
// ============================================================================
#section-banner("1", "Rotational Dynamics vs. Energy vs. Angular Momentum Matrix", "Select the fastest, lowest-error governing law for rotating and rolling rigid bodies.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Step 1: Choose $sum tau = I alpha$ or Energy When...],
      [
        - *Use $sum tau = I alpha$ (plus $sum F = m a$):* When asked for angular acceleration $alpha$, linear acceleration $a$, rope tension $T$, or static friction $f_s$ on an incline.
        - *Use Rotational Energy ($K = 1/2 M v_"cm"^2 + 1/2 I_"cm" omega^2$):* When a rigid body rolls smoothly down a curved track or swings as a physical pendulum and you need speed $v$ or $omega$ at a given height.
      ]
    )
  ],
  [
    #callout(
      [Step 2: Choose Angular Momentum ($arrow(L)_i = arrow(L)_f$) When...],
      [
        Switch immediately to conservation of angular momentum about a reference point $O$ whenever:
        - A skater, turntable, or satellite changes its rotational inertia $I$ internally ($I_1 omega_1 = I_2 omega_2$).
        - A particle collides with a *pivoted rod* or *free rigid body* ($L_i = r_perp m v_0 = I_"sys" omega_f$).
      ]
    )
  ]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Translational-to-Rotational Master Translation Table]
#v(4pt)

#table(
  columns: (1.5fr, 2.0fr, 2.5fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Physical Concept],
  text(fill: white, weight: "bold")[Linear (Translational)],
  text(fill: white, weight: "bold")[Rotational Analogue (Radians Required!)],

  [*Kinematics*],
  [$x, quad v = (d x)/(d t), quad a = (d v)/(d t)$],
  [$theta, quad omega = (d theta)/(d t), quad alpha = (d omega)/(d t)$ *(with $s = R theta, v_t = R omega, a_t = R alpha$)*],

  [*Inertia*],
  [$m$ ($"kg"$)],
  [$I = sum m_i r_i^2 = integral r^2 \, d m$ ($"kg" dot "m"^2$)],

  [*Newton's 2nd Law*],
  [$sum arrow(F)_"ext" = m arrow(a)_"cm" = (d arrow(p))/(d t)$],
  [$sum arrow(tau)_"ext" = I arrow(alpha) = (d arrow(L))/(d t)$ *(with $arrow(tau) = arrow(r) times arrow(F)$)*],

  [*Kinetic Energy*],
  [$K_"trans" = 1/2 m v^2$],
  [$K_"rot" = 1/2 I omega^2$ *(total rolling: $K = K_"trans" + K_"rot"$)*],

  [*Work & Power*],
  [$W = integral arrow(F) dot d arrow(r), quad P = arrow(F) dot arrow(v)$],
  [$W_"rot" = integral_(theta_1)^(theta_2) tau \, d theta, quad P_"rot" = tau omega$],

  [*Momentum & Impulse*],
  [$arrow(p) = m arrow(v), quad arrow(J) = integral arrow(F) \, d t = Delta arrow(p)$],
  [$arrow(L) = arrow(r) times arrow(p) = I arrow(omega), quad arrow(J)_"ang" = integral arrow(tau) \, d t = Delta arrow(L)$]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Common Rigid-Body Rotational Inertias ($I_"cm"$)]
#v(4pt)

#table(
  columns: (2.0fr, 1.0fr, 2.0fr, 1.0fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { accent-blue } else { white },
  text(fill: white, weight: "bold")[Uniform Geometry (Axis thru CM)],
  text(fill: white, weight: "bold")[$I_"cm"$],
  text(fill: white, weight: "bold")[Uniform Geometry (Axis thru CM)],
  text(fill: white, weight: "bold")[$I_"cm"$],

  [Thin hoop / cylindrical shell (radius $R$)],
  [$M R^2$],
  [Thin rod (length $L$, axis perp. to center)],
  [$1/12 M L^2$],

  [Solid disk / solid cylinder (radius $R$)],
  [$1/2 M R^2$],
  [Thin rod (length $L$, axis thru one end)],
  [$1/3 M L^2$],

  [Solid sphere (radius $R$)],
  [$2/5 M R^2$],
  [Hollow spherical shell (radius $R$)],
  [$2/3 M R^2$]
)

#v(6pt)
#callout(
  [AP Grader Rule: Never Assume $T_1 = T_2$ Across a Massive Pulley],
  [
    When a pulley has non-negligible mass $M$ and radius $R$ ($I > 0$), the string tensions on opposite sides *cannot be equal* ($T_1 != T_2$), because a net torque $(T_2 - T_1) R = I alpha$ is required to angularly accelerate the pulley!
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 3: SECTION 2 — HIDDEN CLUE WORD-PROBLEM DECODER
// ============================================================================
#section-banner("2", "Hidden Clue Word-Problem Decoder", "Translate AP Physics C rotational qualifiers directly into kinematic and dynamic constraints.")
#text(size: 9pt, fill: slate-muted)[
AP Physics C rotation problems hide crucial constraints—such as whether static friction does work or whether linear momentum fails at a hinge—inside standard verbal cues.
]
#v(4pt)
#table(
columns: (1.7fr, 2.0fr, 2.3fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Exam Phrase / Keyword],
text(fill: white, weight: "bold")[Physical Meaning],
text(fill: white, weight: "bold")[Mathematical Translation],
["Pulley of mass $M$ and radius $R$" (no slipping)],
[Pulley has rotational inertia $I$; cord does not slip on rim],
[$T_1 != T_2$; $(T_2 - T_1) R = I alpha$ and $a = R alpha$],
["Light, frictionless pulley"\ or "ideal pulley"],
[Pulley has negligible rotational inertia ($I approx 0$)],
[$T_1 = T_2$ throughout the continuous cord],
["Rolls without slipping"\ on a stationary surface],
[Contact point is instantaneously at rest ($v_"contact" = 0$); static friction $f_s$ does zero work],
[$x_"cm" = R theta$, $v_"cm" = R omega$, $a_"cm" = R alpha$, and $Delta E_"mech" = 0$!],
["Slides with friction before pure rolling begins"],
[Kinetic friction $f_k = mu_k N$ slows $v_"cm"$ while spinning up $omega$ until $v_"cm" = R omega$],
[$a_"cm" = -mu_k g$, $alpha = (f_k R)/I_"cm"$; mechanical energy is lost during slipping],
["Rigid beam in static equilibrium"],
[Zero translational acceleration AND zero angular acceleration about any chosen pivot],
[$sum F_x = 0$, $sum F_y = 0$, and $sum tau_O = 0$ (pick pivot $O$ to eliminate unknown hinge forces!)],
["Pivoted / hinged rod struck by a particle"],
[Hinge exerts an impulsive external force during impact, but zero torque about the hinge itself],
[$arrow(p)$ is NOT conserved; conserve angular momentum $L_i = L_f$ about the hinge!],
["Free rod on frictionless ice struck off-center"],
[Zero external force AND zero external torque about the system CM],
[Conserve both linear momentum ($m v_0 = (m+M) v_"cm"$) AND angular momentum ($L_"cm, i" = L_"cm, f"$)!],
["Non-uniform rod" with density $lambda(x)$],
[Standard $1/12 M L^2$ and $1/3 M L^2$ formulas are invalid],
[Integrate $I = integral r^2 lambda(x) , d x$ directly from the specified axis],
["Axis shifted distance $d$ from center of mass"],
[New axis is parallel to the CM axis],
[Apply Parallel-Axis Theorem: $I = I_"cm" + M d^2$ (must start from $I_"cm"$, NEVER from an end!)],
["Point of contact as instantaneous pivot"],
[Rolling object rotates instantaneously about the bottom contact point $P$],
[$I_P = I_"cm" + M R^2$ and $K_"total" = 1/2 I_P omega^2$ (equals $1/2 M v_"cm"^2 + 1/2 I_"cm" omega^2$)]
)
#v(8pt)
#callout(
[Units Sanity Check: Metric (SI) vs. Imperial Intuition],
[
    In AP Physics C, rotational inertia is measured in $"kg" dot "m"^2$, torque in $"N" dot "m"$, angular velocity in $"rad/s"$, and angular momentum in $"kg" dot "m"^2 / "s"$ (or $"J" dot "s"$). In US Customary engineering, torque is measured in $"lbf" dot "ft"$ ($1 "lbf" dot "ft" approx 1.356 "N" dot "m"$), and horsepower relates to torque and RPM via $"HP" = (tau_("lbf" dot "ft") dot "RPM") / 5252$. Always convert RPM to $"rad/s"$ ($omega = 2 pi dot "RPM" \/ 60$) before using $K = 1/2 I omega^2$ or $P = tau omega$.

]
)
#pagebreak()
// ============================================================================
// PAGE 4: WORKED TRANSLATION EXAMPLES (MASSIVE PULLEY & PIVOT COLLISION)
// ============================================================================
#section-banner("2B", "Worked Translation Examples", "Mastering the two signature Unit 5 setups: massive-pulley Atwood and hinged-rod impact.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Example 5.1: Atwood Machine with a Massive Cylindrical Pulley]
    #v(3pt)
    *Prompt:* Two blocks of masses $m_1 = 2.0 "kg"$ and $m_2 = 6.0 "kg"$ hang from a light, non-slipping cord wrapped around a uniform solid disk pulley of mass $M = 4.0 "kg"$ and radius $R = 0.20 "m"$ ($I = 1/2 M R^2$). The system is released from rest. Find the magnitude of the acceleration $a$ of the blocks and both tensions $T_1$ and $T_2$. Use $g = 10 "m/s"^2$.
    #v(4pt)
    *Solution:*
    1. *Write Newton's 2nd Law for each block (taking $m_2$ downward and $m_1$ upward as $+a$):*
       - Block 1 ($m_1$ accelerates up): $T_1 - m_1 g = m_1 a arrow.r T_1 = m_1(g + a)$
       - Block 2 ($m_2$ accelerates down): $m_2 g - T_2 = m_2 a arrow.r T_2 = m_2(g - a)$
    2. *Write Rotational 2nd Law for the pulley ($sum tau = I alpha$ with $alpha = a / R$):*
       $ (T_2 - T_1) R = (1/2 M R^2) (a / R) arrow.r T_2 - T_1 = 1/2 M a $
    3. *Substitute $T_1$ and $T_2$ into the pulley equation and solve for $a$:*
       $ m_2(g - a) - m_1(g + a) = 1/2 M a arrow.r (m_2 - m_1) g = (m_1 + m_2 + 1/2 M) a $
       $ a = ((6.0 - 2.0)(10)) / (2.0 + 6.0 + 1/2(4.0)) = (40) / (10.0) = boxed(4.0 "m/s"^2) $
    4. *Compute individual tensions (confirming $T_2 > T_1$):*
       $ T_1 = 2.0(10 + 4.0) = boxed(28 "N"), quad T_2 = 6.0(10 - 4.0) = boxed(36 "N") $
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Example 5.2: Clay Ball Embedding into a Hinged Uniform Rod]
    #v(3pt)
    *Prompt:* A uniform rod of mass $M = 3.0 "kg"$ and length $L = 1.0 "m"$ hangs vertically at rest from a frictionless horizontal pivot at its top end ($I_"rod" = 1/3 M L^2$). A clay ball of mass $m = 0.50 "kg"$ traveling horizontally at $v_0 = 8.0 "m/s"$ strikes and sticks to the bottom tip of the rod ($r = L$). Find the angular speed $omega_f$ of the rod-clay system immediately after impact.
    #v(4pt)
    *Solution:*
    1. *Identify conserved quantity:* Because the top hinge exerts an impulsive horizontal reaction force during impact, linear momentum is *not* conserved. About the hinge ($r = 0$), the hinge force has zero lever arm ($tau_"hinge" = 0$), so *angular momentum $L$ is conserved* ($L_i = L_f$).
    2. *Compute initial angular momentum of point particle clay about the pivot ($L_i = r_perp m v_0$):*
       $ L_i = L m v_0 = (1.0 "m")(0.50 "kg")(8.0 "m/s") = 4.0 "kg" dot "m"^2 / "s" $
    3. *Compute final rotational inertia $I_"sys"$ about the pivot and solve $L_i = I_"sys" omega_f$:*
       $ I_"sys" = 1/3 M L^2 + m L^2 = 1/3 (3.0)(1.0)^2 + (0.50)(1.0)^2 = 1.0 + 0.50 = 1.50 "kg" dot "m"^2 $
       $ omega_f = (L_i) / (I_"sys") = (4.0) / (1.50) = boxed(2.67 "rad/s") $
  ]
)

#v(6pt)
#callout(
  [Why $L_i = m v_0 L$ Even Though the Clay Moves in a Straight Line],
  [
    A particle moving in a straight line possesses angular momentum $L = r_perp m v$ about any reference point $O$ not lying on its line of motion, where $r_perp$ is the perpendicular distance from $O$ to the velocity line!
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 5: SECTION 3 — ROTATIONAL INERTIA CALCULUS (I = integral r^2 dm)
// ============================================================================
#section-banner("3", "Rotational Inertia Calculus: I = integral r^2 dm", "Deriving rotational inertia from first principles for continuous rods, rings, and disks.")

#text(size: 9pt)[
  Rotational inertia measures resistance to angular acceleration about a specific axis. For any continuous mass distribution, divide the body into differential mass elements $d m$ all located at perpendicular distance $r$ from the rotation axis:
]
#v(4pt)

#table(
  columns: (1.5fr, 2.2fr, 2.3fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Geometry Type],
  text(fill: white, weight: "bold")[Differential Mass Element $d m$],
  text(fill: white, weight: "bold")[Integral Setup],

  [*1D Thin Rod* (length $L$)],
  [$d m = lambda(x) , d x$ (where $lambda = M \/ L$ if uniform)],
  [$I = integral_(x_1)^(x_2) x^2 lambda(x) , d x$ ($r = x$ from pivot)],

  [*2D Flat Disk / Annulus* (radius $R$, thickness $t$)],
  [Concentric thin ring of radius $r$, width $d r$:\ $d A = 2 pi r , d r arrow.r d m = sigma (2 pi r , d r)$],
  [$I = integral_0^R r^2 sigma (2 pi r , d r) = 2 pi sigma integral_0^R r^3 , d r$],

  [*3D Cylinder / Sphere*],
  [Cylindrical shell ($d V = 2 pi r h , d r$) or thin disk slice ($d V = pi y^2 , d x$)],
  [Sum $d I$ of elementary shells or disks along the axis]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.3: Non-Uniform Rod Pivoted at One End]
    #v(3pt)
    *Prompt:* A thin rod of length $L$ lies along the $x$-axis from $x = 0$ to $x = L$. Its linear mass density varies as $lambda(x) = lambda_0 (x / L)$, where $lambda_0$ is a positive constant.
    - *(a)* Express the total mass $M$ of the rod in terms of $lambda_0$ and $L$.
    - *(b)* Derive the rotational inertia $I$ of the rod about a perpendicular axis passing through $x = 0$ in terms of $M$ and $L$.
    #v(4pt)
    *Solution:*
    1. *Integrate $M = integral_0^L lambda(x) , d x$:*
       $ M = integral_0^L lambda_0 (x / L) d x = (lambda_0 / L) [ x^2 / 2 ]_0^L = boxed(1/2 lambda_0 L) quad ("so " lambda_0 = (2 M) / L) $
    2. *Integrate $I = integral_0^L x^2 , d m = integral_0^L x^2 lambda(x) , d x$:*
       $ I = integral_0^L x^2 lambda_0 (x / L) d x = (lambda_0 / L) integral_0^L x^3 , d x = (lambda_0 / L) [ x^4 / 4 ]_0^L = 1/4 lambda_0 L^3 $
    3. *Substitute $lambda_0 = (2 M) / L$ to express $I$ strictly in terms of $M$ and $L$:*
       $ I = 1/4 ((2 M) / L) L^3 = boxed(1/2 M L^2) $
       *(Physical check: Since mass is concentrated near the far tip $x = L$, $I = 1/2 M L^2 > 1/3 M L^2$ of a uniform rod!)*
  ]
)

#v(6pt)
#callout(
  [Solid Disk Integral Derivation ($I = 1/2 M R^2$ in 3 Lines)],
  [
    For a uniform solid disk of mass $M$, radius $R$, and surface density $sigma = M \/ (pi R^2)$, slice into thin rings of area $d A = 2 pi r , d r$:
    $ I = integral_0^R r^2 (sigma dot 2 pi r , d r) = 2 pi sigma [ r^4 / 4 ]_0^R = 2 pi (M / (pi R^2)) (R^4 / 4) = boxed(1/2 M R^2) $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 6: PARALLEL-AXIS & PERPENDICULAR-AXIS THEOREMS
// ============================================================================
#section-banner("3B", "Parallel-Axis & Perpendicular-Axis Theorems", "Shifting rotation axes without re-integrating and avoiding the non-CM trap.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Parallel-Axis Theorem ($I = I_"cm" + M d^2$)],
      [
        Relates rotational inertia $I$ about *any* axis to $I_"cm"$ about a *parallel* axis passing through the center of mass:
        $ I = I_"cm" + M d^2 $
        - $d$ = perpendicular distance between the two parallel axes.
        - *Minimum Theorem:* $I$ is *always smallest* when the axis passes through the CM ($d = 0$).
      ]
    )
  ],
  [
    #callout(
      [Perpendicular-Axis Theorem (Planar Laminas Only)],
      [
        For a *flat 2D sheet* lying in the $x y$-plane, the rotational inertia about the perpendicular $z$-axis equals the sum of the two in-plane axes:
        $ I_z = I_x + I_y $
        - *Quick Disk/Ring Trick:* For a disk in the $x y$-plane, $I_z = 1/2 M R^2 = I_x + I_y = 2 I_"diameter" arrow.r I_"diameter" = 1/4 M R^2$!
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
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.4: Shifting Between Two Non-CM Axes (The Classic Trap)]
    #v(3pt)
    *Prompt:* A uniform thin rod of mass $M$ and length $L$ has rotational inertia $I_"end" = 1/3 M L^2$ about one end ($x = 0$). Find its rotational inertia $I_P$ about a pivot located at $x = L / 4$.
    #v(4pt)
    *Solution:*
    1. *NEVER shift directly from $x = 0$ to $x = L / 4$!* First identify $I_"cm"$ (at $x = L / 2$):
       $ I_"cm" = 1/12 M L^2 quad ("or " I_"cm" = I_"end" - M (L/2)^2 = 1/3 M L^2 - 1/4 M L^2 = 1/12 M L^2) $
    2. *Compute the distance $d$ from the Center of Mass ($x = L / 2$) to the new pivot ($x = L / 4$):*
       $ d = abs(L / 2 - L / 4) = L / 4 $
    3. *Apply $I_P = I_"cm" + M d^2$:*
       $ I_P = 1/12 M L^2 + M (L / 4)^2 = M L^2 (1/12 + 1/16) = M L^2 (4/48 + 3/48) = boxed(7/48 M L^2) $
  ]
)

#v(8pt)

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: navy, size: 10pt)[Composite Rigid-Body Rotational Inertia (Additivity & Cutouts)]
    #v(3pt)
    - *Composite Assemblies:* Rotational inertia is scalar and additive about a shared axis: $I_"total" = I_1 + I_2 + dots.c$ (e.g., a uniform rod of mass $M$, length $L$ pivoted at $x = 0$ with a point mass $m$ at $x = L$ has $I_"total" = 1/3 M L^2 + m L^2$).
- Cutout Holes: Subtract the hole's rotational inertia about the pivot axis using Parallel-Axis Theorem: $I_"net" = I_"full" - (I_"hole, cm" + m_"hole" d_"hole"^2)$.
]
)
#v(6pt)
#callout(
[AP Exam Trap: Shifting Directly Between Two Off-Center Axes],
[
Writing $I_P = I_"end" + M (L/4)^2$ is the #1 Parallel-Axis mistake on AP Physics C. The formula $I = I_"cm" + M d^2$ holds only when one of the two axes passes through the Center of Mass!
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 7: SECTION 4 — TORQUE VECTORS & 3D CROSS PRODUCTS
// ============================================================================
#section-banner("4", "Torque Vectors & 3D Cross Products", "Computing lever arms, vector cross products r x F, and sign conventions.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #callout(
      [Scalar Lever-Arm & Perpendicular Force Forms],
      [
        $ tau = r F sin phi = r_perp F = r F_perp $
        - $r_perp = r sin phi$ = perpendicular distance from pivot to line of action of $arrow(F)$ (*lever arm*).
        - $F_perp = F sin phi$ = tangential component of $arrow(F)$ perpendicular to $arrow(r)$.
        - Standard sign convention: *CCW = $+tau$*, *CW = $-tau$*.
      ]
    )
  ],
  [
    #callout(
      [3D Vector Cross Product ($arrow(tau) = arrow(r) times arrow(F)$)],
      [
        For position $arrow(r) = x hat(i) + y hat(j) + z hat(k)$ from the pivot and force $arrow(F) = F_x hat(i) + F_y hat(j) + F_z hat(k)$:
        $ arrow(tau) = (y F_z - z F_y) hat(i) + (z F_x - x F_z) hat(j) + (x F_y - y F_x) hat(k) $
        - In the $x y$-plane ($z = 0, F_z = 0$): $tau_z = x F_y - y F_x$.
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
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.5: 3D Vector Torque About an Off-Origin Pivot]
    #v(3pt)
    *Prompt:* A force $arrow(F) = (4.0 hat(i) - 3.0 hat(j) + 2.0 hat(k)) "N"$ acts on a rigid bracket at point $P = (2.0, 5.0, 1.0) "m"$. Calculate the torque vector $arrow(tau)$ exerted by $arrow(F)$ about a pivot located at $O = (1.0, 2.0, 1.0) "m"$.
    #v(4pt)
    *Solution:*
    1. *Construct the position vector $arrow(r) = arrow(r)_P - arrow(r)_O$ pointing FROM the pivot $O$ TO the force point $P$:*
       $ arrow(r) = (2.0 - 1.0) hat(i) + (5.0 - 2.0) hat(j) + (1.0 - 1.0) hat(k) = (1.0 hat(i) + 3.0 hat(j) + 0 hat(k)) "m" $
    2. *Evaluate the determinant cross product $arrow(tau) = arrow(r) times arrow(F)$:*
       - $\hat(i)$-component: $(3.0)(2.0) - (0)(-3.0) = +6.0 "N" dot "m"$
       - $\hat(j)$-component: $(0)(4.0) - (1.0)(2.0) = -2.0 "N" dot "m"$
       - $\hat(k)$-component: $(1.0)(-3.0) - (3.0)(4.0) = -3.0 - 12.0 = -15.0 "N" dot "m"$
       $ arrow(tau) = boxed((6.0 hat(i) - 2.0 hat(j) - 15.0 hat(k)) "N" dot "m") $
  ]
)

#v(6pt)
#callout(
  [Critical Cross-Product Rule: Always Define $arrow(r) = arrow(r)_"force" - arrow(r)_"pivot"$],
  [
    Reversing the order to $arrow(F) times arrow(r)$ or pointing $arrow(r)$ from the force back to the pivot flips the sign of every component! Always place the tail of $arrow(r)$ at the pivot and its tip at the point of force application.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 8: SECTION 4B — STATIC EQUILIBRIUM OF RIGID BODIES
// ============================================================================
#section-banner("4B", "Static Equilibrium of Rigid Bodies", "Strategic pivot selection to eliminate unknown hinge reactions in beams and ladders.")

#text(size: 9pt)[
  A rigid body remains in complete static equilibrium if and only if both net external force and net external torque about *every* reference point vanish simultaneously:
]
#v(4pt)

#callout(
  [The Three Planar Static Equilibrium Equations],
  [
    $ sum F_x = 0, quad sum F_y = 0, quad sum tau_O = 0 $
    - *Pivot Strategy:* Place your torque pivot $O$ directly at the hinge or wall contact where *two unknown reaction forces ($H_x, H_y$) intersect*. Their lever arms become zero, isolating a single unknown tension or normal force immediately!
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.6: Uniform Strut Supported by a Horizontal Cable & Wall Hinge]
    #v(3pt)
    *Prompt:* A uniform beam of mass $M = 20 "kg"$ and length $L = 4.0 "m"$ is attached to a vertical wall by a frictionless hinge at its lower end and held at an angle $theta = 53^degree$ above the horizontal ($sin 53^degree = 0.80, cos 53^degree = 0.60$) by a horizontal cable attached to its upper tip. A $10 "kg"$ sign hangs from the upper tip. Find the cable tension $T$ and the hinge force components $H_x, H_y$. Use $g = 10 "m/s"^2$.
    #v(4pt)
    *Solution:*
    1. *Choose the wall hinge as pivot $O$ (eliminating $H_x$ and $H_y$) and set $sum tau_O = 0$:*
       - Beam weight ($M g = 200 "N"$) acts at $L / 2$: CW torque $= -(200)(L / 2) cos 53^degree = -100 L (0.60) = -60 L$.
       - Sign weight ($m g = 100 "N"$) acts at $L$: CW torque $= -(100)(L) cos 53^degree = -60 L$.
       - Horizontal cable tension $T$ acts at $L$: CCW torque $= +T (L sin 53^degree) = +0.80 T L$.
       $ 0.80 T L - 60 L - 60 L = 0 arrow.r 0.80 T = 120 arrow.r T = boxed(150 "N") $
    2. *Apply $sum F_x = 0$ and $sum F_y = 0$ to find the hinge reaction forces:*
       $ sum F_x = H_x - T = 0 arrow.r H_x = boxed(150 "N" " (away from wall)"}) $
       $ sum F_y = H_y - M g - m g = 0 arrow.r H_y = 200 + 100 = boxed(300 "N" " (upward)"}) $
  ]
)

#v(6pt)
#callout(
  [Hinge Force Direction Trap],
  [
    Never assume a wall hinge pushes strictly along the axis of the beam! Unless a two-force member has *zero* weight and *no* intermediate loads, $H_y / H_x != tan theta$ (notice above $300 / 150 = 2.0 != tan 53^degree = 1.33$). Always solve for $H_x$ and $H_y$ independently from $sum F_x = 0$ and $sum F_y = 0$.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 9: SECTION 5 — ROLLING WITHOUT SLIPPING (DYNAMICS & RAMP RACES)
// ============================================================================
#section-banner("5", "Rolling Without Slipping: Dynamics & Ramp Races", "Coupling translation and rotation via static friction and shape factor c = I_cm / (MR^2).")

#text(size: 9pt)[
  When a symmetric round body of mass $M$, radius $R$, and rotational inertia $I_"cm" = c M R^2$ rolls without slipping down an incline of angle $theta$, static friction $f_s$ points *up the ramp* to provide the angular acceleration $alpha = a_"cm" / R$:
]
#v(4pt)

#callout(
  [Universal Incline Rolling Equations (Valid for Any Shape Factor $c = I_"cm" \/ (M R^2)$)],
  [
    1. *Translational 2nd Law (down ramp):* $M g sin theta - f_s = M a_"cm"$
    2. *Rotational 2nd Law (about CM):* $f_s R = I_"cm" alpha = (c M R^2)(a_"cm" / R) arrow.r f_s = c M a_"cm"$
    3. *Exact Acceleration & Static Friction:*
       $ a_"cm" = (g sin theta) / (1 + c), quad f_s = (c M g sin theta) / (1 + c), quad mu_(s, "min") = (c tan theta) / (1 + c) $
  ]
)

#v(8pt)

#table(
  columns: (1.7fr, 1.0fr, 1.6fr, 1.7fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Rolling Object],
  text(fill: white, weight: "bold")[Shape $c$],
  text(fill: white, weight: "bold")[Ramp Acceleration $a_"cm"$],
  text(fill: white, weight: "bold")[Bottom Speed ($v_"cm"$)],

  [*Frictionless Sliding Block*],
  [$c = 0$],
  [$g sin theta$ *(1st place)*],
  [$sqrt(2 g h)$],

  [*Solid Sphere* ($2/5 M R^2$)],
  [$c = 2/5$],
  [$(5/7) g sin theta$ *(2nd place)*],
  [$sqrt((10/7) g h)$],

  [*Solid Cylinder / Disk* ($1/2 M R^2$)],
  [$c = 1/2$],
  [$(2/3) g sin theta$ *(3rd place)*],
  [$sqrt((4/3) g h)$],

  [*Hollow Sphere* ($2/3 M R^2$)],
  [$c = 2/3$],
  [$(3/5) g sin theta$ *(4th place)*],
  [$sqrt((6/5) g h)$],

  [*Thin Hoop / Ring* ($M R^2$)],
  [$c = 1$],
  [$(1/2) g sin theta$ *(last place)*],
  [$sqrt(g h)$]
)

#v(8pt)

#callout(
  [Crucial Direction Rule: Static Friction on a Driven Wheel vs. Passive Rolling],
  [
    - *Passive rolling down a ramp (or pulled by an axle string):* Gravity/axle tries to slide the bottom contact point *down* the ramp, so static friction $f_s$ points *up* the ramp (opposing linear acceleration).
    - *Motor-driven wheel accelerating forward on flat ground:* Torque spins the bottom tire tread *backward*, so static friction $f_s$ points *forward*—it is the external force that propels the vehicle!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 10: SECTION 5B — SLIPPING-TO-ROLLING TRANSITION & ROTATIONAL WORK
// ============================================================================
#section-banner("5B", "Slipping-to-Rolling Transitions & Rotational Work", "Analyzing bowling balls sliding with kinetic friction before achieving v_cm = R omega.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.7: Bowling Ball Launched with Pure Translation ($omega_0 = 0$)]
    #v(3pt)
    *Prompt:* A uniform solid sphere of mass $M$, radius $R$, and $I_"cm" = 2/5 M R^2$ is thrown horizontally onto a rough level lane ($mu_k$) with initial translational speed $v_0$ and zero spin ($omega_0 = 0$). Derive:
    - *(a)* The time $t_1$ required for pure rolling without slipping ($v_"cm" = R omega$) to begin.
    - *(b)* The final steady rolling speed $v_f$ and the fraction of initial kinetic energy dissipated by friction.
    #v(4pt)
    *Solution:*
    1. *Write linear and angular accelerations during the slipping phase ($f_k = mu_k M g$ backward):*
       - Linear deceleration: $a_"cm" = -f_k / M = -mu_k g arrow.r v_"cm"(t) = v_0 - mu_k g t$
       - Angular spin-up ($tau = f_k R$): $alpha = (f_k R) / (2/5 M R^2) = (5 mu_k g) / (2 R) arrow.r omega(t) = ((5 mu_k g) / (2 R)) t$
    2. *Set $v_"cm"(t_1) = R omega(t_1)$ to find transition time $t_1$:*
$ v_0 - mu_k g t_1 = R ((5 mu_k g) / (2 R)) t_1 = 5/2 mu_k g t_1 arrow.r 7/2 mu_k g t_1 = v_0 arrow.r t_1 = boxed((2 v_0) / (7 mu_k g)) $
3. Substitute $t_1$ back into $v_"cm"(t_1)$ to get $v_f$:
$ v_f = v_0 - mu_k g ((2 v_0) / (7 mu_k g)) = boxed(5/7 v_0) $
4. Compare initial vs. final total kinetic energy ($K_f = 1/2 M v_f^2 + 1/2 (2/5 M R^2)(v_f / R)^2 = 7/10 M v_f^2$):
       $ K_f = 7/10 M (5/7 v_0)^2 = 5/14 M v_0^2 = 5/7 (1/2 M v_0^2) = 5/7 K_i arrow.r "Fraction Lost" = boxed(2/7 approx 28.6%) $
]
)
#v(8pt)
#callout(
[Instantaneous Angular Momentum Shortcut for Example 5.7!],
[
About any fixed point $P$ on the floor surface, the line of action of kinetic friction $f_k$ passes directly through $P$ ($tau_P = 0$)! Therefore, angular momentum about the floor line $P$ is conserved throughout slipping:
$ L_(P, i) = L_(P, f) arrow.r M v_0 R = I_"cm" omega_f + M v_f R = (2/5 M R^2)(v_f / R) + M v_f R = 7/5 M v_f R arrow.r v_f = 5/7 v_0 $
]
)
#pagebreak()
// ============================================================================
// ============================================================================
// PAGE 11: SECTION 5C — ANGULAR MOMENTUM OF PARTICLES & RIGID BODIES
// ============================================================================
#section-banner("5C", "Angular Momentum & Rotational Impulse", "Unifying point-particle L = r x p and rigid-body L = I omega about fixed or moving axes.")

#table(
  columns: (1.6fr, 2.2fr, 2.2fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[System Type],
  text(fill: white, weight: "bold")[Angular Momentum Formula],
  text(fill: white, weight: "bold")[Direction & Key Notes],

  [*Point Particle* ($m, arrow(v)$) relative to origin $O$],
  [$arrow(L) = arrow(r) times arrow(p) = m (arrow(r) times arrow(v))$\ Magnitude: $L = r m v sin phi = r_perp m v$],
  [Right-hand rule ($arrow(r) times arrow(v)$). Constant along a straight line if no net force acts!],

  [*Rigid Body* rotating about fixed symmetry axis],
  [$arrow(L) = I arrow(omega)$],
  [Parallel to angular velocity vector $arrow(omega)$.],

  [*Translating + Rotating Rigid Body* (about origin $O$)],
  [$arrow(L)_O = arrow(r)_"cm" times (M arrow(v)_"cm") + I_"cm" arrow(omega)$],
  [Orbital angular momentum of CM plus spin angular momentum about CM.],

  [*Rotational Impulse-Momentum Theorem*],
  [$arrow(J)_"ang" = integral_(t_1)^(t_2) arrow(tau)_"ext"(t) , d t = Delta arrow(L) = I_f arrow(omega)_f - I_i arrow(omega)_i$],
  [When $sum arrow(tau)_"ext" = 0$, $I_i omega_i = I_f omega_f$, while $K_"rot" = L^2 \/ (2 I)$ changes if $I$ changes!]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.8: Changing Rotational Inertia & Kinetic Energy ($K = L^2 \/ 2I$)]
    #v(3pt)
    *Prompt:* A student sits on a frictionless turntable holding two weights. Initially, the system has rotational inertia $I_i = 6.0 "kg" dot "m"^2$ and rotates at $omega_i = 2.0 "rad/s"$. The student pulls the weights inward, reducing rotational inertia to $I_f = 2.0 "kg" dot "m"^2$.
    - *(a)* Find the final angular speed $omega_f$.
    - *(b)* Calculate the work $W_"internal"$ done by the student's muscles while pulling the weights inward.
    #v(4pt)
    *Solution:*
    1. *Conserve angular momentum ($sum tau_"ext, z" = 0$):*
       $ I_i omega_i = I_f omega_f arrow.r (6.0)(2.0) = (2.0) omega_f arrow.r omega_f = boxed(6.0 "rad/s") $
    2. *Apply Work-Kinetic Energy Theorem ($W_"internal" = K_f - K_i$):*
       $ K_i = 1/2 (6.0)(2.0)^2 = 12 "J", quad K_f = 1/2 (2.0)(6.0)^2 = 36 "J" $
       $ W_"internal" = 36 "J" - 12 "J" = boxed(+24 "J") quad ("positive work done pulling inward against centrifugal tendency!") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 12: WORKED EXAMPLE 5.9 — FREE ROD STRUCK OFF-CENTER ON FRICTIONLESS ICE
// ============================================================================
#section-banner("5D", "Unconstrained Rotational Collisions (Free Rod Impact)", "Conserving BOTH linear momentum and angular momentum when no pivot constrains the body.")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.9: Puck Sticking to the End of a Free Rod on Frictionless Ice]
    #v(3pt)
    *Prompt:* A uniform rod of mass $M = 2.0 "kg"$ and length $L = 1.2 "m"$ ($I_"rod, cm" = 1/12 M L^2$) lies at rest on a frictionless horizontal ice sheet. A puck of mass $m = 1.0 "kg"$ slides perpendicular to the rod at $v_0 = 6.0 "m/s"$ and strikes and sticks to one end of the rod ($x = L / 2$ from the rod's center). Find:
    - *(a)* The translational speed $v_"cm"$ of the combined system's center of mass after impact.
    - *(b)* The position $y_"cm"$ of the combined system's center of mass measured from the rod's geometric midpoint.
    - *(c)* The angular speed $omega_f$ of the combined system about its new center of mass.
    #v(4pt)
    *Solution:*
    1. *(a) Conserve linear momentum ($sum F_"ext" = 0$ because there is NO pivot!):*
       $ m v_0 = (m + M) v_"cm" arrow.r v_"cm" = ((1.0)(6.0)) / (1.0 + 2.0) = boxed(2.0 "m/s") $
    2. *(b) Locate the combined system's Center of Mass relative to the rod's center ($y = 0$):*
       $ y_"cm" = (M(0) + m(L/2)) / (M + m) = ((1.0)(0.60 "m")) / (3.0) = boxed(0.20 "m") quad ("toward the puck end") $
    3. *(c) Conserve angular momentum about the system's CM ($L_"cm, i" = L_"cm, f"$):*
       - Lever arm of incoming puck relative to system CM: $r_perp = L/2 - y_"cm" = 0.60 - 0.20 = 0.40 "m"$.
       - Initial angular momentum about system CM: $L_"cm, i" = m v_0 r_perp = (1.0)(6.0)(0.40) = 2.40 "kg" dot "m"^2 / "s"$.
       - Final rotational inertia $I_"sys, cm"$ about the combined CM (using Parallel-Axis Theorem on the rod!):
         $ I_"sys, cm" = (1/12 M L^2 + M y_"cm"^2) + m (L/2 - y_"cm")^2 $
         $ I_"sys, cm" = (1/12 (2.0)(1.2)^2 + (2.0)(0.20)^2) + (1.0)(0.40)^2 = (0.24 + 0.08) + 0.16 = 0.48 "kg" dot "m"^2 $
       - Solve for $omega_f$:
         $ omega_f = (L_"cm, i") / (I_"sys, cm") = (2.40) / (0.48) = boxed(5.0 "rad/s") $
  ]
)

#v(6pt)
#callout(
  [AP Exam Shortcut for Free-Body Collisions],
  [
    You may conserve angular momentum about *any fixed point in space* (such as the initial location of the rod's midpoint), not just the moving CM! About the rod's initial midpoint, $L_i = m v_0 (L/2) = 3.60$ and $L_f = (M + m) v_"cm" y_"cm" + I_"sys, cm" omega_f = (3.0)(2.0)(0.20) + 0.48 omega_f = 1.20 + 0.48 omega_f$, giving the exact same $omega_f = 2.40 \/ 0.48 = 5.0 "rad/s"$!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 13: ROTATIONAL KINEMATICS CALCULUS & WORK-POWER SUMMARY
// ============================================================================
#section-banner("5E", "Variable-Torque Calculus & Rotational Work-Power", "Integrating alpha(t), alpha(theta), and rotational work W_rot = integral tau d theta.")

#table(
  columns: (1.6fr, 2.2fr, 2.2fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Calculus Relation],
  text(fill: white, weight: "bold")[Integral / Differential Form],
  text(fill: white, weight: "bold")[Graphical & Exam Interpretation],

  [*Angular Acceleration*],
  [$alpha(t) = (d omega)/(d t) = (d^2 theta)/(d t^2), quad alpha(theta) = omega (d omega)/(d theta)$],
  [Use $omega , d omega = alpha(theta) , d theta$ when torque depends on angle $theta$ (e.g., swinging rod!).],

  [*Angular Displacement & Speed*],
  [$Delta theta = integral_(t_1)^(t_2) omega(t) , d t, quad Delta omega = integral_(t_1)^(t_2) alpha(t) , d t$],
  [Signed area under $omega$-$t$ is $Delta theta$ (in radians); signed area under $alpha$-$t$ is $Delta omega$.],

  [*Rotational Work & Energy*],
  [$W_"rot" = integral_(theta_1)^(theta_2) tau(theta) , d theta = Delta K_"rot" = 1/2 I omega_f^2 - 1/2 I omega_i^2$],
  [Signed area under $tau$-$theta$ graph equals change in rotational kinetic energy.],

  [*Rotational Power*],
  [$P_"rot" = (d W_"rot")/(d t) = tau omega$],
  [Always convert $omega$ to $"rad/s"$ before computing watts!]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.10: Swinging Rod Released from Horizontal ($alpha(theta)$ & Bottom Speed)]
    #v(3pt)
    *Prompt:* A uniform thin rod of mass $M$ and length $L$ is pivoted at one end ($I = 1/3 M L^2$) and released from rest in a horizontal position ($theta = 0$). Find:
    - *(a)* Its angular acceleration $alpha(theta)$ when it has swung through angle $theta$ below the horizontal.
    - *(b)* Its angular speed $omega_"bottom"$ and the hinge force $H_y$ when it passes through the vertical ($theta = pi / 2$).
    #v(4pt)
    *Solution:*
    1. *(a) Apply $sum tau = I alpha$ at angle $theta$ below horizontal (gravity acts at $L/2$ with lever arm $(L/2) cos theta$):*
       $ M g (L / 2) cos theta = (1/3 M L^2) alpha(theta) arrow.r alpha(theta) = boxed((3 g cos theta) / (2 L)) $
       *(Note: At release $theta = 0$, the far tip's downward linear acceleration is $a_"tip" = L alpha(0) = 1.5 g > g$!)*
    2. *(b) Conserve mechanical energy from horizontal ($y_"cm" = 0$) to vertical ($y_"cm" = -L/2$):*
       $ M g (L / 2) = 1/2 I omega_"bottom"^2 = 1/2 (1/3 M L^2) omega_"bottom"^2 arrow.r omega_"bottom" = boxed(sqrt((3 g) / L)) $
       At the bottom, the CM moves in a circle of radius $r_"cm" = L/2$, so $sum F_y = H_y - M g = M omega_"bottom"^2 (L / 2)$:
       $ H_y = M g + M ((3 g) / L) (L / 2) = boxed(5/2 M g) $
  ]
)

#pagebreak()
// ============================================================================
// PAGE 12: WORKED EXAMPLE 5.9 — FREE ROD STRUCK OFF-CENTER ON FRICTIONLESS ICE
// ============================================================================
#section-banner("5D", "Unconstrained Rotational Collisions (Free Rod Impact)", "Conserving BOTH linear momentum and angular momentum when no pivot constrains the body.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.9: Puck Sticking to the End of a Free Rod on Frictionless Ice]
#v(3pt)
Prompt: A uniform rod of mass $M = 2.0 "kg"$ and length $L = 1.2 "m"$ ($I_"rod, cm" = 1/12 M L^2$) lies at rest on a frictionless horizontal ice sheet. A puck of mass $m = 1.0 "kg"$ slides perpendicular to the rod at $v_0 = 6.0 "m/s"$ and strikes and sticks to one end of the rod ($x = L / 2$ from the rod's center). Find:
- (a) The translational speed $v_"cm"$ of the combined system's center of mass after impact.
- (b) The position $y_"cm"$ of the combined system's center of mass measured from the rod's geometric midpoint.
- (c) The angular speed $omega_f$ of the combined system about its new center of mass.
#v(4pt)
Solution:
1. (a) Conserve linear momentum ($sum F_"ext" = 0$ because there is NO pivot!):
$ m v_0 = (m + M) v_"cm" arrow.r v_"cm" = ((1.0)(6.0)) / (1.0 + 2.0) = boxed(2.0 "m/s") $
2. (b) Locate the combined system's Center of Mass relative to the rod's center ($y = 0$):
       $ y_"cm" = (M(0) + m(L/2)) / (M + m) = ((1.0)(0.60 "m")) / (3.0) = boxed(0.20 "m") quad ("toward the puck end") $
3. (c) Conserve angular momentum about the system's CM ($L_"cm, i" = L_"cm, f"$):
- Lever arm of incoming puck relative to system CM: $r_perp = L/2 - y_"cm" = 0.60 - 0.20 = 0.40 "m"$.
- Initial angular momentum about system CM: $L_"cm, i" = m v_0 r_perp = (1.0)(6.0)(0.40) = 2.40 "kg" dot "m"^2 / "s"$.
- Final rotational inertia $I_"sys, cm"$ about the combined CM (using Parallel-Axis Theorem on the rod!):
$ I_"sys, cm" = (1/12 M L^2 + M y_"cm"^2) + m (L/2 - y_"cm")^2 $
$ I_"sys, cm" = (1/12 (2.0)(1.2)^2 + (2.0)(0.20)^2) + (1.0)(0.40)^2 = (0.24 + 0.08) + 0.16 = 0.48 "kg" dot "m"^2 $
- Solve for $omega_f$:
$ omega_f = (L_"cm, i") / (I_"sys, cm") = (2.40) / (0.48) = boxed(5.0 "rad/s") $
]
)
#v(6pt)
#callout(
[AP Exam Shortcut for Free-Body Collisions],
[
You may conserve angular momentum about any fixed point in space (such as the initial location of the rod's midpoint), not just the moving CM! About the rod's initial midpoint, $L_i = m v_0 (L/2) = 3.60$ and $L_f = (M + m) v_"cm" y_"cm" + I_"sys, cm" omega_f = (3.0)(2.0)(0.20) + 0.48 omega_f = 1.20 + 0.48 omega_f$, giving the exact same $omega_f = 2.40 / 0.48 = 5.0 "rad/s"$!
]
)
#pagebreak()
// ============================================================================
// PAGE 13: ROTATIONAL KINEMATICS CALCULUS & WORK-POWER SUMMARY
// ============================================================================
#section-banner("5E", "Variable-Torque Calculus & Rotational Work-Power", "Integrating alpha(t), alpha(theta), and rotational work W_rot = integral tau d theta.")
#table(
columns: (1.6fr, 2.2fr, 2.2fr),
inset: 7pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Calculus Relation],
text(fill: white, weight: "bold")[Integral / Differential Form],
text(fill: white, weight: "bold")[Graphical & Exam Interpretation],
[Angular Acceleration],
[$alpha(t) = (d omega)/(d t) = (d^2 theta)/(d t^2), quad alpha(theta) = omega (d omega)/(d theta)$],
[Use $omega , d omega = alpha(theta) , d theta$ when torque depends on angle $theta$ (e.g., swinging rod!).],
[Angular Displacement & Speed],
  [$Delta theta = integral_(t_1)^(t_2) omega(t) , d t, quad Delta omega = integral_(t_1)^(t_2) alpha(t) , d t$],
[Signed area under $omega$-$t$ is $Delta theta$ (in radians); signed area under $alpha$-$t$ is $Delta omega$.],
[Rotational Work & Energy],
[$W_"rot" = integral_(theta_1)^(theta_2) tau(theta) , d theta = Delta K_"rot" = 1/2 I omega_f^2 - 1/2 I omega_i^2$],
[Signed area under $tau$-$theta$ graph equals change in rotational kinetic energy.],
[Rotational Power],
[$P_"rot" = (d W_"rot")/(d t) = tau omega$],
[Always convert $omega$ to $"rad/s"$ before computing watts!]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 9pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10pt)[Worked Example 5.10: Swinging Rod Released from Horizontal ($alpha(theta)$ & Bottom Speed)]
#v(3pt)
Prompt: A uniform thin rod of mass $M$ and length $L$ is pivoted at one end ($I = 1/3 M L^2$) and released from rest in a horizontal position ($theta = 0$). Find:
- (a) Its angular acceleration $alpha(theta)$ when it has swung through angle $theta$ below the horizontal.
- (b) Its angular speed $omega_"bottom"$ and the hinge force $H_y$ when it passes through the vertical ($theta = pi / 2$).
#v(4pt)
Solution:
    1. *(a) Apply $sum tau = I alpha$ at angle $theta$ below horizontal (gravity acts at $L/2$ with lever arm $(L/2) cos theta$):*
$ M g (L / 2) cos theta = (1/3 M L^2) alpha(theta) arrow.r alpha(theta) = boxed((3 g cos theta) / (2 L)) $
(Note: At release $theta = 0$, the far tip's downward linear acceleration is $a_"tip" = L alpha(0) = 1.5 g > g$!)
2. (b) Conserve mechanical energy from horizontal ($y_"cm" = 0$) to vertical ($y_"cm" = -L/2$):
$ M g (L / 2) = 1/2 I omega_"bottom"^2 = 1/2 (1/3 M L^2) omega_"bottom"^2 arrow.r omega_"bottom" = boxed(sqrt((3 g) / L)) $
At the bottom, the CM moves in a circle of radius $r_"cm" = L/2$, so $sum F_y = H_y - M g = M omega_"bottom"^2 (L / 2)$:
$ H_y = M g + M ((3 g) / L) (L / 2) = boxed(5/2 M g) $
]
)
#pagebreak()
// ============================================================================
// PAGE 14: SECTION 6 — TOP 7 AP PHYSICS C ROTATIONAL SCORE KILLERS
// ============================================================================
#section-banner("6", "Top 7 Score Killers & Pre-Exam Diagnostic Checklist", "Eliminate the highest-frequency AP Physics C rotational traps before exam day.")

#table(
  columns: (0.4fr, 1.8fr, 2.2fr, 1.6fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[\#],
  text(fill: white, weight: "bold")[Common Student Trap],
  text(fill: white, weight: "bold")[Why It Fails on the AP Rubric],
  text(fill: white, weight: "bold")[Exact Fix],

  [*1*],
  [Setting $T_1 = T_2$ across a pulley with mass $M > 0$],
  [Equal tensions produce zero net torque ($(T_2 - T_1)R = 0$), leaving the massive pulley unable to rotate.],
  [Assign distinct $T_1 != T_2$ and write $(T_2 - T_1) R = I alpha$.],

  [*2*],
  [Shifting Parallel-Axis Theorem from a non-CM axis ($I = I_"end" + M d^2$)],
  [$I = I_"cm" + M d^2$ is valid *only* when one axis passes through the Center of Mass.],
  [Always convert back to $I_"cm"$ first, then shift by $M d^2$.],

  [*3*],
  [Conserving linear momentum $arrow(p)$ when a hinged rod is struck],
  [A fixed hinge exerts an impulsive reaction force during collision, so $sum arrow(F)_"ext" != 0$.],
  [Conserve *angular momentum* $L_i = L_f$ about the hinge instead.],

  [*4*],
  [Using $v_"cm" = R omega$ while an object is sliding/skidding],
  [No-slip coupling holds *only* when static friction prevents relative slip at contact.],
  [Treat $a_"cm"$ and $alpha$ independently until $v_"cm"(t) = R omega(t)$.],

  [*5*],
  [Forgetting $K_"rot" = 1/2 I_"cm" omega^2$ in rolling energy conservation],
  [Using $M g h = 1/2 M v^2$ ignores rotational kinetic energy and overestimates speed.],
  [Include both terms: $M g h = 1/2 M v_"cm"^2 + 1/2 I_"cm" omega^2$.],

  [*6*],
  [Assuming static friction $f_s$ does negative work on a rolling wheel],
  [In pure rolling, the instantaneous contact point has $v_"contact" = 0$, so $W_(f_s) = 0$.],
  [Conserve mechanical energy ($Delta E_"mech" = 0$) during pure rolling.],

  [*7*],
  [Plugging RPM or degrees directly into $K = 1/2 I omega^2$ or $s = R theta$],
  [Rotational kinematics and energy formulas require angles in *radians* and speed in *rad/s*.],
  [Convert via $omega = 2 pi dot "RPM" \/ 60$ and $theta_"rad" = theta_"deg" (pi \/ 180)$.]
)

#v(8pt)

#text(size: 10.5pt, weight: "bold", fill: navy)[Pre-Exam Diagnostic Readiness Checklist]
#v(4pt)

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    - $square$ I can integrate $I = integral r^2 \, d m$ for non-uniform rods ($d m = lambda(x) \, d x$) and solid disks ($d m = sigma dot 2 pi r \, d r$).
    - $square$ I can apply the Parallel-Axis Theorem ($I = I_"cm" + M d^2$) and Perpendicular-Axis Theorem ($I_z = I_x + I_y$) without errors.
    - $square$ I can compute 3D torque vectors via $arrow(tau) = arrow(r) times arrow(F)$ with $arrow(r) = arrow(r)_"force" - arrow(r)_"pivot"$.
    - $square$ I can solve static equilibrium problems by choosing a pivot $O$ that eliminates unknown hinge reaction forces.
    - $square$ I can couple $sum F = m a$ and $sum tau = I alpha$ via $a = R alpha$ for massive pulleys and rolling inclines.
    - $square$ I can distinguish between pivoted impacts ($L$ conserved only) and free-body impacts ($arrow(p)$ and $L$ both conserved).
  ]
)

#pagebreak()

// ============================================================================
// PAGE 15: TIMED AP-STYLE FRQ 1 (15 MINUTES • 15 POINTS)
// ============================================================================
#section-banner("6B", "Timed AP-Style Free-Response Practice (FRQ 1 of 4)", "Recommended Time: 15 Minutes • Total: 15 Points • Topic: Non-Uniform Rod & Swinging Dynamics")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *FRQ 1 Prompt:* A thin, non-uniform rod of length $L = 1.5 "m"$ lies along the $x$-axis from $x = 0$ to $x = L$ and is mounted to a frictionless horizontal pivot at $x = 0$. Its linear mass density varies according to $lambda(x) = lambda_0 (1 + (2 x) / L)$, where $lambda_0 = 0.80 "kg/m"$. Use $g = 10 "m/s"^2$.
    #v(4pt)
    - *(a)* *(3 pts)* Derive the total mass $M$ of the rod in terms of $lambda_0$ and $L$, and calculate its numerical value.
    - *(b)* *(4 pts)* Derive the rotational inertia $I$ of the rod about the pivot at $x = 0$ in terms of $M$ and $L$, and calculate its numerical value.
    - *(c)* *(4 pts)* Determine the distance $x_"cm"$ from the pivot ($x = 0$) to the rod's center of mass.
    - *(d)* *(4 pts)* The rod is held horizontally at rest and then released. Calculate the initial angular acceleration $alpha_0$ immediately after release, and calculate the angular speed $omega_"vert"$ when the rod passes through the vertical position.
  ]
)

#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 9pt)[Student Workspace — Show all calculus steps, limits of integration, and units:]
#v(4pt)
#block(
  width: 100%,
  height: 3.6in,
  stroke: 0.6pt + border-gray,
  radius: 4pt,
  fill: white,
  []
)

#pagebreak()

// ============================================================================
// PAGE 16: FRQ 1 OFFICIAL AP-STYLE SCORING RUBRIC
// ============================================================================
#section-banner("6B", "FRQ 1 Scoring Rubric & Model Solution", "15 Points Total • Check every calculus setup, limit, and energy conservation step.")

#table(
  columns: (0.5fr, 3.8fr, 1.7fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Model Derivation & Correct Physics],
  text(fill: white, weight: "bold")[Point Breakdown],

  [*(a)*],
  [
    Integrate $M = integral_0^L lambda(x) \, d x$:
    $ M = integral_0^L lambda_0 (1 + (2 x) / L) d x = lambda_0 [ x + x^2 / L ]_0^L = boxed(2 lambda_0 L) $
    Substitute $lambda_0 = 0.80 "kg/m"$ and $L = 1.5 "m"$: $ M = 2(0.80)(1.5) = boxed(2.40 "kg") $.
  ],
  [
    *+1 pt* Integral setup\
    *+1 pt* Algebraic $2 lambda_0 L$\
    *+1 pt* Numerical $2.40 "kg"$\
    *(3 pts total)*
  ],

  [*(b)*],
  [
    Integrate $I = integral_0^L x^2 lambda(x) \, d x$:
    $ I = integral_0^L x^2 lambda_0 (1 + (2 x) / L) d x = lambda_0 [ x^3 / 3 + (2 x^4)/(4 L) ]_0^L = lambda_0 L^3 (1/3 + 1/2) = 5/6 lambda_0 L^3 $
    Substitute $lambda_0 = M \/ (2 L)$: $ I = 5/6 (M / (2 L)) L^3 = boxed(5/12 M L^2) = 5/12 (2.40)(1.5)^2 = boxed(2.25 "kg" dot "m"^2) $.
  ],
  [
    *+1 pt* $integral x^2 \, d m$ setup\
    *+1 pt* Antiderivative\
    *+1 pt* Algebraic $5/12 M L^2$\
    *+1 pt* Numerical $2.25$\
    *(4 pts total)*
  ],

  [*(c)*],
  [
    Integrate $x_"cm" = 1/M integral_0^L x lambda(x) \, d x$:
    $ x_"cm" = 1 / (2 lambda_0 L) integral_0^L lambda_0 (x + (2 x^2)/L) d x = 1 / (2 L) [ x^2 / 2 + (2 x^3)/(3 L) ]_0^L = 7/12 L $
    Substitute $L = 1.5 "m"$: $ x_"cm" = 7/12 (1.5 "m") = boxed(0.875 "m") $.
  ],
  [
    *+2 pts* Integral setup & limits\
    *+1 pt* Algebraic $7/12 L$\
    *+1 pt* Numerical $0.875 "m"$\
    *(4 pts total)*
  ],

  [*(d)*],
  [
    *Initial angular acceleration ($theta = 0$):* Gravity acts at $x_"cm" = 0.875 "m"$:
    $ tau_0 = M g x_"cm" = I alpha_0 arrow.r alpha_0 = ((2.40)(10)(0.875)) / (2.25) = (21.0) / (2.25) = boxed(9.33 "rad/s"^2) $
    *Vertical angular speed ($Delta y_"cm" = -x_"cm"$):* Conserve mechanical energy:
    $ M g x_"cm" = 1/2 I omega_"vert"^2 arrow.r omega_"vert" = sqrt((2 M g x_"cm") / I) = sqrt((2(21.0)) / (2.25)) = sqrt(18.67) = boxed(4.32 "rad/s") $
  ],
  [
    *+2 pts* $alpha_0 = 9.33 "rad/s"^2$\
    *+2 pts* $omega_"vert" = 4.32 "rad/s"$\
    *(4 pts total)*
  ]
)

#v(6pt)
#callout(
  [Self-Score Tracker (FRQ 1)],
  [
    *My Score:* #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / *15* • *AP Benchmark:* 11–15 pts = 5 pace | 8–10 pts = 4 pace | $< 8$ pts = Review Pages 5 & 13.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 17: TIMED AP-STYLE FRQ 2 (15 MINUTES • 15 POINTS)
// ============================================================================
#section-banner("6C", "Timed AP-Style Free-Response Practice (FRQ 2 of 4)", "Recommended Time: 15 Minutes • Total: 15 Points • Topic: Rolling Cylinder & Hinged-Rod Collision")

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *FRQ 2 Prompt:* A uniform solid cylinder of mass $M_c = 4.0 "kg"$ and radius $R = 0.25 "m"$ ($I_"cm" = 1/2 M_c R^2$) is released from rest at vertical height $h = 1.8 "m"$ on a rough incline of angle $theta = 30^degree$ and rolls without slipping down to the bottom. Use $g = 10 "m/s"^2$.
    #v(4pt)
    - *(a)* *(4 pts)* Draw an extended free-body diagram of the cylinder on the incline (indicating exact points of force application) and derive the linear acceleration $a_"cm"$ of its center of mass.
    - *(b)* *(3 pts)* Calculate the minimum coefficient of static friction $mu_(s, "min")$ required to prevent slipping on the $30^degree$ incline.
    - *(c)* *(4 pts)* Calculate the translational speed $v_"cm"$ and angular speed $omega$ of the cylinder when it reaches the bottom of the ramp.
    - *(d)* *(4 pts)* Suppose the incline were completely frictionless ($mu_s = mu_k = 0$) and the cylinder slid down from rest from the same height $h = 1.8 "m"$. State whether its translational speed at the bottom would be *greater than*, *less than*, or *equal to* your answer in part (c), and justify quantitatively.
  ]
)

#v(8pt)
#text(weight: "bold", fill: slate-muted, size: 9pt)[Student Workspace — Show extended FBD, coupled equations, and energy steps:]
#v(4pt)
#block(
width: 100%,
height: 3.6in,
stroke: 0.6pt + border-gray,
radius: 4pt,
fill: white,
[]
)
#pagebreak()
// ============================================================================
// PAGE 18: FRQ 2 OFFICIAL AP-STYLE SCORING RUBRIC
// ============================================================================
#section-banner("6C", "FRQ 2 Scoring Rubric & Model Solution", "15 Points Total • Verify extended FBD vectors and no-slip coupling.")
#table(
columns: (0.5fr, 3.8fr, 1.7fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[Model Derivation & Correct Physics],
text(fill: white, weight: "bold")[Point Breakdown],
[(a)],
[
Extended FBD: Gravity $M_c g$ straight down at CM; normal force $N$ perpendicular to ramp through CM; static friction $f_s$ up the ramp tangent to the bottom contact point.
Coupled equations ($alpha = a_"cm" / R$):
$ M_c g sin theta - f_s = M_c a_"cm", quad f_s R = (1/2 M_c R^2)(a_"cm" / R) arrow.r f_s = 1/2 M_c a_"cm" $
$ M_c g sin 30^degree = 3/2 M_c a_"cm" arrow.r a_"cm" = 2/3 g sin 30^degree = 2/3 (10)(0.50) = boxed(3.33 "m/s"^2) $
],
[
+1 pt Extended FBD
+2 pts Coupled $F$ & $tau$ eqns
+1 pt $a_"cm" = 3.33 "m/s"^2$
(4 pts total)
],
[(b)],
[
From part (a), required static friction is $f_s = 1/2 M_c (2/3 g sin theta) = 1/3 M_c g sin theta$.
Set $f_s lt.eq.slant mu_s N = mu_s M_c g cos theta$:
$ mu_(s, "min") = (1/3 M_c g sin 30^degree) / (M_c g cos 30^degree) = 1/3 tan 30^degree = (1) / (3 sqrt(3)) = boxed(0.192) $
],
[
+1 pt $f_s = 1/3 M_c g sin theta$
+1 pt $N = M_c g cos theta$
+1 pt $mu_(s, "min") = 0.192$
(3 pts total)
],
[(c)],
[
Conserve mechanical energy ($M_c g h = 1/2 M_c v_"cm"^2 + 1/2 I_"cm" omega^2$ with $omega = v_"cm" / R$):
$ M_c g h = 1/2 M_c v_"cm"^2 + 1/4 M_c v_"cm"^2 = 3/4 M_c v_"cm"^2 $
$ v_"cm" = sqrt((4/3) g h) = sqrt((4/3)(10)(1.8)) = sqrt(24) = boxed(4.90 "m/s") $
$ omega = (v_"cm") / R = (4.90 "m/s") / (0.25 "m") = boxed(19.6 "rad/s") $
],
[
+2 pts Energy equation
+1 pt $v_"cm" = 4.90 "m/s"$
+1 pt $omega = 19.6 "rad/s"$
(4 pts total)
],
[(d)],
[
Correct selection: Greater than ($v_"slide" = 6.0 "m/s" > 4.90 "m/s"$).
Justification: On a frictionless incline, zero torque acts about the CM ($omega = 0$), so all gravitational potential energy converts into translational kinetic energy ($M_c g h = 1/2 M_c v_"slide"^2 arrow.r v_"slide" = sqrt(2(10)(1.8)) = 6.0 "m/s"$), whereas rolling diverts one-third of total energy into rotation.
],
[
+1 pt Selecting "Greater than"
+3 pts Energy comparison ($6.0 "m/s"$ vs. $4.90 "m/s"$)
(4 pts total)
]
)
#v(6pt)
#callout(
[Self-Score Tracker (FRQ 2)],
[
My Score: #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / 15 • AP Benchmark: 11–15 pts = 5 pace | 8–10 pts = 4 pace | $< 8$ pts = Review Page 9.
]
)
#pagebreak()
// ============================================================================
// PAGE 19: TIMED AP-STYLE FRQ 3 & FRQ 4 (PIVOT IMPACT & VARIABLE TORQUE)
// ============================================================================
#section-banner("6D", "Timed AP-Style Free-Response Practice (FRQs 3 & 4)", "Recommended Time: 15 Minutes Each • Topics: Ballistic Hinged Rod & Variable-Torque Wheel")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 8.5pt,
radius: 5pt,
[
FRQ 3 (15 pts — Hinged Rod Ballistic Swing): A uniform rod of mass $M = 3.0 "kg"$ and length $L = 1.0 "m"$ hangs vertically at rest from a frictionless pivot at its top end ($I_"rod" = 1/3 M L^2$). A bullet of mass $m = 0.050 "kg"$ traveling horizontally at $v_0 = 200 "m/s"$ strikes the rod at distance $d = 0.80 "m"$ below the pivot and emerges horizontally with speed $v_1 = 80 "m/s"$. Use $g = 10 "m/s"^2$.
- (a) (5 pts) Calculate the angular speed $omega_0$ of the rod immediately after the bullet passes through.
- (b) (4 pts) Determine the horizontal impulse $J_"pivot"$ exerted by the top pivot on the rod during the brief collision.
- (c) (4 pts) Calculate the maximum angle $theta_"max"$ from the vertical to which the rod swings after impact.
- (d) (2 pts) Calculate the kinetic energy lost during the bullet-rod collision.
]
)
#v(6pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 8.5pt,
radius: 5pt,
[
FRQ 4 (15 pts — Variable-Torque Flywheel & Braking): A solid flywheel of rotational inertia $I = 2.0 "kg" dot "m"^2$ starts from rest at $t = 0$ and is accelerated by a motor exerting a time-dependent torque $tau(t) = 12 - 3 t$ (in $"N" dot "m"$) for $0 lt.eq.slant t lt.eq.slant 4.0 "s"$.
- (a) (4 pts) Derive the angular velocity function $omega(t)$ for $0 lt.eq.slant t lt.eq.slant 4.0 "s"$ and evaluate $omega(4.0 "s")$.
- (b) (4 pts) Calculate the total angular displacement $delta theta$ (in radians) turned by the flywheel during the first $4.0 "s"$.
- (c) (4 pts) Calculate the instantaneous power $P(t)$ delivered by the motor at $t = 2.0 "s"$ and the total work $W_"rot"$ done over $0 lt.eq.slant t lt.eq.slant 4.0 "s"$.
- (d) (3 pts) At $t = 4.0 "s"$, the motor shuts off and a brake pad presses against the rim at radius $R = 0.50 "m"$ with normal force $N = 20 "N"$ ($mu_k = 0.40$). How many revolutions does the flywheel make while coming to rest?
]
)
#v(6pt)
#text(weight: "bold", fill: slate-muted, size: 9pt)[Condensed Exam Workspace (Use scratch paper for full timed simulation):]
#v(3pt)
#block(
width: 100%,
height: 2.1in,
stroke: 0.6pt + border-gray,
radius: 4pt,
fill: white,
[]
)
#pagebreak()
// ============================================================================
// PAGE 20: FRQ 3 & FRQ 4 CONDENSED SCORING RUBRICS & VAULT COMPLETION
// ============================================================================
#section-banner("6E", "FRQs 3 & 4 Official Scoring Rubrics", "30 Points Total (15 pts per FRQ) • Final Self-Assessment & Mastery Sign-Off.")
#table(
columns: (0.7fr, 3.7fr, 1.6fr),
inset: 6pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Item],
text(fill: white, weight: "bold")[Model Solution & Key Steps],
text(fill: white, weight: "bold")[Points],
[FRQ 3\ (a)–(b)],
[
Angular Momentum about Pivot: $m v_0 d = m v_1 d + I_"rod" omega_0$ where $I_"rod" = 1/3 (3.0)(1.0)^2 = 1.0 "kg" dot "m"^2$.
$(0.050)(200 - 80)(0.80) = (1.0) omega_0 arrow.r omega_0 = boxed(4.80 "rad/s")$.
Pivot Impulse ($J_"net, x" = Delta P_x$): Rod CM moves at $v_"cm" = (L/2) omega_0 = (0.50)(4.80) = 2.40 "m/s"$.
$J_"bullet on rod" = m(v_0 - v_1) = 0.050(120) = +6.0 "N" dot "s"$.
$J_"pivot" + 6.0 = M v_"cm" = (3.0)(2.40) = 7.2 "N" dot "s" arrow.r J_"pivot" = boxed(+1.20 "N" dot "s")$ (forward).
],
[
(a) 5 pts ($omega_0 = 4.80 "rad/s"$)
(b) 4 pts ($J_"pivot" = +1.20 "N" dot "s"$)
],
[FRQ 3\ (c)–(d)],
[
Max Swing Angle: Conserve post-impact mechanical energy ($1/2 I_"rod" omega_0^2 = M g (L/2)(1 - cos theta_"max")$):
$1/2 (1.0)(4.80)^2 = (3.0)(10)(0.50)(1 - cos theta_"max") arrow.r 11.52 = 15.0 (1 - cos theta_"max")$.
$1 - cos theta_"max" = 0.768 arrow.r cos theta_"max" = 0.232 arrow.r theta_"max" = boxed(76.6^degree)$.
Energy Lost: $Delta K = 1/2 (0.050)(200^2 - 80^2) - 11.52 = 840 - 11.52 = boxed(828.5 "J")$.
],
[
(c) 4 pts ($theta_"max" = 76.6^degree$)
(d) 2 pts ($828.5 "J"$)
],
[FRQ 4\ (a)–(b)],
[
Angular Velocity: $alpha(t) = tau(t) / I = 6 - 1.5 t$. Integrate from $0$ to $t$:
$omega(t) = integral_0^t (6 - 1.5 t') d t' = boxed(6 t - 0.75 t^2 "rad/s") arrow.r omega(4.0) = 24 - 12 = boxed(12.0 "rad/s")$.
Angular Displacement: $delta theta = integral_0^(4.0) (6 t - 0.75 t^2) d t = [ 3 t^2 - 0.25 t^3 ]_0^4 = 48 - 16 = boxed(32.0 "rad")$.
],
[
(a) 4 pts ($omega(4) = 12.0 "rad/s"$)
(b) 4 pts ($Delta theta = 32.0 "rad"$)
],
[FRQ 4\ (c)–(d)],
[
Power & Work: At $t = 2.0 "s"$, $tau(2) = 6.0 "N" dot "m"$ and $omega(2) = 9.0 "rad/s" arrow.r P(2) = (6.0)(9.0) = boxed(54.0 "W")$.
Total work: $W_"rot" = delta K_"rot" = 1/2 (2.0)(12.0)^2 = boxed(144 "J")$.
Braking Revolutions: Braking torque $tau_"brake" = f_k R = (mu_k N) R = (0.40)(20)(0.50) = 4.0 "N" dot "m"$.
$W_"brake" = -tau_"brake" delta theta_"stop" = -144 "J" arrow.r delta theta_"stop" = 144 / 4.0 = 36.0 "rad" = 36.0 / (2 pi) = boxed(5.73 "rev")$.
],
[
(c) 4 pts ($54 "W"$, $144 "J"$)
(d) 3 pts ($5.73 "rev"$)
]
)
#v(6pt)
#callout(
[Unit 5 Mastery Vault Complete!],
[
FRQ 3 Score: #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / 15 • FRQ 4 Score: #box(width: 28pt, stroke: (bottom: 0.75pt + navy)) / 15 • Combined Unit 5 FRQ Total: #box(width: 32pt, stroke: (bottom: 0.75pt + navy)) / 60 
You have completed all 20 pages of Unit 5: Torque & Rotational Dynamics. Proceed to Unit 6: Simple Harmonic Motion.
]
)