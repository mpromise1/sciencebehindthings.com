// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 2 STUDY GUIDE (Videos 2.1 – 2.4)
// Compile: typst compile unit_02_study_guide.typ
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (x: 0.65in, y: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#64748B"))
      *ScienceBehindThings.com* — AP Physics C: Mechanics | Unit 2 Study Guide
      #h(1fr)
      Page #counter(page).display()
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: [
    #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    #set text(size: 8pt, fill: rgb("#64748B"))
    © ScienceBehindThings.com — Calculus-Based AP Physics C Mastery Series
    #h(1fr)
    Pair with Videos 2.1 – 2.4
  ]
)

#set text(font: "New Computer Modern", size: 10pt, fill: rgb("#0F172A"))
#set par(justify: false, leading: 0.62em)

// Custom Helper Boxes
#let concept-box(title, accent, body) = {
  block(
    width: 100%,
    inset: 10pt,
    radius: 4pt,
    fill: rgb("#F8FAFC"),
    stroke: (left: 3.5pt + accent, top: 0.5pt + rgb("#E2E8F0"), right: 0.5pt + rgb("#E2E8F0"), bottom: 0.5pt + rgb("#E2E8F0")),
    [
      #text(weight: "bold", size: 10.5pt, fill: accent)[#title]
      #v(3pt)
      #body
    ]
  )
}

#let eq-pill(eq) = {
  box(
    inset: (x: 8pt, y: 5pt),
    radius: 3pt,
    fill: rgb("#EFF6FF"),
    stroke: 0.75pt + rgb("#93C5FD"),
    eq
  )
}

#let trap-box(body) = {
  block(
    width: 100%,
    inset: 8pt,
    radius: 4pt,
    fill: rgb("#FEF2F2"),
    stroke: (left: 3pt + rgb("#DC2626"), top: 0.5pt + rgb("#FECACA"), right: 0.5pt + rgb("#FECACA"), bottom: 0.5pt + rgb("#FECACA")),
    [
      #text(weight: "bold", size: 9.5pt, fill: rgb("#B91C1C"))[AP Exam Trap Check: ]
      #text(size: 9.5pt, fill: rgb("#7F1D1D"))[#body]
    ]
  )
}

// ============================================================================
// TITLE BANNER
// ============================================================================
#block(
  width: 100%,
  inset: 14pt,
  radius: 6pt,
  fill: rgb("#0F172A"),
  [
    #text(size: 9pt, weight: "bold", fill: rgb("#38BDF8"))[AP PHYSICS C: MECHANICS — UNIT 2 MASTERY PACKET]
    #v(2pt)
    #text(size: 18pt, weight: "bold", fill: white)[Force, Friction, Circular Motion & Drag ODEs]
    #v(3pt)
    #text(size: 9.5pt, fill: rgb("#CBD5E1"))[
      Companion Study Guide & Equation Reference for Videos 2.1 – 2.4 • ScienceBehindThings.com
    ]
  ]
)

#v(8pt)

// ============================================================================
// MODULE 2.1: LINEAR DRAG & DIFFERENTIAL EQUATIONS
// ============================================================================
#concept-box("2.1 Linear Drag Forces & Separation of Variables (Video 2.1)", rgb("#2563EB"))[
  At low speeds through a viscous fluid, resistive drag scales linearly with velocity: $arrow(F)_d = -b arrow(v)$. Setting downward as $+y$ for a falling mass $m$:

  #grid(
    columns: (1fr, 1fr),
    gutter: 12pt,
    [
      *1. Differential Equation & Terminal Velocity*
      $ m (d v)/(d t) = m g - b v $
      At terminal velocity ($t -> infinity$), $(d v)/(d t) -> 0$:
      #v(2pt)
      #eq-pill($ v_T = (m g)/b $)
      #v(4pt)
      *2. Time Constant ($tau$)*
      #v(2pt)
      #eq-pill($ tau = m/b $)
      At $t = tau$, speed reaches $1 - e^(-1) approx 63.2%$ of $v_T$.
    ],
    [
      *3. Separation of Variables Solution*
      $ integral_0^v (d v)/(v - v_T) = integral_0^t -b/m d t $
      $ ln((v_T - v)/v_T) = -(b/m) t $
      #v(2pt)
      #eq-pill($ v(t) = v_T (1 - e^(-t/tau)) $)
      #v(4pt)
      *4. Boundary Verification (FRQ Check)*
      - $t = 0 ==> v(0) = v_T (1 - 1) = 0$
      - $t -> infinity ==> v(infinity) = v_T$
    ]
  )
]

#v(6pt)

// ============================================================================
// MODULE 2.2: STATIC VS. KINETIC FRICTION & INCLINED PLANES
// ============================================================================
#concept-box("2.2 Friction & Inclined Plane Vector Decomposition (Video 2.2)", rgb("#0D9488"))[
  #grid(
    columns: (1.05fr, 0.95fr),
    gutter: 12pt,
    [
      *Static vs. Kinetic Regimes*
      - *Static Friction:* Self-adjusting force up to breakaway threshold:
        $ f_s <= mu_s N quad text("where") quad f_(s,max) = mu_s N $
      - *Kinetic Friction:* Constant sliding resistance once bonds break:
        $ f_k = mu_k N quad (mu_s > mu_k) $
      - *Critical Angle of Repose ($theta_c$):* At verge of slip ($a = 0$):
        $ m g sin theta_c = mu_s (m g cos theta_c) ==> #eq-pill($ tan theta_c = mu_s $) $
    ],
    [
      *Tilted Coordinate Protocol (Angle $theta$)*
      Always align axes *parallel* ($parallel$) and *perpendicular* ($perp$) to the ramp surface:
      - *Perpendicular ($Sigma F_perp = 0$):*
        $ N - m g cos theta = 0 ==> N = m g cos theta $
      - *Parallel ($Sigma F_parallel = m a$):*
        $ m g sin theta - f = m a $
      - *Sliding Acceleration (Kinetic):*
        $ a = g (sin theta - mu_k cos theta) $
    ]
  )
]

#v(4pt)
#trap-box[
  Never assume $N = m g$ automatically. On an incline with no extra vertical pushes, $N = m g cos theta$. If an external force pulls upward at angle $phi$, subtract its vertical component: $N = m g cos theta - F sin phi$.
]

#pagebreak()

// ============================================================================
// MODULE 2.3: UNIFORM CIRCULAR MOTION & BANKED CURVES
// ============================================================================
#concept-box("2.3 Uniform Circular Motion, Conical Pendulums & Banked Curves (Video 2.3)", rgb("#7C3AED"))[
  An object moving in a circle of radius $r$ at constant speed $v$ has velocity tangent to the path ($arrow(v) perp arrow(r)$) and inward radial acceleration:
  #align(center)[
    #eq-pill($ a_c = v^2/r = omega^2 r $) #h(14pt) #eq-pill($ Sigma F_r = m v^2/r $)
  ]
  #v(4pt)

  #grid(
    columns: (1fr, 1fr),
    gutter: 12pt,
    [
      *Conical Pendulum (String Angle $theta$)*
      - Vertical equilibrium: $T cos theta = m g$
      - Radial inward net force: $T sin theta = m v^2 / r$
      - Dividing equations eliminates $T$ and $m$:
      #v(2pt)
      #eq-pill($ tan theta = v^2/(r g) $)
    ],
    [
      *Frictionless Banked Curve (Bank Angle $theta$)*
      - Vertical equilibrium: $N cos theta = m g$
      - Horizontal inward normal component: $N sin theta = m v^2 / r$
      - Ideal no-slip design speed:
      #v(2pt)
      #eq-pill($ v_"design" = sqrt(r g tan theta) $)
    ]
  )
]

#v(4pt)
#trap-box[
  *Never draw "$F_c$" as a separate force on an AP Free-Body Diagram.* Centripetal force is strictly the inward radial sum of real physical forces (tension, normal force, gravity, or static friction).
]

#v(6pt)

// ============================================================================
// MODULE 2.4: QUADRATIC DRAG & TERMINAL VELOCITY
// ============================================================================
#concept-box("2.4 Quadratic Air Resistance & Terminal Velocity (Video 2.4)", rgb("#D97706"))[
  At higher speeds (projectiles, skydivers, baseballs), drag scales with $v^2$: $F_d = c v^2$, where $c = 1/2 rho C_d A$.

  #grid(
    columns: (1fr, 1fr),
    gutter: 12pt,
    [
      *1. Nonlinear ODE & Terminal Speed*
      $ m (d v)/(d t) = m g - c v^2 $
      Setting $(d v)/(d t) = 0$ at terminal equilibrium:
      #v(2pt)
      #eq-pill($ v_t = sqrt((m g)/c) = sqrt((2 m g)/(rho C_d A)) $)
    ],
    [
      *2. Analytical Velocity Profile*
      Integrating via partial fractions yields:
      #v(2pt)
      #eq-pill($ v(t) = v_t tanh((g t)/v_t) $)
      #v(2pt)
      - Initial slope ($t = 0$): $(d v)/(d t) = g$
      - Horizontal asymptote ($t -> infinity$): $v = v_t$
    ]
  )
]

#v(6pt)

// ============================================================================
// QUICK EXAM COMPARISON TABLE
// ============================================================================
#text(weight: "bold", size: 11pt, fill: rgb("#0F172A"))[Unit 2 Quick-Reference Comparison: Linear vs. Quadratic Drag]
#v(4pt)

#table(
  columns: (1.2fr, 1.4fr, 1.4fr),
  inset: 7pt,
  align: left,
  fill: (col, row) => if row == 0 { rgb("#0F172A") } else if calc.odd(row) { rgb("#F8FAFC") } else { white },
  stroke: 0.5pt + rgb("#CBD5E1"),
  [#text(fill: white, weight: "bold")[Property]],
  [#text(fill: white, weight: "bold")[Linear Drag (Video 2.1)]],
  [#text(fill: white, weight: "bold")[Quadratic Drag (Video 2.4)]],

  [*Drag Force Law*], [$F_d = b v$], [$F_d = c v^2 = 1/2 rho C_d A v^2$],
  [*Newton's 2nd Law ODE*], [$m (d v)/(d t) = m g - b v$], [$m (d v)/(d t) = m g - c v^2$],
  [*Terminal Velocity*], [$v_T = (m g)/b$], [$v_t = sqrt((m g)/c)$],
  [*Mass Scaling of $v_T$*], [$v_T prop m$ (doubling mass doubles $v_T$)], [$v_t prop sqrt(m)$ (4x mass doubles $v_t$)],
  [*Closed-Form $v(t)$*], [$v(t) = v_T (1 - e^(-t/tau))$], [$v(t) = v_t tanh((g t)/v_t)$],
)
