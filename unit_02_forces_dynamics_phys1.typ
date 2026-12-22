// ============================================================================
// AP PHYSICS 1 — UNIT 02 MASTERY VAULT (ALGEBRA & TRIG-BASED)
// Unit 02: Force & Translational Dynamics (unit_02_forces_dynamics_phys1.typ)
// Chunk 1A (Pages 1–2): Cover Page & Master Force & Dynamics Decision Matrix
// ============================================================================

#set page(
  paper: "us-letter",
  margin: (top: 0.58in, bottom: 0.58in, left: 0.65in, right: 0.65in),
  header: context {
    if counter(page).get().first() > 1 [
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#475569"))
      *AP Physics 1 — Unit 02* #h(1fr) *Force & Translational Dynamics*
      #v(-4pt)
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
    ]
  },
  footer: context {
    if counter(page).get().first() > 1 [
      #line(length: 100%, stroke: 0.5pt + rgb("#CBD5E1"))
      #v(-4pt)
      #set text(font: "Inter", size: 8.5pt, fill: rgb("#64748B"))
      Science Behind Things • Promise Media and Education, LLC #h(1fr) Unit 02 • Page #counter(page).display("1 of 1", both: true)
    ]
  }
)

#set text(
  font: ("Inter", "Helvetica Neue", "Arial"),
  size: 9.5pt,
  fill: rgb("#1E293B")
)

#set par(leading: 0.55em, justify: false)
#set block(spacing: 6.5pt)

// --- Color Palette & Helpers ---
#let primary-navy = rgb("#0F172A")
#let accent-gold  = rgb("#D97706")
#let accent-blue  = rgb("#1D4ED8")
#let box-gray     = rgb("#F4F6F9")
#let border-gray  = rgb("#CBD5E1")
#let boxed(..args)  = box(stroke: 0.75pt, inset: 3.5pt, baseline: 25%, fill: white)[$#args.pos().join(", ")$]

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

#let callout(title, body, bg: box-gray, border: accent-gold) = {
  block(
    width: 100%,
    fill: bg,
    stroke: (left: 3.5pt + border, top: 0.5pt + border-gray, right: 0.5pt + border-gray, bottom: 0.5pt + border-gray),
    inset: 8.5pt,
    radius: (right: 4pt),
    breakable: false,
    [
      #text(font: "Inter", weight: "bold", fill: primary-navy, size: 9.2pt)[#title]
      #v(2pt)
      #body
    ]
  )
}

// ============================================================================
// PAGE 1: UNIT 02 COVER PAGE & CURRICULUM BLUEPRINT
// ============================================================================
#v(0.8em)
#text(font: "Inter", weight: "bold", size: 10pt, fill: accent-gold, tracking: 1.5pt)[
  SCIENCE BEHIND THINGS  |  AP PHYSICS 1 MASTERY VAULT
]
#v(0.25em)
#text(font: "Inter", weight: "black", size: 27pt, fill: primary-navy, hyphenate: false)[
  UNIT 02: FORCE & TRANSLATIONAL DYNAMICS
]
#v(0.2em)
#text(font: "New Computer Modern", style: "italic", size: 12pt, fill: rgb("#475569"))[
  First-Principles Mastery Vault: Free-Body Diagrams, Inclines, Coupled Systems, Circular Motion & Gravity
]
#v(0.6em)
#line(length: 100%, stroke: 1.5pt + primary-navy)
#v(0.9em)

#grid(
  columns: (1fr, 1fr, 1fr),
  gutter: 10pt,
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[18–23%] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Exam Weight] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[#1 highest-weighted unit on AP Physics 1]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[FBD Rigor] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[AP Reader Scoring Rule] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Draw ONLY real forces — never components or ma!]
      ]
    )
  ],
  [
    #block(
      width: 100%,
      fill: box-gray,
      stroke: 0.75pt + border-gray,
      inset: 10pt,
      radius: 5pt,
      align(center)[
        #text(size: 18pt, weight: "bold", fill: accent-gold)[4 FRQs] \
        #text(size: 8.5pt, weight: "bold", fill: primary-navy)[60 Rubric Points] \
        #v(2pt)
        #text(size: 8pt, fill: rgb("#475569"))[Timed 15-minute workspaces + AP Reader rubrics]
      ]
    )
  ]
)

#v(1.0em)
#text(font: "Inter", weight: "bold", size: 11pt, fill: primary-navy, tracking: 0.5pt)[
  UNIT 02 CONTENT ROADMAP & COLLEGE BOARD CED ALIGNMENT
]
#v(0.35em)

#table(
  columns: (1.2fr, 4.8fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (_, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Pages],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Module & Core Learning Objectives],
  ),
  [*Pages 2–3*], [*Force & Dynamics Setup Decision Matrix + 10-Phrase Decoder:* Choosing between system-level Newton's 2nd Law, friction regimes, and centripetal setups.],
  [*Pages 4–5*], [*Section 1 — Free-Body Diagrams, Newton's 3 Laws & Apparent Weight:* Action-reaction pair rules, elevator normal force, and static vs. kinetic friction.],
  [*Pages 6–7*], [*Section 2 — Inclined Planes & Coupled Multi-Body Systems:* Tilted coordinate axes (`mg sin theta`, `mg cos theta`) and the system-level acceleration shortcut.],
  [*Pages 8–9*], [*Section 3 — Uniform Circular Motion, Universal Gravitation & Top 7 Score Killers:* Vertical loops, flat/banked turns, orbital speed, and FBD traps.],
  [*Pages 10–14*], [*4 Timed AP Physics 1 Free-Response Questions & Official-Style Rubrics:* 60 points of exam-level coupled-block, circular-loop, and lab FRQ practice.]
)

#v(1fr)
#callout(
  "The Golden Rule of AP Free-Body Diagrams: Never Draw Components or 'ma' on the Official FBD!",
  [
    On AP Physics 1 Free-Response Questions, drawing force components (like $m g sin theta$ and $m g cos theta$) or a fictional "centripetal / $m a$ force" arrow on the official Free-Body Diagram results in an *automatic point deduction*! Draw *only* the actual physical contact and gravitational forces (e.g., $F_g$, $F_N$, $F_T$, $f_s$ or $f_k$) originating at the center-of-mass dot, and resolve components on a *separate scratch sketch*.
  ]
)

#pagebreak()

// ============================================================================
// PAGE 2: THE MASTER FORCE & TRANSLATIONAL DYNAMICS SETUP DECISION MATRIX
// ============================================================================
#section-banner("STRATEGY TOOL 1", "The Master Force & Translational Dynamics Setup Decision Matrix", "How to select the exact coordinate system, friction formula, or centripetal equation in 15 seconds.")

#table(
  columns: (1.7fr, 1.6fr, 2.7fr),
  inset: 6pt,
  stroke: 0.6pt + border-gray,
  fill: (x, y) => if y == 0 { primary-navy } else if calc.odd(y) { white } else { rgb("#F8FAFC") },
  table.header(
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Physical Scenario],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Governing Law],
    text(font: "Inter", weight: "bold", size: 8.5pt, fill: white)[Equation & Execution Rule],
  ),

  [*Equilibrium or Constant Velocity* ($arrow(a) = 0$)],
  [Newton's First Law],
  [$sum F_x = 0$ and $sum F_y = 0$ (resting, hovering, or moving at constant speed in a straight line!).],

  [*Block on Ramp at Angle $theta$*],
  [Tilted Axes Along/Perp Ramp],
  [Parallel: $m g sin theta plus.minus f = m a$; Perpendicular: $F_N = m g cos theta$ (unless extra vertical force acts!).],

  [*Two or Three Blocks Connected by Strings*],
  [System-Level Newton's 2nd Law],
  [$a_"sys" = (sum F_"ext,along") / (m_1 + m_2 + dots.h)$ (internal string tensions cancel; isolate one block afterward for $F_T$).],

  [*Stationary Surface vs. Sliding Surface*],
  [Static vs. Kinetic Friction],
  [Static: $f_s <= mu_s F_N$ (equals applied force up to max $mu_s F_N$); Kinetic: $f_k = mu_k F_N$ (opposes velocity).],

  [*Object Moving in Circle of Radius $r$*],
  [Centripetal Net Force],
  [$sum F_"radial,in" = (m v^2) / r = m omega^2 r$ ($F_c$ is *not* a new force—it is the inward sum of real forces!).],

  [*Planets, Moons & Satellites in Orbit*],
  [Universal Gravitation + Circular],
  [$F_g = (G m_1 m_2) / r^2$; for circular orbit, $(G M m) / r^2 = (m v^2) / r arrow.r.double v_"orbit" = sqrt((G M) / r)$.]
)

#v(8pt)

#callout(
  "Why Newton's Third Law Action-Reaction Pairs NEVER Cancel Each Other Out",
  [
    Every force $arrow(F)_(A " on " B)$ has an equal and opposite reaction force $arrow(F)_(B " on " A) = -arrow(F)_(A " on " B)$. Because these two forces act on *two different objects* ($B$ vs. $A$), they appear on *two separate Free-Body Diagrams* and never cancel when summing forces on a single object!
  ],
  bg: rgb("#FFFBEB"),
  border: accent-gold
)

#pagebreak()
