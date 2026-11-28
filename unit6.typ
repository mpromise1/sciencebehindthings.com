// unit6.typ — Promise Media and Education Study Guide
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
  unit-num: "6",
  unit-title: "Rotational Energy & Angular Momentum"
)

// Executive Overview
#block(
  width: 100%,
  fill: rgb("#F8F9FA"),
  stroke: (top: 2pt + brand-gold, bottom: 1pt + luma(210)),
  inset: 8pt,
  [
    *Unit Overview:* Unit 6 completes rigid-body mechanics by extending work, kinetic energy, and momentum conservation to rotating and rolling systems. You will analyze rolling without slipping, evaluate angular momentum for both point particles ($vecb(L) = vecb(r) times vecb(p)$) and spinning bodies ($vecb(L) = I vecb(omega)$), and solve rotational collision problems where linear momentum is *not* conserved.
    
    #v(4pt)
    *Core Calculus Skills:* Integrating rotational work ($W = integral_(theta_1)^(theta_2) tau dif theta$), evaluating angular impulse ($Delta vecb(L) = integral vecb(tau)_("ext") dif t$), and differentiating angular momentum ($sum vecb(tau)_("ext") = #dv($vecb(L)$, $t$)$).
  ]
)
#v(6pt)

= 1. Rotational Kinetic Energy & Rolling Without Slipping

An object that both translates and rotates possesses two distinct forms of kinetic energy:

#key-law("Total Kinetic Energy & Rolling Constraints")[
  *Total Kinetic Energy:* $ K_("total") = K_("trans") + K_("rot") = 1 / 2 M v_("cm")^2 + 1 / 2 I_("cm") omega^2 $
  *Rolling Without Slipping Conditions:* When a wheel or sphere of radius $R$ rolls smoothly without skidding:
  $ v_("cm") = R omega, quad a_("cm") = R alpha $
  *Rotational Work & Power:* $ W_("rot") = integral_(theta_1)^(theta_2) tau dif theta = Delta K_("rot"), quad P = tau omega $
]

#exam-trap[
  Static friction acts at the contact point of a rolling object, **but does zero work** ($W_f = 0$) during pure rolling because the instantaneous velocity of the contact point is zero! Mechanical energy is therefore conserved on a friction-assisted ramp—unlike kinetic friction during slipping, which dissipates heat.
]

= 2. Angular Momentum ($vecb(L)$) of Particles & Rigid Bodies

Angular momentum is the rotational analog of linear momentum (units: $unit("kg" dot "m"^2 "/s")$ or $unit("J" dot "s")$):

#key-law("Angular Momentum Formulas")[
  *Point Particle Moving Relative to a Pivot:*
  $ vecb(L) = vecb(r) times vecb(p) = m (vecb(r) times vecb(v)) arrow.r.double L = r m v sin phi = r_(perp) m v $
  *Symmetric Rigid Body Rotating About a Fixed Axis:*
  $ vecb(L) = I vecb(omega) $
]

= 3. Conservation of Angular Momentum & Rotational Collisions

Newton's Second Law in rotational form states that net external torque equals the time rate of change of angular momentum:
$ sum vecb(tau)_("ext") = #dv($vecb(L)$, $t$) $

When the net external torque about a chosen pivot is zero ($sum vecb(tau)_("ext") = 0$), total angular momentum is conserved:
$ sum vecb(L)_i = sum vecb(L)_f $

#exam-trap[
  If a rod is **pivoted at one end** and struck by a bullet or clay wad, **linear momentum is NOT conserved** because the pivot exerts an unknown external reaction force during impact. Always choose the **pivot itself** as your axis—the pivot force creates zero torque ($r = 0$), so **angular momentum IS conserved**!
]

= 4. AP-Style Free Response Practice

#frq-box(
  "Solid Cylinder Rolling Down an Incline",
  [
    A uniform solid cylinder of mass $M = 3.0 unit("kg")$ and radius $R = 0.25 unit("m")$ ($I_("cm") = 1/2 M R^2$) starts from rest at the top of an incline of vertical height $h = 1.4 unit("m")$ and rolls without slipping to the bottom. Find its translational speed $v_("cm")$ at the base (use $g = 9.8 unit("m/s"^2)$).
  ],
  [
    1. *Apply Conservation of Mechanical Energy ($W_f = 0$ during pure rolling):*
       $ M g h = 1 / 2 M v_("cm")^2 + 1 / 2 I_("cm") omega^2 $
    2. *Substitute $I_("cm") = 1/2 M R^2$ and the Rolling Constraint $omega = v_("cm") / R$:*
       $ M g h = 1 / 2 M v_("cm")^2 + 1 / 2 (1 / 2 M R^2) (v_("cm") / R)^2 = (1 / 2 + 1 / 4) M v_("cm")^2 = 3 / 4 M v_("cm")^2 $
    3. *Solve for $v_("cm")$ (Notice mass $M$ cancels):*
       $ v_("cm") = sqrt((4 g h) / 3) = sqrt((4 times 9.8 times 1.4) / 3) = sqrt(18.29) = 4.28 unit("m/s") $
  ]
)

#v(6pt)

#frq-box(
  "Inelastic Collision with a Pivoted Rod",
  [
    A uniform thin rod of length $L = 1.2 unit("m")$ and mass $M = 2.0 unit("kg")$ ($I_("pivot") = 1/3 M L^2$) hangs vertically at rest from a frictionless top pivot. A $0.10 unit("kg")$ clay ball moving horizontally at $v_0 = 15 unit("m/s")$ strikes the bottom tip of the rod and sticks to it. Find the angular speed $omega_f$ immediately after impact.
  ],
  [
    1. *Apply Conservation of Angular Momentum About the Top Pivot ($sum tau_("ext") = 0$):*
       $ L_i = L_f arrow.r.double m v_0 L = (I_("rod") + I_("clay")) omega_f $
    2. *Compute Total Rotational Inertia About the Pivot:*
       $ I_("total") = 1 / 3 M L^2 + m L^2 = 1 / 3 (2.0)(1.2)^2 + (0.10)(1.2)^2 = 0.96 + 0.144 = 1.104 unit("kg" dot "m"^2) $
    3. *Solve for Final Angular Speed $omega_f$:*
       $ (0.10)(15)(1.2) = 1.104 omega_f arrow.r.double 1.80 = 1.104 omega_f arrow.r.double omega_f = 1.63 unit("rad/s") $
  ]
)

#v(6pt)

#block(
  width: 100%,
  fill: box-bg,
  stroke: (top: 2pt + brand-navy),
  inset: 8pt,
  radius: (bottom: 4pt),
  breakable: false,
  [
    #text(fill: brand-navy, weight: "bold")[Up Next — Unit 7: Oscillations & Gravitation] \
    #v(2pt)
    In the final unit of AP Physics C: Mechanics, you will solve second-order differential equations for Simple Harmonic Motion ($#dv($""^2 x$, $t^2$) = -omega^2 x$) across springs and physical pendulums, and apply Newton's Law of Universal Gravitation and Kepler's Laws to elliptical orbits and escape velocity. \
    #v(3pt)
    #text(size: 9pt, fill: luma(90))[More calculus-based guides, video walkthroughs, and FRQ drills available at *ScienceBehindThings.com*.]
  ]
)