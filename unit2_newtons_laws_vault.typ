// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 2: NEWTON'S LAWS OF MOTION MASTERY VAULT
// Pages 1–5: Cover, Master Decision Matrix, Hidden Clue Decoder & Force Rules
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.7in, bottom: 0.7in, left: 0.7in, right: 0.7in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Unit 2 Mastery Vault* #h(1fr) *Newton's Laws of Motion*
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
  size: 10pt,
  fill: rgb("#1E293B")
)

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

#let callout(title, body, bg: accent-light, border: accent-blue, breakable: false) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3.5pt + border, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
    inset: 10pt,
    radius: (right: 4pt),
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
    text(fill: accent-blue, weight: "bold", size: 9pt)[AP PHYSICS C: MECHANICS • UNIT 2 VAULT]
  )
  #v(14pt)
  #text(size: 28pt, weight: "bold", fill: navy)[
    Newton's Laws of Motion:\
    The First-Principles Mastery Vault
  ]
  #v(8pt)
  #text(size: 12pt, fill: slate-muted)[
    Free-Body Diagrams, Coupled Systems, Velocity-Dependent Drag,\
    and Exam-Grade FRQ Execution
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
    #text(size: 12pt, weight: "bold", fill: navy)[What Is Inside This 21-Page Workbook]
    #v(6pt)
    - *Section 1 (Page 2): Master Free-Body Diagram & System Decision Matrix* — How to choose between single-body isolation and multi-body system shortcuts in under 15 seconds.
    - *Section 2 (Pages 3–5): Hidden Clue Word-Problem Decoder & Force Laws* — Translating AP exam phrasing into exact boundary equations, static vs. kinetic friction inequalities, and Third Law action-reaction pairs.
    - *Section 3 (Pages 6–9): The Calculus Bridge (Velocity-Dependent Drag)* — Step-by-step separation of variables for linear ($-b v$) and quadratic ($-c v^2$) resistive forces, terminal speed, and time constants.
    - *Section 4 (Pages 10–13): Coupled Systems, Pulleys & Tilted Inclines* — Atwood machines, accelerating wedges, and internal tension isolation.
    - *Section 5 (Pages 14–16): Circular Dynamics & Banked Curves* — Conical pendulums, vertical loops, and maximum safe cornering speeds.
    - *Section 6 (Pages 17–21): Top 7 Score Killers & 4 AP-Style FRQs with Rubrics* — Full exam workspaces paired with official-style point-by-point grading rubrics.
  ]
)

#v(14pt)

#callout(
  "How to Use This Vault Effectively",
  [
    Do *not* memorize dozens of special-case incline or pulley formulas. Every mechanics problem on the AP Physics C exam reduces to choosing an inertial reference frame, drawing a clean Free-Body Diagram (FBD), and writing $sum arrow(F) = m arrow(a)$ along perpendicular axes. Core equations in this guide use *SI metric units* ($"kg"$, $"m/s"^2$, $"N"$), with occasional US imperial comparisons ($"lb"$, $"ft/s"^2$) noted for intuition.
  ]
)

#v(1fr)
#align(center)[
  #text(size: 9.5pt, weight: "bold", fill: navy)[Science Behind Things • Promise Media and Education, LLC] \
  #text(size: 8.5pt, fill: slate-muted)[All rights reserved. Licensed for individual student and classroom print use.]
]

#pagebreak()

// ============================================================================
// PAGE 2: SECTION 1 — MASTER FBD & SYSTEM DECISION MATRIX
// ============================================================================
#section-banner("1", "Master Free-Body Diagram & System Decision Matrix", "Follow this 4-step protocol before writing a single equation.")

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #callout(
      "Step 1: Define the System Boundary",
      [
        Ask: *Do I need internal tension/normal forces, or just acceleration?*
        - *Whole-System Method:* Group blocks moving with identical acceleration magnitude $a$ into one composite mass $M_"tot" = sum m_i$. Internal tensions cancel out immediately.
        - *Single-Body Isolation:* Isolate one object whenever the prompt asks for string tension $T$, contact normal force $N$, or static friction $f_s$.
      ]
    )
  ],
  [
    #callout(
      "Step 2: Align Axes With Acceleration",
      [
        Always point $+x$ in the direction of known or expected acceleration $arrow(a)$:
        - *Horizontal motion:* Standard horizontal ($x$) and vertical ($y$) axes.
        - *Inclined plane ($theta$):* Tilt $+x$ parallel to the ramp ($a_x = a$) and $+y$ perpendicular to the ramp ($a_y = 0$). Only $m arrow(g)$ needs splitting into $m g sin theta$ and $m g cos theta$.
        - *Circular motion:* Point $+r$ radially *inward* toward the circle's center ($a_r = v^2 / r$).
      ]
    )
  ]
)

#v(10pt)

#text(size: 11pt, weight: "bold", fill: navy)[Newton's Three Laws: Operational Exam Definitions]
#v(4pt)

#table(
  columns: (1.3fr, 2.2fr, 2.5fr),
  inset: 8pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Law],
  text(fill: white, weight: "bold")[Mathematical Form],
  text(fill: white, weight: "bold")[Exam Application & Operational Rule],

  [*First Law*\ (Inertia)],
  [$sum arrow(F) = 0 <==> arrow(v) = "constant"$],
  [Defines *inertial reference frames*. If an object is at rest or moving at constant velocity ($arrow(a) = 0$), forces balance along every axis ($sum F_x = 0, sum F_y = 0$).],

  [*Second Law*\ (Dynamics)],
  [$sum arrow(F) = (d arrow(p))/(d t) = m arrow(a)$\ *(for constant mass $m$)*],
  [Only *external contact and field forces* acting ON the chosen system belong on the left side. Never draw $m arrow(a)$ as a force arrow on an AP Free-Body Diagram.],

  [*Third Law*\ (Interaction)],
  [$arrow(F)_(A "on" B) = -arrow(F)_(B "on" A)$],
  [Action-reaction pairs have equal magnitude, opposite direction, identical force type, and *always act on two different objects*—so they never cancel on a single-body FBD.]
)

#v(10pt)

#text(size: 11pt, weight: "bold", fill: navy)[System vs. Isolation Decision Matrix]
#v(4pt)

#table(
  columns: (1.6fr, 1.4fr, 2.5fr),
  inset: 7pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { accent-blue } else { white },
  text(fill: white, weight: "bold")[Problem Scenario],
  text(fill: white, weight: "bold")[Best Approach],
  text(fill: white, weight: "bold")[Core Equation Setup],

  [Two blocks connected by a light string over a frictionless pulley; find $a$],
  [*Whole-System* first, then isolate],
  [$a = (F_"driving" - F_"opposing") / (m_1 + m_2)$, then plug $a$ into one block to get $T$.],

  [Block sliding down a rough ramp of angle $theta$; find $a$],
  [*Single-Body* (tilted axes)],
  [$sum F_y = N - m g cos theta = 0$\ $sum F_x = m g sin theta - mu_k N = m a$],

  [Car rounding a flat or banked curve at speed $v$],
  [*Single-Body* (radial $+r$ inward)],
  [$sum F_r = (m v^2)/r$ and $sum F_y = 0$ *(never tilt axes on a banked turn!)*.],

  [Skydiver or sphere falling through fluid with drag $F_d(v)$],
  [*Calculus ODE* ($a = d v \/ d t$)],
  [$m (d v)/(d t) = m g - F_d(v) arrow.r$ Separate variables and integrate.]
)

#v(8pt)
#callout(
  "AP Grader Rule on Free-Body Diagrams",
  [
    On AP Physics C FRQs, if a question asks you to *"draw and label the forces (not components) that act on the block,"* draw *only* the actual forces (e.g., $m arrow(g)$, $arrow(N)$, $arrow(T)$, $arrow(f)_k$). Do *not* draw dashed component arrows ($m g sin theta$, $m g cos theta$) on the graded FBD—sketch components on a separate scratch diagram off to the side so you never lose points for extra vectors.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 3: SECTION 2 — HIDDEN CLUE WORD-PROBLEM DECODER (PART 1)
// ============================================================================
#section-banner("2", "Hidden Clue Word-Problem Decoder", "Every phrase in an AP Physics C prompt encodes a specific mathematical constraint.")
#text(size: 9.5pt, fill: slate-muted)[
AP Physics C problem writers rarely state boundary conditions explicitly. Use this translation dictionary to convert verbal qualifiers directly into equations.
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
["Smooth surface"\ or "frictionless"],
[Zero tangential surface resistance],
[$mu_s = 0, quad mu_k = 0 arrow.r f = 0$],
["Rough surface"],
[Non-zero friction opposes relative motion or tendency to slip],
[$f_s <= mu_s N$ (at rest) or $f_k = mu_k N$ (sliding)],
["Light string / cord"\ or "massless rope"],
[String inertia is negligible compared to attached masses],
[$m_"string" = 0 arrow.r$ Tension $T$ is uniform throughout any straight segment],
["Inextensible string"],
[String does not stretch or go slack while taut],
[Connected bodies share equal speed and acceleration magnitudes ($|a_1| = |a_2|$)],
["Ideal / massless frictionless pulley"],
[Pulley redirects tension without rotational inertia or bearing drag],
[$I_"pulley" = 0 arrow.r T_"left" = T_"right"$ (unlike Unit 5 massive pulleys!)],
["On the verge of slipping"\ or "just begins to move"],
[Static friction has reached its maximum threshold value],
[$f_s = f_(s, max) = mu_s N$ (equality holds only at this instant)],
["Loses contact"\ or "leaves the track"],
[Surface stops pushing on the object],
[$N = 0$ at the separation point],
["String goes slack"],
[Rope can no longer pull on the object],
[$T = 0$ (common at the top of a vertical circular loop)],
["Constant velocity"\ or "moves steadily"],
[Zero linear acceleration],
[$arrow(a) = 0 arrow.r sum F_x = 0, quad sum F_y = 0$],
["Terminal velocity ($v_t$)"],
[Drag force balances driving force; acceleration drops to zero],
[$a = (d v)/(d t) = 0 arrow.r F_"drag"(v_t) = F_"driving"$]
)
#v(10pt)
#callout(
"Units Sanity Check: Metric (SI) vs. Imperial Intuition",
[
In AP Physics C, mass is always measured in kilograms ($"kg"$) and force in newtons ($1 "N" = 1 "kg" dot "m/s"^2$), with $g approx 9.8 "m/s"^2$ (or $10 "m/s"^2$ when permitted on multiple-choice). For quick physical intuition: a $1 "kg"$ textbook weighs $9.8 "N"$ (about $2.2 "lb"$), while $g approx 32.2 "ft/s"^2$ in US customary units. Never mix slugs or pounds into AP free-response calculations.
]
)
#pagebreak()
// ============================================================================
// PAGE 4: WORKED TRANSLATION EXAMPLES (APPLYING THE DECODER)
// ============================================================================
#section-banner("2B", "Worked Translation Examples", "Applying the Hidden Clue Decoder to multi-step AP setups.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Example 2.1: "On the Verge of Slipping" on a Ramp]
#v(4pt)
Prompt: A $4.0 "kg"$ crate rests on a rough incline whose angle $theta$ is slowly increased. The crate is on the verge of slipping when $theta = 25^degree$. Find the coefficient of static friction $mu_s$ and the magnitude of the static friction force at that angle.
#v(6pt)
Solution:
1. Decode clues: "On the verge of slipping" means $a = 0$ and $f_s = f_(s, max) = mu_s N$.
2. Set tilted axes: $+x$ down the ramp, $+y$ perpendicular to the ramp.
3. Perpendicular balance ($sum F_y = 0$):
$ N - m g cos theta = 0 arrow.r N = m g cos theta $
4. Parallel balance ($sum F_x = 0$):
$ m g sin theta - f_(s, max) = 0 arrow.r m g sin theta = mu_s (m g cos theta) $
5. Solve symbolically first (mass $m$ cancels!):
$ mu_s = (sin theta)/(cos theta) = tan(25^degree) = boxed(0.47) $
6. Compute static friction magnitude ($g = 9.8 "m/s"^2$):
$ f_(s, max) = m g sin(25^degree) = (4.0 "kg")(9.8 "m/s"^2) sin(25^degree) = boxed(16.6 "N") $
]
)
#v(10pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Example 2.2: Pushing Against a Vertical Wall (Normal Force Trap)]
#v(4pt)
Prompt: A horizontal force $F = 60 "N"$ presses a $2.5 "kg"$ block against a rough vertical wall ($\mu_s = 0.50, mu_k = 0.35$). Does the block slide, and what is its acceleration?
#v(6pt)
Solution:
1. Avoid the $N = m g$ trap: The contact surface is vertical, so the wall pushes horizontally:
$ sum F_x = F - N = 0 arrow.r N = F = 60 "N" $
2. Test static friction capacity:
$ f_(s, max) = mu_s N = (0.50)(60 "N") = 30 "N" $
3. Compare against downward weight:
$ F_g = m g = (2.5 "kg")(9.8 "m/s"^2) = 24.5 "N" $
4. Decision: Since $F_g (24.5 "N") < f_(s, max) (30 "N")$, static friction easily holds the block in equilibrium!
- Actual static friction force: $f_s = 24.5 "N"$ upward (NOT $30 "N"$!).
- Acceleration: $a = boxed(0 "m/s"^2)$ (block remains at rest).
]
)
#v(8pt)
#callout(
"Key Insight from Example 2.2",
[
Students frequently plug $f_(s, max) = 30 "N"$ into $sum F_y = f_s - m g = m a$ and falsely conclude the block accelerates upward! Static friction is a self-adjusting reaction force: it supplies only what is needed to prevent motion, up to its ceiling $mu_s N$.
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 5: FRICTION REGIMES & NON-INERTIAL REFERENCE FRAME RULES
// ============================================================================
#section-banner("2C", "Friction Regimes & Accelerating Reference Frames", "Mastering the static-to-kinetic transition and elevator/wedge apparent weight.")
#grid(
columns: (1.15fr, 1fr),
gutter: 12pt,
[
#text(size: 10.5pt, weight: "bold", fill: navy)[1. Static vs. Kinetic Friction Rules]
#v(4pt)
- Static Friction ($f_s <= mu_s N$): Acts when surfaces do not slide relative to each other. Magnitude adjusts from $0$ up to $mu_s N$ to match the net applied parallel force.
- Kinetic Friction ($f_k = mu_k N$): Acts whenever surfaces slide relative to each other. Direction is strictly opposite the relative velocity vector, and typically $mu_k < mu_s$.
- Direction Flip Trap: If a block slides up a ramp, $f_k$ points down the ramp. Once it reaches peak height and reverses direction, $f_k$ flips to point up the ramp—meaning $|a_"up"| > |a_"down"|$.
],
[
#block(
width: 100%,
fill: rgb("#F8FAFC"),
stroke: 0.75pt + border-gray,
inset: 10pt,
radius: 5pt,
[
#text(weight: "bold", fill: navy, size: 9.5pt)[Friction Behavior Summary]
#v(4pt)
Region 1: Static ($v_"rel" = 0$)
$f_s = F_"applied, parallel"$
(45° linear rise with applied force)
#v(4pt)
Threshold ($v_"rel" = 0^+$)
$f_(s, max) = mu_s N$ (peak spike)
#v(4pt)
Region 2: Kinetic ($v_"rel" != 0$)
$f_k = mu_k N = "constant"$
(drops slightly below $f_(s, max)$)
]
)
]
)
#v(12pt)
#text(size: 10.5pt, weight: "bold", fill: navy)[2. Elevators & Apparent Weight (Inertial Frame Method)]
#v(4pt)
#text(size: 9.5pt)[
A bathroom scale measures the normal force $N$ exerted on the rider, not $m g$. Always analyze from the ground (inertial) frame with $+y$ upward:
$ sum F_y = N - m g = m a_y arrow.r N = m(g + a_y) $
]
#v(4pt)
#table(
columns: (1.8fr, 1.4fr, 2.8fr),
inset: 7pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Elevator Motion],
text(fill: white, weight: "bold")[Sign of $a_y$],
text(fill: white, weight: "bold")[Scale Reading ($N$) & Physics Check],
[At rest or constant velocity (up or down)],
[$a_y = 0$],
[$N = m g$ — Speed direction does not change normal force; only acceleration does.],
[Accelerating upward or slowing down while moving downward],
[$a_y > 0$],
[$N = m(g + |a_y|) > m g$ — Rider feels heavier.],
[Accelerating downward or slowing down while moving upward],
[$a_y < 0$],
[$N = m(g - |a_y|) < m g$ — Rider feels lighter.],
[Cable snaps (free fall)],
[$a_y = -g$],
[$N = m(g - g) = 0$ — Apparent weightlessness ($m g$ still acts, so gravity is NOT zero!).]
)
#v(10pt)
#callout(
"Quick Check: Accelerating Wedge Without Friction",
[
What horizontal acceleration $a$ must a smooth wedge of angle $theta$ have so a block of mass $m$ rests on it without sliding up or down?
- Vertical balance ($a_y = 0$): $N cos theta = m g$
- Horizontal dynamics ($a_x = a$): $N sin theta = m a$
- Divide the two equations: $tan theta = a / g arrow.r a = boxed(g tan theta)$
]
)
#pagebreak()

// ============================================================================
// PAGE 6: SECTION 3 — THE CALCULUS BRIDGE (VARIABLE & DRAG FORCES)
// ============================================================================
#section-banner("3", "The Calculus Bridge: Variable & Velocity-Dependent Forces", "When acceleration is not constant, Newton's Second Law becomes a differential equation.")

#text(size: 9.5pt)[
  Constant-acceleration kinematics ($v = v_0 + a t$, $Delta x = v_0 t + 1/2 a t^2$) is *strictly forbidden* whenever net force depends on time $t$, position $x$, or velocity $v$. Instead, replace $a$ in $sum F = m a$ with the exact derivative matching the given force variable:
]
#v(6pt)

#table(
  columns: (1.4fr, 1.8fr, 2.8fr),
  inset: 8pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Force Dependence],
  text(fill: white, weight: "bold")[Acceleration Substitution],
  text(fill: white, weight: "bold")[Separation of Variables Setup],

  [*Time-Dependent*\ $F(t)$],
  [$a = (d v)/(d t)$],
  [$m (d v)/(d t) = F(t) arrow.r integral_(v_0)^v d v = 1/m integral_0^t F(t') d t'$],

  [*Velocity-Dependent*\ $F(v)$ *(Drag)*],
  [$a = (d v)/(d t)$ *(for $v(t)$)*\ $a = v (d v)/(d x)$ *(for $v(x)$)*],
  [$m (d v)/(d t) = F_"net"(v) arrow.r integral_(v_0)^v (d v')/(F_"net"(v')) = 1/m integral_0^t d t'$],

  [*Position-Dependent*\ $F(x)$],
  [$a = v (d v)/(d x)$ *(Chain Rule)*],
  [$m v (d v)/(d x) = F(x) arrow.r integral_(v_0)^v m v' d v' = integral_(x_0)^x F(x') d x'$]
)

#v(10pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #callout(
      "AP Grader Rule: Always Show Separation",
      [
        On AP Physics C free-response questions, writing the memorized final exponential formula ($v(t) = v_t (1 - e^(-t/tau))$) without showing the calculus steps loses *3 to 4 out of 5 derivation points*. Always write:
        1. Newton's Second Law with $m (d v)/(d t)$.
        2. Separated variables with all $v$ terms on one side and $d t$ on the other.
        3. Explicit definite integral limits (e.g., $0$ to $v$ and $0$ to $t$).
      ]
    )
  ],
  [
    #callout(
      "Terminal Velocity Shortcut (Zero Calculus)",
      [
        Whenever an exam asks *only* for *terminal velocity $v_t$*, do *not* integrate! At terminal speed, velocity is constant so $a = d v \/ d t = 0$:
        - *Linear drag ($F_d = b v$):*\
          $m g - b v_t = 0 arrow.r v_t = boxed((m g)/b)$
        - *Quadratic drag ($F_d = c v^2$):*\
          $m g - c v_t^2 = 0 arrow.r v_t = boxed(sqrt((m g)/c))$
      ],
      bg: warn-bg,
      border: warn-amber
    )
  ]
)

#v(10pt)

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 10pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: navy, size: 10pt)[Dimensional Analysis Check for Drag Coefficients ($b$ vs. $c$)]
    #v(4pt)
    Every term added or subtracted in $sum F$ must carry units of *newtons* ($1 "N" = 1 "kg" dot "m/s"^2$):
    - *Linear drag ($F_d = b v$):* $[b] = [F_d] / [v] = "N" / ("m/s") = "N" dot "s/m" = "kg/s"$.
    - *Quadratic drag ($F_d = c v^2$):* $[c] = [F_d] / [v^2] = "N" / ("m/s")^2 = "N" dot "s"^2 / "m"^2 = "kg/m"$.
    *(US Customary intuition: In imperial aerodynamics, $b$ is expressed in $"lb" dot "s/ft"$ and $c$ in $"lb" dot "s"^2 / "ft"^2$, or via $F_d = 1/2 rho C_d A v^2$.)*
  ]
)

#pagebreak()

// ============================================================================
// PAGE 7: LINEAR DRAG (F_d = -b v) — FULL DERIVATION & TIME CONSTANT
// ============================================================================
#section-banner("3A", "Linear Velocity-Dependent Drag: F_d = -b v", "Complete separation-of-variables derivation, time constant tau, and kinematics.")

#text(size: 9.5pt)[
  *Physical Setup:* An object of mass $m$ is released from rest ($v(0) = 0$) at $y = 0$ and falls downward ($+y$ downward) through a viscous fluid exerting an upward linear resistive force $F_d = b v$.
]
#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Step-by-Step AP Exam Derivation of $v(t)$]
    #v(4pt)
    *1. Write Newton's Second Law ($+y$ downward):*
    $ sum F_y = m g - b v = m (d v)/(d t) $

    *2. Factor out $-b / m$ to isolate the coefficient of $v$:*
    $ (d v)/(d t) = -(b)/(m) (v - (m g)/b) = -(b)/(m) (v - v_t) quad "where" v_t = (m g)/b $

    *3. Separate variables and apply definite limits ($v = 0$ at $t = 0$):*
    $ integral_0^v (d v')/(v' - v_t) = -integral_0^t (b)/(m) d t' $

    *4. Evaluate both integrals:*
    $ ln abs(v' - v_t) |_0^v = -(b)/(m) t arrow.r ln((v_t - v)/(v_t)) = -(b)/(m) t $
    *(Note: Because $v < v_t$ during fall from rest, $|v - v_t| = v_t - v > 0$, keeping the logarithm argument strictly positive.)*

    *5. Exponentiate both sides and solve for $v(t)$:*
    $ (v_t - v)/(v_t) = e^(-(b\/m)t) arrow.r v(t) = v_t (1 - e^(-(b\/m)t)) = boxed((m g)/b (1 - e^(-(b\/m)t))) $
  ]
)

#v(8pt)

#grid(
  columns: (1.1fr, 1fr),
  gutter: 12pt,
  [
    #block(
      width: 100%,
      fill: rgb("#F8FAFC"),
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      [
        #text(weight: "bold", fill: navy, size: 10pt)[Acceleration $a(t)$ & Position $y(t)$]
        #v(4pt)
        *Differentiate $v(t)$ to get $a(t)$:*
        $ a(t) = (d v)/(d t) = v_t (b/m) e^(-(b\/m)t) = boxed(g e^(-(b\/m)t)) $
        - At $t = 0$: $a(0) = g$ *(pure free fall before speed builds)*.
        - As $t arrow.r infinity$: $a(t) arrow.r 0$ *(asymptotic equilibrium)*.
        #v(4pt)
        *Integrate $v(t)$ from $0$ to $t$ to get $y(t)$:*
        $ y(t) = integral_0^t v_t (1 - e^(-(b\/m)t')) d t' = boxed(v_t [t - (m)/(b)(1 - e^(-(b\/m)t))]) $
      ]
    )
  ],
  [
    #callout(
      "The Time Constant tau = m / b",
      [
        Define the characteristic mechanical time constant:
        $ tau = (m)/(b) quad ("units: " ("kg")/("kg/s") = "s") $
        Rewriting velocity in terms of $tau$ gives:
        $ v(t) = v_t (1 - e^(-t\/tau)) $
        - At $t = 1 tau$: $v(tau) = v_t (1 - e^(-1)) approx bold(0.632 \, v_t)$ *(63.2% of terminal speed)*.
        - At $t = 2 tau$: $v(2tau) approx bold(0.865 \, v_t)$.
        - At $t = 3 tau$: $v(3tau) approx bold(0.950 \, v_t)$.
        - Larger mass $m$ or smaller drag $b$ increases $tau$, meaning the object takes *longer* to reach terminal speed.
      ]
    )
  ]
)

#pagebreak()

// ============================================================================
// PAGE 8: QUADRATIC DRAG (F_d = -c v^2) — COASTING & VERTICAL FALL
// ============================================================================
#section-banner("3B", "Quadratic Velocity-Dependent Drag: F_d = -c v^2", "High-Reynolds-number drag for macroscopic projectiles, cars, and skydivers.")

#text(size: 9.5pt)[
  For macroscopic objects moving rapidly through air or water, drag scales with the *square* of speed: $F_d = c v^2$ (where $c = 1/2 rho C_d A$). AP Physics C tests two distinct quadratic-drag cases:
]
#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 10pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Case 1: Horizontal Coasting Under Quadratic Drag ($F_"net" = -c v^2$)]
    #v(4pt)
    A boat or puck of mass $m$ enters a resistive medium at $x = 0, t = 0$ with initial speed $v_0$, subject *only* to horizontal drag $F_d = -c v^2$:
    #v(4pt)
    #grid(
      columns: (1fr, 1fr),
      gutter: 12pt,
      [
        *A. Finding Speed vs. Time $v(t)$:*
        $ m (d v)/(d t) = -c v^2 arrow.r integral_(v_0)^v (d v')/(v'^2) = -(c)/(m) integral_0^t d t' $
        $ [-1/(v')]_(v_0)^v = -(c)/(m) t arrow.r 1/v - 1/(v_0) = (c t)/(m) $
        $ v(t) = boxed((v_0)/(1 + (c v_0 \/ m) t)) $
        *(Notice: $v(t)$ decays algebraically as $1/t$, NOT exponentially!)*
      ],
      [
        *B. Finding Speed vs. Position $v(x)$:*
        Use $a = v (d v)/(d x)$ so one factor of $v$ cancels:
        $ m v (d v)/(d x) = -c v^2 arrow.r integral_(v_0)^v (d v')/(v') = -(c)/(m) integral_0^x d x' $
        $ ln(v/(v_0)) = -(c)/(m) x $
        $ v(x) = boxed(v_0 e^(-(c\/m) x)) $
        *(Speed decays exponentially with distance $x$!)*
      ]
    )
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 10pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Case 2: Vertical Free Fall Under Quadratic Drag ($m (d v)/(d t) = m g - c v^2$)]
    #v(4pt)
    *1. Terminal Speed ($a = 0$):*
    $ m g - c v_t^2 = 0 arrow.r v_t = boxed(sqrt((m g)/c)) $
    *(Notice the mass scaling: Under linear drag $v_t prop m$, whereas under quadratic drag $v_t prop sqrt(m)$!)*
    #v(4pt)
    *2. Exact Velocity Function $v(t)$ from Rest ($v(0) = 0$):*
    Factor out $c/m$ and write $m g / c = v_t^2$:
    $ (d v)/(d t) = (c)/(m) (v_t^2 - v^2) arrow.r integral_0^v (d v')/(v_t^2 - v'^2) = (c)/(m) integral_0^t d t' $
    Using the standard integral $integral (d u)/(a^2 - u^2) = 1/a "arctanh"(u/a)$ (or partial fractions):
    $ 1/(v_t) "arctanh"(v/(v_t)) = (c)/(m) t arrow.r v(t) = boxed(v_t tanh((g t)/(v_t))) $
    *(Check: As $t arrow.r infinity$, $tanh(infinity) = 1$, so $v(t) arrow.r v_t$; for small $t$, $tanh(u) approx u$, so $v(t) approx g t$.)*
  ]
)

#v(6pt)

#callout(
  "Exam Strategy for Case 2",
  [
    AP Physics C rarely requires memorizing $"arctanh"$ unless given on the formula sheet—instead, exams typically ask you to: (1) write the differential equation $m (d v)/(d t) = m g - c v^2$, (2) solve for $v_t = sqrt(m g \/ c)$, (3) find the initial acceleration $a(0) = g$, and (4) sketch $v(t)$ and $a(t)$ vs. $t$.
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 9: WORKED CALCULUS FRQ & SKETCHING ASYMPTOTIC GRAPHS
// ============================================================================
#section-banner("3C", "Worked Calculus FRQ & Asymptotic Curve Sketching", "Full AP-style problem combining linear drag, separation of limits, and graph behavior.")
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 3.1: Projectile Fired Downward Into a Viscous Fluid]
#v(4pt)
Prompt: A small steel sphere of mass $m = 0.20 "kg"$ is fired downward into a tall tank of oil with initial speed $v_0 = 8.0 "m/s"$ at $t = 0$. The oil exerts an upward drag force $F_d = b v$, where $b = 0.50 "N" dot "s/m"$. Use $g = 10 "m/s"^2$.
- (a) Calculate the terminal speed $v_t$ of the sphere.
- (b) Calculate the magnitude and direction of the sphere's initial acceleration at $t = 0^+$.
- (c) Derive an expression for $v(t)$ for $t >= 0$ and compute $v$ at $t = 0.40 "s"$.
#v(6pt)
Step-by-Step Solution:
- (a) Terminal Speed ($a = 0$):
$ m g - b v_t = 0 arrow.r v_t = (m g)/b = ((0.20 "kg")(10 "m/s"^2))/(0.50 "N" dot "s/m") = boxed(4.0 "m/s") $
(Crucial Observation: Notice that $v_0 = 8.0 "m/s" > v_t = 4.0 "m/s"$! The sphere enters the oil faster than terminal speed, so it will SLOW DOWN toward $4.0 "m/s"$.)
- (b) Initial Acceleration at $t = 0^+$ ($+y$ downward):
$ sum F_y = m g - b v_0 = m a_0 arrow.r a_0 = g - (b v_0)/m = 10 - ((0.50)(8.0))/(0.20) = 10 - 20 = boxed(-10 "m/s"^2) $
(Magnitude is $10 "m/s"^2$, directed upward, opposing the downward motion.)
- (c) Derivation of $v(t)$ with Non-Zero Lower Limit $v_0$:
$ m (d v)/(d t) = m g - b v = -b (v - v_t) arrow.r integral_(v_0)^v (d v')/(v' - v_t) = -(b)/(m) integral_0^t d t' $
Because $v > v_t$ throughout the motion, $v - v_t > 0$:
$ ln((v - v_t)/(v_0 - v_t)) = -(b)/(m) t arrow.r v(t) = v_t + (v_0 - v_t) e^(-(b/m)t) $
Substitute $v_t = 4.0 "m/s"$, $v_0 = 8.0 "m/s"$, and $b/m = 0.50 / 0.20 = 2.5 "s"^(-1)$:
$ v(t) = boxed(4.0 + 4.0 e^(-2.5 t) quad ("in m/s")) $
Evaluate at $t = 0.40 "s"$ (note $2.5 times 0.40 = 1.0 = 1 tau$):
$ v(0.40 "s") = 4.0 + 4.0 e^(-1.0) = 4.0 + 4.0(0.368) = boxed(5.47 "m/s") $
]
)
#v(8pt)
#callout(
"3-Point Checklist for Sketching Drag Graphs on the AP Exam",
[
When asked to sketch $v(t)$ vs. $t$ or $a(t)$ vs. $t$ on an AP free-response grid, graders look for three exact features:
1. Correct $y$-intercept ($t = 0$): Mark $v(0) = v_0$ (or $0$) and $a(0) = g - F_d(v_0)/m$ explicitly on the vertical axis.
2. Correct initial slope / concavity: The tangent slope of $v(t)$ equals $a(t)$, so $abs("slope")$ must be steepest at $t = 0$ and flatten smoothly toward zero (concave down if speeding up to $v_t$; concave up if slowing down to $v_t$).
3. Dashed horizontal asymptote: Draw and label a dashed horizontal line at $v = v_t$ (or $a = 0$) and ensure your curve approaches it without crossing it.
]
)
// ============================================================================
// PAGE 10: SECTION 4 — COUPLED SYSTEMS, PULLEYS & TILTED INCLINES
// ============================================================================
#section-banner("4", "Coupled Systems, Pulleys & Tilted Inclines", "Mastering whole-system acceleration shortcuts and internal tension isolation.")

#text(size: 9.5pt)[
  When multiple blocks are connected by light, inextensible strings over ideal pulleys, treat the string as a *curved 1D coordinate axis* pointing along the direction of system motion. Internal tension $T$ pulls forward on one block and backward on the other, canceling out completely when summing forces on the whole system:
]
#v(6pt)

#callout(
  "The Whole-System Acceleration Formula (Ideal Pulleys & Strings)",
  [
    $ a_"sys" = (sum F_"driving" - sum F_"opposing") / (sum m_"all moving bodies") $
    - *Important Constraint:* This shortcut applies *only* when every mass in the system shares the exact same acceleration magnitude $|a_1| = |a_2| = a_"sys"$. If a movable pulley creates a $2:1$ rope ratio ($a_1 = 2 a_2$), write individual $sum F = m a$ equations for each mass!
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 4.1: Modified Atwood Machine on a Rough Incline]
    #v(4pt)
    *Prompt:* Block $A$ of mass $m_A = 6.0 "kg"$ rests on a rough ramp inclined at $theta = 30^degree$ above the horizontal ($mu_k = 0.10$, $mu_s = 0.10$). A light, inextensible cord passes from Block $A$ parallel to the ramp, over an ideal frictionless pulley at the top, to a hanging Block $B$ of mass $m_B = 4.0 "kg"$. The system is released from rest. Use $g = 10 "m/s"^2$.
    - *(a)* Determine which way the system accelerates and calculate the acceleration magnitude $a$.
    - *(b)* Calculate the tension $T$ in the connecting cord.
    #v(6pt)
    *Solution:*
    1. *(a) Compare driving forces along the curved cord axis ($sin 30^degree = 0.50$, $cos 30^degree approx 0.866$):*
       - Down-ramp gravity on $A$: $m_A g sin 30^degree = (6.0)(10)(0.50) = 30.0 "N"$.
       - Downward gravity on $B$: $m_B g = (4.0)(10) = 40.0 "N"$.
       - Since $40.0 "N" > 30.0 "N"$, Block $B$ descends and Block $A$ slides *up the ramp*, so kinetic friction $f_k$ opposes motion by pointing *down the ramp*:
         $ f_k = mu_k N_A = mu_k m_A g cos 30^degree = (0.10)(6.0)(10)(0.866) = 5.20 "N" $
       - Since $40.0 "N" > 30.0 + 5.20 = 35.20 "N"$, Block $B$ accelerates downward with:
         $ a = (m_B g - m_A g sin 30^degree - f_k) / (m_A + m_B) = (40.0 - 30.0 - 5.20) / (6.0 + 4.0) = 4.80 / 10.0 = boxed(0.48 "m/s"^2) $
    2. *(b) Isolate hanging Block $B$ ($+y$ downward) to find tension $T$:*
       $ m_B g - T = m_B a arrow.r.double T = m_B (g - a) = (4.0 "kg")(10 - 0.48 "m/s"^2) = boxed(38.1 "N") $
  ]
)

#pagebreak()

// ============================================================================
// PAGE 11: SECTION 4B — MOVABLE PULLEYS & KINEMATIC ROPE CONSTRAINTS
// ============================================================================
#section-banner("4B", "Movable Pulleys & Kinematic Rope Constraints", "Differentiating total rope length L = constant to relate unequal accelerations.")

#text(size: 9.5pt)[
  Whenever a pulley moves with one of the masses, the connected blocks do *not* have equal accelerations. Derive the exact kinematic link by writing the total length $L$ of the inextensible rope in terms of fixed-reference coordinates and differentiating twice with respect to time:
]
#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 4.2: Two-to-One Movable Pulley System]
    #v(4pt)
    *Prompt:* Block $1$ ($m_1 = 5.0 "kg"$) rests on a frictionless horizontal table attached to a horizontal cord passing over a fixed corner pulley and down around a *movable pulley* attached to hanging Block $2$ ($m_2 = 8.0 "kg"$), before anchoring vertically to the ceiling. Neglect pulley masses and friction. Use $g = 10 "m/s"^2$.
    - *(a)* Relate the acceleration $a_1$ of Block $1$ to the downward acceleration $a_2$ of Block $2$.
    - *(b)* Find the cord tension $T$ and both accelerations $a_1$ and $a_2$.
    #v(6pt)
    *Solution:*
    1. *(a) Write total rope length $L$ using distance $x_1$ of Block $1$ from the corner pulley and vertical drop $y_2$ of Block $2$ below the ceiling:*
       - Moving Block $2$ downward by $Delta y_2$ consumes $2 Delta y_2$ of vertical rope, pulling Block $1$ rightward by $Delta x_1 = 2 Delta y_2$:
       $ L = (D - x_1) + 2 y_2 + "const" = "const" arrow.r.double Delta x_1 = 2 Delta y_2 arrow.r.double boxed(a_1 = 2 a_2) $
    2. *(b) Write Newton's 2nd Law for each block separately:*
       - Horizontal Block $1$ (pulled by single strand $T$): $T = m_1 a_1 = m_1 (2 a_2)$
       - Hanging Block $2$ (supported upward by *two* strands of tension $T$): $m_2 g - 2 T = m_2 a_2$
    3. *Substitute $T = 2 m_1 a_2$ into Block $2$'s equation:*
       $ m_2 g - 2(2 m_1 a_2) = m_2 a_2 arrow.r.double a_2 = (m_2 g) / (m_2 + 4 m_1) = ((8.0)(10)) / (8.0 + 4(5.0)) = 80 / 28 = boxed(2.86 "m/s"^2) $
       $ a_1 = 2 a_2 = boxed(5.71 "m/s"^2), quad T = m_1 a_1 = (5.0 "kg")(5.71 "m/s"^2) = boxed(28.6 "N") $
  ]
)

#v(8pt)
#callout(
  "Virtual Work Sanity Check for Movable Pulleys",
  [
    Notice why $4 m_1$ appears in the denominator of $a_2$: moving $m_2$ by $1 "m"$ moves $m_1$ by $2 "m"$ at twice the speed ($v_1 = 2 v_2$), so $m_1$'s kinetic energy $1/2 m_1 (2 v_2)^2 = 1/2 (4 m_1) v_2^2$ gives it an effective inertia of $4 m_1$!
  ],
  bg: warn-bg,
  border: warn-amber
)

#pagebreak()

// ============================================================================
// PAGE 12: SECTION 4C — THREE-BLOCK TRAINS & CONTACT FORCE ISOLATION
// ============================================================================
#section-banner("4C", "Multi-Block Trains & Internal Contact Forces", "Finding inter-block normal forces N_12 and N_23 in pushing/pulling trains.")

#text(size: 9.5pt)[
  When three blocks ($m_1, m_2, m_3$) are pushed in contact across a surface by an external force $F$, use the *Whole-System Method* first to find $a$, then isolate blocks from the *back* of the train forward to read off internal normal forces directly:
]
#v(6pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 4.3: Three-Block Train on a Rough Horizontal Floor]
    #v(4pt)
    *Prompt:* Three blocks of masses $m_1 = 2.0 "kg"$, $m_2 = 3.0 "kg"$, and $m_3 = 5.0 "kg"$ sit side-by-side in contact on a horizontal floor with uniform coefficient of kinetic friction $mu_k = 0.25$. A horizontal force $F = 65 "N"$ pushes rightward on Block $1$. Use $g = 10 "m/s"^2$.
    - *(a)* Calculate the acceleration $a$ of the three-block train.
    - *(b)* Find the contact normal force $N_(23)$ exerted by Block $2$ on Block $3$, and $N_(12)$ exerted by Block $1$ on Block $2$.
    #v(6pt)
    *Solution:*
    1. *(a) Apply Whole-System Newton's 2nd Law ($M_"tot" = 2.0 + 3.0 + 5.0 = 10.0 "kg"$):*
       - Total kinetic friction opposing motion: $f_"k, tot" = mu_k M_"tot" g = (0.25)(10.0)(10) = 25.0 "N"$.
       $ a = (F - f_"k, tot") / M_"tot" = (65 - 25.0) / 10.0 = 40.0 / 10.0 = boxed(4.0 "m/s"^2) $
    2. *(b) Isolate rear Block $3$ ($m_3 = 5.0 "kg"$), which is pushed rightward ONLY by $N_(23)$:*
       $ N_(23) - mu_k m_3 g = m_3 a arrow.r.double N_(23) = m_3 (a + mu_k g) = (5.0)(4.0 + 2.5) = boxed(32.5 "N") $
    3. *Isolate combined subsystem $(m_2 + m_3 = 8.0 "kg")$, which is pushed rightward ONLY by $N_(12)$:*
       $ N_(12) = (m_2 + m_3)(a + mu_k g) = (3.0 + 5.0)(4.0 + 2.5) = boxed(52.0 "N") $
       *(Notice the pattern: Every internal normal force is simply $N_"interface" = M_"ahead" (a + mu_k g)$—independent of $mu_k$ if $F$ is fixed, because $a + mu_k g = F / M_"tot"$!)*
  ]
)

#v(8pt)
#callout(
  "Remarkable Friction Cancellation Law for Contact Forces",
  [
    Notice that $a + mu_k g = (F - mu_k M_"tot" g)/M_"tot" + mu_k g = F / M_"tot"$. Therefore, $N_(12) = (m_2 + m_3)(F / M_"tot") = (8/10)(65) = 52.0 "N"$ holds *for any uniform $mu_k$* (as long as the blocks move forward)!
  ]
)

#pagebreak()

// ============================================================================
// PAGE 13: SECTION 5 — CIRCULAR DYNAMICS: HORIZONTAL, CONICAL & BANKED
// ============================================================================
#section-banner("5", "Circular Dynamics: Conical Pendulums & Banked Curves", "Applying radial inward axes (+r) without inventing fictitious centrifugal forces.")

#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    #callout(
      "Radial Axis Protocol for Circular Motion",
      [
        1. Identify the plane of the circle and locate its geometric center.
        2. Point $+r$ horizontally *inward* toward the center ($a_r = v^2 / r = omega^2 r$), and $+y$ vertically upward ($a_y = 0$).
        3. *Never tilt axes* on a banked curve or conical pendulum—the acceleration vector is strictly horizontal!
      ]
    )
  ],
  [
    #callout(
      "Conical Pendulum & Frictionless Banked Turn",
      [
        For a bob on a string of length $L$ at angle $theta$ ($r = L sin theta$) or a car on a smooth bank of angle $theta$:
        - Radial: $F_"net" sin theta = m v^2 / r$
        - Vertical: $F_"net" cos theta = m g$
        - Divide: $tan theta = v^2 / (r g) arrow.r.double v = sqrt(r g tan theta)$
      ]
    )
  ]
)

#v(8pt)

#block(
  width: 100%,
  stroke: 0.75pt + border-gray,
  inset: 11pt,
  radius: 5pt,
  [
    #text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 5.1: Maximum Safe Speed on a Rough Banked Curve]
    #v(4pt)
Prompt: A race car of mass $m$ rounds a curve of horizontal radius $r = 100 "m"$ banked at $theta = 37^degree$ ($sin 37^degree = 0.60$, $cos 37^degree = 0.80$, $tan 37^degree = 0.75$). The coefficient of static friction between the tires and asphalt is $mu_s = 0.50$. Find the maximum speed $v_"max"$ the car can travel without skidding up the bank. Use $g = 10 "m/s"^2$.
#v(6pt)
Solution:
1. Determine friction direction: At $v_"max"$, the car tends to slide up the bank, so $f_"s, max" = mu_s N$ points down the bank (adding an inward radial component $f_s cos theta$ and a downward vertical component $f_s sin theta$).
2. Vertical equilibrium ($sum F_y = 0$):
$ N cos theta - f_s sin theta - m g = 0 arrow.r.double N (cos theta - mu_s sin theta) = m g arrow.r.double N = (m g) / (cos theta - mu_s sin theta) $
3. Horizontal radial dynamics ($sum F_r = m v_"max"^2 / r$):
$ N sin theta + f_s cos theta = N (sin theta + mu_s cos theta) = (m v_"max"^2) / r $
4. Substitute $N$ and solve for $v_"max"$ (mass $m$ cancels!):
$ v_"max" = sqrt(r g ((sin theta + mu_s cos theta) / (cos theta - mu_s sin theta))) = sqrt((100)(10) ((0.60 + 0.50(0.80)) / (0.80 - 0.50(0.60)))) = sqrt(1000 (1.00 / 0.50)) = sqrt(2000) approx boxed(44.7 "m/s") $
(US Customary check: $44.7 "m/s" approx 100 "mph"$, compared to $sqrt(100 times 10 times 0.75) = 27.4 "m/s" approx 61 "mph"$ with zero friction!)
]
)
#pagebreak()
// ============================================================================
// PAGE 14: SECTION 5B — VERTICAL CIRCLES & CRITICAL BREAKAWAY SPEEDS
// ============================================================================
#section-banner("5B", "Vertical Circular Motion & Critical Breakaway Speeds", "Finding minimum loop-the-loop speeds (N = 0, T = 0) and breakaway angles on domes.")
#table(
columns: (1.5fr, 2.2fr, 2.3fr),
inset: 7.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Vertical Circle Setup],
text(fill: white, weight: "bold")[Radial Equation ($sum F_r = m v^2 / R$)],
text(fill: white, weight: "bold")[Critical Threshold Condition],
[Top of Track / Loop\ (inside surface, radius $R$)],
[$N + m g = (m v_"top"^2) / R$ (both downward)],
[Loses contact when $N = 0 arrow.r.double v_"min, top" = sqrt(g R)$],
[Top of String Circle\ (mass on flexible cord $R$)],
[$T + m g = (m v_"top"^2) / R$ (both downward)],
[Cord goes slack when $T = 0 arrow.r.double v_"min, top" = sqrt(g R)$],
[Top of Rigid Rod Circle\ (light rigid rod of length $R$)],
[$m g - F_"rod" = (m v_"top"^2) / R$ (rod can push up!)],
[Rigid rod supports mass at rest: $v_"min, top" = 0$!],
[Bottom of Valley / Loop\ (concave up, radius $R$)],
[$N - m g = (m v_"bot"^2) / R$ ($N$ up, $m g$ down)],
[$N = m g + (m v_"bot"^2) / R > m g$ (maximum apparent weight)],
[Over Crest of Hill / Dome\ (convex surface, radius $R$)],
[$m g - N = (m v_"crest"^2) / R$ ($m g$ inward)],
[Becomes airborne when $N = 0 arrow.r.double v_"max, crest" = sqrt(g R)$]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 5.2: Ice Cube Sliding Off a Frictionless Hemisphere]
#v(4pt)
Prompt: A small ice cube of mass $m$ starts from rest at the very top ($theta = 0$) of a smooth, fixed hemispherical dome of radius $R$. It slides downward until losing contact with the dome at angle $theta_c$ measured from the vertical. Find $cos theta_c$ and the speed $v_c$ at breakaway.
#v(6pt)
Solution:
1. Write radial Newton's 2nd Law at angle $theta$ (inward radial axis $+r$ toward center of sphere):
$ m g cos theta - N = (m v^2) / R $
2. Apply Conservation of Mechanical Energy from $theta = 0$ ($y_0 = R$) to angle $theta$ ($y = R cos theta$):
$ m g R = m g R cos theta + 1/2 m v^2 arrow.r.double v^2 = 2 g R (1 - cos theta) $
3. Set $N = 0$ at breakaway ($theta = theta_c$) and substitute $v_c^2 = 2 g R (1 - cos theta_c)$:
$ m g cos theta_c = (m [2 g R (1 - cos theta_c)]) / R = 2 m g (1 - cos theta_c) $
$ cos theta_c = 2 - 2 cos theta_c arrow.r.double 3 cos theta_c = 2 arrow.r.double cos theta_c = boxed(2/3) quad (theta_c approx 48.2^degree) $
$ v_c = sqrt(2 g R (1 - 2/3)) = boxed(sqrt((2 g R) / 3)) $
]
)
#pagebreak()
// ============================================================================
// PAGE 15: SECTION 5C — NON-UNIFORM CIRCULAR MOTION (TANGENTIAL + RADIAL)
// ============================================================================
#section-banner("5C", "Non-Uniform Circular Motion (a_r and a_t)", "Combining centripetal acceleration a_r = v^2 / r with tangential acceleration a_t = dv/dt.")
#text(size: 9.5pt)[
When an object speeds up or slows down along a circular path (such as a pendulum swinging through angle $theta$ or a car braking in a turn), its total acceleration vector has two perpendicular components:
]
#v(6pt)
#grid(
columns: (1fr, 1fr),
gutter: 12pt,
[
#callout(
"Centripetal (Radial) Component a_r",
[
- Direction: Radially inward toward center of curvature.
- Magnitude: $a_r = v^2 / r = omega^2 r$.
- Role: Changes the direction of velocity vector $arrow(v)$.
]
)
],
[
#callout(
"Tangential Component a_t",
[
- Direction: Tangent to the circle (parallel or anti-parallel to $arrow(v)$).
- Magnitude: $a_t = (d |arrow(v)|)/(d t) = alpha r$.
- Role: Changes the speed (magnitude) of $arrow(v)$.
]
)
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 11pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 10.5pt)[Worked Example 5.3: Total Acceleration & String Tension of a Swinging Pendulum]
#v(4pt)
Prompt: A pendulum bob of mass $m = 2.0 "kg"$ on a light string of length $L = 1.5 "m"$ is released from rest at horizontal angle $theta_0 = 90^degree$. Find the magnitude of the bob's total acceleration $a_"tot"$ and the string tension $T$ when the string makes an angle $theta = 37^degree$ with the downward vertical ($cos 37^degree = 0.80$, $sin 37^degree = 0.60$). Use $g = 10 "m/s"^2$.
#v(6pt)
Solution:
1. Find speed $v$ at $theta = 37^degree$ using Energy Conservation ($Delta y = L cos 37^degree$):
$ 1/2 m v^2 = m g L cos 37^degree arrow.r.double v^2 = 2 (10)(1.5)(0.80) = 24.0 "m"^2/"s"^2 $
2. Compute radial acceleration $a_r$ and string tension $T$ ($sum F_r = T - m g cos 37^degree = m a_r$):
$ a_r = v^2 / L = 24.0 / 1.5 = 16.0 "m/s"^2 $
$ T = m (g cos 37^degree + a_r) = (2.0)[(10)(0.80) + 16.0] = (2.0)(24.0) = boxed(48.0 "N") $
3. Compute tangential acceleration $a_t$ ($sum F_t = m g sin 37^degree = m a_t$) and total acceleration:
$ a_t = g sin 37^degree = (10)(0.60) = 6.0 "m/s"^2 $
$ a_"tot" = sqrt(a_r^2 + a_t^2) = sqrt(16.0^2 + 6.0^2) = sqrt(256 + 36) = sqrt(292) approx boxed(17.1 "m/s"^2) $
]
)
#pagebreak()
// ============================================================================
// PAGE 16: SECTION 6 — TOP 7 SCORE KILLERS IN NEWTON'S LAWS
// ============================================================================
#section-banner("6", "Top 7 Score Killers in Newton's Laws & Dynamics", "Eliminate the highest-frequency FBD, friction, normal force, and drag traps.")
#table(
columns: (0.4fr, 1.8fr, 1.8fr, 2.0fr),
inset: 6.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[\#],
text(fill: white, weight: "bold")[The Common Mistake],
text(fill: white, weight: "bold")[Why It Fails],
text(fill: white, weight: "bold")[The First-Principles Fix],
[1],
[Drawing components ($m g sin theta$) or $m a$ / $F_c$ on graded FBDs],
[AP rubrics deduct points for extra vectors that are not actual forces.],
[Draw only physical forces ($m arrow(g), arrow(N), arrow(T), arrow(f)$) on the graded FBD; resolve components off to the side.],
[2],
[Blindly writing $N = m g$ or $N = m g cos theta$],
[Fails whenever vertical/perpendicular pushes, pulls, or radial accelerations exist.],
[Always solve $sum F_y = m a_y$ from your FBD to find $N$ explicitly.],
[3],
[Plugging $f_s = mu_s N$ when the block is stationary below threshold],
[$mu_s N$ is only the maximum ceiling—actual $f_s$ matches applied parallel force.],
[Use $f_s = mu_s N$ only when the prompt says "on the verge of slipping."],
[4],
[Tilting axes on a banked curve or conical pendulum],
[In circular turns, $arrow(a)_c$ is horizontal—tilting axes splits $arrow(a)_c$ across both axes!],
[Keep $+r$ strictly horizontal inward and $+y$ strictly vertical upward.],
[5],
[Using $T = m_2 g$ for a hanging mass that is accelerating],
[If $m_2$ accelerates downward ($a > 0$), $m_2 g - T = m_2 a arrow.r.double T < m_2 g$.],
[Write $sum F = m a$ for the hanging mass; $T = m g$ holds only when $a = 0$.],
[6],
[Using constant-$a$ equations when drag $F_d(v)$ or variable $F(t)$ acts],
[Acceleration changes continuously as speed builds toward terminal speed $v_t$.],
[Write $m (d v)/(d t) = sum F$ and separate variables with definite limits.],
[7],
[Dropping the minus sign or initial speed $v_0$ in drag integrals],
[Forgetting lower limit $v_0$ or sign of $(v - v_t)$ flips the exponential behavior.],
[Always set limits from $v_0$ to $v(t)$ and $0$ to $t$, and check $t = 0$ and $t arrow.r infinity$ limits.]
)
#v(8pt)
#callout(
"5-Minute Pre-Exam Dynamics Diagnostic Checklist",
[
- [ ] Clean FBD Audit: Are all arrows attached to the center/surface with zero component vectors or $m arrow(a)$ arrows drawn on the box?
- [ ] Normal Force Check: Did I compute $N$ from $sum F_"perp" = m a_"perp"$ rather than assuming $m g$?
- [ ] Friction Regime Check: Did I verify whether the object is static ($f_s <= mu_s N$) or sliding ($f_k = mu_k N$), and check friction direction if velocity reverses?
- [ ] Drag Limits Check: In $v(t)$, does plugging in $t = 0$ give $v_0$ and letting $t arrow.r infinity$ give $v_t$?
],
bg: warn-bg,
border: warn-amber
)
#pagebreak()
// ============================================================================
// PAGE 17: AP-STYLE FRQ 1 (STUDENT WORKSPACE)
// ============================================================================
#section-banner("6B", "Timed AP-Style FRQ 1: Coupled Wedge, Pulley & Threshold Slip", "Suggested Time: 15 Minutes • 15 Points • FBDs & Symbolic/Numerical")

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *Prompt:* Block $A$ of mass $m_A = 5.0 "kg"$ rests on a rough plane inclined at angle $theta = 37^degree$ above the horizontal ($sin 37^degree = 0.60$, $cos 37^degree = 0.80$). A light, inextensible string attached to Block $A$ runs parallel to the incline over an ideal, frictionless pulley at the top to a hanging bucket $B$ of initial mass $m_B = 1.0 "kg"$. The coefficients of friction between Block $A$ and the incline are $mu_s = 0.40$ and $mu_k = 0.25$. Use $g = 10 "m/s"^2$.

    - *(a)* *(4 pts)* On the dots below, draw and label the forces (not components) acting on Block $A$ and Bucket $B$ while the system remains at rest. Each force must be represented by a distinct arrow starting on, and pointing away from, the dot.
    - *(b)* *(3 pts)* Calculate the magnitude and direction of the static friction force $f_s$ acting on Block $A$ when $m_B = 1.0 "kg"$.
    - *(c)* *(4 pts)* Sand is slowly poured into Bucket $B$ until Block $A$ is on the verge of sliding *up* the incline. Calculate the total mass $m_"B, max"$ of Bucket $B$ plus sand at this threshold.
    - *(d)* *(4 pts)* Once Block $A$ begins sliding up the incline with total bucket mass $m_"B, max"$ from part (c), calculate the upward acceleration $a$ of Block $A$ and the tension $T$ in the string.
  ]
)

#v(5pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  block(
    width: 100%,
    height: 1.05in,
    stroke: 0.75pt + border-gray,
    fill: white,
    radius: 4pt,
    inset: 6pt,
    [
      #text(weight: "bold", size: 8pt, fill: navy)[FBD: Block $A$ (on $37^degree$ incline)]
      #align(center + horizon)[#circle(radius: 3pt, fill: navy)]
    ]
  ),
  block(
    width: 100%,
    height: 1.05in,
    stroke: 0.75pt + border-gray,
    fill: white,
    radius: 4pt,
    inset: 6pt,
    [
      #text(weight: "bold", size: 8pt, fill: navy)[FBD: Bucket $B$ (hanging)]
      #align(center + horizon)[#circle(radius: 3pt, fill: navy)]
    ]
  )
)

#v(5pt)
#block(
  width: 100%,
  height: 2.95in,
  stroke: 0.75pt + border-gray,
  radius: 4pt,
  inset: 8pt,
  [
    #text(fill: rgb("#94A3B8"), size: 8.5pt)[
      *WORKSPACE — Parts (b), (c), and (d):*
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 18: AP-STYLE FRQ 1 SCORING RUBRIC
// ============================================================================
#section-banner("6B", "FRQ 1 Official-Style Scoring Rubric (15 Points)", "Point-by-point grading breakdown for FBDs, static threshold, and kinetic acceleration.")

#table(
  columns: (0.6fr, 3.8fr, 0.8fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Scoring Criteria & Complete Solution],
  text(fill: white, weight: "bold")[Points],

  [*(a)*],
  [
    *Free-Body Diagrams (No components allowed):* \
    - *Block $A$:* Downward gravity $m_A arrow(g)$, normal force $arrow(N)$ perpendicular up-left from incline, string tension $arrow(T)$ parallel up the incline, and static friction $arrow(f)_s$ parallel *up* the incline (since $m_A g sin 37^degree = 30 "N" > m_B g = 10 "N"$). *(2 pts)* \
    - *Bucket $B$:* Downward gravity $m_B arrow(g)$ and upward string tension $arrow(T)$ (shorter arrow than $m_A arrow(g)$). *(1 pt)* \
    - *Penalty check:* Zero extraneous vectors or resolved components drawn on either dot. *(1 pt)*
  ],
  [*4 pts*],

  [*(b)*],
  [
    *Static friction force on Block $A$ at rest ($m_B = 1.0 "kg"$):* \
    - Tension from stationary Bucket $B$: $T = m_B g = (1.0 "kg")(10 "m/s"^2) = 10.0 "N"$ *(1 pt)* \
    - Down-ramp component of weight on $A$: $m_A g sin 37^degree = (5.0)(10)(0.60) = 30.0 "N"$ *(1 pt)* \
    - Equilibrium parallel to ramp: $T + f_s = m_A g sin 37^degree arrow.r.double f_s = 30.0 - 10.0 = boxed(20.0 "N up the incline")$ *(1 pt)*
  ],
  [*3 pts*],

  [*(c)*],
  [
    *Maximum bucket mass $m_"B, max"$ on verge of sliding UP the incline:* \
    - Normal force on $A$: $N = m_A g cos 37^degree = (5.0)(10)(0.80) = 40.0 "N"$ *(1 pt)* \
    - Max static friction (pointing *down* the incline to oppose upward slip): \
      $f_"s, max" = mu_s N = (0.40)(40.0) = 16.0 "N"$ *(1 pt)* \
    - Threshold tension & mass: $T_"max" = m_"B, max" g = m_A g sin 37^degree + f_"s, max" = 30.0 + 16.0 = 46.0 "N"$ *(1 pt)* \
    - $m_"B, max" = 46.0 / 10 = boxed(4.60 "kg")$ *(1 pt)*
  ],
  [*4 pts*],

  [*(d)*],
  [
    *Upward acceleration $a$ and string tension $T$ once sliding begins:* \
    - Kinetic friction pointing down the incline: $f_k = mu_k N = (0.25)(40.0) = 10.0 "N"$ *(1 pt)* \
    - Whole-system acceleration ($M_"tot" = 5.0 + 4.60 = 9.60 "kg"$): \
      $ a = (m_"B, max" g - m_A g sin 37^degree - f_k) / (m_A + m_"B, max") = (46.0 - 30.0 - 10.0) / 9.60 = 6.0 / 9.60 = boxed(0.625 "m/s"^2) $ *(2 pts)* \
    - String tension from Bucket $B$: $T = m_"B, max" (g - a) = (4.60)(10 - 0.625) = boxed(43.1 "N")$ *(1 pt)*
  ],
  [*4 pts*]
)

#pagebreak()

// ============================================================================
// PAGE 19: AP-STYLE FRQ 2 (STUDENT WORKSPACE)
// ============================================================================
#section-banner("6C", "Timed AP-Style FRQ 2: Velocity-Dependent Drag & Time Constant", "Suggested Time: 15 Minutes • 15 Points • Calculus ODE & Asymptotic Graphs")

#block(
  width: 100%,
  fill: rgb("#F8FAFC"),
  stroke: 0.75pt + border-gray,
  inset: 9pt,
  radius: 5pt,
  [
    *Prompt:* A small spherical probe of mass $m = 0.40 "kg"$ is released from rest ($v_0 = 0$) at $t = 0$ from a stationary drone and falls vertically downward ($+y$ downward) through a viscous atmosphere that exerts an upward resistive drag force $F_d = b v$, where $b = 0.80 "N" dot "s/m"$. Use $g = 10 "m/s"^2$.

    - *(a)* *(2 pts)* Write Newton's Second Law in differential form for the falling probe in terms of $m, g, b, v$, and $t$.
    - *(b)* *(5 pts)* Using separation of variables and explicit integration limits, derive the probe's downward velocity $v(t)$ as a function of time $t$.
    - *(c)* *(3 pts)* Calculate the probe's terminal velocity $v_t$, its characteristic time constant $tau$, and its speed at $t = 0.50 "s"$.
    - *(d)* *(2 pts)* Derive an expression for the probe's acceleration $a(t)$ for $t >= 0$.
    - *(e)* *(3 pts)* On the axes below, sketch $v(t)$ vs. $t$ and $a(t)$ vs. $t$ from $t = 0$ to $t = 2.5 "s"$, clearly labeling initial values and horizontal asymptotes.
  ]
)

#v(5pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  block(
    width: 100%,
    height: 0.95in,
    stroke: 0.75pt + border-gray,
    fill: white,
    radius: 4pt,
    inset: 6pt,
    [
      #text(weight: "bold", size: 8pt, fill: navy)[Sketch: $v(t)$ vs. $t$]
      #box(width: 100%, height: 60pt)[
        #place(bottom + left, dx: 18pt, dy: -6pt)[#line(length: 84%, stroke: 1pt + navy)]
        #place(bottom + left, dx: 18pt, dy: -6pt)[#line(angle: 90deg, length: 48pt, stroke: 1pt + navy)]
      ]
    ]
  ),
  block(
    width: 100%,
    height: 0.95in,
    stroke: 0.75pt + border-gray,
    fill: white,
    radius: 4pt,
    inset: 6pt,
    [
      #text(weight: "bold", size: 8pt, fill: navy)[Sketch: $a(t)$ vs. $t$]
      #box(width: 100%, height: 60pt)[
        #place(bottom + left, dx: 18pt, dy: -6pt)[#line(length: 84%, stroke: 1pt + navy)]
        #place(bottom + left, dx: 18pt, dy: -6pt)[#line(angle: 90deg, length: 48pt, stroke: 1pt + navy)]
      ]
    ]
  )
)

#v(5pt)
#block(
  width: 100%,
  height: 3.05in,
  stroke: 0.75pt + border-gray,
  radius: 4pt,
  inset: 8pt,
  [
    #text(fill: rgb("#94A3B8"), size: 8.5pt)[
      *WORKSPACE — Parts (a), (b), (c), and (d):*
    ]
  ]
)

#pagebreak()

// ============================================================================
// PAGE 20: AP-STYLE FRQ 2 SCORING RUBRIC
// ============================================================================
#section-banner("6C", "FRQ 2 Official-Style Scoring Rubric (15 Points)", "Point-by-point grading breakdown for drag separation of variables and asymptotic plots.")

#table(
  columns: (0.6fr, 3.8fr, 0.8fr),
  inset: 6.5pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Scoring Criteria & Complete Solution],
  text(fill: white, weight: "bold")[Points],

  [*(a)*],
  [
    *Differential equation of motion ($+y$ downward):* \
    - Gravity $+m g$ downward and drag $-b v$ upward: $m g - b v = m (d v)/(d t)$ *(1 pt)* \
    - Standard form: $boxed((d v)/(d t) = g - (b / m) v)$ *(1 pt)*
  ],
  [*2 pts*],

  [*(b)*],
  [
    *Separation of variables and integration:* \
    - Separating variables: $(d v)/(g - (b/m) v) = d t$ *(1 pt)* \
    - Applying definite limits ($v = 0$ at $t = 0$ to $v$ at $t$): \
      $ integral_0^v (d v')/(g - (b/m) v') = integral_0^t d t' $ *(1 pt)* \
    - Evaluating natural logarithm: $-(m / b) ln((g - (b/m) v) / g) = t$ *(1 pt)* \
    - Exponentiating and isolating $v(t)$: \
      $ 1 - (b / (m g)) v = e^(-(b/m) t) arrow.r.double boxed(v(t) = (m g) / b (1 - e^(-(b/m) t))) $ *(2 pts)*
  ],
  [*5 pts*],

  [*(c)*],
  [
    *Terminal speed $v_t$, time constant $tau$, and speed at $t = 0.50 "s"$:* \
    - $v_t = (m g) / b = ((0.40 "kg")(10 "m/s"^2)) / (0.80 "N" dot "s/m") = boxed(5.0 "m/s")$ *(1 pt)* \
- $tau = m / b = 0.40 / 0.80 = boxed(0.50 "s")$ (1 pt) 
- At $t = 0.50 "s" = 1 tau$: $v(0.50) = 5.0 (1 - e^(-1)) = 5.0 (0.632) = boxed(3.16 "m/s")$ (1 pt)
],
[3 pts],
[(d)],
[
Acceleration function $a(t)$: 
- Differentiating $v(t)$ with respect to $t$: 
$ a(t) = (d v)/(d t) = (m g / b)(b / m) e^(-(b/m) t) = boxed(g e^(-(b/m) t) = 10 e^(-2.0 t) "m/s"^2) $ (2 pts)
],
[2 pts],
[(e)],
[
Asymptotic graphs: 
- $v(t)$ vs. $t$: Starts at $(0, 0)$, concave down throughout, approaching dashed horizontal asymptote at $v_t = 5.0 "m/s"$. (1.5 pts) 
- $a(t)$ vs. $t$: Starts at $(0, 10 "m/s"^2)$, concave up throughout, decaying exponentially toward asymptote $a = 0$. (1.5 pts)
],
[3 pts]
)
#pagebreak()
// ============================================================================
// PAGE 21: TIMED FRQs 3 & 4 (BANKED CURVE & VERTICAL LOOP) + MASTER KEY
// ============================================================================
#section-banner("6D", "Timed AP-Style FRQs 3 & 4 + Master Scoring Key", "15 Minutes Each • 15 Points Each • Circular Dynamics & Vertical Loop")
#grid(
columns: (1fr, 1fr),
gutter: 10pt,
[
#block(
width: 100%,
fill: rgb("#F8FAFC"),
stroke: 0.75pt + border-gray,
inset: 8pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 9pt)[FRQ 3: Conical Pendulum & Critical Speed (15 pts)]
#v(2pt)
A bob of mass $m = 0.50 "kg"$ hangs from a light string of length $L = 1.25 "m"$ attached to a vertical rotating shaft. As the shaft spins at angular speed $omega$, the string makes angle $theta = 37^degree$ with the vertical ($sin 37^degree = 0.60, cos 37^degree = 0.80$). Use $g = 10 "m/s"^2$.
- (a) (3 pts) Find the circular path radius $r$ of the bob.
- (b) (4 pts) Calculate the string tension $T$.
- (c) (4 pts) Calculate the bob's tangential speed $v$ and angular speed $omega$.
- (d) (4 pts) Find the minimum angular speed $omega_"min"$ below which the bob hangs straight down ($theta = 0$).
]
)
],
[
#block(
width: 100%,
fill: rgb("#F8FAFC"),
stroke: 0.75pt + border-gray,
inset: 8pt,
radius: 5pt,
[
#text(weight: "bold", fill: accent-blue, size: 9pt)[FRQ 4: Vertical Loop-the-Loop Track (15 pts)]
#v(2pt)
A small block of mass $m = 0.20 "kg"$ slides inside a frictionless vertical circular loop of radius $R = 0.80 "m"$. At the top of the loop, the track exerts a downward normal force $N_"top" = 1.0 "N"$ on the block. Use $g = 10 "m/s"^2$.
- (a) (4 pts) Calculate the block's speed $v_"top"$ at the top of the loop.
- (b) (3 pts) Find the minimum speed $v_"min, top"$ required to maintain contact at the top.
- (c) (4 pts) Using energy conservation, find the speed $v_"bot"$ at the bottom of the loop.
- (d) (4 pts) Calculate the upward normal force $N_"bot"$ at the bottom of the loop.
]
)
]
)
#v(6pt)
#text(weight: "bold", fill: navy, size: 9.5pt)[Official-Style Master Scoring Key — FRQ 3 & FRQ 4]
#v(3pt)
#table(
columns: (0.8fr, 2.6fr, 2.6fr),
inset: 5.5pt,
stroke: 0.6pt + border-gray,
fill: (x, y) => if y == 0 { navy } else if calc.odd(y) { rgb("#F8FAFC") } else { white },
text(fill: white, weight: "bold")[Part],
text(fill: white, weight: "bold")[FRQ 3 Solution & Point Breakdown (15 pts)],
text(fill: white, weight: "bold")[FRQ 4 Solution & Point Breakdown (15 pts)],
[(a)],
[
Radius: $r = L sin 37^degree = (1.25)(0.60) = boxed(0.75 "m")$ (3 pts)
],
[
Top Radial Law: $N_"top" + m g = (m v_"top"^2) / R$ (2 pts) 
$1.0 + 2.0 = (0.20 v_"top"^2) / 0.80 arrow.r.double v_"top"^2 = 12 arrow.r.double v_"top" = boxed(3.46 "m/s")$ (2 pts)
],
[(b)],
[
Vertical Balance: $T cos 37^degree = m g$ (2 pts) 
$T = ((0.50)(10)) / 0.80 = boxed(6.25 "N")$ (2 pts)
],
[
Breakaway ($N_"top" = 0$): $m g = (m v_"min"^2) / R$ (1 pt) 
$v_"min, top" = sqrt(g R) = sqrt((10)(0.80)) = boxed(2.83 "m/s")$ (2 pts)
],
[(c)],
[
Radial Law: $T sin 37^degree = (m v^2) / r arrow.r.double (6.25)(0.60) = (0.50 v^2) / 0.75$ (2 pts) 
$v = boxed(2.37 "m/s")$, $omega = v / r = 2.37 / 0.75 = boxed(3.16 "rad/s")$ (2 pts)
],
[
Energy ($Delta h = 2 R = 1.60 "m"$): $1/2 m v_"bot"^2 = 1/2 m v_"top"^2 + m g (2 R)$ (2 pts) 
$v_"bot"^2 = 12 + 2(10)(1.60) = 44 arrow.r.double v_"bot" = boxed(6.63 "m/s")$ (2 pts)
],
[(d)],
[
Small-Angle Limit ($cos theta = g / (omega^2 L) <= 1$): (2 pts) 
$omega_"min" = sqrt(g / L) = sqrt(10 / 1.25) = sqrt(8) = boxed(2.83 "rad/s")$ (2 pts)
],
[
Bottom Radial Law: $N_"bot" - m g = (m v_"bot"^2) / R$ (2 pts) 
$N_"bot" = 2.0 + ((0.20)(44)) / 0.80 = 2.0 + 11.0 = boxed(13.0 "N")$ (2 pts)
]
)