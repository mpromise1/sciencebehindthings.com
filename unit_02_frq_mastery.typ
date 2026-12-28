// ============================================================================
// AP PHYSICS C: MECHANICS — UNIT 2 FRQ MASTERY BANK (3 × 15-Point Problems)
// Compile: typst compile unit_02_frq_mastery.typ
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (x: 0.65in, y: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: rgb("#64748B"))
      *ScienceBehindThings.com* — AP Physics C: Mechanics | Unit 2 FRQ Mastery Bank
      #h(1fr)
      Page #counter(page).display()
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: [
    #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    #set text(size: 8pt, fill: rgb("#64748B"))
    © ScienceBehindThings.com — AP Physics C: Mechanics FRQ Mastery Series
    #h(1fr)
    Unit 2: Force & Translational Dynamics
  ]
)

#set text(font: "New Computer Modern", size: 10pt, fill: rgb("#0F172A"))
#set par(justify: false, leading: 0.62em)

#let problem-header(num, title, pts) = {
  block(
    width: 100%,
    inset: 10pt,
    radius: 5pt,
    fill: rgb("#0F172A"),
    [
      #text(size: 9pt, weight: "bold", fill: rgb("#38BDF8"))[FREE-RESPONSE QUESTION #num • #pts POINTS]
      #v(2pt)
      #text(size: 13pt, weight: "bold", fill: white)[#title]
    ]
  )
}

#let rubric-box(title, body) = {
  block(
    width: 100%,
    inset: 10pt,
    radius: 4pt,
    fill: rgb("#F8FAFC"),
    stroke: (left: 3.5pt + rgb("#16A34A"), top: 0.5pt + rgb("#CBD5E1"), right: 0.5pt + rgb("#CBD5E1"), bottom: 0.5pt + rgb("#CBD5E1")),
    [
      #text(weight: "bold", size: 10.5pt, fill: rgb("#15803D"))[#title]
      #v(4pt)
      #body
    ]
  )
}

#let pt-badge(p) = {
  box(
    inset: (x: 5pt, y: 2pt),
    radius: 3pt,
    fill: rgb("#DCFCE7"),
    stroke: 0.5pt + rgb("#86EFAC"),
    text(size: 8.5pt, weight: "bold", fill: rgb("#166534"))[#p]
  )
}

// ============================================================================
// PROBLEM 2.1: COUPLED INCLINED ATWOOD SYSTEM WITH FRICTION
// ============================================================================
#problem-header("2.1", "Coupled Inclined Plane & Hanging Mass with Friction", "15")
#v(6pt)

A block of mass $m_1$ rests on a rough plane inclined at an angle $theta$ above the horizontal. The coefficients of static and kinetic friction between block $m_1$ and the incline are $mu_s$ and $mu_k$, respectively ($mu_s > mu_k$). A light, inextensible string attached to $m_1$ passes over a frictionless, massless pulley at the top of the incline and connects to a hanging block of mass $m_2$. Express all answers in terms of $m_1$, $m_2$, $theta$, $mu_s$, $mu_k$, and fundamental constants as appropriate.

#v(4pt)
*(a)* On the axes/descriptions below, clearly list all forces acting on block $m_1$ and block $m_2$ when the system is on the verge of accelerating up the incline. *(3 points)*

*(b)* Derive an expression for the maximum hanging mass $m_(2,max)$ for which the system remains at rest without slipping up the incline. *(4 points)*

*(c)* Suppose $m_2 > m_(2,max)$ so that block $m_1$ accelerates up the incline while block $m_2$ accelerates downward. Derive an expression for the magnitude of the acceleration $a$ of the system. *(4 points)*

*(d)* Derive an expression for the tension $T$ in the string while the blocks are accelerating as described in part (c). *(4 points)*

#v(8pt)
#rubric-box("Scoring Rubric & Complete Solution — Problem 2.1 (15 Points)")[
  *Part (a) — Force Identification [3 Points]*
  - #pt-badge("+1 pt") Block $m_1$: Downward gravitational force $m_1 arrow(g)$ and normal force $arrow(N)$ perpendicular to and away from the incline surface.
  - #pt-badge("+1 pt") Block $m_1$: String tension $arrow(T)$ directed up and parallel to the incline, and static friction $arrow(f)_s$ directed down and parallel to the incline (opposing impending upward slip).
  - #pt-badge("+1 pt") Block $m_2$: Downward gravitational force $m_2 arrow(g)$ and upward string tension $arrow(T)$ (equal in magnitude to tension on $m_1$).

  #v(4pt)
  *Part (b) — Maximum Stationary Hanging Mass [4 Points]*
  - #pt-badge("+1 pt") Normal force equilibrium perpendicular to incline: $N - m_1 g cos theta = 0 ==> N = m_1 g cos theta$.
  - #pt-badge("+1 pt") Maximum static friction at verge of slip: $f_(s,max) = mu_s N = mu_s m_1 g cos theta$.
  - #pt-badge("+1 pt") Parallel equilibrium for $m_1$ and vertical equilibrium for $m_2$:
    $ T - m_1 g sin theta - f_(s,max) = 0 quad "and" quad m_(2,max) g - T = 0 $
  - #pt-badge("+1 pt") Eliminating $T$ and $g$:
    $ m_(2,max) = m_1 (sin theta + mu_s cos theta) $

  #v(4pt)
  *Part (c) — System Acceleration [4 Points]*
  - #pt-badge("+1 pt") Kinetic friction replaces static friction: $f_k = mu_k N = mu_k m_1 g cos theta$.
  - #pt-badge("+1 pt") Coupled Newton's Second Law equations along direction of motion:
    $ T - m_1 g sin theta - mu_k m_1 g cos theta = m_1 a $
    $ m_2 g - T = m_2 a $
  - #pt-badge("+1 pt") Adding both equations to eliminate internal tension $T$:
    $ m_2 g - m_1 g (sin theta + mu_k cos theta) = (m_1 + m_2) a $
  - #pt-badge("+1 pt") Solving explicitly for acceleration $a$:
    $ a = g (m_2 - m_1 (sin theta + mu_k cos theta))/(m_1 + m_2) $

  #v(4pt)
  *Part (d) — Dynamic String Tension [4 Points]*
  - #pt-badge("+1 pt") Substituting $a$ back into $T = m_2 (g - a)$:
    $ T = m_2 g [ 1 - (m_2 - m_1 (sin theta + mu_k cos theta))/(m_1 + m_2) ] $
  - #pt-badge("+2 pts") Combining over common denominator $(m_1 + m_2)$ and simplifying numerator:
    $ T = m_2 g (m_1 + m_2 - m_2 + m_1 (sin theta + mu_k cos theta))/(m_1 + m_2) $
  - #pt-badge("+1 pt") Final simplified expression:
    $ T = (m_1 m_2 g (1 + sin theta + mu_k cos theta))/(m_1 + m_2) $
]

#pagebreak()

// ============================================================================
// PROBLEM 2.2: BANKED CURVE WITH STATIC FRICTION
// ============================================================================
#problem-header("2.2", "Banked Curve Dynamics with Static Friction", "15")
#v(6pt)

A car of mass $m$ travels around a circular roadway of radius $R$ banked at an angle $theta$ above the horizontal. The coefficient of static friction between the tires and the road surface is $mu_s$, where $tan theta < 1 / mu_s$. Express all answers in terms of $m$, $R$, $theta$, $mu_s$, and fundamental constants as appropriate.

#v(4pt)
*(a)* For a frictionless surface ($mu_s = 0$), derive the ideal design speed $v_0$ at which the car rounds the turn without sliding up or down the bank. *(4 points)*

*(b)* Now include static friction ($mu_s > 0$). Suppose the car travels faster than $v_0$ and is on the verge of skidding *up* the incline. Write Newton's Second Law in both the horizontal (radial inward) and vertical directions. *(4 points)*

*(c)* Using your equations from part (b), derive an expression for the maximum safe speed $v_max$ without skidding up the bank. *(5 points)*

*(d)* Explain briefly how your expression in part (c) would change if the car traveled *slower* than $v_0$ and was on the verge of sliding *down* the incline ($v_min$). *(2 points)*

#v(8pt)
#rubric-box("Scoring Rubric & Complete Solution — Problem 2.2 (15 Points)")[
  *Part (a) — Frictionless Design Speed [4 Points]*
  - #pt-badge("+1 pt") Choose horizontal (radial inward) and vertical axes (do not tilt axes along the ramp, because acceleration $a_c$ is purely horizontal).
  - #pt-badge("+1 pt") Vertical equilibrium: $N cos theta - m g = 0 ==> N cos theta = m g$.
  - #pt-badge("+1 pt") Horizontal centripetal equation: $N sin theta = m v_0^2 / R$.
  - #pt-badge("+1 pt") Dividing horizontal by vertical equation:
    $ tan theta = v_0^2/(R g) ==> v_0 = sqrt(R g tan theta) $

  #v(4pt)
  *Part (b) — High-Speed Force Equations with Static Friction [4 Points]*
  - #pt-badge("+1 pt") When $v > v_0$, impending slip is up the bank, so maximum static friction $f_s = mu_s N$ points *down* the incline (inward and downward).
  - #pt-badge("+1.5 pts") Vertical equilibrium ($Sigma F_y = 0$):
    $ N cos theta - f_s sin theta - m g = 0 ==> N (cos theta - mu_s sin theta) = m g $
  - #pt-badge("+1.5 pts") Horizontal radial inward equation ($Sigma F_r = m v_max^2 / R$):
    $ N sin theta + f_s cos theta = m v_max^2 / R ==> N (sin theta + mu_s cos theta) = m v_max^2 / R $

  #v(4pt)
  *Part (c) — Derivation of Maximum Safe Speed [5 Points]*
  - #pt-badge("+2 pts") Divide the horizontal equation by the vertical equation to eliminate $N$ and $m$:
    $ (N (sin theta + mu_s cos theta))/(N (cos theta - mu_s sin theta)) = (m v_max^2 / R)/(m g) = v_max^2/(R g) $
  - #pt-badge("+2 pts") Divide numerator and denominator on the left-hand side by $cos theta$:
    $ v_max^2/(R g) = (tan theta + mu_s)/(1 - mu_s tan theta) $
  - #pt-badge("+1 pt") Take the square root:
    $ v_max = sqrt(R g (tan theta + mu_s)/(1 - mu_s tan theta)) $

  #v(4pt)
  *Part (d) — Minimum Speed Threshold [2 Points]*
  - #pt-badge("+1 pt") For $v < v_0$, impending slip is *down* the incline, reversing the direction of static friction $arrow(f)_s$ so it points *up* the bank.
  - #pt-badge("+1 pt") Reversing the sign of $mu_s$ yields:
    $ v_min = sqrt(R g (tan theta - mu_s)/(1 + mu_s tan theta)) $
]

#pagebreak()

// ============================================================================
// PROBLEM 2.3: LINEAR DRAG CALCULUS & POSITION INTEGRATION
// ============================================================================
#problem-header("2.3", "Linear Drag Differential Equation, Terminal Velocity & Position", "15")
#v(6pt)

A small spherical bead of mass $m$ is released from rest ($v(0) = 0$, $y(0) = 0$) at $t = 0$ inside a deep column of viscous oil. As the bead falls downward (taken as the $+y$ direction), the oil exerts an upward linear resistive force of magnitude $F_d = b v$, where $b$ is a positive constant. Express all answers in terms of $m$, $b$, $g$, $t$, and fundamental constants as appropriate.

#v(4pt)
*(a)* Write a differential equation for the velocity $v(t)$ of the bead and determine its terminal velocity $v_T$. *(3 points)*

*(b)* Using separation of variables, integrate your differential equation to derive the velocity $v(t)$ as a function of time $t$. *(5 points)*

*(c)* Integrate $v(t)$ to derive an expression for the downward position $y(t)$ of the bead as a function of time $t$. *(4 points)*

*(d)* Sketch the graph of acceleration $a(t)$ vs. time $t$ from $t = 0$ to $t >> m/b$, clearly labeling the vertical intercept and horizontal asymptote. *(3 points)*

#v(8pt)
#rubric-box("Scoring Rubric & Complete Solution — Problem 2.3 (15 Points)")[
  *Part (a) — Differential Equation & Terminal Velocity [3 Points]*
  - #pt-badge("+1 pt") Newton's Second Law in $+y$ (downward) direction: $m g - b v = m a$.
  - #pt-badge("+1 pt") Writing as a first-order differential equation:
    $ m (d v)/(d t) = m g - b v $
  - #pt-badge("+1 pt") Setting $(d v)/(d t) = 0$ at terminal equilibrium:
    $ m g - b v_T = 0 ==> v_T = (m g)/b $

  #v(4pt)
  *Part (b) — Separation of Variables for $v(t)$ [5 Points]*
  - #pt-badge("+1 pt") Factor and separate variables with proper limits ($v = 0$ at $t = 0$):
    $ (d v)/(d t) = -b/m (v - (m g)/b) ==> integral_0^v (d v)/(v - v_T) = integral_0^t -b/m d t $
  - #pt-badge("+2 pts") Evaluate both definite integrals carefully:
    $ ln|(v - v_T)/(-v_T)| = ln((v_T - v)/v_T) = -(b/m) t $
  - #pt-badge("+1 pt") Exponentiate both sides:
    $ (v_T - v)/v_T = e^(-(b/m) t) ==> v(t) = v_T (1 - e^(-(b/m) t)) $
  - #pt-badge("+1 pt") Substitute $v_T = (m g)/b$:
    $ v(t) = (m g)/b (1 - e^(-(b/m) t)) $

  #v(4pt)
  *Part (c) — Integration for Position $y(t)$ [4 Points]*
  - #pt-badge("+1 pt") Set up definite integral using $v(t) = (d y)/(d t)$ and $y(0) = 0$:
    $ y(t) = integral_0^t (m g)/b (1 - e^(-(b/m) t')) d t' $
  - #pt-badge("+2 pts") Evaluate antiderivative of both terms:
    $ y(t) = (m g)/b [ t' + m/b e^(-(b/m) t') ]_0^t = (m g)/b [ (t + m/b e^(-(b/m) t)) - (0 + m/b) ] $
  - #pt-badge("+1 pt") Final simplified position function:
    $ y(t) = (m g)/b t - (m^2 g)/b^2 (1 - e^(-(b/m) t)) $

  #v(4pt)
  *Part (d) — Acceleration vs. Time Graph Behavior [3 Points]*
  - #pt-badge("+1 pt") Differentiating $v(t)$ yields $a(t) = (d v)/(d t) = g e^(-(b/m) t)$, a concave-up exponential decay curve.
  - #pt-badge("+1 pt") Vertical intercept at $t = 0$ clearly labeled as $a(0) = g$.
  - #pt-badge("+1 pt") Curve approaches the horizontal time axis ($a = 0$) asymptotically as $t -> infinity$.
]
