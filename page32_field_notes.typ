// Upgraded Page 32: Left-Hand Closing Page ("Backyard Field Notes")
#set page(
  width: 8.625in,
  height: 8.75in,
  margin: (
    left: 0.625in,  // 0.5in trim safe margin + 0.125in outer bleed
    right: 0.75in,  // 0.75in inside spine gutter
    top: 0.625in,
    bottom: 0.625in,
  ),
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), size: 9.5pt, fill: rgb("#1a1a1a"))

#let field-notes-page() = {
  box(
    width: 100%,
    height: 100%,
    fill: rgb("#fdfcf8"),
    stroke: 1.5pt + rgb("#1e293b"),
    radius: 10pt,
    inset: 13pt,
  )[
    // Header Banner
    #align(center)[
      #box(fill: rgb("#1e293b"), inset: (x: 14pt, y: 5pt), radius: 5pt)[
        #text(fill: white, size: 12pt, weight: "bold", tracking: 0.5pt)[JIMMIE & GERRY’S BACKYARD FIELD NOTES]
      ]
      #v(2pt)
      #text(size: 9pt, fill: rgb("#475569"))[Three Big Science Ideas from Our Adventure!]
    ]

    #v(5pt)

    // Note Card 1: Push & Pull Forces
    #box(width: 100%, fill: white, stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 7pt)[
      #grid(
        columns: (1.15fr, 2.85fr),
        gutter: 8pt,
        align: horizon,
        align(center)[
          #box(width: 90pt, height: 40pt)[
            #place(left + horizon, dx: 4pt, line(start: (0pt, 0pt), end: (24pt, 0pt), stroke: 2.5pt + rgb("#dc2626")))
            #place(left + horizon, dx: 24pt, polygon(fill: rgb("#dc2626"), (0pt, -4.5pt), (8pt, 0pt), (0pt, 4.5pt)))
            #place(right + horizon, dx: -6pt, rect(width: 42pt, height: 26pt, fill: rgb("#fef3c7"), stroke: 1.2pt + black)[
              #align(center + horizon)[#text(size: 7.5pt, weight: "bold")[CRATE]]
            ])
            #place(top + left, dx: 4pt, dy: 0pt, text(size: 6.5pt, weight: "bold", fill: rgb("#dc2626"))[PUSH FORCE])
          ]
        ],
        [
          #text(size: 10pt, weight: "bold", fill: rgb("#dc2626"))[1. Push & Pull Forces] \
          #text(size: 9pt)[A *force* is any push or pull. When friends push in the same direction, their forces add together!]
        ]
      )
    ]

    #v(5pt)

    // Note Card 2: Friction
    #box(width: 100%, fill: white, stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 7pt)[
      #grid(
        columns: (1.15fr, 2.85fr),
        gutter: 8pt,
        align: horizon,
        align(center)[
          #box(width: 90pt, height: 40pt)[
            #place(center + top, dy: 2pt, rect(width: 46pt, height: 20pt, fill: rgb("#fef3c7"), stroke: 1.2pt + black)[
              #align(center + horizon)[#text(size: 7.5pt, weight: "bold")[ROUGH]]
            ])
            #place(center + top, dy: 23pt)[
              #curve(
                stroke: 1.4pt + rgb("#ea580c"),
                curve.move((0pt, 4pt)),
                curve.line((6pt, 0pt)),
                curve.line((12pt, 4pt)),
                curve.line((18pt, 0pt)),
                curve.line((24pt, 4pt)),
                curve.line((30pt, 0pt)),
                curve.line((36pt, 4pt)),
                curve.line((42pt, 0pt)),
                curve.line((48pt, 4pt)),
              )
            ]
            #place(bottom + center, dy: 0pt, text(size: 6.5pt, weight: "bold", fill: rgb("#ea580c"))[HIGH FRICTION])
          ]
        ],
        [
          #text(size: 10pt, weight: "bold", fill: rgb("#ea580c"))[2. Friction] \
          #text(size: 9pt)[*Friction* happens when two surfaces rub together. Rough grass makes *high friction*; smooth ice makes *low friction*.]
        ]
      )
    ]

    #v(5pt)

    // Note Card 3: Rolling Wheels
    #box(width: 100%, fill: white, stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 7pt)[
      #grid(
        columns: (1.15fr, 2.85fr),
        gutter: 8pt,
        align: horizon,
        align(center)[
          #box(width: 90pt, height: 40pt)[
            #place(center + top, dy: 2pt, rect(width: 52pt, height: 18pt, fill: rgb("#fee2e2"), stroke: 1.2pt + black)[
              #align(center + horizon)[#text(size: 7.5pt, weight: "bold")[WAGON]]
            ])
            #place(bottom + left, dx: 22pt, dy: -9pt, circle(radius: 6pt, fill: white, stroke: 1.5pt + black))
            #place(bottom + right, dx: -22pt, dy: -9pt, circle(radius: 6pt, fill: white, stroke: 1.5pt + black))
            #place(bottom + center, dy: 0pt, text(size: 6.5pt, weight: "bold", fill: rgb("#2563eb"))[WHEELS ROLL!])
          ]
        ],
        [
          #text(size: 10pt, weight: "bold", fill: rgb("#2563eb"))[3. Round Wheels] \
          #text(size: 9pt)[Dragging a flat box scrapes against the ground. Round *wheels* roll over bumps with much less friction!]
        ]
      )
    ]

    #v(6pt)

    // Interactive Backyard Spotter Checklist
    #box(width: 100%, fill: rgb("#f8fafc"), stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 8pt)[
      #text(size: 9.5pt, weight: "bold", fill: rgb("#0f172a"))[CAN YOU SPOT THESE IN YOUR HOUSE?] \
      #v(2pt)
      #text(size: 8.8pt)[
        ☐ **A Pull Force:** Opening a heavy refrigerator door or pulling a drawer \
        ☐ **High Friction:** Rubber sneaker soles gripping the sidewalk so you don't slip \
        ☐ **Rolling Wheels:** A bicycle, stroller, or rolling suitcase gliding across the floor
      ]
    ]

    #v(1fr)

    // Try This at Home Experiment Box
    #box(width: 100%, fill: rgb("#eff6ff"), stroke: (paint: rgb("#2563eb"), dash: "dashed"), radius: 6pt, inset: 8pt)[
      #text(size: 8.8pt, weight: "bold", fill: rgb("#1e40af"))[TRY THIS AT HOME: ]
      #text(size: 8.8pt)[Push a heavy hardcover book across a rug with one finger. Now place three round pencils underneath the book and push again—feel how rolling reduces friction!]
    ]
  ]
}

#field-notes-page()