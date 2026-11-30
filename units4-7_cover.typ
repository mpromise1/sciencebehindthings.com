#set page(
  width: 1280pt,
  height: 720pt,
  margin: 0pt,
  fill: rgb("#0b192c"),
)

#set text(font: "New Computer Modern", fill: white)

#let sem2_unit_card(num, title, topics, eq, accent) = box(
  width: 100%,
  height: 250pt,
  fill: rgb("#0b192c"),
  stroke: 1.4pt + rgb("#1e3a5f"),
  radius: 6pt,
  inset: 15pt,
)[
  #text(size: 13.5pt, weight: "bold", fill: accent, tracking: 0.8pt)[
    UNIT #num
  ]
  #v(3pt)
  #text(size: 17pt, weight: "bold", fill: white)[
    #title
  ]
  #v(6pt)
  #text(size: 13.5pt, fill: rgb("#94a3b8"))[
    #topics
  ]
  #v(1fr)
  #line(length: 100%, stroke: 0.8pt + rgb("#1e3a5f"))
  #v(6pt)
  #text(size: 14.5pt, fill: rgb("#e2e8f0"))[
    #eq
  ]
]

#box(
  width: 100%,
  height: 100%,
  inset: 56pt,
)[
  // TOP HEADER ROW
  #grid(
    columns: (1fr, auto),
    align: horizon,
    [
      #box(
        fill: rgb("#f59e0b"),
        inset: (x: 16pt, y: 8pt),
        radius: 4pt,
      )[
        #text(size: 16pt, weight: "bold", fill: rgb("#0b192c"), tracking: 0.8pt)[
          SEMESTER 2 EXAM PACK  •  UNITS 4–7
        ]
      ]
    ],
    [
      #text(size: 16pt, weight: "bold", fill: rgb("#94a3b8"), tracking: 1.2pt)[
        SCIENCEBEHINDTHINGS.COM
      ]
    ]
  )

  #v(26pt)

  // MAIN TITLE
  #text(size: 46pt, weight: "bold", fill: white)[
    AP Physics C: Semester 2 Mastery Pack
  ]

  #v(10pt)

  // SUBTITLE
  #text(size: 22pt, fill: rgb("#cbd5e1"))[
    Momentum Collisions, Rotational Dynamics, Rolling Motion, SHM & Orbital Gravitation
  ]

  #v(30pt)

  // LOWER VISUAL PANEL
  #box(
    width: 100%,
    height: 356pt,
    fill: rgb("#0f233c"),
    stroke: 1.5pt + rgb("#1e3a5f"),
    radius: 8pt,
    inset: 24pt,
  )[
    #stack(
      dir: ttb,
      spacing: 16pt,

      grid(
        columns: (1fr, 1fr, 1fr, 1fr),
        gutter: 16pt,
        sem2_unit_card(
          "4",
          "Linear Momentum",
          "Center of Mass Integration, Impulse Curves & 2D Collisions",
          [$J = integral F(t) dif t = Delta p$],
          rgb("#f59e0b"),
        ),
        sem2_unit_card(
          "5",
          "Torque & Rotation",
          "Inertia Integration, Parallel-Axis Theorem & Pulley Dynamics",
          [$sum tau_("ext") = I alpha$],
          rgb("#38bdf8"),
        ),
        sem2_unit_card(
          "6",
          "Rotational Momentum",
          "Angular Impulse, Pivoted Collisions & Rolling Races",
          [$K = 1/2 M v^2 + 1/2 I omega^2$],
          rgb("#34d399"),
        ),
        sem2_unit_card(
          "7",
          "Oscillations & Gravity",
          "Angular SHM, Physical Pendulums, Kepler's Laws & Escape Speed",
          [$T = 2 pi sqrt(I/(M g d))$],
          rgb("#f59e0b"),
        ),
      ),

      align(center)[
        #text(size: 15pt, weight: "bold", fill: rgb("#94a3b8"))[
          16 Printable Pages (4 Complete Guides)  •  Spring Exam & AP Test Prep Ready
        ]
      ]
    )
  ]

  #v(18pt)

  // BOTTOM FOOTER BAR
  #grid(
    columns: (1fr, auto),
    align: horizon,
    [
      #text(size: 15pt, weight: "bold", fill: rgb("#94a3b8"), tracking: 0.6pt)[
        PROMISE MEDIA AND EDUCATION, LLC  •  SEMESTER 2 BUNDLE (UNITS 4–7)
      ]
    ],
    [
      #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[
        CALCULUS-BASED AP PHYSICS C
      ]
    ]
  )
]
