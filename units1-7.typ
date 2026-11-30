#set page(
  width: 1280pt,
  height: 720pt,
  margin: 0pt,
  fill: rgb("#0b192c"),
)

#set text(font: "New Computer Modern", fill: white)

#let unit_tile(num, title, eq, accent) = box(
  width: 100%,
  height: 118pt,
  fill: rgb("#0b192c"),
  stroke: 1.2pt + rgb("#1e3a5f"),
  radius: 6pt,
  inset: 12pt,
)[
  #text(size: 13pt, weight: "bold", fill: accent, tracking: 0.6pt)[
    UNIT #num
  ]
  #v(3pt)
  #text(size: 15.5pt, weight: "bold", fill: white)[
    #title
  ]
  #v(1fr)
  #text(size: 14pt, fill: rgb("#cbd5e1"))[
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
          COMPLETE 7-UNIT MASTER VAULT  •  ALL UNITS 1–7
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
    AP Physics C: Mechanics Complete Vault
  ]

  #v(10pt)

  // SUBTITLE
  #text(size: 22pt, fill: rgb("#cbd5e1"))[
    All 7 Calculus-Based Printable Study Guides, Differential Equation Derivations & FRQ Traps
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

      // TOP ROW: Units 1 through 4
      grid(
        columns: (1fr, 1fr, 1fr, 1fr),
        gutter: 16pt,
        unit_tile("1", "Kinematics", [$v(t) = integral a(t) dif t$], rgb("#f59e0b")),
        unit_tile("2", "Force & Translation", [$m (dif v)/(dif t) = m g - b v$], rgb("#38bdf8")),
        unit_tile("3", "Work, Energy & Power", [$F(x) = -(dif U)/(dif x)$], rgb("#34d399")),
        unit_tile("4", "Linear Momentum", [$J = integral F(t) dif t = Delta p$], rgb("#f59e0b")),
      ),

      // BOTTOM ROW: Units 5 through 7 + Master Vault Summary Card
      grid(
        columns: (1fr, 1fr, 1fr, 1fr),
        gutter: 16pt,
        unit_tile("5", "Torque & Rotation", [$sum tau_("ext") = I alpha$], rgb("#38bdf8")),
        unit_tile("6", "Rotational Momentum", [$K_("tot") = 1/2 M v^2 + 1/2 I omega^2$], rgb("#34d399")),
        unit_tile("7", "Oscillations & Gravity", [$T = 2 pi sqrt(I/(M g d))$], rgb("#f59e0b")),

        box(
          width: 100%,
          height: 118pt,
          fill: rgb("#162e4d"),
          stroke: 1.5pt + rgb("#f59e0b"),
          radius: 6pt,
          inset: 12pt,
        )[
          #text(size: 13pt, weight: "bold", fill: rgb("#f59e0b"), tracking: 0.6pt)[
            FULL CURRICULUM BUNDLE
          ]
          #v(3pt)
          #text(size: 15.5pt, weight: "bold", fill: white)[
            28 Pages • 7 Units
          ]
          #v(1fr)
          #text(size: 13.5pt, weight: "bold", fill: rgb("#fde68a"))[
            Print-Ready PDF Collection
          ]
        ]
      ),

      // BOTTOM STRIP INSIDE PANEL
      align(center)[
        #text(size: 15pt, weight: "bold", fill: rgb("#94a3b8"))[
          Includes Parallel-Axis Shortcuts  •  Drag Differential Equations  •  Rolling Motion & Orbital Energy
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
        PROMISE MEDIA AND EDUCATION, LLC  •  COMPLETE 7-UNIT BUNDLE
      ]
    ],
    [
      #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[
        CALCULUS-BASED AP PHYSICS C
      ]
    ]
  )
]
