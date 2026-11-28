// units1_4_bundle_cover.typ — Payhip Bundle Thumbnail (4:3 Ratio, 1600x1200 equivalent)
#let brand-navy = rgb("#1B365D")
#let brand-gold = rgb("#C59B27")
#let box-bg = rgb("#F4F6F9")

#set page(
  width: 800pt,
  height: 600pt,
  margin: 0pt,
  fill: rgb("#E9EEF5"),
)

#set text(font: "New Computer Modern", fill: rgb("#1A1A1A"))

// Decorative Geometric Background Accents
#place(
  top + right,
  dx: 80pt,
  dy: -80pt,
  circle(radius: 220pt, fill: brand-navy.transparentize(92%))
)
#place(
  bottom + left,
  dx: -60pt,
  dy: 60pt,
  circle(radius: 180pt, fill: brand-gold.transparentize(88%))
)

#grid(
  columns: (1.15fr, 0.85fr),
  gutter: 24pt,
  inset: 44pt,

  // LEFT COLUMN: Bundle Value Proposition
  align(horizon)[
    // Top Brand Pill
    #box(
      fill: brand-navy,
      radius: 4pt,
      inset: (x: 10pt, y: 5pt),
      text(fill: brand-gold, weight: "bold", size: 11pt, tracking: 0.8pt)[
        AP PHYSICS C: MECHANICS • 4-GUIDE BUNDLE
      ]
    )
    #v(14pt)

    // Main Headline
    #par(leading: 0.45em)[
      #text(fill: brand-navy, weight: "bold", size: 34pt)[
        Units 1–4 Complete Mechanics Pack
      ]
    ]
    #v(12pt)

    // Subheadline
    #text(fill: luma(60), size: 15pt)[
      30 pages of calculus-based blueprints, exam traps, and worked FRQs—all in one instant download.
    ]
    #v(20pt)

    // 4 Included Units
    #set text(size: 13pt, fill: rgb("#1A1A1A"))
    #stack(
      spacing: 9pt,
      [#text(fill: brand-gold, weight: "bold")[▸] *Unit 1:* Kinematics Mastery Vault (21 Pages)],
      [#text(fill: brand-gold, weight: "bold")[▸] *Unit 2:* Drag Force & Differential Equations (2 Pages)],
      [#text(fill: brand-gold, weight: "bold")[▸] *Unit 3:* Potential Energy Curves $U(x)$ (4 Pages)],
      [#text(fill: brand-gold, weight: "bold")[▸] *Unit 4:* Center of Mass, Impulse & Momentum (3 Pages)],
    )
    #v(24pt)

    // Footer Brand Signature
    #line(length: 85%, stroke: 1pt + brand-gold)
    #v(6pt)
    #text(fill: brand-navy, weight: "bold", size: 12pt)[ScienceBehindThings.com]
    #text(fill: luma(90), size: 11pt)[  |  Promise Media and Education]
  ],

  // RIGHT COLUMN: Stacked 4-Guide Bundle Card
  align(horizon + center)[
    #box(
      width: 280pt,
      height: 365pt,
      fill: white,
      radius: 6pt,
      stroke: 1.5pt + luma(190),
      inset: 16pt,
      [
        // Navy Bundle Header
        #block(
          width: 100%,
          fill: brand-navy,
          inset: 10pt,
          radius: 3pt,
          [
            #text(fill: brand-gold, weight: "bold", size: 6.5pt)[COMPLETE MECHANICS BUNDLE] \
            #text(fill: white, weight: "bold", size: 11.5pt)[Units 1–4 Study Guides]
          ]
        )
        #v(8pt)

        // Mini Gold Summary Strip
        #block(
          width: 100%,
          fill: rgb("#FFF8E7"),
          stroke: (left: 2pt + brand-gold),
          inset: 7pt,
          text(size: 7.2pt, fill: rgb("#1A1A1A"))[
            *4 Complete PDFs • 30 Total Pages:* Every core calculus derivation, trap warning, and worked FRQ rubric for Units 1–4.
          ]
        )
        #v(8pt)

        // 4 Mini Unit Cards Stacked
        #stack(
          spacing: 6pt,
          block(
            width: 100%,
            fill: box-bg,
            stroke: (left: 2pt + brand-navy),
            inset: 6pt,
            [
              #text(fill: brand-navy, weight: "bold", size: 7.5pt)[UNIT 1 • KINEMATICS MASTERY VAULT] \
              #text(size: 6.8pt, fill: luma(60))[Variable acceleration, integration traps & rubrics]
            ]
          ),
          block(
            width: 100%,
            fill: box-bg,
            stroke: (left: 2pt + brand-navy),
            inset: 6pt,
            [
              #text(fill: brand-navy, weight: "bold", size: 7.5pt)[UNIT 2 • DRAG & DIFF-EQ RAPID GUIDE] \
              #text(size: 6.8pt, fill: luma(60))[Linear ($-b v$) & quadratic ($-c v^2$) terminal velocity]
            ]
          ),
          block(
            width: 100%,
            fill: box-bg,
            stroke: (left: 2pt + brand-navy),
            inset: 6pt,
            [
              #text(fill: brand-navy, weight: "bold", size: 7.5pt)[UNIT 3 • POTENTIAL ENERGY CURVES $U(x)$] \
              #text(size: 6.8pt, fill: luma(60))[$F_x = -(d U)/(d x)$, stability rules & turning points]
            ]
          ),
          block(
            width: 100%,
            fill: box-bg,
            stroke: (left: 2pt + brand-navy),
            inset: 6pt,
            [
              #text(fill: brand-navy, weight: "bold", size: 7.5pt)[UNIT 4 • MOMENTUM & COLLISIONS] \
              #text(size: 6.8pt, fill: luma(60))[Non-uniform $integral x dif m$, impulse & ballistic pendulum]
            ]
          ),
        )
      ]
    )

    // Floating Bundle Pill at Bottom
    #place(
      bottom + center,
      dy: -38pt,
      box(
        fill: brand-gold,
        radius: 20pt,
        inset: (x: 16pt, y: 7pt),
        stroke: 1.5pt + white,
        text(fill: brand-navy, weight: "bold", size: 11pt)[4 PDF GUIDES • 30 PAGES]
      )
    )
  ]
)