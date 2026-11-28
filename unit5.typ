// unit5.typ — Promise Media and Education Study Guide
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
    margin: (top: 0.72in, bottom: 0.72in, x: 0.72in),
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
  v(10pt)
  body
}

// Reusable Callout Boxes (All set to breakable: false to prevent orphaned headers)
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
  unit-num: "5",
  unit-title: "Torque & Rotational Dynamics"
)

// Executive Overview
#block(
  width: 100%,
  fill: rgb("#F8F9FA"),
  stroke: (top: 2pt + brand-gold, bottom: 1pt + luma(210)),
  inset: 10pt,
  [
    *Unit Overview:* Unit 5 bridges linear mechanics and rotational motion for extended rigid bodies. You will translate linear kinematic variables into angular equivalents, evaluate rotational inertia via integration ($I = integral r^2 dif m$) and the Parallel-Axis Theorem, calculate vector torque, and solve coupled translation-rotation dynamics problems (such as massive pulleys and rolling without slipping).
    
    #v(4pt)
    *Core Calculus Skills:* Differentiating angular position ($omega = #dv($theta$, $t$)$, $alpha = #dv($omega$, $t$)$) and integrating mass distributions ($I = integral r^2 dif m$).
  ]
)
#v(6pt)

= 1. Rotational Kinematics & Linear-Angular Bridges

For a rigid body rotating about a fixed axis, every point shares the same angular position $theta$ (in $unit("rad")$), angular velocity $omega$ (in $unit("rad/s")$), and angular acceleration $alpha$ (in $unit("rad/s"^2)$):

$ omega = #dv($theta$, $t$), quad alpha = #dv($omega$, $t$) = (d^2 theta) / (d t^2) $

#key-law("Linear-to-Angular Bridge Equations")[
  At a perpendicular distance $r$ from the axis of rotation (with $theta$ strictly in **radians**):
  $ s = r theta, quad v_t = r omega, quad a_t = r alpha, quad a_c = v_t^2 / r = omega^2 r $
  *Total Linear Acceleration:* $a_("total") = sqrt(a_t^2 + a_c^2)$ (tangential changes speed; centripetal changes direction).
]

= 2. Rotational Inertia ($I$) & Parallel-Axis Theorem

**Rotational inertia ($I$)** measures an object's resistance to angular acceleration and depends on *both* total mass and how far that mass sits from the axis of rotation (units: $unit("kg" dot "m"^2)$).

#key-law("Calculating Rotational Inertia")[
  *Discrete Point Masses:* $ I = sum_(i=1)^n m_i r_i^2 $
  *Continuous Rigid Body:* $ I = integral r^2 dif m $
  *Parallel-Axis Theorem:* To shift from a center-of-mass axis ($I_("cm")$) to any parallel axis a distance $d$ away:
  $ I = I_("cm") + M d^2 $
]

#exam-trap[
  The Parallel-Axis Theorem **only works** when shifting *from* an axis passing directly through the center of mass ($I_("cm")$). Never use it to jump directly between two off-center axes without passing through $I_("cm")$ first.
]

= 3. Torque & Newton's Second Law for Rotation

**Torque ($vecb(tau)$)** is the rotational equivalent of force (units: $unit("N" dot "m")$). Only the force component perpendicular to the lever arm $vecb(r)$ produces angular acceleration:

$ vecb(tau) = vecb(r) times vecb(F) arrow.r.double tau = r F sin phi = r_(perp) F $

#key-law("Rotational Dynamics & Static Equilibrium")[
  *Newton's Second Law for Rotation:* $ sum tau_("ext") = I alpha $
  *Static Equilibrium Conditions:* An object remains completely at rest (neither translating nor rotating) if and only if:
  $ sum vecb(F)_("ext") = 0 quad "and" quad sum vecb(tau)_("ext") = 0 $
]

#exam-trap[
  When a string passes over a **massive pulley** ($I > 0$) that accelerates, the tensions on either side are **not equal** ($T_1 != T_2$). The difference in tension provides the net torque needed to spin the pulley: $(T_2 - T_1) R = I alpha$.
]

= 4. AP-Style Free Response Practice

#frq-box(
  "Rotational Inertia of a Non-Uniform Rod",
  [
    A thin rod of length $L = 2.0 unit("m")$ lies along the $x$-axis from $x = 0$ to $x = L$. Its linear mass density is given by $lambda(x) = 3.0 x$ (in $unit("kg/m")$). Find its rotational inertia $I$ about an axis perpendicular to the rod at $x = 0$.
  ],
  [
    1. *Set Up the Differential Mass Element ($dif m$):*
       At position $r = x$, the mass of a slice of width $dif x$ is $dif m = lambda(x) dif x = 3.0 x dif x$.
    2. *Integrate from $x = 0$ to $x = L$:*
       $ I = integral_0^L r^2 dif m = integral_0^2.0 x^2 (3.0 x dif x) = 3.0 integral_0^2.0 x^3 dif x $
       $ I = 3.0 [ x^4 / 4 ]_0^2.0 = 3.0 (16.0 / 4) = 12.0 unit("kg" dot "m"^2) $
  ]
)

#v(6pt)

#frq-box(
  "Coupled Atwood Machine with a Massive Pulley",
  [
    Two blocks ($m_1 = 2.0 unit("kg")$, $m_2 = 5.0 unit("kg")$) hang from a light cord over a uniform solid disk pulley of mass $M = 4.0 unit("kg")$ and radius $R = 0.20 unit("m")$ ($I = 1/2 M R^2$). Find the linear acceleration $a$ of the blocks (use $g = 9.8 unit("m/s"^2)$).
  ],
  [
    1. *Write Newton's 2nd Law for Each Object (taking down for $m_2$ as positive):*
       - Block 1 (rising): $T_1 - m_1 g = m_1 a$
       - Block 2 (falling): $m_2 g - T_2 = m_2 a$
       - Pulley (rotating, $alpha = a / R$): $(T_2 - T_1) R = I alpha = (1/2 M R^2)(a / R) arrow.r.double T_2 - T_1 = 1/2 M a$
    2. *Add All Three Equations to Eliminate $T_1$ and $T_2$:*
       $ (m_2 - m_1) g = (m_1 + m_2 + 1/2 M) a $
       $ a = ((5.0 - 2.0)(9.8)) / (2.0 + 5.0 + 0.5(4.0)) = 29.4 / 9.0 = 3.27 unit("m/s"^2) $
  ]
)

#v(6pt)

#block(
  width: 100%,
  fill: box-bg,
  stroke: (top: 2pt + brand-navy),
  inset: 10pt,
  radius: (bottom: 4pt),
  breakable: false,
  [
    #text(fill: brand-navy, weight: "bold")[Up Next — Unit 6: Rotational Energy & Angular Momentum] \
    #v(2pt)
    Now that you can calculate torque and rotational inertia, Unit 6 covers rolling without slipping ($K_("tot") = 1/2 m v_("cm")^2 + 1/2 I omega^2$), rotational work and power, and conservation of angular momentum ($vecb(L) = vecb(r) times vecb(p) = I vecb(omega)$) during rotational collisions and orbital motion. \
    #v(3pt)
    #text(size: 9pt, fill: luma(90))[More calculus-based guides, video walkthroughs, and FRQ drills available at *ScienceBehindThings.com*.]
  ]
)