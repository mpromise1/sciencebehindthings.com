#set page(paper: "us-letter", margin: (x: 0.75in, y: 0.75in))
#set text(font: "New Computer Modern", size: 10.5pt)

// Header Banner
#rect(fill: rgb("#0f172a"), width: 100%, inset: 16pt, radius: 6pt)[
  #text(fill: white, size: 20pt, weight: "bold")[AP Physics C: Mechanics — Segment 1]
  #linebreak()
  #text(fill: rgb("#38bdf8"), size: 13pt, weight: "medium")[Part I: Calculus-for-Physics Rapid Bootcamp]
]

#v(10pt)
*How to Use This Guide:* All core equations and worked problems use *SI Metric Units* ($"m"$, $"s"$, $"kg"$, $"N"$), with brief Imperial intuition notes in parentheses where helpful.

== 1. The Three Derivatives You Must Know Cold
In AP Physics C, derivatives represent *instantaneous rates of change* (the slope of a tangent line):
#table(
  columns: (1fr, 1.2fr, 1.5fr),
  inset: 8pt,
  fill: (col, row) => if row == 0 { rgb("#e2e8f0") } else { white },
  [*Rule*], [*Math Form*], [*Physics Application*],
  [Power Rule], [$d / (d t) (A t^n) = n A t^(n-1)$], [Finding $v(t)$ from $x(t) = 5t^3 - 2t$],
  [Chain Rule], [$d / (d t) f(g(t)) = f'(g(t)) dot g'(t)$], [Simple harmonic motion: $x(t) = A cos(omega t)$],
  [Product Rule], [$d / (d t) [u(t)v(t)] = u'v + u v'$], [Variable mass systems & power $P = d / (d t)(F dot x)$]
)

== 2. Definite Integrals & Separation of Variables
On AP Free-Response Questions, *always use definite integrals with explicit limits* instead of indefinite $+ C$ constants—it prevents sign errors and earns immediate setup points.

*Standard Drag / Variable Acceleration Template ($a = f(v)$):*
Given $a(v) = (d v) / (d t) = -b v$:
$ integral_(v_0)^v (d v) / v = -b integral_0^t d t quad arrow.r.double quad ln(v / v_0) = -b t quad arrow.r.double quad v(t) = v_0 e^(-b t) $

== 3. Graph Translation Cheat Sheet (FRQ Goldmine)
#table(
  columns: (1fr, 1fr, 1fr),
  inset: 8pt,
  fill: (col, row) => if row == 0 { rgb("#e2e8f0") } else { white },
  [*Graph Given*], [*Slope Represents*], [*Signed Area Under Curve*],
  [$x$ vs. $t$], [Velocity $v(t)$], [*(No physical meaning)*],
  [$v$ vs. $t$], [Acceleration $a(t)$], [Displacement $Delta x$ (in meters)],
  [$a$ vs. $t$], [Jerk $j(t)$], [Change in velocity $Delta v$ (in $"m/s"$)]
)

#v(8pt)
#rect(fill: rgb("#fef3c7"), stroke: rgb("#f59e0b"), width: 100%, inset: 10pt, radius: 4pt)[
  *Exam Trap Warning:* Never apply $Delta x = v_0 t + 1/2 a t^2$ if $a$ contains $t$, $v$, or $x$. If $a$ is not a pure number (like $9.8" m/s"^2$, or $32.2" ft/s"^2$), you *must* integrate.
]
#pagebreak()