// ============================================================================
// FREE WEBSITE LEAD MAGNET: BACKYARD SCAVENGER HUNT & CUT-OUT FORCE ARROWS
// Standard US Letter (8.5" x 11") — Print, Cut Out, & Stick Around the House!
// ============================================================================

#set page(
  paper: "us-letter",
  margin: 0.45in,
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), size: 9.5pt, fill: rgb("#1e293b"))

// --- HEADER BANNER ---
#box(width: 100%, fill: rgb("#0f172a"), radius: 8pt, inset: (x: 16pt, y: 10pt))[
  #grid(
    columns: (3fr, 1.2fr),
    align: horizon,
    [
      #text(fill: rgb("#38bdf8"), size: 8.5pt, weight: "bold", tracking: 0.8pt)[THE SCIENCE BEHIND THINGS • FREE KIDS ACTIVITY SHEET] \
      #v(2pt)
      #text(fill: white, size: 15pt, weight: "bold")[JIMMIE & GERRY’S FORCE & FRICTION HUNT] \
      #text(fill: rgb("#cbd5e1"), size: 8.5pt)[Inspired by *Jimmie, Gerry, and the Stubborn Crate* • Ages 4–8]
    ],
    align(right)[
      #box(fill: rgb("#1e293b"), stroke: 1pt + rgb("#38bdf8"), radius: 6pt, inset: 7pt)[
        #align(center)[
          #text(fill: white, size: 8pt, weight: "bold")[EXPLORER NAME:] \
          #v(8pt)
          #line(length: 95pt, stroke: 0.8pt + rgb("#94a3b8"))
        ]
      ]
    ]
  )
]

#v(8pt)

// --- PART 1: HOUSEHOLD & BACKYARD SCAVENGER HUNT ---
#text(size: 11pt, weight: "bold", fill: rgb("#0f172a"))[PART 1: CAN YOU FIND ALL 6 PHYSICS CLUES?]
#v(3pt)

#let clue-card(accent, badge, title, prompt) = {
  box(
    width: 100%,
    height: 64pt,
    fill: white,
    stroke: 1pt + rgb("#cbd5e1"),
    radius: 6pt,
    inset: 8pt,
  )[
    #grid(
      columns: (22pt, 1fr),
      gutter: 6pt,
      align: top,
      box(width: 18pt, height: 18pt, stroke: 1.5pt + accent, radius: 3pt),
      [
        #text(size: 7pt, weight: "bold", fill: accent)[#badge] \
        #text(size: 9.5pt, weight: "bold")[#title] \
        #text(size: 8.2pt, fill: rgb("#475569"))[#prompt]
      ]
    )
  ]
}

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,
  clue-card(rgb("#dc2626"), "CLUE 1 • PUSH FORCE", "Something You Push Away", "Find a door, drawer, or toy wagon that moves when you push it forward."),
  clue-card(rgb("#dc2626"), "CLUE 2 • PULL FORCE", "Something You Pull Toward You", "Find a handle, zipper, or shoelace that works when you give it a pull."),
  clue-card(rgb("#ea580c"), "CLUE 3 • HIGH FRICTION", "A Grippy, Rough Surface", "Check the bottom of your sneakers or a bath mat—feel the bumps that stop slips!"),
  clue-card(rgb("#ea580c"), "CLUE 4 • LOW FRICTION", "A Smooth, Slippery Surface", "Find a polished table, slide, or kitchen tile where a sock glides easily."),
  clue-card(rgb("#2563eb"), "CLUE 5 • GRAVITY", "Something Pulled Straight Down", "Drop a crumpled paper ball and watch gravity pull it straight toward the floor."),
  clue-card(rgb("#16a34a"), "CLUE 6 • ROLLING WHEELS", "Wheels Beating Friction", "Spot a bicycle, stroller, or rolling chair that rolls smoothly over bumps."),
)

#v(8pt)

// --- PART 2: 60-SECOND KITCHEN TABLE EXPERIMENT ---
#box(width: 100%, fill: rgb("#eff6ff"), stroke: 1pt + rgb("#93c5fd"), radius: 6pt, inset: 9pt)[
  #text(size: 9.5pt, weight: "bold", fill: rgb("#1e40af"))[PART 2: THE 60-SECOND PENCIL ROLLER CHALLENGE (JUST LIKE JIMMIE & GERRY!)] \
  #v(2pt)
  #text(size: 8.5pt)[
    *1.* Place a heavy hardcover book flat on a carpet or rug and push it with *one finger*. Notice how hard friction grabs it! \
    *2.* Now line up *3 round pencils* underneath the book like wheels and push again with one finger. Circle what happened:
    #h(6pt) *MUCH EASIER* #h(6pt) / #h(6pt) *SAME* #h(6pt) / #h(6pt) *HARDER*
  ]
]

#v(8pt)

// --- PART 3: CUT-OUT TECHNICAL FORCE ARROWS ---
#box(
  width: 100%,
  fill: rgb("#f8fafc"),
  stroke: (paint: rgb("#64748b"), thickness: 1pt, dash: "dashed"),
  radius: 6pt,
  inset: 9pt,
)[
  #text(size: 9.5pt, weight: "bold", fill: rgb("#0f172a"))[PART 3: CUT-OUT SCIENCE LABELS (Cut along dashed lines & tape onto toys!)]
  #v(5pt)

  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 8pt,
    align: center,

    // Cutout 1: Red Push/Pull Arrow
    box(width: 100%, height: 68pt, fill: white, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt, inset: 6pt)[
      #align(center + horizon)[
        #box(width: 125pt, height: 34pt)[
          #place(left + horizon, dx: 4pt, rect(width: 86pt, height: 14pt, fill: rgb("#dc2626")))
          #place(left + horizon, dx: 88pt, polygon(fill: rgb("#dc2626"), (0pt, -13pt), (26pt, 0pt), (0pt, 13pt)))
          #place(left + horizon, dx: 14pt, text(fill: white, size: 8.5pt, weight: "bold")[PUSH / PULL (F)])
        ]
        #v(2pt)
        #text(size: 7pt, fill: rgb("#64748b"))[Point in direction of force]
      ]
    ],

    // Cutout 2: Orange Friction Zigzag
    box(width: 100%, height: 68pt, fill: white, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt, inset: 6pt)[
      #align(center + horizon)[
        #text(size: 8.5pt, weight: "bold", fill: rgb("#ea580c"))[FRICTION GRIP (f)]
        #v(4pt)
        #curve(
          stroke: 2pt + rgb("#ea580c"),
          curve.move((0pt, 8pt)),
          curve.line((12pt, 0pt)),
          curve.line((24pt, 8pt)),
          curve.line((36pt, 0pt)),
          curve.line((48pt, 8pt)),
          curve.line((60pt, 0pt)),
          curve.line((72pt, 8pt)),
          curve.line((84pt, 0pt)),
          curve.line((96pt, 8pt)),
        )
        #v(4pt)
        #text(size: 7pt, fill: rgb("#64748b"))[Place under sliding objects]
      ]
    ],

    // Cutout 3: Blue Gravity Down Arrow
    box(width: 100%, height: 68pt, fill: white, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt, inset: 6pt)[
      #align(center + horizon)[
        #grid(
          columns: (36pt, 1fr),
          align: horizon,
          box(width: 30pt, height: 46pt)[
            #place(top + center, rect(width: 11pt, height: 28pt, fill: rgb("#2563eb")))
            #place(top + center, dy: 26pt, polygon(fill: rgb("#2563eb"), (-10pt, 0pt), (10pt, 0pt), (0pt, 16pt)))
          ],
          align(left)[
            #text(size: 8.5pt, weight: "bold", fill: rgb("#2563eb"))[GRAVITY \ PULL (W)] \
            #text(size: 6.8pt, fill: rgb("#64748b"))[Always points straight down!]
          ]
        )
      ]
    ]
  )
]

#v(1fr)

// --- FOOTER CTA ---
#align(center)[
  #text(size: 8pt, fill: rgb("#64748b"))[
    Want more backyard physics adventures with Jimmie, Gerry, Louie, Peter, and Toots? Visit *PromiseKidsBooks.com*
  ]
]
