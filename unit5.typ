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
          AP PHYSICS C: MECHANICS — UNIT 5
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
    Torque & Rotational Dynamics
  ]

  #v(12pt)

  // SUBTITLE
  #text(size: 23pt, fill: rgb("#cbd5e1"))[
    Rotational Inertia Integration, Parallel-Axis Theorem & Massive Pulley Dynamics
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

      // LEFT: Continuous Rod Rotational Inertia & Off-Center Pivot Diagram
      [
        #box(width: 100%, height: 100%)[
          #place(top + left, dx: 10pt, dy: 4pt)[
            #text(size: 17pt, weight: "bold", fill: rgb("#38bdf8"))[
              Continuous Integration & Axis Shift: $I = integral r^2 dif m$
            ]
          ]

          // Uniform Rod Graphic
          #place(top + left, dx: 55pt, dy: 85pt)[
            #box(
              width: 460pt,
              height: 38pt,
              fill: rgb("#1e3a5f"),
              stroke: 2pt + rgb("#94a3b8"),
              radius: 4pt,
            )
          ]

          // Highlighted dm slice
          #place(top + left, dx: 375pt, dy: 85pt)[
            #box(
              width: 18pt,
              height: 38pt,
              fill: rgb("#f59e0b"),
            )
          ]
          #place(top + left, dx: 365pt, dy: 56pt)[
            #text(size: 15pt, weight: "bold", fill: rgb("#fde68a"))[$dif m = lambda dif x$]
          ]

          // Pivot Axis (Left End)
          #place(top + left, dx: 55pt, dy: 60pt)[
            #line(start: (0pt, 0pt), end: (0pt, 100pt), stroke: (paint: rgb("#34d399"), thickness: 2.5pt, dash: "dashed"))
          ]
          #place(top + left, dx: 25pt, dy: 168pt)[
            #text(size: 15pt, weight: "bold", fill: rgb("#34d399"))[Pivot $P$]
          ]

          // Center of Mass Axis
          #place(top + left, dx: 285pt, dy: 60pt)[
            #line(start: (0pt, 0pt), end: (0pt, 100pt), stroke: (paint: rgb("#38bdf8"), thickness: 2pt, dash: "dashed"))
          ]
          #place(top + left, dx: 268pt, dy: 168pt)[
            #text(size: 15pt, weight: "bold", fill: rgb("#38bdf8"))[CM]
          ]

          // Distance d arrow between Pivot and CM
          #place(top + left, dx: 55pt, dy: 145pt)[
            #line(start: (0pt, 0pt), end: (230pt, 0pt), stroke: 2pt + rgb("#f59e0b"))
          ]
          #place(top + left, dx: 145pt, dy: 124pt)[
            #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[$d = L/2$]
          ]

          // Bottom Comparison Strip
          #place(bottom + left, dx: 35pt, dy: -16pt)[
            #text(size: 17pt, weight: "bold", fill: rgb("#e2e8f0"))[
              $I_("cm") = 1/12 M L^2 #h(1.8em) arrow.r #h(1.8em) I_("end") = 1/12 M L^2 + M(L/2)^2 = 1/3 M L^2$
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
            #text(size: 15pt, weight: "bold", fill: rgb("#f59e0b"))[TORQUE VECTOR & MOMENT ARM]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $arrow(tau) = arrow(r) times arrow(F) #h(1.2em) (tau = r_perp F)$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#38bdf8"))[PARALLEL-AXIS THEOREM]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $I = I_("cm") + M d^2$
            ]
          ],
          box(
            width: 100%,
            fill: rgb("#0b192c"),
            stroke: 1pt + rgb("#1e3a5f"),
            inset: 14pt,
            radius: 6pt,
          )[
            #text(size: 15pt, weight: "bold", fill: rgb("#34d399"))[ROTATIONAL NEWTON'S 2ND LAW]
            #v(4pt)
            #text(size: 19pt, fill: white)[
              $sum tau_("ext") = I alpha #h(1.2em) (T_1 != T_2)$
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
