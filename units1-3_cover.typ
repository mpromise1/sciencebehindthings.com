#set page(
  width: 1280pt,
  height: 720pt,
  margin: 0pt,
  fill: rgb("#0b192c"),
)

#set text(font: "New Computer Modern", fill: white)

#let sem_unit_card(num, title, topics, eq, accent) = box(
  width: 100%,
  height: 250pt,
  fill: rgb("#0b192c"),
  stroke: 1.4pt + rgb("#1e3a5f"),
  radius: 6pt,
  inset: 18pt,
)[
  #text(size: 14pt, weight: "bold", fill: accent, tracking: 0.8pt)[
    UNIT #num
  ]
  #v(4pt)
  #text(size: 19pt, weight: "bold", fill: white)[
    #title
  ]
  #v(8pt)
  #text(size: 14.5pt, fill: rgb("#94a3b8"))[
    #topics
  ]
  #v(1fr)
  #line(length: 100%, stroke: 0.8pt + rgb("#1e3a5f"))
  #v(8pt)
  #text(size: 16pt, fill: rgb("#e2e8f0"))[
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
          SEMESTER 1 EXAM PACK  •  UNITS 1–3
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
    AP Physics C: Semester 1 Mastery Pack
  ]

  #v(10pt)

  // SUBTITLE
  #text(size: 22pt, fill: rgb("#cbd5e1"))[
    Calculus Kinematics, Drag Differential Equations & Potential Energy Equilibrium Curves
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
        columns: (1fr, 1fr, 1fr),
        gutter: 20pt,
        sem_unit_card(
          "1",
          "Kinematics",
          "1D & 2D Calculus Motion, Variable Acceleration & Projectile Trajectories",
          [$v(t) = integral a(t) dif t$],
          rgb("#f59e0b"),
        ),
        sem_unit_card(
          "2",
          "Force & Translation",
          "Newton's Laws, Inclines, Connected Systems & Air Drag Differential Equations",
          [$m (dif v)/(dif t) = m g - b v$],
          rgb("#38bdf8"),
        ),
        sem_unit_card(
          "3",
          "Work, Energy & Power",
          "Variable-Force Work Integrals, U(x) Stability Wells & Instantaneous Power",
          [$F(x) = -(dif U)/(dif x)$],
          rgb("#34d399"),
        ),
      ),

      align(center)[
        #text(size: 15pt, weight: "bold", fill: rgb("#94a3b8"))[
          12 Printable Pages (3 Complete Guides)  •  Midterm & Final Exam Ready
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
        PROMISE MEDIA AND EDUCATION, LLC  •  SEMESTER 1 BUNDLE (UNITS 1–3)
      ]
    ],
    [
      #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[
        CALCULUS-BASED AP PHYSICS C
      ]
    ]
  )
]
