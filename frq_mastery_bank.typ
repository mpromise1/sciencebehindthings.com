#set page(paper: "us-letter", margin: (x: 0.72in, y: 0.68in), numbering: "1")
#set text(font: "New Computer Modern", size: 10.5pt)
#set par(justify: true, leading: 0.65em)

// --- REUSABLE STYLING BLOCKS ---
#let problem-box(title, body) = block(
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 3pt + rgb("#1b365d")),
  inset: 12pt,
  radius: 3pt,
  [
    #text(weight: "bold", fill: rgb("#1b365d"), size: 11pt)[#title]
    #v(4pt)
    #body
  ]
)

#let rubric-table(..rows) = table(
  columns: (auto, 1fr, auto),
  inset: 7pt,
  stroke: 0.5pt + rgb("#cccccc"),
  fill: (col, row) => if row == 0 { rgb("#1b365d") } else if calc.odd(row) { rgb("#f9fbfd") } else { white },
  text(fill: white, weight: "bold")[Part],
  text(fill: white, weight: "bold")[Scoring Criteria & Derivation Step],
  text(fill: white, weight: "bold")[Pts],
  ..rows
)

// --- DOCUMENT HEADER ---
#align(center)[
  #text(size: 18pt, weight: "bold", fill: rgb("#1b365d"))[AP Physics C: Mechanics — FRQ Mastery Bank] \
  #v(4pt)
  #text(size: 11pt, fill: rgb("#555555"))[21 Calculus-Based Free-Response Problems with Point-by-Point Grading Rubrics]
]
#line(length: 100%, stroke: 1pt + rgb("#1b365d"))
#v(8pt)

// --- UNIT 1: KINEMATICS ---
= Unit 1: Kinematics

#problem-box("Problem 1.1: Nonlinear Drag in a Vertical Test Shaft (15 Points)")[
  An experimental sensor capsule of mass $m$ is released from rest ($v = 0$ at $t = 0$) inside a vertical vacuum-reduced test shaft where the upward resistive force is proportional to the square of its speed, $F_"drag" = b v^2$, where $b$ is a positive constant. Take downward as the positive $+y$ direction and assume constant gravitational acceleration $g$.

  + *(a)* Draw and label a free-body diagram of the capsule after release, before it reaches terminal speed.
  + *(b)* Write—but do *not* solve—the differential equation governing the capsule's downward velocity $v(t)$.
  + *(c)* Derive an expression for the capsule's terminal speed $v_T$ in terms of $m$, $g$, and $b$.
  + *(d)* Separate variables and integrate to show that the velocity as a function of time is:
    $ v(t) = v_T tanh((g t) / v_T) $
    *(Hint: $integral (dif u) / (a^2 - u^2) = (1 / a) "arctanh"(u / a)$ for $u < a$.)*
  + *(e)* Sketch a graph of $v(t)$ versus $t$ from $t = 0$ to $t -> infinity$, clearly labeling the initial slope and the horizontal asymptote.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*1.1(a)*], [Draws downward arrow labeled $m g$ (or $F_g$) and upward arrow labeled $b v^2$ (or $F_"drag"$), with the downward arrow noticeably longer than the upward arrow.], [*2*],
  [*1.1(b)*], [Applies Newton's Second Law ($sum F_y = m a_y$) with $+y$ downward: \ $m (dif v) / (dif t) = m g - b v^2$], [*2*],
  [*1.1(c)*], [Sets $(dif v) / (dif t) = 0$ at terminal speed: \ $0 = m g - b v_T^2 => v_T = sqrt((m g) / b)$], [*2*],
  [*1.1(d)*], [
    *Step 1 (1 pt):* Rewrites ODE using $b / m = g / v_T^2$: $(dif v) / (dif t) = g (1 - v^2 / v_T^2) = (g / v_T^2)(v_T^2 - v^2)$ \
    *Step 2 (2 pts):* Separates variables with correct limits ($0 -> v$ and $0 -> t$): \ $integral_0^v (dif v') / (v_T^2 - v'^2) = integral_0^t (g / v_T^2) dif t'$ \
    *Step 3 (2 pts):* Evaluates both integrals: \ $(1 / v_T) "arctanh"(v / v_T) = (g t) / v_T$ \
    *Step 4 (1 pt):* Isolates $v(t)$: \ $"arctanh"(v / v_T) = (g t) / v_T => v(t) = v_T tanh((g t) / v_T)$
  ], [*6*],
  [*1.1(e)*], [
    *Step 1 (1 pt):* Curve starts at origin $(0, 0)$ and is concave down throughout. \
    *Step 2 (1 pt):* Initial tangent slope at $t = 0$ is labeled as $g$. \
    *Step 3 (1 pt):* Approaches horizontal dashed asymptote labeled $v = v_T = sqrt((m g)/b)$.
  ], [*3*]
)
#pagebreak()
#problem-box("Problem 1.2: 2D Vector Kinematics & Launch onto an Inclined Plane (15 Points)")[
  A planetary rover launches a diagnostic sensor probe from the base of a smooth ramp inclined at a fixed angle $phi$ above the horizontal. The probe is launched from the origin $(0, 0)$ at $t = 0$ with initial speed $v_0$ at an angle $theta$ above the horizontal (where $theta > phi$). Assume negligible air resistance and constant downward gravitational acceleration $g$.

  + *(a)* Taking $+x$ as horizontal and $+y$ as vertically upward, write the position vector $arrow(r)(t) = x(t) hat(i) + y(t) hat(j)$ and velocity vector $arrow(v)(t) = v_x(t) hat(i) + v_y(t) hat(j)$ of the probe in unit-vector notation while it is in flight.
  + *(b)* Derive an expression for the time of flight $t_f$ when the probe strikes the inclined plane, in terms of $v_0$, $theta$, $phi$, and $g$.
  + *(c)* Determine the speed of the probe at the exact instant its velocity vector is parallel to the inclined plane.
  + *(d)* Suppose instead the launch occurs during a steady headwind that produces a constant horizontal acceleration $a_x = -k g$, where $k$ is a positive dimensionless constant. Derive the exact value of $k$ (in terms of $theta$) required for the probe to land back at the launch point $(0, 0)$ on level ground.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*1.2(a)*], [
    *Step 1 (2 pts):* Writes correct position vector components: \
    $arrow(r)(t) = (v_0 cos theta) t hat(i) + (v_0 sin theta t - 1/2 g t^2) hat(j)$ \
    *Step 2 (1 pt):* Differentiates with respect to time ($arrow(v) = (dif arrow(r)) / (dif t)$) for velocity vector: \
    $arrow(v)(t) = (v_0 cos theta) hat(i) + (v_0 sin theta - g t) hat(j)$
  ], [*3*],
  [*1.2(b)*], [
    *Step 1 (1 pt):* Applies geometric ramp constraint at impact: $y(t_f) = x(t_f) tan phi$ \
    *Step 2 (1 pt):* Substitutes parametric equations: \
    $v_0 sin theta t_f - 1/2 g t_f^2 = (v_0 cos theta t_f) tan phi$ \
    *Step 3 (2 pts):* Divides by $t_f > 0$ and solves for $t_f$: \
    $t_f = (2 v_0 (sin theta - cos theta tan phi)) / g = (2 v_0 sin(theta - phi)) / (g cos phi)$
  ], [*4*],
  [*1.2(c)*], [
    *Step 1 (1 pt):* Sets slope of velocity vector equal to ramp slope: $(v_y) / (v_x) = tan phi => v_y = v_x tan phi$ \
    *Step 2 (1 pt):* Uses constant $v_x = v_0 cos theta$ to get $v_y = v_0 cos theta tan phi$ \
    *Step 3 (1 pt):* Computes speed $v = sqrt(v_x^2 + v_y^2)$: \
    $v = v_0 cos theta sqrt(1 + tan^2 phi) = (v_0 cos theta) / (cos phi)$
  ], [*3*],
  [*1.2(d)*], [
    *Step 1 (1 pt):* Updates horizontal position equation: $x(t) = (v_0 cos theta) t - 1/2 k g t^2$ \
    *Step 2 (2 pts):* Finds total flight time when $y(t_f) = 0$: $t_f = (2 v_0 sin theta) / g$ \
    *Step 3 (2 pts):* Sets $x(t_f) = 0$ and solves for $k$: \
    $(v_0 cos theta) t_f = 1/2 k g t_f^2 => k = (2 v_0 cos theta) / (g t_f) = cot theta$
  ], [*5*]
)
#pagebreak()

#problem-box("Problem 1.3: Position-Dependent Acceleration & Linearization (15 Points)")[
  A magnetic levitation test sled moves along a straight horizontal track in the $+x$ direction. At $x = 0$, the sled passes an optical gate with initial speed $v_0$. For $x >= 0$, a passive magnetic braking array induces a position-dependent acceleration given by $a(x) = -alpha x^2$, where $alpha$ is a positive constant.

  + *(a)* Determine the SI units of the constant $alpha$.
  + *(b)* Using the chain rule relation $a = v (dif v) / (dif x)$, separate variables and integrate to derive an expression for the sled's speed $v(x)$ as a function of position $x$ (valid before the sled stops).
  + *(c)* Derive an expression for the total stopping distance $x_"stop"$ where the sled momentarily comes to rest, in terms of $v_0$ and $alpha$.
  + *(d)* Students conduct an experiment measuring $x_"stop"$ across multiple trials with varying launch speeds $v_0$.
    - *(i)* Identify two quantities the students should plot on the vertical and horizontal axes to produce a straight line whose slope can be used to determine $alpha$.
    - *(ii)* Explain clearly how the students should calculate $alpha$ from the slope $M$ of their linear best-fit line.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*1.3(a)*], [Solves $[alpha] = [a] / [x^2] = ("m/s"^2) / ("m"^2) = "m"^(-1) dot "s"^(-2)$ (or $1 / ("m" dot "s"^2)$).], [*2*],
  [*1.3(b)*], [
    *Step 1 (1 pt):* Sets up chain rule ODE: $v (dif v) / (dif x) = -alpha x^2$ \
    *Step 2 (2 pts):* Separates variables with correct limits ($v_0 -> v$ and $0 -> x$): \
    $integral_(v_0)^v v' dif v' = -alpha integral_0^x x'^2 dif x'$ \
    *Step 3 (1 pt):* Evaluates both integrals: $1/2 (v^2 - v_0^2) = -1/3 alpha x^3$ \
    *Step 4 (1 pt):* Solves explicitly for $v(x)$: \
    $v(x) = sqrt(v_0^2 - 2/3 alpha x^3)$
  ], [*5*],
  [*1.3(c)*], [Sets $v(x_"stop") = 0$: \ $v_0^2 - 2/3 alpha x_"stop"^3 = 0 => x_"stop" = ((3 v_0^2) / (2 alpha))^(1/3)$], [*2*],
  [*1.3(d)(i)*], [
    *Step 1 (1 pt):* Cubes stopping distance equation to linearize: $x_"stop"^3 = (3 / (2 alpha)) v_0^2$ \
    *Step 2 (2 pts):* Plots $x_"stop"^3$ on the vertical axis and $v_0^2$ on the horizontal axis *(full credit also awarded for plotting $v_0^2$ vs. $x_"stop"^3$)*.
  ], [*3*],
  [*1.3(d)(ii)*], [
    *Step 1 (1 pt):* Identifies theoretical slope from $y = M x$: $M = 3 / (2 alpha)$ \
    *Step 2 (2 pts):* Solves for $alpha$ in terms of measured slope $M$: \
    $alpha = 3 / (2 M)$ *(or $alpha = 2/3 M$ if axes were reversed)*.
  ], [*3*]
)
#pagebreak()
// --- UNIT 2: NEWTON'S LAWS & CIRCULAR MOTION ---
= Unit 2: Newton's Laws & Circular Motion

#problem-box("Problem 2.1: Coupled Movable Pulley on a Rough Incline (15 Points)")[
  Block A of mass $m_1$ rests on a fixed ramp inclined at an angle $theta$ above the horizontal. A light, inextensible string attached to Block A runs parallel up the ramp, passes over an ideal fixed pulley at the top edge, goes vertically down around a light, frictionless movable pulley attached to hanging Block B of mass $m_2$, and is anchored vertically upward to an overhead ceiling bracket. The coefficient of kinetic friction between Block A and the ramp is $mu_k$, and $m_2$ is sufficiently large that Block B accelerates downward after release from rest.

  + *(a)* Draw and label separate free-body diagrams for Block A and for the hanging assembly (movable pulley + Block B).
  + *(b)* Using the constant-length string constraint, derive the kinematic relationship between the magnitude of Block A's acceleration $a_1$ up the ramp and Block B's downward acceleration $a_2$.
  + *(c)* Apply Newton's Second Law to each object to derive an expression for Block B's downward acceleration $a_2$ in terms of $m_1$, $m_2$, $theta$, $mu_k$, and $g$.
  + *(d)* Derive an expression for the tension $T$ in the string while the blocks are accelerating.
  + *(e)* If the coefficient of static friction between Block A and the ramp is $mu_s$, find the minimum mass $m_(2,"min")$ required to initiate motion from rest.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*2.1(a)*], [
    *Block A (1 pt):* Draws normal force $N$ perpendicular to ramp, weight $m_1 g$ vertically down, tension $T$ parallel up the ramp, and kinetic friction $f_k$ parallel down the ramp. \
    *Block B Assembly (1 pt):* Draws weight $m_2 g$ vertically down and two upward tension vectors labeled $T$ (or a single upward vector labeled $2T$).
  ], [*2*],
  [*2.1(b)*], [
    *Step 1 (1 pt):* Writes string length constraint $L = x_1 + 2 y_2 + "const"$, where $x_1$ is distance up the ramp and $y_2$ is vertical drop of Block B. \
    *Step 2 (1 pt):* Differentiates twice with respect to time: $Delta x_1 = 2 Delta y_2 => a_1 = 2 a_2$.
  ], [*2*],
  [*2.1(c)*], [
    *Step 1 (1 pt):* Perpendicular equilibrium on Block A: $N = m_1 g cos theta => f_k = mu_k m_1 g cos theta$. \
    *Step 2 (1 pt):* Parallel equation for Block A: $T - m_1 g sin theta - mu_k m_1 g cos theta = m_1 a_1$. \
    *Step 3 (1 pt):* Vertical equation for Block B: $m_2 g - 2 T = m_2 a_2$. \
    *Step 4 (2 pts):* Substitutes $a_1 = 2 a_2$ and eliminates $T$ (multiplying Block A's equation by 2 and adding): \
    $m_2 g - 2 m_1 g (sin theta + mu_k cos theta) = (m_2 + 4 m_1) a_2$ \
    $a_2 = (g [m_2 - 2 m_1 (sin theta + mu_k cos theta)]) / (m_2 + 4 m_1)$
  ], [*5*],
  [*2.1(d)*], [
    *Step 1 (1 pt):* Substitutes $a_2$ back into $2 T = m_2 (g - a_2)$: \
    $2 T = m_2 g [1 - (m_2 - 2 m_1 (sin theta + mu_k cos theta)) / (m_2 + 4 m_1)]$ \
    *Step 2 (2 pts):* Simplifies algebraically to isolate $T$: \
    $T = (m_1 m_2 g (2 + sin theta + mu_k cos theta)) / (m_2 + 4 m_1)$
  ], [*3*],
  [*2.1(e)*], [
    *Step 1 (1 pt):* Sets $a_2 = 0$ and replaces $mu_k$ with $mu_s$ at the verge of slipping. \
    *Step 2 (2 pts):* Solves numerator $= 0$: \
    $m_(2,"min") = 2 m_1 (sin theta + mu_s cos theta)$
  ], [*3*]
)
#pagebreak()

#problem-box("Problem 2.2: Banked Curve with Static Friction & Speed Thresholds (15 Points)")[
  An autonomous test vehicle of mass $m$ navigates a circular highway curve of radius $R$ banked at an angle $theta$ above the horizontal. The coefficient of static friction between the tires and the road surface is $mu_s$.

  + *(a)* Draw and label a free-body diagram of the vehicle when it travels at the *maximum* safe speed $v_"max"$ without skidding up the bank. Show all forces acting on the vehicle (do not draw component vectors on the diagram).
  + *(b)* Derive an expression for the ideal design speed $v_0$ at which the vehicle can round the curve without relying on any static friction, in terms of $R$, $g$, and $theta$.
  + *(c)* Using a horizontal and vertical coordinate system ($+x$ radially inward toward the center of curvature, $+y$ vertically upward), derive an expression for the maximum safe speed $v_"max"$ in terms of $R$, $g$, $theta$, and $mu_s$.
  + *(d)* Inspect your denominator from part (c). What happens physically if the banking angle and friction satisfy $mu_s tan theta >= 1$? Explain briefly.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*2.2(a)*], [
    *Step 1 (1 pt):* Draws gravitational force $m g$ vertically downward. \
    *Step 2 (1 pt):* Draws normal force $N$ perpendicular to and upward from the banked surface. \
    *Step 3 (1 pt):* Draws static friction $f_s$ parallel to and pointing *down* the incline (opposing outward/upward slip).
  ], [*3*],
  [*2.2(b)*], [
    *Step 1 (1 pt):* Sets $f_s = 0$; vertical equilibrium gives $N cos theta = m g$. \
    *Step 2 (1 pt):* Radial centripetal force gives $N sin theta = (m v_0^2) / R$. \
    *Step 3 (1 pt):* Divides equations to obtain $tan theta = v_0^2 / (R g) => v_0 = sqrt(R g tan theta)$.
  ], [*3*],
  [*2.2(c)*], [
    *Step 1 (1 pt):* Vertical force balance ($sum F_y = 0$): \
    $N cos theta - f_s sin theta = m g$ \
    *Step 2 (1 pt):* Radial Newton's Second Law ($sum F_x = m v_"max"^2 / R$): \
    $N sin theta + f_s cos theta = (m v_"max"^2) / R$ \
    *Step 3 (2 pts):* Substitutes maximum static friction $f_s = mu_s N$ into both equations: \
    $N (cos theta - mu_s sin theta) = m g$ and $N (sin theta + mu_s cos theta) = (m v_"max"^2) / R$ \
    *Step 4 (2 pts):* Divides radial equation by vertical equation and divides numerator and denominator by $cos theta$: \
    $v_"max" = sqrt(R g ((sin theta + mu_s cos theta) / (cos theta - mu_s sin theta))) = sqrt(R g ((tan theta + mu_s) / (1 - mu_s tan theta)))$
  ], [*6*],
  [*2.2(d)*], [
    *Step 1 (1 pt):* Notes that as $mu_s tan theta -> 1$, the denominator approaches zero and $v_"max" -> infinity$. \
    *Step 2 (2 pts):* Explains physically that the inward horizontal component of static friction increases proportionally with normal force $N$ fast enough to supply the required centripetal force at *any* speed without sliding up the bank.
  ], [*3*]
)
#pagebreak()

#problem-box("Problem 2.3: Time-Dependent Force & Friction Transition (15 Points)")[
  A block of mass $m$ is initially at rest at $x = 0$ on a rough horizontal table where the coefficients of static and kinetic friction are $mu_s$ and $mu_k$, respectively (with $mu_s > mu_k$). Starting at $t = 0$, a horizontal applied force that grows quadratically with time, $F_"app"(t) = c t^2$ (where $c$ is a positive constant), pushes the block in the $+x$ direction.

  + *(a)* Derive an expression for the time $t_1$ at which the block just begins to slip, in terms of $mu_s$, $m$, $g$, and $c$.
  + *(b)* For $t > t_1$, write Newton's Second Law for the sliding block and integrate to derive an expression for the block's velocity $v(t)$ as a function of time $t$ (in terms of $m$, $g$, $c$, $mu_s$, $mu_k$, and $t$).
  + *(c)* Integrate your velocity function to find the block's position $x(t)$ for $t > t_1$.
  + *(d)* Sketch a graph of the block's acceleration $a(t)$ versus time $t$ from $t = 0$ to $t = 2 t_1$, clearly labeling $t_1$ and the exact vertical values immediately before and immediately after $t_1$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*2.3(a)*], [
    *Step 1 (1 pt):* Sets applied force equal to maximum static friction: $F_"app"(t_1) = f_(s,"max") = mu_s m g$. \
    *Step 2 (2 pts):* Solves $c t_1^2 = mu_s m g => t_1 = sqrt((mu_s m g) / c)$.
  ], [*3*],
  [*2.3(b)*], [
    *Step 1 (1 pt):* Writes Newton's Second Law for $t > t_1$: \
    $m (dif v) / (dif t) = c t^2 - mu_k m g => a(t) = (c / m) t^2 - mu_k g$ \
    *Step 2 (2 pts):* Sets up definite integral from $t_1$ (where $v = 0$) to $t$: \
    $integral_0^v dif v' = integral_(t_1)^t ((c / m) t'^2 - mu_k g) dif t'$ \
    *Step 3 (2 pts):* Evaluates integral and substitutes $t_1 = sqrt((mu_s m g) / c)$: \
    $v(t) = (c / (3 m)) (t^3 - t_1^3) - mu_k g (t - t_1)$, where $t_1 = sqrt((mu_s m g) / c)$
  ], [*5*],
  [*2.3(c)*], [
    *Step 1 (2 pts):* Integrates $v(t)$ from $t_1$ (where $x = 0$) to $t$: \
    $x(t) = integral_(t_1)^t [(c / (3 m)) (t'^3 - t_1^3) - mu_k g (t' - t_1)] dif t'$ \
    *Step 2 (2 pts):* Evaluates antiderivative cleanly at limits: \
    $x(t) = (c / (12 m)) (t^4 - t_1^4) - (c t_1^3) / (3 m) (t - t_1) - 1/2 mu_k g (t - t_1)^2$
  ], [*4*],
  [*2.3(d)*], [
    *Step 1 (1 pt):* Draws $a(t) = 0$ identically along the horizontal axis for $0 <= t < t_1$. \
    *Step 2 (1 pt):* Shows an instantaneous upward jump discontinuity at $t = t_1$ to $a(t_1^+) = (mu_s - mu_k) g$. \
    *Step 3 (1 pt):* Draws a concave-up parabolic curve increasing for $t > t_1$.
  ], [*3*]
)
#pagebreak()
// --- UNIT 3: WORK, ENERGY & POWER ---
= Unit 3: Work, Energy & Power

#problem-box("Problem 3.1: Potential Energy Function U(x) & Turning Points (15 Points)")[
  A particle of mass $m$ moves along the $x$-axis under the influence of a single conservative force whose associated potential energy function is given by:
  $ U(x) = U_0 [ (a / x)^2 - (2 a) / x ] $
  for $x > 0$, where $U_0$ and $a$ are positive constants.

  + *(a)* Derive an expression for the conservative force $F_x(x)$ acting on the particle as a function of position $x$.
  + *(b)* Determine the equilibrium position $x_"eq"$ of the particle, and prove mathematically whether this equilibrium is stable or unstable.
  + *(c)* Suppose the particle is released from rest at $x = 3 a$.
    - *(i)* Calculate the total mechanical energy $E$ of the particle in terms of $U_0$.
    - *(ii)* Find the inner turning point $x_"min"$ (where $x_"min" < x_"eq"$) in terms of $a$.
  + *(d)* Derive an expression for the maximum speed $v_"max"$ reached by the particle during this motion, in terms of $U_0$ and $m$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*3.1(a)*], [
    *Step 1 (1 pt):* Applies $F_x(x) = - (dif U) / (dif x)$. \
    *Step 2 (2 pts):* Differentiates $U(x) = U_0 (a^2 x^(-2) - 2 a x^(-1))$ cleanly: \
    $F_x(x) = - U_0 (-2 a^2 x^(-3) + 2 a x^(-2)) = (2 U_0 a) / x^2 (a / x - 1)$
  ], [*3*],
  [*3.1(b)*], [
    *Step 1 (1 pt):* Sets $F_x(x_"eq") = 0$: $(2 U_0 a) / x_"eq"^2 (a / x_"eq" - 1) = 0 => x_"eq" = a$. \
    *Step 2 (2 pts):* Evaluates second derivative at $x = a$: \
    $(dif^2 U) / (dif x^2) = U_0 (6 a^2 x^(-4) - 4 a x^(-3)) => U''(a) = (2 U_0) / a^2 > 0$. \
    Since $U''(a) > 0$ (concave up), $x_"eq" = a$ is a *stable* equilibrium.
  ], [*3*],
  [*3.1(c)(i)*], [
    *Step 1 (1 pt):* Sets $K = 0$ at release point $x = 3 a$: \
    $E = U(3 a) = U_0 [ (a / (3 a))^2 - (2 a) / (3 a) ] = U_0 (1/9 - 2/3) = - 5/9 U_0$
  ], [*2*],
  [*3.1(c)(ii)*], [
    *Step 1 (2 pts):* Sets $U(x_"min") = E = - 5/9 U_0$: \
    $(a / x_"min")^2 - (2 a) / x_"min" = - 5/9$ \
    *Step 2 (2 pts):* Solves quadratic in $(a / x_"min")$: \
    $(a / x_"min")^2 - 2 (a / x_"min") + 5/9 = 0 => (a / x_"min" - 1/3)(a / x_"min" - 5/3) = 0$. \
    Takes inner root ($a / x_"min" = 5/3$): $x_"min" = 3/5 a$.
  ], [*4*],
  [*3.1(d)*], [
    *Step 1 (1 pt):* Recognizes $v_"max"$ occurs at minimum potential energy $x = x_"eq" = a$, where $U(a) = U_0 (1 - 2) = -U_0$. \
    *Step 2 (2 pts):* Applies $E = K_"max" + U(a) => - 5/9 U_0 = 1/2 m v_"max"^2 - U_0$: \
    $1/2 m v_"max"^2 = 4/9 U_0 => v_"max" = (2 / 3) sqrt((2 U_0) / m)$
  ], [*3*]
)
#pagebreak()

#problem-box("Problem 3.2: Nonlinear Spring & Spatially Varying Friction (15 Points)")[
  A block of mass $m$ rests on a horizontal track against a nonlinear spring whose restoring force magnitude is $F_s(x) = k x + beta x^3$, where $x$ is the compression distance from equilibrium and $k, beta$ are positive constants. The spring is compressed by a distance $x = D$ and released from rest at $t = 0$. From $x = D$ to $x = 0$ (the spring's relaxed position), the track is frictionless. For $x > 0$ past the relaxed point, the block slides across a rough surface whose coefficient of kinetic friction increases linearly with distance: $mu_k(x) = gamma x$, where $gamma$ is a positive constant.

  + *(a)* Derive an expression for the potential energy $U_s(x)$ stored in the nonlinear spring when compressed by distance $x$, taking $U_s(0) = 0$.
  + *(b)* Find the speed $v_0$ of the block as it passes $x = 0$ and leaves contact with the spring, in terms of $k$, $beta$, $D$, and $m$.
  + *(c)* Set up and evaluate an integral for the work $W_f$ done by kinetic friction as the block slides from $x = 0$ to an arbitrary stopping distance $x = L$.
  + *(d)* Derive an expression for the total distance $L$ the block slides across the rough section before coming to rest, in terms of $k$, $beta$, $D$, $gamma$, and $g$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*3.2(a)*], [
    *Step 1 (1 pt):* Sets up work-potential integral $U_s(x) = integral_0^x F_s(x') dif x'$. \
    *Step 2 (2 pts):* Integrates $integral_0^x (k x' + beta x'^3) dif x' = 1/2 k x^2 + 1/4 beta x^4$.
  ], [*3*],
  [*3.2(b)*], [
    *Step 1 (1 pt):* Applies conservation of mechanical energy between $x = D$ and $x = 0$: $U_s(D) = 1/2 m v_0^2$. \
    *Step 2 (2 pts):* Isolates $v_0$: \
    $1/2 k D^2 + 1/4 beta D^4 = 1/2 m v_0^2 => v_0 = sqrt((k D^2 + 1/2 beta D^4) / m)$
  ], [*3*],
  [*3.2(c)*], [
    *Step 1 (2 pts):* Writes variable friction force $f_k(x) = mu_k(x) N = gamma m g x$ opposing displacement ($cos 180^degree = -1$): \
    $W_f = - integral_0^L gamma m g x dif x$ \
    *Step 2 (2 pts):* Evaluates definite integral: \
    $W_f = - 1/2 gamma m g L^2$
  ], [*4*],
  [*3.2(d)*], [
    *Step 1 (2 pts):* Applies Work-Energy Theorem ($Delta K = W_"net"$ or $E_i + W_f = E_f$): \
    $1/2 k D^2 + 1/4 beta D^4 - 1/2 gamma m g L^2 = 0$ \
    *Step 2 (3 pts):* Solves cleanly for $L$: \
    $L^2 = (k D^2 + 1/2 beta D^4) / (gamma m g) => L = D sqrt((2 k + beta D^2) / (2 gamma m g))$
  ], [*5*]
)
#pagebreak()

#problem-box("Problem 3.3: Instantaneous Power & Constant-Power Winch on an Incline (15 Points)")[
  A motor-driven cable pulls a crate of mass $m$ up a rough ramp inclined at angle $theta$ above the horizontal, where the coefficient of kinetic friction is $mu_k$. Starting from rest at $t = 0$, the motor delivers a *constant mechanical power* $P_0$ to the crate along the direction of motion. *(Note: Because speed starts at zero, assume the motor engages smoothly so that kinetic energy grows linearly with time for $t > 0$.)*

  + *(a)* Write the Work-Energy Theorem in differential form ($dif E / dif t = P_0$) to express the crate's total mechanical energy $E(t)$ (taking gravitational potential energy $U_g = 0$ at $t = 0$) in terms of $P_0$, $t$, and the work done by friction $W_f$.
  + *(b)* Derive an expression for the crate's speed $v(t)$ as a function of time $t$ in the special case where the ramp is *frictionless* ($mu_k = 0$) and *horizontal* ($theta = 0$), in terms of $P_0$, $m$, and $t$.
  + *(c)* Returning to the general rough incline ($mu_k > 0, theta > 0$), derive an expression for the crate's terminal (maximum steady-state) speed $v_"max"$ up the ramp in terms of $P_0$, $m$, $g$, $theta$, and $mu_k$.
  + *(d)* Using your result from part (b) (horizontal frictionless track), calculate the ratio of the *average power* $P_"avg"$ delivered between $t = 0$ and $t = T$ to the *instantaneous power* $P(T)$ at $t = T$, and find the crate's acceleration $a(t)$ for $t > 0$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*3.3(a)*], [
    *Step 1 (2 pts):* Integrates constant power $P_0 = (dif W_"motor") / (dif t)$ to get $W_"motor" = P_0 t$. \
    *Step 2 (1 pt):* Applies $W_"motor" + W_f = Delta K + Delta U_g = E(t) => E(t) = P_0 t + W_f$ (where $W_f = -mu_k m g cos theta dot s(t)$).
  ], [*3*],
  [*3.3(b)*], [
    *Step 1 (1 pt):* Sets $theta = 0$ and $mu_k = 0$, so $E(t) = K(t) = 1/2 m v(t)^2 = P_0 t$. \
    *Step 2 (2 pts):* Isolates $v(t)$: \
    $v(t) = sqrt((2 P_0 t) / m)$
  ], [*3*],
  [*3.3(c)*], [
    *Step 1 (2 pts):* At terminal speed ($a = 0$), cable tension balances gravity and friction along the ramp: \
    $F_"cable" = m g sin theta + mu_k m g cos theta$ \
    *Step 2 (2 pts):* Substitutes into instantaneous power $P_0 = F_"cable" v_"max"$: \
    $v_"max" = P_0 / (m g (sin theta + mu_k cos theta))$
  ], [*4*],
  [*3.3(d)*], [
    *Step 1 (2 pts):* Computes $P_"avg" = W_"total" / T = (P_0 T) / T = P_0$, while instantaneous power is constant $P(T) = P_0$, giving a ratio of $P_"avg" / P(T) = 1$. \
    *Step 2 (3 pts):* Differentiates $v(t)$ from part (b) to find acceleration: \
    $a(t) = (dif v) / (dif t) = sqrt((2 P_0) / m) dot (1 / (2 sqrt(t))) = sqrt(P_0 / (2 m t))$
  ], [*5*]
)
#pagebreak()
// --- UNIT 4: LINEAR MOMENTUM & CENTER OF MASS ---
= Unit 4: Linear Momentum & Center of Mass

#problem-box("Problem 4.1: Time-Dependent Impulse & Ballistic Pendulum Capture (15 Points)")[
  A small test projectile of mass $m$ rests at $x = 0$ on a frictionless horizontal launch rail. Starting at $t = 0$, an electromagnetic pulse drives the projectile along the $+x$ direction with a time-dependent force given by:
  $ F(t) = F_0 sin((pi t) / tau) $
  for $0 <= t <= tau$, and $F(t) = 0$ for $t > tau$, where $F_0$ and $tau$ are positive constants. Immediately after $t = tau$, the projectile leaves the rail and embeds itself completely into a stationary wooden block of mass $M$ suspended from a light, rigid rod of length $L$ pivoted at the top.

  + *(a)* Set up and evaluate a definite integral to determine the total impulse $J$ delivered to the projectile by the electromagnetic pulse, in terms of $F_0$ and $tau$.
  + *(b)* Derive an expression for the projectile's speed $v_0$ immediately after leaving the rail at $t = tau$, in terms of $F_0$, $tau$, and $m$.
  + *(c)* Derive an expression for the speed $v_f$ of the combined (projectile + block) system immediately after the inelastic collision, in terms of $F_0$, $tau$, $m$, and $M$.
  + *(d)* Determine the maximum angle $theta_"max"$ (with respect to the vertical, assuming $theta_"max" < 90^degree$) through which the pendulum swings after impact, in terms of $F_0$, $tau$, $m$, $M$, $g$, and $L$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*4.1(a)*], [
    *Step 1 (2 pts):* Sets up impulse integral over pulse duration $0 -> tau$: \
    $J = integral_0^tau F(t) dif t = integral_0^tau F_0 sin((pi t) / tau) dif t$ \
    *Step 2 (2 pts):* Evaluates antiderivative cleanly: \
    $J = F_0 [ - (tau / pi) cos((pi t) / tau) ]_0^tau = (F_0 tau) / pi (-cos pi + cos 0) = (2 F_0 tau) / pi$
  ], [*4*],
  [*4.1(b)*], [
    *Step 1 (1 pt):* Applies Impulse-Momentum Theorem ($J = Delta p = m v_0 - 0$). \
    *Step 2 (1 pt):* Isolates $v_0$: \
    $v_0 = J / m = (2 F_0 tau) / (pi m)$
  ], [*2*],
  [*4.1(c)*], [
    *Step 1 (2 pts):* Applies conservation of horizontal linear momentum during the instantaneous collision: \
    $m v_0 = (m + M) v_f$ \
    *Step 2 (2 pts):* Substitutes $v_0$ from part (b) and solves for $v_f$: \
    $v_f = (m / (m + M)) v_0 = (2 F_0 tau) / (pi (m + M))$
  ], [*4*],
  [*4.1(d)*], [
    *Step 1 (2 pts):* Applies conservation of mechanical energy during the upward swing ($h = L(1 - cos theta_"max")$): \
    $1/2 (m + M) v_f^2 = (m + M) g L (1 - cos theta_"max")$ \
    *Step 2 (3 pts):* Solves for $cos theta_"max"$ and isolates $theta_"max"$: \
    $1 - cos theta_"max" = v_f^2 / (2 g L) => theta_"max" = arccos(1 - (2 F_0^2 tau^2) / (pi^2 (m + M)^2 g L))$
  ], [*5*]
)
#pagebreak()

#problem-box("Problem 4.2: Two-Dimensional Glancing Collision & Center-of-Mass Frame (15 Points)")[
  On a frictionless horizontal air table, Puck A of mass $2 m$ moves in the $+x$ direction with initial speed $v_0$ and collides obliquely with Puck B of mass $m$, which is initially at rest at the origin. Immediately after the collision, Puck A moves with speed $v_A$ at an angle of $30^degree$ above the $+x$-axis, while Puck B moves with speed $v_B$ at an angle of $60^degree$ below the $+x$-axis.

  + *(a)* Write the conservation of linear momentum equations separately for the $x$-direction and the $y$-direction.
  + *(b)* Solve your system of equations to express the final speeds $v_A$ and $v_B$ in terms of $v_0$.
  + *(c)* Determine whether this collision is elastic or inelastic by calculating the fractional change in total kinetic energy, $(K_f - K_i) / K_i$.
  + *(d)* Calculate the velocity vector $arrow(v)_"cm"$ of the two-puck system's center of mass both *before* and *immediately after* the collision, in terms of $v_0$ and unit vector $hat(i)$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*4.2(a)*], [
    *Step 1 (2 pts):* Writes $x$-momentum conservation ($cos 30^degree = sqrt(3)/2$, $cos 60^degree = 1/2$): \
    $(2 m) v_0 = (2 m) v_A cos 30^degree + m v_B cos 60^degree => 2 v_0 = sqrt(3) v_A + 1/2 v_B$ \
    *Step 2 (2 pts):* Writes $y$-momentum conservation ($sin 30^degree = 1/2$, $sin 60^degree = sqrt(3)/2$): \
    $0 = (2 m) v_A sin 30^degree - m v_B sin 60^degree => v_A = (sqrt(3) / 2) v_B$
  ], [*4*],
  [*4.2(b)*], [
    *Step 1 (2 pts):* Substitutes $v_A = (sqrt(3) / 2) v_B$ into the $x$-momentum equation: \
    $2 v_0 = sqrt(3) ((sqrt(3) / 2) v_B) + 1/2 v_B = 3/2 v_B + 1/2 v_B = 2 v_B => v_B = v_0$ \
    *Step 2 (2 pts):* Substitutes $v_B = v_0$ back to find $v_A$: \
    $v_A = (sqrt(3) / 2) v_0$
  ], [*4*],
  [*4.2(c)*], [
    *Step 1 (1 pt):* Computes initial kinetic energy: $K_i = 1/2 (2 m) v_0^2 = m v_0^2$. \
    *Step 2 (2 pts):* Computes final kinetic energy: \
    $K_f = 1/2 (2 m) v_A^2 + 1/2 m v_B^2 = m (3/4 v_0^2) + 1/2 m v_0^2 = 5/4 m v_0^2$. \
    *Step 3 (1 pt):* Identifies $(K_f - K_i) / K_i = +1/4$ (or $+25%$); since $K_f != K_i$ (an internal spring/explosive release occurred), the collision is *inelastic* (superelastic).
  ], [*4*],
  [*4.2(d)*], [
    *Step 1 (2 pts):* Computes initial center-of-mass velocity: \
    $arrow(v)_"cm,i" = ((2 m)(v_0 hat(i)) + m(0)) / (2 m + m) = 2/3 v_0 hat(i)$ \
    *Step 2 (1 pt):* Notes zero net external horizontal force ($arrow(F)_"ext" = 0$), so $arrow(v)_"cm,f" = arrow(v)_"cm,i" = 2/3 v_0 hat(i)$.
  ], [*3*]
)
#pagebreak()

#problem-box("Problem 4.3: Non-Uniform Rod Center-of-Mass Integral & Recoil (15 Points)")[
  A thin, non-uniform composite rod of total length $L$ lies along the $x$-axis from $x = 0$ to $x = L$ on a frictionless horizontal ice surface. Its linear mass density varies with position according to:
  $ lambda(x) = lambda_0 (1 + (2 x) / L) $
  where $lambda_0$ is a positive constant.

  + *(a)* Set up and evaluate an integral to find the total mass $M$ of the rod in terms of $lambda_0$ and $L$.
  + *(b)* Set up and evaluate an integral to determine the $x$-coordinate of the rod's center of mass, $x_"cm"$, in terms of $L$.
  + *(c)* A small point mass $m = 1/2 M$ is initially attached to the left end ($x = 0$) of the stationary rod. An internal micro-spring between the point mass and the left end of the rod releases, propelling the point mass to the left with speed $v_0$ relative to the ice. Determine the resulting recoil speed $v_"rod"$ of the rod's center of mass.
  + *(d)* At a time $T$ after the spring releases (while both objects remain on the frictionless ice), find the horizontal position $x_"cm,sys"(T)$ of the *combined (point mass + rod)* center of mass relative to the original coordinate system.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*4.3(a)*], [
    *Step 1 (2 pts):* Sets up mass integral $M = integral_0^L lambda(x) dif x = integral_0^L lambda_0 (1 + (2 x) / L) dif x$. \
    *Step 2 (2 pts):* Evaluates antiderivative: \
    $M = lambda_0 [ x + x^2 / L ]_0^L = lambda_0 (L + L) = 2 lambda_0 L$
  ], [*4*],
  [*4.3(b)*], [
    *Step 1 (2 pts):* Sets up center-of-mass integral: \
    $x_"cm" = 1 / M integral_0^L x lambda(x) dif x = (lambda_0 / M) integral_0^L (x + (2 x^2) / L) dif x$ \
    *Step 2 (2 pts):* Evaluates integral: \
    $integral_0^L (x + (2 x^2) / L) dif x = [ 1/2 x^2 + (2 x^3) / (3 L) ]_0^L = 1/2 L^2 + 2/3 L^2 = 7/6 L^2$ \
    *Step 3 (1 pt):* Divides by $M = 2 lambda_0 L$: \
    $x_"cm" = (lambda_0 (7/6 L^2)) / (2 lambda_0 L) = 7/12 L$
  ], [*5*],
  [*4.3(c)*], [
    *Step 1 (2 pts):* Applies conservation of linear momentum to the isolated system ($p_i = 0$): \
    $0 = - m v_0 + M v_"rod"$ \
    *Step 2 (1 pt):* Substitutes $m = 1/2 M$ and solves for $v_"rod"$: \
    $v_"rod" = (m / M) v_0 = 1/2 v_0$
  ], [*3*],
  [*4.3(d)*], [
    *Step 1 (2 pts):* Calculates initial system center of mass before release: \
    $x_"cm,sys"(0) = (m (0) + M (7/12 L)) / (m + M) = (M (7/12 L)) / (3/2 M) = 7/18 L$ \
    *Step 2 (1 pt):* Notes net external force is zero ($v_"cm,sys" = 0$), so the system's center of mass never moves: \
    $x_"cm,sys"(T) = 7/18 L$
  ], [*3*]
)
#pagebreak()
// --- UNIT 5: TORQUE & ROTATIONAL DYNAMICS ---
= Unit 5: Torque & Rotational Dynamics

#problem-box("Problem 5.1: Non-Uniform Rod Moment of Inertia & Parallel-Axis Theorem (15 Points)")[
  A thin, non-uniform rod of length $L$ lies along the $x$-axis from $x = 0$ to $x = L$. Its linear mass density increases linearly from the left end according to $lambda(x) = lambda_0 (x / L)$, where $lambda_0$ is a positive constant.

  + *(a)* Set up and evaluate an integral to determine the total mass $M$ of the rod in terms of $lambda_0$ and $L$.
  + *(b)* Set up and evaluate an integral to show that the rotational inertia of the rod about a perpendicular axis passing through the left end ($x = 0$) is $I_0 = 1/2 M L^2$.
  + *(c)* Using integration, verify that the center of mass of the rod is located at $x_"cm" = 2/3 L$, then apply the parallel-axis theorem to determine the rotational inertia $I_"cm"$ about a perpendicular axis through the center of mass.
  + *(d)* The rod is now pivoted smoothly at its right end ($x = L$) and allowed to hang vertically in a uniform gravitational field $g$. It is displaced by a small angle $theta_0$ and released from rest. Derive an expression for the initial angular acceleration $alpha_0$ immediately after release, in terms of $g$, $L$, and $theta_0$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*5.1(a)*], [
    *Step 1 (1 pt):* Sets up mass integral $M = integral_0^L lambda(x) dif x = integral_0^L lambda_0 (x / L) dif x$. \
    *Step 2 (1 pt):* Evaluates integral: $M = (lambda_0 / L) [ 1/2 x^2 ]_0^L = 1/2 lambda_0 L$.
  ], [*2*],
  [*5.1(b)*], [
    *Step 1 (2 pts):* Sets up rotational inertia integral with $r = x$ and $dif m = lambda(x) dif x$: \
    $I_0 = integral_0^L x^2 lambda_0 (x / L) dif x = (lambda_0 / L) integral_0^L x^3 dif x$ \
    *Step 2 (2 pts):* Evaluates antiderivative and substitutes $lambda_0 L = 2 M$: \
    $I_0 = (lambda_0 / L) (1/4 L^4) = 1/4 lambda_0 L^3 = 1/4 (2 M) L^2 = 1/2 M L^2$
  ], [*4*],
  [*5.1(c)*], [
    *Step 1 (2 pts):* Computes $x_"cm" = 1/M integral_0^L x lambda_0 (x / L) dif x = (2 / (lambda_0 L)) (lambda_0 / L) (1/3 L^3) = 2/3 L$. \
    *Step 2 (2 pts):* Applies parallel-axis theorem $I_0 = I_"cm" + M d^2$ with $d = 2/3 L$: \
    $I_"cm" = 1/2 M L^2 - M (2/3 L)^2 = (1/2 - 4/9) M L^2 = 1/18 M L^2$
  ], [*4*],
  [*5.1(d)*], [
    *Step 1 (2 pts):* Computes rotational inertia about $x = L$ ($d' = L - 2/3 L = 1/3 L$): \
    $I_L = I_"cm" + M (1/3 L)^2 = 1/18 M L^2 + 1/9 M L^2 = 1/6 M L^2$ \
    *Step 2 (1 pt):* Writes gravitational restoring torque magnitude at angle $theta_0$: $tau = M g (1/3 L) sin theta_0$. \
    *Step 3 (2 pts):* Applies $tau = I_L alpha_0$ and solves for $alpha_0$: \
    $alpha_0 = (1/3 M g L sin theta_0) / (1/6 M L^2) = (2 g sin theta_0) / L$
  ], [*5*]
)
#pagebreak()

#problem-box("Problem 5.2: Rolling Without Slipping & Static Friction Threshold (15 Points)")[
  A uniform hollow thin-walled cylinder of mass $M$, outer radius $R$, and rotational inertia $I_"cm" = M R^2$ is released from rest at the top of a rough inclined plane of angle $theta$ above the horizontal. The coefficient of static friction between the cylinder and the incline is $mu_s$. Assume the cylinder rolls down the incline without slipping.

  + *(a)* Draw and label a free-body diagram of the hollow cylinder as it accelerates down the incline. Clearly indicate the exact point of application of each force.
  + *(b)* Write the translational equation of motion along the incline, the rotational equation of motion about the cylinder's center of mass, and the no-slip kinematic constraint relating linear acceleration $a_"cm"$ and angular acceleration $alpha$.
  + *(c)* Solve your system of equations to derive expressions for:
    - *(i)* the linear acceleration $a_"cm"$ of the cylinder's center of mass, and
    - *(ii)* the magnitude of the static friction force $f_s$ acting on the cylinder, in terms of $M$, $g$, and $theta$.
  + *(d)* Determine the maximum incline angle $theta_"max"$ for which the hollow cylinder can roll without slipping, in terms of $mu_s$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*5.2(a)*], [
    *Step 1 (1 pt):* Draws weight $M g$ vertically downward starting at the geometric center of mass. \
    *Step 2 (1 pt):* Draws normal force $N$ perpendicular to and upward from the incline at the contact point. \
    *Step 3 (1 pt):* Draws static friction $f_s$ parallel up the incline at the contact point.
  ], [*3*],
  [*5.2(b)*], [
    *Step 1 (1 pt):* Translational equation down the incline: $M g sin theta - f_s = M a_"cm"$. \
    *Step 2 (1 pt):* Rotational equation about center of mass: $tau = f_s R = I_"cm" alpha = M R^2 alpha$. \
    *Step 3 (1 pt):* No-slip rolling constraint: $a_"cm" = alpha R$.
  ], [*3*],
  [*5.2(c)(i)*], [
    *Step 1 (2 pts):* Substitutes $alpha = a_"cm" / R$ into torque equation to get $f_s = M a_"cm"$. \
    *Step 2 (1 pt):* Substitutes $f_s$ into translational equation: \
    $M g sin theta - M a_"cm" = M a_"cm" => a_"cm" = 1/2 g sin theta$
  ], [*3*],
  [*5.2(c)(ii)*], [
    *Step 1 (2 pts):* Substitutes $a_"cm"$ back into $f_s = M a_"cm"$: \
    $f_s = 1/2 M g sin theta$
  ], [*2*],
  [*5.2(d)*], [
    *Step 1 (2 pts):* Applies no-slip condition $f_s <= mu_s N$ with $N = M g cos theta$: \
    $1/2 M g sin theta <= mu_s M g cos theta$ \
    *Step 2 (2 pts):* Divides both sides by $M g cos theta$ and isolates $theta_"max"$: \
    $tan theta_"max" = 2 mu_s => theta_"max" = arctan(2 mu_s)$
  ], [*4*]
)
#pagebreak()

#problem-box("Problem 5.3: Off-Center Inelastic Capture & Angular Momentum Conservation (15 Points)")[
  A uniform thin rod of mass $M$ and length $L$ rests motionless on a frictionless horizontal ice surface. A small putty ball of mass $m = 1/4 M$ slides across the ice with speed $v_0$ perpendicular to the rod and strikes the rod cleanly at a distance $d = 1/4 L$ from the rod's center of mass, sticking to it permanently upon impact. *(Recall that for a uniform rod about its center, $I_"rod" = 1/12 M L^2$.)*

  + *(a)* State why both linear momentum and angular momentum of the (putty + rod) system are conserved during the collision.
  + *(b)* Calculate the speed $v_"cm"$ of the combined system's center of mass immediately after the collision, in terms of $v_0$.
  + *(c)* Determine the location $y_"cm"$ of the combined system's center of mass measured from the geometric center of the rod, and compute the total rotational inertia $I_"sys"$ of the combined system about this new center of mass in terms of $M$ and $L$.
  + *(d)* Using conservation of angular momentum about the combined center of mass, derive an expression for the angular speed $omega$ of the system immediately after the collision, in terms of $v_0$ and $L$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*5.3(a)*], [
    *Step 1 (1 pt):* Linear momentum is conserved because there is zero net external horizontal force acting on the system on frictionless ice. \
    *Step 2 (1 pt):* Angular momentum is conserved because there is zero net external torque about any vertical axis.
  ], [*2*],
  [*5.3(b)*], [
    *Step 1 (2 pts):* Applies conservation of linear momentum with $m = 1/4 M$: \
    $m v_0 = (m + M) v_"cm" => (1/4 M) v_0 = (5/4 M) v_"cm"$ \
    *Step 2 (1 pt):* Isolates $v_"cm"$: $v_"cm" = 1/5 v_0$.
  ], [*3*],
  [*5.3(c)*], [
    *Step 1 (2 pts):* Finds combined center of mass measured from rod's center: \
    $y_"cm" = (m (1/4 L) + M (0)) / (m + M) = ((1/4 M)(1/4 L)) / (5/4 M) = 1/20 L$ \
    *Step 2 (3 pts):* Computes $I_"sys"$ about the combined center of mass using parallel-axis theorem: \
    $I_"sys" = [ 1/12 M L^2 + M (1/20 L)^2 ] + (1/4 M) (1/4 L - 1/20 L)^2$ \
    $I_"sys" = M L^2 (1/12 + 1/400 + 1/4 dot 16/400) = M L^2 (1/12 + 5/400) = M L^2 (1/12 + 1/80) = 23/240 M L^2$
  ], [*5*],
  [*5.3(d)*], [
    *Step 1 (2 pts):* Writes initial angular momentum of putty about the combined center of mass (moment arm $r_perp = 1/4 L - 1/20 L = 1/5 L$): \
    $L_i = m v_0 r_perp = (1/4 M) v_0 (1/5 L) = 1/20 M v_0 L$ \
    *Step 2 (3 pts):* Equates $L_i = I_"sys" omega$ and solves for $omega$: \
    $1/20 M v_0 L = (23/240 M L^2) omega => omega = (12 v_0) / (23 L)$
  ], [*5*]
)
#pagebreak()
// --- UNIT 6: OSCILLATIONS & SIMPLE HARMONIC MOTION ---
= Unit 6: Oscillations & Simple Harmonic Motion

#problem-box("Problem 6.1: Coupled Springs & Phase-Constant Kinematics (15 Points)")[
  A block of mass $m$ rests on a frictionless horizontal air track between two fixed vertical walls. The left side of the block is attached to an ideal spring of spring constant $k_1$, and the right side is attached to an ideal spring of spring constant $k_2$. When the block is at $x = 0$, both springs are at their natural, unstretched lengths. At $t = 0$, the block is at position $x(0) = +A_0$ and is given an initial velocity $v(0) = -v_0$ toward the left (where $A_0 > 0$ and $v_0 > 0$).

  + *(a)* Draw and label a free-body diagram of the block when it is displaced by a small positive distance $x > 0$ to the right of equilibrium.
  + *(b)* Derive the differential equation of motion $(dif^2 x) / (dif t^2) + omega^2 x = 0$ for the block, and express the angular frequency $omega$ and period $T$ in terms of $m$, $k_1$, and $k_2$.
  + *(c)* Taking the general solution $x(t) = A cos(omega t + phi)$, determine the oscillation amplitude $A$ and the phase constant $phi$ (in radians, with $-pi < phi <= pi$) in terms of $A_0$, $v_0$, and $omega$.
  + *(d)* Derive an expression for the maximum speed $v_"max"$ of the block during its motion, in terms of $A_0$, $v_0$, $k_1$, $k_2$, and $m$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*6.1(a)*], [
    *Step 1 (1 pt):* Draws gravitational force $m g$ vertically downward and normal force $N$ vertically upward. \
    *Step 2 (2 pts):* Draws *both* spring restoring forces pointing to the left ($-x$ direction): $F_1 = k_1 x$ (pulled left) and $F_2 = k_2 x$ (pushed left).
  ], [*3*],
  [*6.1(b)*], [
    *Step 1 (2 pts):* Applies Newton's Second Law along the $x$-axis: \
    $m (dif^2 x) / (dif t^2) = -k_1 x - k_2 x = -(k_1 + k_2) x => (dif^2 x) / (dif t^2) + ((k_1 + k_2) / m) x = 0$ \
    *Step 2 (2 pts):* Identifies $omega$ and period $T = (2 pi) / omega$: \
    $omega = sqrt((k_1 + k_2) / m)$ and $T = 2 pi sqrt(m / (k_1 + k_2))$
  ], [*4*],
  [*6.1(c)*], [
    *Step 1 (2 pts):* Applies initial conditions at $t = 0$: \
    $x(0) = A cos phi = A_0$ and $v(0) = -omega A sin phi = -v_0 => A sin phi = v_0 / omega$ \
    *Step 2 (2 pts):* Squares and adds both equations to solve for amplitude $A$: \
    $A^2 (cos^2 phi + sin^2 phi) = A_0^2 + (v_0 / omega)^2 => A = sqrt(A_0^2 + (v_0 / omega)^2)$ \
    *Step 3 (1 pt):* Divides $A sin phi$ by $A cos phi$ (noting both $sin phi > 0$ and $cos phi > 0$, Quadrant I): \
    $tan phi = v_0 / (omega A_0) => phi = arctan(v_0 / (omega A_0))$
  ], [*5*],
  [*6.1(d)*], [
    *Step 1 (1 pt):* Uses $v_"max" = omega A$ (or conservation of energy $1/2 k_"eff" A^2 = 1/2 m v_"max"^2$). \
    *Step 2 (2 pts):* Substitutes $A$ and $omega = sqrt((k_1 + k_2) / m)$: \
    $v_"max" = omega sqrt(A_0^2 + (v_0 / omega)^2) = sqrt(omega^2 A_0^2 + v_0^2) = sqrt(((k_1 + k_2) / m) A_0^2 + v_0^2)$
  ], [*3*]
)
#pagebreak()

#problem-box("Problem 6.2: Physical Pendulum & Experimental Linearization of g (15 Points)")[
  A uniform thin hoop of mass $M$ and radius $R$ is suspended from a frictionless horizontal nail passing through its rim so that the hoop hangs vertically in a uniform gravitational field $g$. The hoop is displaced slightly in its own vertical plane by a small angle $theta_0$ ($theta_0 << 1$ rad) and released from rest. *(Recall that the rotational inertia of a thin hoop about its geometric center is $I_"cm" = M R^2$.)*

  + *(a)* Determine the rotational inertia $I_"pivot"$ of the hoop about the horizontal nail on its rim, in terms of $M$ and $R$.
  + *(b)* Write the rotational equation of motion for the hoop at an arbitrary angular displacement $theta$, apply the small-angle approximation ($sin theta approx theta$), and show that the period of small oscillations is $T = 2 pi sqrt((2 R) / g)$.
  + *(c)* Derive an expression for the maximum angular speed $omega_"max"$ of the hoop as it passes through the lowest equilibrium position ($theta = 0$), in terms of $g$, $R$, and $theta_0$ (without using the small-angle approximation).
  + *(d)* Students measure the small-angle oscillation period $T$ for several uniform hoops of varying radii $R$ to determine the local gravitational acceleration $g$.
    - *(i)* Identify the quantities they should plot on the vertical and horizontal axes to yield a straight line passing through the origin.
    - *(ii)* State how $g$ is calculated from the slope $M_"slope"$ of their linear fit.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*6.2(a)*], [
    *Step 1 (1 pt):* Applies parallel-axis theorem $I_"pivot" = I_"cm" + M d^2$ with pivot distance $d = R$. \
    *Step 2 (1 pt):* Computes $I_"pivot" = M R^2 + M R^2 = 2 M R^2$.
  ], [*2*],
  [*6.2(b)*], [
    *Step 1 (2 pts):* Writes rotational Newton's Second Law about the nail: \
    $tau = -M g R sin theta = I_"pivot" (dif^2 theta) / (dif t^2) = 2 M R^2 (dif^2 theta) / (dif t^2)$ \
    *Step 2 (2 pts):* Applies $sin theta approx theta$ to obtain SHM differential equation: \
    $(dif^2 theta) / (dif t^2) + (g / (2 R)) theta = 0 => omega = sqrt(g / (2 R))$ \
    *Step 3 (1 pt):* Computes period $T = (2 pi) / omega = 2 pi sqrt((2 R) / g)$.
  ], [*5*],
  [*6.2(c)*], [
    *Step 1 (2 pts):* Applies conservation of mechanical energy between $theta = theta_0$ and $theta = 0$ (center of mass drops by $Delta h = R(1 - cos theta_0)$): \
    $M g R (1 - cos theta_0) = 1/2 I_"pivot" omega_"max"^2 = 1/2 (2 M R^2) omega_"max"^2$ \
    *Step 2 (2 pts):* Solves cleanly for $omega_"max"$: \
    $omega_"max" = sqrt((g (1 - cos theta_0)) / R)$
  ], [*4*],
  [*6.2(d)(i)*], [
    *Step 1 (1 pt):* Squares period equation to linearize: $T^2 = ((8 pi^2) / g) R$. \
    *Step 2 (1 pt):* Plots $T^2$ on the vertical axis and $R$ on the horizontal axis *(or $R$ vs. $T^2$)*.
  ], [*2*],
  [*6.2(d)(ii)*], [
    *Step 1 (2 pts):* Equates theoretical slope $M_"slope" = (8 pi^2) / g => g = (8 pi^2) / M_"slope"$ *(or $g = 8 pi^2 M_"slope"$ if axes were reversed)*.
  ], [*2*]
)
#pagebreak()

#problem-box("Problem 6.3: Torsional Oscillator & Velocity-Damped Energy Decay (15 Points)")[
  A solid uniform disk of mass $M$ and radius $R$ ($I = 1/2 M R^2$) is suspended horizontally by a vertical torsion wire attached to its center. When twisted through an angle $theta$ from equilibrium, the wire exerts a restoring torque $tau_"wire" = -kappa theta$, where $kappa$ is the torsion constant.

  + *(a)* Neglecting air drag, derive the differential equation for angular displacement $theta(t)$ and find the natural frequency $f_0$ (in Hz) in terms of $kappa$, $M$, and $R$.
  + *(b)* When twisted to an initial angle $theta_0$ and released from rest at $t = 0$, write expressions for the rotational kinetic energy $K_"rot"(t)$ and torsional potential energy $U_"tor"(t)$ as functions of time $t$, and verify explicitly that their sum is constant.
  + *(c)* The disk is now submerged in a light viscous fluid that exerts a resistive drag torque $tau_"drag" = -b (dif theta) / (dif t)$, where $b$ is a small positive damping constant ($b << sqrt(2 kappa M R^2)$). Write the new differential equation of motion for $theta(t)$.
  + *(d)* For light damping, the amplitude decays exponentially as $theta_"max"(t) = theta_0 e^(-(b t) / (2 I))$. Derive an expression for the time $t_"half"$ required for the total mechanical energy of the oscillator to drop to one-half of its initial value, in terms of $M$, $R$, and $b$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*6.3(a)*], [
    *Step 1 (2 pts):* Applies $tau = I alpha$: $-kappa theta = (1/2 M R^2) (dif^2 theta) / (dif t^2) => (dif^2 theta) / (dif t^2) + ((2 kappa) / (M R^2)) theta = 0$. \
    *Step 2 (2 pts):* Identifies $omega_0 = sqrt((2 kappa) / (M R^2))$ and divides by $2 pi$: \
    $f_0 = omega_0 / (2 pi) = 1 / (2 pi) sqrt((2 kappa) / (M R^2))$
  ], [*4*],
  [*6.3(b)*], [
    *Step 1 (2 pts):* Uses $theta(t) = theta_0 cos(omega_0 t)$ and $omega(t) = -omega_0 theta_0 sin(omega_0 t)$: \
    $U_"tor"(t) = 1/2 kappa theta(t)^2 = 1/2 kappa theta_0^2 cos^2(omega_0 t)$ \
    $K_"rot"(t) = 1/2 I omega(t)^2 = 1/2 I omega_0^2 theta_0^2 sin^2(omega_0 t) = 1/2 kappa theta_0^2 sin^2(omega_0 t)$ \
    *Step 2 (2 pts):* Adds both energies using $cos^2(omega_0 t) + sin^2(omega_0 t) = 1$: \
    $E(t) = U_"tor"(t) + K_"rot"(t) = 1/2 kappa theta_0^2 (cos^2(omega_0 t) + sin^2(omega_0 t)) = 1/2 kappa theta_0^2 = "const"$
  ], [*4*],
  [*6.3(c)*], [
    *Step 1 (3 pts):* Sums restoring and damping torques in $sum tau = I (dif^2 theta) / (dif t^2)$: \
    $I (dif^2 theta) / (dif t^2) = -kappa theta - b (dif theta) / (dif t) => 1/2 M R^2 (dif^2 theta) / (dif t^2) + b (dif theta) / (dif t) + kappa theta = 0$
  ], [*3*],
  [*6.3(d)*], [
    *Step 1 (2 pts):* Relates mechanical energy to squared amplitude ($E(t) = 1/2 kappa theta_"max"(t)^2 = E_0 e^(-(b t) / I)$). \
    *Step 2 (2 pts):* Sets $E(t_"half") = 1/2 E_0$ and substitutes $I = 1/2 M R^2$: \
    $e^(-(b t_"half") / I) = 1/2 => (b t_"half") / I = ln 2 => t_"half" = (I ln 2) / b = (M R^2 ln 2) / (2 b)$
  ], [*4*]
)
#pagebreak()
// --- UNIT 7: UNIVERSAL GRAVITATION & ORBITAL MECHANICS ---
= Unit 7: Universal Gravitation & Orbital Mechanics

#problem-box("Problem 7.1: Circular Orbits, Kepler's Third Law & Orbital Decay Work (15 Points)")[
  A communications satellite of mass $m$ moves in a stable circular orbit of radius $r_1$ around a spherical planet of mass $M$ (where $M >> m$).

  + *(a)* Derive an expression for the orbital speed $v_1$ of the satellite in terms of $G$, $M$, and $r_1$.
  + *(b)* Derive Kepler's Third Law by expressing the orbital period $T_1$ in terms of $G$, $M$, and $r_1$.
  + *(c)* Show that the total mechanical energy $E_1$ of the satellite in circular orbit is equal to half its gravitational potential energy, $E_1 = - (G M m) / (2 r_1)$.
  + *(d)* Over several years, tenuous upper-atmosphere drag exerts a tiny resistive force that gradually lowers the satellite into a new circular orbit of smaller radius $r_2$ (with $r_2 < r_1$).
    - *(i)* Derive an expression for the non-conservative work $W_"drag"$ done by atmospheric drag during this transition, in terms of $G$, $M$, $m$, $r_1$, and $r_2$.
    - *(ii)* Explain briefly why the satellite's orbital speed *increases* even though atmospheric drag does negative work on the satellite.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*7.1(a)*], [
    *Step 1 (1 pt):* Sets gravitational force equal to centripetal force: $(G M m) / r_1^2 = (m v_1^2) / r_1$. \
    *Step 2 (1 pt):* Isolates orbital speed: $v_1 = sqrt((G M) / r_1)$.
  ], [*2*],
  [*7.1(b)*], [
    *Step 1 (1 pt):* Relates period to circumference and speed: $T_1 = (2 pi r_1) / v_1$. \
    *Step 2 (2 pts):* Substitutes $v_1$ and squares/simplifies: \
    $T_1 = (2 pi r_1) / sqrt((G M) / r_1) = 2 pi sqrt(r_1^3 / (G M))$ *(or $T_1^2 = ((4 pi^2) / (G M)) r_1^3$)*.
  ], [*3*],
  [*7.1(c)*], [
    *Step 1 (2 pts):* Adds kinetic energy $K_1 = 1/2 m v_1^2 = (G M m) / (2 r_1)$ and gravitational potential energy $U_1 = - (G M m) / r_1$: \
    $E_1 = K_1 + U_1 = (G M m) / (2 r_1) - (G M m) / r_1 = - (G M m) / (2 r_1)$
  ], [*2*],
  [*7.1(d)(i)*], [
    *Step 1 (2 pts):* Applies Work-Energy Theorem $W_"drag" = Delta E = E_2 - E_1$: \
    $W_"drag" = - (G M m) / (2 r_2) - ( - (G M m) / (2 r_1) )$ \
    *Step 2 (2 pts):* Factors cleanly (noting $r_2 < r_1 => W_"drag" < 0$): \
    $W_"drag" = (G M m) / 2 (1 / r_1 - 1 / r_2)$
  ], [*4*],
  [*7.1(d)(ii)*], [
    *Step 1 (2 pts):* Notes that as altitude drops, gravitational potential energy decreases by $Delta U = - G M m (1 / r_2 - 1 / r_1)$, which is twice the magnitude of the energy lost to drag ($|Delta U| = 2 |W_"drag"|$). \
    *Step 2 (2 pts):* Explains that half of the released gravitational potential energy goes into heat/drag while the remaining half increases kinetic energy ($Delta K = + 1/2 G M m (1 / r_2 - 1 / r_1) > 0$), raising speed.
  ], [*4*]
)
#pagebreak()

#problem-box("Problem 7.2: Elliptical Transfer Orbit & Conservation Laws (15 Points)")[
  A deep-space probe of mass $m$ approaches a planet of mass $M$ along a trajectory that places it into a closed elliptical orbit with perigee (closest approach) distance $r_p = R_0$ and apogee (farthest distance) $r_a = 4 R_0$, measured from the planet's center.

  + *(a)* State why the probe's angular momentum about the planet's center is conserved throughout its elliptical orbit, and write an equation relating its perigee speed $v_p$ and apogee speed $v_a$.
  + *(b)* Using conservation of angular momentum and conservation of mechanical energy, derive expressions for:
    - *(i)* the perigee speed $v_p$, and
    - *(ii)* the apogee speed $v_a$, in terms of $G$, $M$, and $R_0$.
  + *(c)* Calculate the total mechanical energy $E$ of the probe in this elliptical orbit in terms of $G$, $M$, $m$, and $R_0$, and verify that it matches the vis-viva semi-major axis formula $E = - (G M m) / (2 a)$, where $a = 1/2 (r_p + r_a)$.
  + *(d)* When the probe reaches apogee ($r_a = 4 R_0$), onboard thrusters fire instantaneously in the direction of motion to circularize the orbit at radius $4 R_0$. Determine the required speed boost $Delta v = v_"circ" - v_a$ in terms of $G$, $M$, and $R_0$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*7.2(a)*], [
    *Step 1 (1 pt):* Gravitational force is strictly radial (central force), producing zero torque ($tau = r F sin 180^degree = 0$) about the planet's center. \
    *Step 2 (2 pts):* Sets $L_p = L_a$ (since $arrow(r) perp arrow(v)$ at both apsides): \
    $m v_p r_p = m v_a r_a => v_p R_0 = v_a (4 R_0) => v_p = 4 v_a$
  ], [*3*],
  [*7.2(b)(i)*], [
    *Step 1 (2 pts):* Equates total mechanical energy at perigee and apogee: \
    $1/2 m v_p^2 - (G M m) / R_0 = 1/2 m v_a^2 - (G M m) / (4 R_0)$ \
    *Step 2 (2 pts):* Substitutes $v_a = 1/4 v_p$: \
    $1/2 v_p^2 (1 - 1/16) = G M (1 / R_0 - 1 / (4 R_0)) => (15 / 32) v_p^2 = (3 G M) / (4 R_0)$ \
    *Step 3 (1 pt):* Isolates $v_p$: \
    $v_p^2 = (8 G M) / (5 R_0) => v_p = sqrt((8 G M) / (5 R_0))$
  ], [*5*],
  [*7.2(b)(ii)*], [
    *Step 1 (1 pt):* Uses $v_a = 1/4 v_p = 1/4 sqrt((8 G M) / (5 R_0)) = sqrt((G M) / (10 R_0))$.
  ], [*1*],
  [*7.2(c)*], [
    *Step 1 (2 pts):* Evaluates $E$ at perigee: \
    $E = 1/2 m ((8 G M) / (5 R_0)) - (G M m) / R_0 = (4/5 - 1) (G M m) / R_0 = - (G M m) / (5 R_0)$ \
    *Step 2 (1 pt):* Computes semi-major axis $a = 1/2 (R_0 + 4 R_0) = 5/2 R_0$ and verifies: \
    $- (G M m) / (2 a) = - (G M m) / (2 (5/2 R_0)) = - (G M m) / (5 R_0)$
  ], [*3*],
  [*7.2(d)*], [
    *Step 1 (1 pt):* Finds circular orbital speed at $r = 4 R_0$: $v_"circ" = sqrt((G M) / (4 R_0)) = 1/2 sqrt((G M) / R_0)$. \
    *Step 2 (2 pts):* Subtracts $v_a$: \
    $Delta v = sqrt((G M) / (4 R_0)) - sqrt((G M) / (10 R_0)) = sqrt((G M) / R_0) (1/2 - 1 / sqrt(10))$
  ], [*3*]
)
#pagebreak()

#problem-box("Problem 7.3: Interior Gravitational Field, Gauss's Law & Escape Speed (15 Points)")[
  Consider a hypothetical spherical asteroid of outer radius $R$ and total mass $M$ whose volumetric mass density decreases linearly from the center to the surface according to:
  $ rho(r) = rho_0 (1 - r / R) $
  for $0 <= r <= R$, where $rho_0$ is a positive constant.

  + *(a)* Using spherical shells of volume $dif V = 4 pi r^2 dif r$, set up and evaluate an integral to express the total mass $M$ of the asteroid in terms of $rho_0$ and $R$.
  + *(b)* Apply Gauss's Law for gravitation ($integral.cont arrow(g) dot dif arrow(A) = -4 pi G M_"enc"$) to derive an expression for the magnitude of the gravitational field $g(r)$ at an interior radius $r < R$, in terms of $G$, $M$, $R$, and $r$.
  + *(c)* Determine the radius $r_"max"$ ($0 < r_"max" < R$) at which the interior gravitational field $g(r)$ reaches its maximum value.
  + *(d)* A narrow, frictionless diametral tunnel is drilled straight through the center of the asteroid. A small package of mass $m$ is released from rest at the surface ($r = R$).
    - *(i)* Explain why the package does *not* undergo pure Simple Harmonic Motion inside this non-uniform asteroid.
    - *(ii)* Derive an expression for the speed $v_"center"$ of the package as it passes through the exact center ($r = 0$), in terms of $G$, $M$, and $R$.
]

#v(8pt)
=== Official-Style Scoring Rubric & Worked Solution

#rubric-table(
  [*7.3(a)*], [
    *Step 1 (2 pts):* Sets up spherical mass integral $M = integral_0^R rho(r) (4 pi r^2 dif r) = 4 pi rho_0 integral_0^R (r^2 - r^3 / R) dif r$. \
    *Step 2 (2 pts):* Evaluates antiderivative: \
    $M = 4 pi rho_0 [ 1/3 R^3 - 1/4 R^3 ] = 4 pi rho_0 (1/12 R^3) = 1/3 pi rho_0 R^3$
  ], [*4*],
  [*7.3(b)*], [
    *Step 1 (2 pts):* Computes enclosed mass $M_"enc"(r)$ inside Gaussian sphere of radius $r < R$: \
    $M_"enc"(r) = 4 pi rho_0 integral_0^r (r'^2 - r'^3 / R) dif r' = 4 pi rho_0 (1/3 r^3 - r^4 / (4 R))$ \
    Substitutes $4 pi rho_0 = (12 M) / R^3$: $M_"enc"(r) = M ( (4 r^3) / R^3 - (3 r^4) / R^4 )$. \
    *Step 2 (2 pts):* Applies $g(r) (4 pi r^2) = 4 pi G M_"enc"(r) => g(r) = (G M_"enc"(r)) / r^2$: \
    $g(r) = (G M) / R^3 (4 r - (3 r^2) / R)$
  ], [*4*],
  [*7.3(c)*], [
    *Step 1 (1 pt):* Differentiates $g(r)$ with respect to $r$ and sets $(dif g) / (dif r) = 0$: \
    $(dif g) / (dif r) = (G M) / R^3 (4 - (6 r) / R) = 0$ \
    *Step 2 (1 pt):* Solves for $r_"max"$: $r_"max" = 2/3 R$.
  ], [*2*],
  [*7.3(d)(i)*], [
    *Step 1 (2 pts):* Notes that Simple Harmonic Motion requires a linear restoring force ($F_r prop -r$), whereas here $g(r)$ contains a quadratic $r^2$ term ($F_r = -m g(r) prop -(4 r - 3 r^2 / R)$), so the motion is periodic but not SHM.
  ], [*2*],
  [*7.3(d)(ii)*], [
    *Step 1 (2 pts):* Computes work done by inward gravity from $r = R$ to $r = 0$ ($Delta K = - integral_R^0 m g(r) dif r = integral_0^R m g(r) dif r$): \
    $1/2 m v_"center"^2 = (G M m) / R^3 integral_0^R (4 r - (3 r^2) / R) dif r = (G M m) / R^3 [ 2 R^2 - R^2 ] = (G M m) / R$ \
    *Step 2 (1 pt):* Isolates $v_"center"$: \
    $v_"center" = sqrt((2 G M) / R)$
  ], [*3*]
)