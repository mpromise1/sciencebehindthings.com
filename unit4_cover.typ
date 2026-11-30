#set page(
  width: 1280pt,
  height: 720pt,
  margin: 0pt,
  fill: rgb("#0b192c"),
)

#set text(font: "New Computer Modern", fill: white)

// Subtle outer border frame matching your dark card aesthetic
#box(
  width: 100%,
  height: 100%,
  inset: 56pt,
)[
  // TOP HEADER ROW: Orange Badge + Website Tag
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
          AP PHYSICS C: MECHANICS — UNIT 4
        ]
      ]
    ],
    [
      #text(size: 16pt, weight: "bold", fill: rgb("#94a3b8"), tracking: 1.2pt)[
        SCIENCEBEHINDTHINGS.COM
      ]
    ]
  )

  #v(28pt)

  // MAIN TITLE
  #text(size: 46pt, weight: "bold", fill: white)[
    Systems of Particles & Linear Momentum
  ]

  #v(12pt)

  // SUBTITLE
  #text(size: 23pt, fill: rgb("#cbd5e1"))[
    Center of Mass Integration, Variable-Force Impulse & 2D Elastic/Inelastic Collisions
  ]

  #v(34pt)

  // LOWER VISUAL PANEL (Matching the framed graph/diagram cards in Units 1–3)
  #box(
    width: 100%,
    height: 350pt,
    fill: rgb("#0f233c"),
    stroke: 1.5pt + rgb("#1e3a5f"),
    radius: 8pt,
    inset: 28pt,
  )[
    #grid(
      columns: (1.35fr, 1fr),
      gutter: 32pt,
      align: horizon,

      // LEFT: Impulse F(t) Area Under Curve Plot
      [
        #box(width: 100%, height: 100%)[
          // Plot axes and shaded impulse curve using Typst vector primitives
          #place(top + left, dx: 10pt, dy: 4pt)[
            #text(size: 17pt, weight: "bold", fill: rgb("#38bdf8"))[
              Variable Force Impulse: $J = integral_(t_1)^(t_2) F(t) dif t = Delta p$
            ]
          ]

          // Y-axis
          #place(bottom + left, dx: 45pt, dy: -36pt)[
            #line(start: (0pt, 0pt), end: (0pt, -210pt), stroke: 2pt + rgb("#94a3b8"))
          ]
          // X-axis
          #place(bottom + left, dx: 45pt, dy: -36pt)[
            #line(start: (0pt, 0pt), end: (520pt, 0pt), stroke: 2pt + rgb("#94a3b8"))
          ]

          // Axis labels
          #place(top + left, dx: 10pt, dy: 48pt)[
            #text(size: 16pt, fill: rgb("#cbd5e1"))[$F(t)$]
          ]
          #place(bottom + left, dx: 575pt, dy: -28pt)[
            #text(size: 16pt, fill: rgb("#cbd5e1"))[$t$]
          ]

          // Shaded impulse curve (bell-shaped collision pulse)
          #place(bottom + left, dx: 45pt, dy: -36pt)[
            #curve(
              fill: rgb("#f59e0b").transparentize(72%),
              stroke: 3.5pt + rgb("#f59e0b"),
              curve.move((35pt, 0pt)),
              curve.cubic((115pt, -5pt), (165pt, -185pt), (245pt, -185pt)),
              curve.cubic((325pt, -185pt), (375pt, -5pt), (455pt, 0pt)),
              curve.close(),
            )
          ]

          // Peak force dashed line & Area annotation
          #place(bottom + left, dx: 45pt, dy: -221pt)[
            #line(start: (0pt, 0pt), end: (245pt, 0pt), stroke: (paint: rgb("#38bdf8"), thickness: 1.5pt, dash: "dashed"))
          ]
          #place(bottom + left, dx: 12pt, dy: -214pt)[
            #text(size: 15pt, fill: rgb("#38bdf8"))[$F_("max")$]
          ]
          #place(bottom + left, dx: 215pt, dy: -95pt)[
            #text(size: 17pt, weight: "bold", fill: rgb("#fde68a"))[
              Area = $Delta p$
            ]
          ]
        ]
      ],

      // RIGHT: Key Calculus Equations & Exam Checkpoints
      [
        #stack(
          dir: ttb,
          spacing: 16pt,
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[CENTER OF MASS (CONTINUOUS)]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $x_("cm") = 1/M integral x dif m$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#38bdf8"))[CONSERVATION OF MOMENTUM]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $arrow(F)_("ext, net") = (dif arrow(P)_("sys"))/(dif t) = 0$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#34d399"))[1D ELASTIC COLLISION SHORTCUT]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $v_(1i) - v_(2i) = -(v_(1f) - v_(2f))$
            ]
          ]
        )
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
        PROMISE MEDIA AND EDUCATION, LLC  •  4-PAGE PRINTABLE MASTER GUIDE
      ]
    ],
    [
      #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[
        CALCULUS-BASED AP PHYSICS C
      ]
    ]
  )
]
