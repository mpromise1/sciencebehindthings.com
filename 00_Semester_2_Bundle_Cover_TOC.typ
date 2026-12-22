// ============================================================================
// AP PHYSICS C: MECHANICS — SEMESTER 2 BUNDLE (UNITS 05–07 + MOCK EXAM)
// Front Matter (Pages 1–2): Semester 2 Cover, TOC & Rotational/SHM/Orbit Sheet
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics C: Mechanics — Semester 2 Mastery Bundle* #h(1fr) *Units 05–07 • Rotation, SHM & Gravitation*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Semester 2 • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 7pt)

// --- Color Palette & Helpers ---
#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")

#let section-banner(tag, title, subtitle) = {
  block(
    width: 100%,
    fill: primary-navy,
    inset: (x: 12pt, y: 8pt),
    radius: 4pt,
    breakable: false,
    [
      #text(font: "Inter", fill: rgb("#FBBF24"), size: 8.5pt, weight: "bold", tracking: 0.8pt)[#tag]
      #v(-2pt)
      #text(font: "Inter", fill: white, size: 13pt, weight: "bold")[#title]
      #if subtitle != "" [
        #v(-2pt)
        #text(fill: rgb("#E2E8F0"), size: 8.5pt)[#subtitle]
      ]
    ]
  )
  v(4pt)
}

// ============================================================================
// PAGE 1: SEMESTER 2 BUNDLE COVER PAGE
// ============================================================================
#v(1.0em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS C: MECHANICS
]
#v(0.3em)
#text(font: "Inter", weight: "black", size: 28pt, fill: primary-navy, hyphenate: false)[
  SEMESTER 2 MASTERY BUNDLE
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12.5pt, fill: rgb("#475569"))[
  Units 05–07 + Full Mock Exam: Rotational Dynamics, Oscillations & Orbital Gravitation
]
#v(0.7em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(1.1em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 11pt,
      radius: 5pt,
      align(center)[
        #text(size: 19pt, weight: "bold", fill: accent-gold)[Units 05–07] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[30–45% + Synthesis] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[High-yield rotational, oscillatory, and orbital capstone topics]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 11pt,
      radius: 5pt,
      align(center)[
        #text(size: 19pt, weight: "bold", fill: accent-gold)[79 Pages] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[First-Principles System] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Includes full 17-page cumulative AP Practice Exam]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 11pt,
      radius: 5pt,
      align(center)[
        #text(size: 19pt, weight: "bold", fill: accent-gold)[16 FRQs + 40 MCQs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[Complete AP Readiness] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[12 unit FRQs + 4 cumulative exam FRQs & 40 MCQs]
      ]
    )
  ]
)

#v(1.2em)

#text(font: "Inter", weight: "bold", size: 11.5pt, fill: primary-navy, tracking: 0.6pt)[
  INCLUDED MODULES & PAGE MAP
]
#v(0.5em)

#let toc-item(unit, title, desc, pages) = {
  grid(
    columns: (1fr, auto),
    gutter: 12pt,
    [
      #text(font: "Inter", weight: "bold", size: 10.5pt, fill: primary-navy)[#unit: #title] \
      #text(size: 9.2pt, fill: rgb("#475569"))[#desc]
    ],
    align(right + top)[
      #text(font: "Inter", weight: "bold", size: 9.2pt, fill: accent-gold)[#pages]
    ]
  )
  v(0.55em)
}

#toc-item(
  "Front Matter",
  "Semester 2 Bundle Overview & Rotational / SHM / Orbit Formula Sheet",
  "Curriculum Weightings, Study Protocol & Units 05–07 Calculus Reference",
  "Pages 1–2"
)
#toc-item(
  "Unit 05",
  "Torque & Rotational Dynamics Vault (10–15% Exam Weight)",
  "Moment of Inertia Integrals, Parallel-Axis Theorem, Rolling Without Slipping & Angular Momentum Collisions",
  "20 Pages • 4 FRQs"
)
#toc-item(
  "Unit 06",
  "Simple Harmonic Motion Mastery Vault (10–15% Exam Weight)",
  "Restoring Differential Equations, Phase Constants, Series/Parallel Springs, Physical & Torsional Pendulums",
  "20 Pages • 4 FRQs"
)
#toc-item(
  "Unit 07",
  "Gravitation & Orbital Mechanics Vault (10–15% Exam Weight)",
  "Newton's Shell Theorem & Gauss's Law, Escape Velocity, Circular Orbits, Kepler's 3 Laws & Hohmann Transfers",
  "20 Pages • 4 FRQs"
)
#toc-item(
  "Bonus Capstone",
  "Full-Length Cumulative AP Physics C: Mechanics Practice Exam",
  "40 Multiple-Choice Questions (80 min) + 4 FRQs (100 min) + AP 1–5 Score Estimator & Complete Rubrics",
  "17 Pages • Full Exam"
)

#v(1fr)

#block(
  width: 100%,
  fill: box-gray,
  stroke: (left: 4pt + accent-gold, rest: 0.5pt + border-gray),
  inset: 11pt,
  radius: (right: 4pt),
  [
    #text(font: "Inter", weight: "bold", size: 9.5pt, fill: primary-navy)[
      SEMESTER 2 EXAM EXECUTION STRATEGY
    ]
    #v(3pt)
    - *Connect translational and rotational analogies:* Every linear law ($F = m a$, $K = 1/2 m v^2$, $p = m v$) maps directly to rotation ($tau = I alpha$, $K_"rot" = 1/2 I omega^2$, $L = I omega$).
    - *Set calculators to Radian Mode* before evaluating any SHM phase angle ($omega t + phi$) or angular kinematics.
    - *Published by Promise Media and Education, LLC* • `sciencebehindthings.com` • Licensed for individual student and classroom print use.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: SEMESTER 2 MASTER FORMULA REFERENCE SHEET (UNITS 05–07)
// ============================================================================
#section-banner("SEMESTER 2 REFERENCE", "Rotational, SHM & Gravitation Formula Sheet (Units 05–07)", "Tear-out equation summary for Rotational Dynamics, Oscillators, Universal Gravitation & Orbits.")

#grid(
  columns: (1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[5. Torque & Rotational Dynamics (Unit 05)]
        #v(3pt)
        - *Angular Kinematics & Tangential Links ($theta$ in rad):*
          $ s = r theta, quad v_t = r omega, quad a_t = r alpha, quad a_c = omega^2 r $
          $ omega = omega_0 + alpha t, quad theta = theta_0 + omega_0 t + 1/2 alpha t^2 $
        - *Torque & Rotational 2nd Law:*
          $ arrow(tau) = arrow(r) times arrow(F) quad (tau = r F sin phi), quad sum arrow(tau)_"ext" = I arrow(alpha) = (d arrow(L))/(d t) $
        - *Rotational Inertia & Parallel-Axis Theorem:*
          $ I = sum m_i r_i^2 = integral r^2 d m, quad I_"parallel" = I_"cm" + M d^2 $
        - *Rolling Without Slipping ($v_"cm" = omega R, a_"cm" = alpha R$):*
          $ K_"total" = K_"trans" + K_"rot" = 1/2 M v_"cm"^2 + 1/2 I_"cm" omega^2 $
        - *Angular Momentum (Point Particle & Rigid Body):*
          $ arrow(L) = arrow(r) times arrow(p) = m r v sin phi, quad arrow(L) = I arrow(omega) $
        - *Rotational Work & Power:*
          $ W_"rot" = integral_(theta_1)^(theta_2) tau d theta, quad P_"rot" = tau omega $
      ]
    )
    #v(8pt)
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[Common Moments of Inertia ($I_"cm"$)]
        #v(3pt)
        - *Thin Hoop / Hollow Cylinder:* $I_"cm" = M R^2$
        - *Uniform Solid Disk / Cylinder:* $I_"cm" = 1/2 M R^2$
        - *Uniform Solid Sphere:* $I_"cm" = 2/5 M R^2$
        - *Thin Spherical Shell:* $I_"cm" = 2/3 M R^2$
        - *Thin Rod (about center):* $I_"cm" = 1/12 M L^2$
        - *Thin Rod (about end):* $I_"end" = 1/3 M L^2$
      ]
    )
  ],
  [
    #block(
      width: 100%,
      stroke: 0.75pt + border-gray,
      inset: 8pt,
      radius: 4pt,
      [
        #text(weight: "bold", fill: primary-navy, size: 9.5pt)[6. Simple Harmonic Motion (Unit 06)]
        #v(3pt)
        - *SHM Differential Equation & Solution:*
          $ (d^2 x)/(d t^2) = -omega^2 x arrow.r.double x(t) = A cos(omega t + phi) $
          $ v(t) = -A omega sin(omega t + phi), quad a(t) = -A omega^2 cos(omega t + phi) $
        - *Period, Frequency & Velocity-Position Link:*
          $ T = (2 pi) / omega = 1 / f, quad v(x) = plus.minus omega sqrt(A^2 - x^2) $
        - *Oscillator Frequencies:*
          - Mass-Spring: $omega = sqrt(k / m), quad T = 2 pi sqrt(m / k)$
          - Simple Pendulum: $omega = sqrt(g / L), quad T = 2 pi sqrt(L / g)$
          - Physical Pendulum: $omega = sqrt((M g d) / I), quad T = 2 pi sqrt(I / (M g d))$
          - Torsional Pendulum: $omega = sqrt(kappa / I), quad T = 2 pi sqrt(I / kappa)$
        - *Spring Combinations:*
$ k_"parallel" = k_1 + k_2, quad 1 / k_"series" = 1 / k_1 + 1 / k_2 $
- Total Energy: $E = 1/2 m v^2 + 1/2 k x^2 = 1/2 k A^2$
]
)
#v(8pt)
#block(
width: 100%,
stroke: 0.75pt + border-gray,
inset: 8pt,
radius: 4pt,
[
#text(weight: "bold", fill: primary-navy, size: 9.5pt)[7. Gravitation & Orbital Mechanics (Unit 07)]
#v(3pt)
- Universal Law & Gravitational Field:
$ arrow(F)g = -(G M m) / r^2 hat(r), quad g(r) = (G M"enc"(r)) / r^2 $
$ G = 6.67 times 10^(-11) "N" dot "m"^2 / "kg"^2, quad G M = g_0 R^2 $
- Gravitational Potential Energy & Escape Speed:
$ U_g(r) = -(G M m) / r, quad v_"esc" = sqrt((2 G M) / r) $
- Circular Orbits & Kepler's 3rd Law:
$ v_"orb" = sqrt((G M) / r), quad T^2 = ((4 pi^2) / (G M)) a^3 $
- Orbital Energy & Vis-Viva Equation:
$ E_"circ" = -(G M m) / (2 r), quad E_"ellipse" = -(G M m) / (2 a) $
$ v(r) = sqrt(G M (2 / r - 1 / a)), quad r_p v_p = r_a v_a $
]
)
]
)