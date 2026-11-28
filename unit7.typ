// unit7.typ — Promise Media and Education Study Guide
#let brand-navy = rgb("#1B365D")
#let brand-gold = rgb("#C59B27")
#let box-bg = rgb("#F4F6F9")

// Custom Math Shortcuts (Zero typing friction)
#let dv(num, den) = $(d #num) / (d #den)$
#let pdv(num, den) = $(diff #num) / (diff #den)$
#let vecb(x) = $bold(arrow(#x))$
#let unit(u) = $space upright(#u)$

#let ap-guide(unit-num: "", unit-title: "", body) = {
  set page(
    paper: "us-letter",
    margin: (top: 0.72in, bottom: 0.72in, x: 0.75in),
    header: context {
      if counter(page).get().first() > 1 [
        #set text(size: 8.5pt, fill: luma(100))
        *AP Physics C: Mechanics* — Unit #unit-num: #unit-title
        #h(1fr)
        ScienceBehindThings.com
        #line(length: 100%, stroke: 0.5pt + luma(200))
      ]
    },
    footer: context {
      set text(size: 8.5pt, fill: luma(100))
      line(length: 100%, stroke: 0.5pt + luma(200))
      v(2pt)
      [© Promise Media and Education, LLC]
      h(1fr)
      [Page #counter(page).display() of #counter(page).final().first()]
    }
  )

  set text(font: "New Computer Modern", size: 10.5pt, fill: rgb("#1A1A1A"))
  set par(justify: true, leading: 0.58em)
  show heading: set block(above: 0.85em, below: 0.5em)

  // Title Banner
  block(
    width: 100%,
    fill: brand-navy,
    inset: 14pt,
    radius: 4pt,
    [
      #text(fill: brand-gold, weight: "bold", size: 9pt)[AP PHYSICS C: MECHANICS • CALCULUS-BASED STUDY GUIDE] \
      #v(2pt)
      #text(fill: white, weight: "bold", size: 18pt)[Unit #unit-num: #unit-title]
    ]
  )
  v(8pt)
  body
}

// Reusable Callout Boxes (All set to breakable: false)
#let key-law(title, content) = {
  block(
    width: 100%,
    fill: box-bg,
    stroke: (left: 3pt + brand-navy),
    inset: 8pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(fill: brand-navy, weight: "bold")[#title] \
      #v(3pt)
      #content
    ]
  )
}

#let exam-trap(content) = {
  block(
    width: 100%,
    fill: rgb("#FFF8E7"),
    stroke: (left: 3pt + brand-gold),
    inset: 8pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(fill: rgb("#8A6800"), weight: "bold")[AP Exam Trap:] #content
    ]
  )
}

#let frq-box(title, problem, solution) = {
  block(
    width: 100%,
    stroke: 1pt + luma(200),
    radius: 4pt,
    clip: true,
    breakable: false,
    [
      #block(
        width: 100%,
        fill: brand-navy,
        inset: (x: 10pt, y: 6pt),
        text(fill: white, weight: "bold", size: 9.5pt)[AP FRQ PRACTICE • #title]
      )
      #block(
        width: 100%,
        fill: white,
        inset: 8pt,
        [
          *Problem:* #problem
          #line(length: 100%, stroke: (paint: luma(210), dash: "dashed"))
          #v(2pt)
          #text(fill: brand-navy, weight: "bold")[Step-by-Step Solution:] \
          #v(2pt)
          #solution
        ]
      )
    ]
  )
}

#show: ap-guide.with(
  unit-num: "7",
  unit-title: "Oscillations & Gravitation"
)

// Executive Overview
#block(
  width: 100%,
  fill: rgb("#F8F9FA"),
  stroke: (top: 2pt + brand-gold, bottom: 1pt + luma(210)),
  inset: 8pt,
  [
    *Unit Overview:* Unit 7 caps off AP Physics C: Mechanics by uniting differential equations, rotational inertia, and universal gravitation. You will prove Simple Harmonic Motion (SHM) from restoring forces and torques, find periods of springs and physical pendulums, and analyze orbital speed, escape velocity, and Kepler's Laws in inverse-square gravitational fields.
    
    #v(4pt)
    *Core Calculus Skills:* Solving the second-order SHM differential equation ($(d^2 x)/(d t^2) = -omega^2 x$), applying the small-angle approximation ($sin theta approx theta$), and integrating gravitational force ($U_g = -integral F_g dif r$).
  ]
)
#v(6pt)

= 1. Simple Harmonic Motion (SHM) & Differential Equations

Any system exhibits **Simple Harmonic Motion** whenever its net restoring force (or restoring torque) is directly proportional to displacement and directed toward equilibrium:

#key-law("The Governing SHM Differential Equation")[
  *Linear SHM:* $ F_("net") = -k x arrow.r.double (d^2 x) / (d t^2) = - (k / m) x = -omega^2 x $
  *General Solution:* $ x(t) = A cos(omega t + phi) $
  *Angular Frequency & Period:* $ omega = 2 pi f = (2 pi) / T arrow.r.double T_("spring") = 2 pi sqrt(m / k) $
  *Total Mechanical Energy:* $ E = 1 / 2 k A^2 = 1 / 2 m v^2 + 1 / 2 k x^2 arrow.r.double v_("max") = omega A, quad a_("max") = omega^2 A $
]

= 2. Pendulums & Small-Angle Approximations

For rotational oscillations, Newton's Second Law ($tau_("net") = I alpha$) yields the angular SHM equation $(d^2 theta)/(d t^2) = -omega^2 theta$ when $sin theta approx theta$ (for small angles $\theta \lesssim 15^\circ$ in **radians**):

#key-law("Pendulum Period Formulas")[
  *Simple Pendulum (Point Mass $m$ on String of Length $L$):* $ T = 2 pi sqrt(L / g) $
  *Physical Pendulum (Extended Rigid Body Pivoted Distance $d$ from COM):* $ T = 2 pi sqrt(I / (M g d)) $
  *Torsional Pendulum (Torsion Constant $\kappa$, $\tau = -\kappa \theta$):* $ T = 2 pi sqrt(I / \kappa) $
]

#exam-trap[
  In the physical pendulum formula $T = 2 pi sqrt(I / (M g d))$, **$I$ is the rotational inertia about the pivot**—not $I_("cm")$! Always use the Parallel-Axis Theorem ($I = I_("cm") + M d^2$) before plugging $I$ into the period equation.
]

= 3. Universal Gravitation, Orbits & Kepler's Laws

Newton's Law of Universal Gravitation governs spherically symmetric masses separated by center-to-center distance $r$:

#key-law("Gravitational Force, Energy & Orbital Mechanics")[
  *Gravitational Force & Potential Energy:* $ F_g = (G M m) / r^2, quad U_g(r) = -(G M m) / r quad ("where " U_g(infinity) = 0) $
  *Circular Orbit Speed & Total Energy:* Setting $F_g = m v^2 / r$ gives:
  $ v_("orb") = sqrt((G M) / r), quad E_("total") = K + U_g = -(G M m) / (2 r) $
  *Escape Velocity (Setting $K + U_g = 0$ at $r = infinity$):* $ v_("esc") = sqrt((2 G M) / R) = sqrt(2) v_("orb") $
  *Kepler's Third Law:* $ T^2 = ((4 pi^2) / (G M)) r^3 $
]

#exam-trap[
  Gravitational potential energy $U_g = -G M m / r$ is **always negative** because the zero reference is set at $r = infinity$. For any bound orbit, total mechanical energy $E = -G M m / (2 r)$ is also negative—if $E >= 0$, the object escapes!
]

= 4. AP-Style Free Response Practice

#frq-box(
  "Period of a Pivoted Uniform Rod (Physical Pendulum)",
  [
    A uniform thin rod of length $L = 1.5 unit("m")$ and mass $M = 2.4 unit("kg")$ ($I_("cm") = 1/12 M L^2$) is suspended from a frictionless pivot located at one end ($d = L / 2$). Displaced slightly from vertical, it oscillates in SHM. Find its period $T$ (use $g = 9.8 unit("m/s"^2)$).
  ],
  [
    1. *Find Rotational Inertia $I$ About the End Pivot via Parallel-Axis Theorem:*
       $ I = I_("cm") + M d^2 = 1 / 12 M L^2 + M (L / 2)^2 = (1 / 12 + 3 / 12) M L^2 = 1 / 3 M L^2 $
    2. *Substitute $I = 1/3 M L^2$ and $d = L / 2$ into the Physical Pendulum Period:*
       $ T = 2 pi sqrt(I / (M g d)) = 2 pi sqrt((1 / 3 M L^2) / (M g (L / 2))) = 2 pi sqrt((2 L) / (3 g)) $
    3. *Compute Numerical Value:*
       $ T = 2 pi sqrt((2 times 1.5) / (3 times 9.8)) = 2 pi sqrt(3.0 / 29.4) = 2 pi (0.3194) = 2.01 unit("s") $
  ]
)

#v(6pt)

#frq-box(
  "Satellite Orbital Speed & Escape Velocity",
  [
    A $500 unit("kg")$ satellite orbits Earth ($M_E = 5.97 times 10^24 unit("kg")$, $R_E = 6.37 times 10^6 unit("m")$) in a circular orbit at altitude $h = 6.30 times 10^5 unit("m")$ above the surface ($G = 6.67 times 10^(-11) unit("N" dot "m"^2 "/kg"^2)$). Find: (a) its orbital speed $v_("orb")$, and (b) the minimum escape speed $v_("esc")$ from that altitude.
  ],
  [
    1. *Calculate Center-to-Center Orbital Radius ($r = R_E + h$):*
       $ r = 6.37 times 10^6 + 0.63 times 10^6 = 7.00 times 10^6 unit("m") $
    2. *Find Circular Orbital Speed ($v_("orb")$):*
       $ v_("orb") = sqrt((G M_E) / r) = sqrt(((6.67 times 10^(-11))(5.97 times 10^24)) / (7.00 times 10^6)) = sqrt(5.689 times 10^7) = 7.54 times 10^3 unit("m/s") $
    3. *Find Escape Velocity from Altitude $h$ ($v_("esc") = sqrt(2) v_("orb")$):*
       $ v_("esc") = sqrt(2) (7.54 times 10^3) = 1.07 times 10^4 unit("m/s") $
  ]
)

#v(6pt)

#block(
  width: 100%,
  fill: box-bg,
  stroke: (top: 2pt + brand-gold),
  inset: 8pt,
  radius: (bottom: 4pt),
  breakable: false,
  [
    #text(fill: brand-navy, weight: "bold")[Curriculum Complete — All 7 Units of AP Physics C: Mechanics!] \
    #v(2pt)
    You now have the complete calculus-based blueprint across Kinematics, Newton's Laws, Work & Energy, Momentum, Rotational Dynamics, Angular Momentum, and Oscillations & Gravitation. Review your AP Exam Trap boxes before test day and practice setting up differential equations from scratch. \
    #v(3pt)
    #text(size: 9pt, fill: luma(90))[Get the complete Units 1–7 bundle, video walkthroughs, and FRQ drills at *ScienceBehindThings.com*.]
  ]
)