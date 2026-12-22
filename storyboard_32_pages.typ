// Printable 32-Page Children's Book Storyboard Map (US Letter 8.5" x 11")
#set page(
  paper: "us-letter",
  margin: 0.4in,
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), size: 8pt, fill: rgb("#1e293b"))

// Helper for a single square page thumbnail (Left or Right)
#let thumb-box(pg-num, default-note: "") = {
  box(
    width: 100%,
    height: 52pt,
    stroke: 0.8pt + rgb("#64748b"),
    fill: white,
    inset: 3.5pt,
  )[
    #place(top + left)[
      #text(weight: "bold", size: 7.5pt)[P.#pg-num] #text(size: 6.5pt, fill: rgb("#64748b"))[#default-note]
    ]
    #place(bottom + left)[
      #text(size: 6pt, fill: rgb("#94a3b8"))[Text / Beat:]
    ]
  ]
}

// Helper for a Facing Spread Pair (Even Left + Odd Right)
#let spread-pair(left-pg, right-pg, left-note: "", right-note: "") = {
  box(
    width: 100%,
    stroke: 0.6pt + rgb("#cbd5e1"),
    fill: rgb("#f8fafc"),
    radius: 3pt,
    inset: 3pt,
  )[
    #grid(
      columns: (1fr, 1fr),
      gutter: 2pt,
      thumb-box(left-pg, default-note: left-note),
      thumb-box(right-pg, default-note: right-note),
    )
    #v(2pt)
    #align(center)[
      #text(size: 6.5pt, fill: rgb("#475569"))[☐ Single Pages   ☐ Full 2-Page Spread (P.#left-pg–#right-pg)]
    ]
  ]
}

// --- HEADER ---
#align(center)[
  #text(size: 13pt, weight: "bold")[32-PAGE BOOK THUMBNAIL STORYBOARD MAP (8.5" × 8.5" TRIM)] \
  #text(size: 8pt, fill: rgb("#475569"))[Title: \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_   •   Check "Full 2-Page Spread" where art crosses the center seam]
]
#v(6pt)

// --- 4 COLUMNS × 4 ROWS = ALL 32 PAGES ---
#grid(
  columns: (1fr, 1fr, 1fr, 1fr),
  gutter: 6pt,

  // Row 1: Front Matter & Opening
  box(width: 100%, stroke: 0.6pt + rgb("#cbd5e1"), fill: rgb("#f8fafc"), radius: 3pt, inset: 3pt)[
    #grid(
      columns: (1fr, 1fr),
      gutter: 2pt,
      box(width: 100%, height: 52pt, fill: rgb("#e2e8f0"), stroke: 0.8pt + rgb("#94a3b8"), inset: 3.5pt)[
        #align(center + horizon)[#text(size: 6.5pt, fill: rgb("#64748b"))[INSIDE FRONT COVER]]
      ],
      thumb-box(1, default-note: "(Title / Start)"),
    )
    #v(2pt)
    #align(center)[#text(size: 6.5pt, fill: rgb("#475569"))[Right-Hand Starter Page]]
  ],
  spread-pair(2, 3, left-note: "(Copyright/Ded.)", right-note: "(Story Begins)"),
  spread-pair(4, 5),
  spread-pair(6, 7),

  // Row 2: Rising Action
  spread-pair(8, 9),
  spread-pair(10, 11),
  spread-pair(12, 13),
  spread-pair(14, 15),

  // Row 3: Midpoint & Discovery
  spread-pair(16, 17, left-note: "(Midpoint)", right-note: ""),
  spread-pair(18, 19),
  spread-pair(20, 21),
  spread-pair(22, 23),

  // Row 4: Climax & Resolution
  spread-pair(24, 25),
  spread-pair(26, 27),
  spread-pair(28, 29),
  spread-pair(30, 31, left-note: "", right-note: "(Climax/End)"),
)

#v(5pt)

// Bottom Bar: Page 32 + Notes
#grid(
  columns: (1fr, 3.12fr),
  gutter: 6pt,
  box(width: 100%, stroke: 0.6pt + rgb("#cbd5e1"), fill: rgb("#f8fafc"), radius: 3pt, inset: 3pt)[
    #grid(
      columns: (1fr, 1fr),
      gutter: 2pt,
      thumb-box(32, default-note: "(Final Note)"),
      box(width: 100%, height: 52pt, fill: rgb("#e2e8f0"), stroke: 0.8pt + rgb("#94a3b8"), inset: 3.5pt)[
        #align(center + horizon)[#text(size: 6.5pt, fill: rgb("#64748b"))[INSIDE BACK COVER]]
      ],
    )
    #v(2pt)
    #align(center)[#text(size: 6.5pt, fill: rgb("#475569"))[Left-Hand Closing Page]]
  ],
  box(width: 100%, height: 68pt, stroke: 0.8pt + rgb("#cbd5e1"), radius: 3pt, inset: 5pt)[
    #text(weight: "bold", size: 7.5pt)[STORY ARC & VISUAL NOTES:] \
    #text(size: 7pt, fill: rgb("#64748b"))[• Setup (Pages 1–7): \ • Trials / Friction & Mistakes (Pages 8–23): \ • "Aha!" Moment & Resolution (Pages 24–32):]
  ]
)
