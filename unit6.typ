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
          AP PHYSICS C: MECHANICS — UNIT 6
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
    Energy & Momentum of Rotating Systems
  ]

  #v(12pt)

  // SUBTITLE
  #text(size: 23pt, fill: rgb("#cbd5e1"))[
    Rotational Work & Power, Angular Momentum Conservation & Rolling Motion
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

      // LEFT: Incline Rolling Race Graphic (Solid Sphere vs Thin Hoop)
      [
        #box(width: 100%, height: 100%)[
          #place(top + left, dx: 10pt, dy: 4pt)[
            #text(size: 17pt, weight: "bold", fill: rgb("#38bdf8"))[
              Rolling Without Slipping: $v_("cm") = sqrt((2 g h)/(1 + c))$
            ]
          ]

          // Ramp triangle
          #place(bottom + left, dx: 40pt, dy: -28pt)[
            #polygon(
              fill: rgb("#1e3a5f").transparentize(40%),
              stroke: 2pt + rgb("#94a3b8"),
              (0pt, 0pt),
              (490pt, 0pt),
              (0pt, -195pt),
            )
          ]

          // Height h label
          #place(bottom + left, dx: 14pt, dy: -115pt)[
            #text(size: 17pt, weight: "bold", fill: rgb("#38bdf8"))[$h$]
          ]

          // Thin Hoop (trailing higher up ramp)
          #place(bottom + left, dx: 225pt, dy: -122pt)[
            #circle(radius: 26pt, stroke: 5pt + rgb("#f59e0b"))
          ]
          #place(top + left, dx: 215pt, dy: 62pt)[
            #text(size: 15pt, weight: "bold", fill: rgb("#fde68a"))[
              Thin Hoop ($c = 1$): $v = sqrt(g h)$
            ]
          ]

          // Solid Sphere (leading near bottom of ramp)
          #place(bottom + left, dx: 385pt, dy: -58pt)[
            #circle(radius: 26pt, fill: rgb("#38bdf8").transparentize(20%), stroke: 2pt + white)
          ]
          #place(bottom + left, dx: 335pt, dy: -118pt)[
            #text(size: 15pt, weight: "bold", fill: rgb("#7dd3fc"))[
              Solid Sphere ($c = 2/5$): $v = sqrt(10/7 g h)$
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
            #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[ANGULAR IMPULSE & TORQUE]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $Delta arrow(L) = integral arrow(tau)_("net") dif t #h(1em) (arrow(L) = arrow(r) times arrow(p))$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#38bdf8"))[CONSERVATION ($tau_("ext") = 0$)]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $m v_0 r_perp + I_i omega_i = (I_f + m r_perp^2) omega_f$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#34d399"))[TOTAL ROLLING KINETIC ENERGY]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $K_("tot") = 1/2 M v_("cm")^2 + 1/2 I_("cm") omega^2$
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
