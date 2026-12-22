// ============================================================================
// BOOK 1 MASTER FILE: JIMMIE, GERRY, AND THE STUBBORN CRATE (32 PAGES)
// KDP 8.5" x 8.5" Trim with Full Bleed (Exact PDF Canvas: 8.625" x 8.75")
// ============================================================================

#set page(
  width: 8.625in,
  height: 8.75in,
  binding: left,
  margin: (
    inside: 0.75in,   // Spine gutter safe zone
    outside: 0.625in, // 0.5in trim safe margin + 0.125in outer bleed
    top: 0.625in,     // 0.5in trim safe margin + 0.125in top bleed
    bottom: 0.625in,  // 0.5in trim safe margin + 0.125in bottom bleed
  ),
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), size: 15.5pt, fill: rgb("#1a1a1a"))
#set par(leading: 0.8em, justify: false)

// --- GUIDE PLACEHOLDERS (Active whenever img-path is `none`) ---
#let placeholder-single(is-right-page, label) = {
  let trim-dx = if is-right-page { 0in } else { 0.125in }
  let safe-dx = if is-right-page { 0.75in } else { 0.625in }

  box(width: 8.625in, height: 8.75in, fill: rgb("#f4f7fa"))[
    // Shaded Spine Gutter (0.75in)
    #place(
      top + left,
      dx: if is-right-page { 0in } else { 8.625in - 0.75in },
      rect(width: 0.75in, height: 8.75in, fill: rgb("#e2e8f0"))
    )
    // Red Dashed Trim Cut (8.5" x 8.5")
    #place(
      top + left,
      dx: trim-dx,
      dy: 0.125in,
      rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed"))
    )
    // Green Dotted Safe Zone
    #place(
      top + left,
      dx: safe-dx,
      dy: 0.625in,
      rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted"))
    )
    #place(center + horizon)[
      #align(center)[
        #text(size: 11pt, weight: "bold", fill: rgb("#475569"))[#label] \
        #v(4pt)
        #text(size: 8.5pt, fill: rgb("#dc2626"))[Red Dashed = 8.5" × 8.5" Trim] #text(size: 8.5pt, fill: rgb("#64748b"))[ • ]
        #text(size: 8.5pt, fill: rgb("#16a34a"))[Green Dotted = Safe Text/Face Zone]
      ]
    ]
  ]
}

#let placeholder-spread(label) = {
  box(width: 17.25in, height: 8.75in, fill: rgb("#f4f7fa"))[
    #place(top + left, dx: 8.625in - 0.75in, rect(width: 1.5in, height: 8.75in, fill: rgb("#e2e8f0")))
    #place(top + left, dx: 8.625in, line(start: (0pt, 0pt), end: (0pt, 8.75in), stroke: 1.2pt + rgb("#94a3b8")))
    #place(top + left, dx: 0.125in, dy: 0.125in, rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))
    #place(top + left, dx: 8.625in, dy: 0.125in, rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))
    #place(top + left, dx: 0.625in, dy: 0.625in, rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted")))
    #place(top + left, dx: 8.625in + 0.75in, dy: 0.625in, rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted")))

    #place(top + left, dx: 0.625in, dy: 3.8in, box(width: 7.25in)[
      #align(center)[#text(size: 11pt, weight: "bold", fill: rgb("#475569"))[#label (LEFT PAGE)]]
    ])
    #place(top + left, dx: 8.625in + 0.75in, dy: 3.8in, box(width: 7.25in)[
      #align(center)[#text(size: 11pt, weight: "bold", fill: rgb("#475569"))[#label (RIGHT PAGE)]]
    ])
  ]
}

// --- STORY TEXT BOX HELPER ---
#let story-box(body) = {
  block(
    fill: white.transparentize(8%),
    stroke: 0.75pt + rgb("#cbd5e1"),
    inset: 14pt,
    radius: 8pt,
    width: 100%,
    body
  )
}

// --- SINGLE PAGE & TWO-PAGE SPREAD HELPERS ---
#let bleed-page(img-path, body) = {
  context {
    let is-right-page = calc.odd(here().page())
    let left-offset = if is-right-page { -0.75in } else { -0.625in }
    let art = if img-path == none {
      placeholder-single(is-right-page, "PAGE " + str(here().page()) + " SINGLE ART (8.625\" × 8.75\")")
    } else {
      image(img-path, width: 8.625in, height: 8.75in, fit: "cover")
    }
    place(top + left, dx: left-offset, dy: -0.625in, art)
  }
  body
  pagebreak()
}

#let bleed-spread(wide-img-path, spread-label, left-body, right-body) = {
  let art = if wide-img-path == none {
    placeholder-spread(spread-label)
  } else {
    image(wide-img-path, width: 17.25in, height: 8.75in, fit: "cover")
  }

  // Left Page (Even)
  place(top + left, dx: -0.625in, dy: -0.625in, box(width: 8.625in, height: 8.75in, clip: true)[#art])
  left-body
  pagebreak()

  // Right Page (Odd)
  place(top + left, dx: -0.75in, dy: -0.625in, box(width: 8.625in, height: 8.75in, clip: true)[#move(dx: -8.625in, art)])
  right-body
  pagebreak()
}

// --- UPGRADED PAGE 32 CLOSING FIELD NOTES HELPER ---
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
        ☐ *A Pull Force:* Opening a heavy refrigerator door or pulling a drawer \
        ☐ *High Friction:* Rubber sneaker soles gripping the sidewalk so you don't slip \
        ☐ *Rolling Wheels:* A bicycle, stroller, or rolling suitcase gliding across the floor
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
// ============================================================================
// COMPLETE 32-PAGE MANUSCRIPT & LAYOUT (PAGES 1–32)
// ============================================================================
// PAGE 1 (Single — Right Starter)
#bleed-page(none)[
#story-box[
#text(size: 18pt, weight: "bold")[JIMMIE, GERRY, AND THE STUBBORN CRATE]
]
#v(1fr)
#story-box[
A giant wooden crate sat right in the middle of Jimmie and Gerry’s backyard. Stenciled across the side in bold black letters were the words: TELESCOPE PARTS — HANDLE WITH CARE.
]
]
// PAGES 2–3 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 2–3",
[
#v(0.2in)
#story-box[
Jimmie planted his sneakers in the grass and pushed with all his might. His shoulders strained, and his face turned bright red.
]
],
[
#v(1fr)
#story-box[
The heavy crate didn’t budge a single inch. The thick backyard grass grabbed the rough wooden bottom like thousands of tiny green fingers.
]
]
)
// PAGE 4 (Single)
#bleed-page(none)[
#v(1fr)
#story-box[
Gerry tied a thick rope to the front handle and pulled while Jimmie pushed from behind. Two forces worked together—but the crate still refused to move!
]
]
// PAGE 5 (Single)
#bleed-page(none)[
#v(0.2in)
#story-box[
Toots the Koala scrambled onto the lid with a magnifying glass and peered down at the ground. He tapped his nose and pointed straight at the tangled blades of grass rubbing against the wood.
]
]
// PAGES 6–7 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 6–7",
[
#v(0.2in)
#story-box[
Louie the Lion and Peter Panda trotted over to join the team. "On the count of three!" Jimmie called out. "One... two... PUSH!"
]
],
[
#v(1fr)
#story-box[
With a loud SCRAAAPE, the crate lurched forward two whole inches—and tore a long muddy trench right across the lawn!
]
]
)
// PAGE 8 (Single)
#bleed-page(none)[
#v(1fr)
#story-box[
"Stop! Look at the grass!" Gerry cried, pointing at the rough wooden planks. "All that rubbing is slowing us down—that’s friction!"
]
]
// PAGE 9 (Single)
#bleed-page(none)[
#v(0.2in)
#story-box[
Jimmie’s eyes lit up as he glanced toward the frozen garden path beside the lawn. "If rough grass grabs the wood, what if we slide it across smooth ice instead?"
]
]
// PAGES 10–11 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 10–11",
[
#v(0.2in)
#story-box[
Together, they heaved the heavy crate onto the shiny ice path. Beneath the wood, the ice looked smooth as glass.
]
],
[
#v(1fr)
#story-box[
"Stand back!" Louie announced, puffing out his chest. Expecting a tough fight, he gave the crate a giant, full-strength shove.
]
]
)
// PAGE 12 (Single)
#bleed-page(none)[
#v(1fr)
#story-box[
Without rough grass to hold it back, there was almost no friction at all!
]
]
// PAGES 13–14 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 13–14",
[
#v(0.2in)
#story-box[
WHOOSH! The crate rocketed forward like a runaway sled while Louie’s paws spun wildly in the air!
]
],
[
#v(1fr)
#story-box[
WHUMP! Louie landed flat on his fuzzy tail as the crate zipped right past Jimmie and Gerry!
]
]
)
// PAGE 15 (Single)
#bleed-page(none)[
#v(0.2in)
#story-box[
Peter Panda leaped onto the lid to hit the brakes—and rode the runaway crate all the way down the path with wide, surprised eyes!
]
]
// PAGES 16–17 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 16–17",
[
#v(1fr)
#story-box[
POOF! The crate finally plowed into a soft pile of snow at the end of the path and stopped.
]
],
[
#v(1fr)
#story-box[
Gerry brushed snow off Peter’s ears and laughed. "Too much friction stops us cold, and too little friction sends us flying!"
]
]
)
// PAGE 18 (Single)
#bleed-page(none)[
#v(0.2in)
#story-box[
They still had to cross the bumpy gravel driveway to reach the porch. Toots tugged Jimmie’s sleeve and pointed toward Jimmie’s red wagon parked by the shed.
]
]
// PAGE 19 (Single)
#bleed-page(none)[
#v(1fr)
#story-box[
"Of course!" Gerry said, spinning one of the wagon’s round wheels. "Round wheels roll right over bumps instead of scraping against them!"
]
]
// PAGES 20–21 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 20–21",
[
#v(0.2in)
#story-box[
Gravity pulled the heavy crate straight down toward the ground. "Lift with your knees!" Jimmie reminded everyone.
]
],
[
#v(1fr)
#story-box[
Jimmie, Gerry, Louie, and Peter lifted together—and set the crate squarely inside the wagon bed.
]
]
)
// PAGE 22 (Single)
#bleed-page(none)[
#v(0.2in)
#story-box[
Toots climbed proudly onto the top of the crate, tipped Jimmie’s cap over his ears, and waved everyone forward.
]
]
// PAGE 23 (Single)
#bleed-page(none)[
#v(1fr)
#story-box[
Jimmie grabbed the handle and pulled with just one hand. With round wheels reducing the friction, the wagon rolled smoothly across the gravel!
]
]
// PAGES 24–25 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 24–25",
[
#v(0.2in)
#story-box[
Up the wooden porch ramp they went, step by steady step.
]
],
[
#v(1fr)
#story-box[
Peter and Louie walked right behind the back wheels with wooden blocks, ready to stop gravity from pulling the wagon backward.
]
]
)
// PAGE 26 (Single)
#bleed-page(none)[
#v(1fr)
#story-box[
THUD! They rolled onto the porch deck and unloaded the crate safely beside the backyard railing. Everyone cheered!
]
]
// PAGES 27–28 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 27–28",
[
#v(0.2in)
#story-box[
Jimmie pried open the wooden lid while Gerry unwrapped the crisp white tube inside.
]
],
[
#v(1fr)
#story-box[
Piece by piece, they bolted together a gleaming backyard telescope and aimed it toward the darkening evening sky.
]
]
)
// PAGE 29 (Single)
#bleed-page(none)[
#v(0.2in)
#story-box[
Gerry focused the lens while Louie, Peter, and Toots lined up from tallest to shortest for their turn to peek through.
]
]
// PAGES 30–31 (Two-Page Spread)
#bleed-spread(
none,
"SPREAD PAGES 30–31",
[
#v(1fr)
#story-box[
One by one, they gasped as bright golden rings around Saturn came into sharp focus.
]
],
[
#v(1fr)
#story-box[
Moving the heavy crate had taken big pushes, smart thinking, and teamwork—and the whole universe was waiting above them.
]
]
)
// PAGE 32 (Left-Hand Closing Page — Upgraded Backyard Field Notes)
#field-notes-page()