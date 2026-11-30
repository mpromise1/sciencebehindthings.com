#set page(
  width: 1280pt,
  height: 720pt,
  margin: 0pt,
  fill: rgb("#0b192c"),
)

#set text(font: "New Computer Modern", fill: white)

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
          AP PHYSICS C: MECHANICS — UNIT 7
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
    Oscillations & Gravitation
  ]

  #v(12pt)

  // SUBTITLE
  #text(size: 23pt, fill: rgb("#cbd5e1"))[
    Simple Harmonic Motion, Physical Pendulums, Kepler's Laws & Orbital Energy
  ]

  #v(34pt)

  // LOWER VISUAL PANEL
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

      // LEFT: Gravitational Potential Energy Curve U_g(r) = -GMm/r
      [
        #box(width: 100%, height: 100%)[
          #place(top + left, dx: 10pt, dy: 4pt)[
            #text(size: 17pt, weight: "bold", fill: rgb("#38bdf8"))[
              Gravitational Potential Well: $U_g (r) = -(G M m)/r$
            ]
          ]

          // Top horizontal axis (U = 0 reference at infinity)
          #place(top + left, dx: 45pt, dy: 65pt)[
            #line(start: (0pt, 0pt), end: (520pt, 0pt), stroke: 2pt + rgb("#94a3b8"))
          ]
          // Vertical axis (U_g)
          #place(top + left, dx: 45pt, dy: 50pt)[
            #line(start: (0pt, 0pt), end: (0pt, 220pt), stroke: 2pt + rgb("#94a3b8"))
          ]

          // Axis Labels
          #place(top + left, dx: 575pt, dy: 55pt)[
            #text(size: 16pt, fill: rgb("#cbd5e1"))[$r$]
          ]
          #place(top + left, dx: 8pt, dy: 55pt)[
            #text(size: 15pt, fill: rgb("#cbd5e1"))[$0$]
          ]
          #place(top + left, dx: 5pt, dy: 245pt)[
            #text(size: 15pt, fill: rgb("#cbd5e1"))[$-U_g$]
          ]

          // Hyperbolic -1/r Potential Well Curve
          #place(top + left, dx: 45pt, dy: 65pt)[
            #curve(
              stroke: 3.5pt + rgb("#f59e0b"),
              curve.move((35pt, 195pt)),
              curve.cubic((75pt, 95pt), (165pt, 42pt), (500pt, 14pt)),
            )
          ]

          // Total Bound Orbital Energy Line E < 0
          #place(top + left, dx: 45pt, dy: 145pt)[
            #line(start: (0pt, 0pt), end: (500pt, 0pt), stroke: (paint: rgb("#34d399"), thickness: 2pt, dash: "dashed"))
          ]
          #place(top + left, dx: 250pt, dy: 118pt)[
            #text(size: 16pt, weight: "bold", fill: rgb("#34d399"))[
              Bound Orbit: $E_("tot") = -(G M m)/(2 r) < 0$
            ]
          ]
          #place(top + left, dx: 250pt, dy: 38pt)[
            #text(size: 15pt, weight: "bold", fill: rgb("#fde68a"))[
              Escape Threshold ($E = 0$): $v_("esc") = sqrt((2 G M)/R)$
            ]
          ]
        ]
      ],

      // RIGHT: Key Equations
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
            #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[SHM DIFFERENTIAL SIGNATURE]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $(dif^2 x)/(dif t^2) = -omega^2 x #h(1.2em) (T = (2 pi)/omega)$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#38bdf8"))[PHYSICAL & TORSIONAL PENDULUMS]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $T = 2 pi sqrt(I/(M g d)) #h(1.2em) T = 2 pi sqrt(I/kappa)$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#34d399"))[KEPLER'S 3RD LAW (CIRCULAR)]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $T^2 = ((4 pi^2)/(G M)) r^3$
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
