// Printable 17.325" x 8.75" KDP Cover Sketch & Trace Grid
#let spine-w = 0.075104in
#let bleed = 0.125in
#let trim-w = 8.5in
#let trim-h = 8.5in
#let full-w = (2 * bleed) + (2 * trim-w) + spine-w
#let full-h = (2 * bleed) + trim-h
#let front-x = bleed + trim-w + spine-w

#set page(
  width: full-w,
  height: full-h,
  margin: 0in,
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), fill: rgb("#64748b"))

#box(width: full-w, height: full-h, fill: white)[
  // 1. OUTER TRIM CUT LINE (Red Dashed = 8.5" + 0.075" + 8.5")
  #place(top + left, dx: bleed, dy: bleed, rect(width: (2 * trim-w) + spine-w, height: trim-h, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))

  // 2. SPINE FOLD LINES (Blue Solid — KEEP COMPLETELY BLANK)
  #place(top + left, dx: bleed + trim-w, dy: 0in, line(start: (0pt, 0pt), end: (0pt, full-h), stroke: 1pt + rgb("#2563eb")))
  #place(top + left, dx: bleed + trim-w + spine-w, dy: 0in, line(start: (0pt, 0pt), end: (0pt, full-h), stroke: 1pt + rgb("#2563eb")))

  // 3. SAFE ZONES (Green Dotted — 0.25" inside trim)
  #place(top + left, dx: bleed + 0.25in, dy: bleed + 0.25in, rect(width: trim-w - 0.5in, height: trim-h - 0.5in, stroke: (paint: rgb("#16a34a"), dash: "dotted")))
  #place(top + left, dx: front-x + 0.25in, dy: bleed + 0.25in, rect(width: trim-w - 0.5in, height: trim-h - 0.5in, stroke: (paint: rgb("#16a34a"), dash: "dotted")))

  // --- BACK COVER SKETCH ZONES (LEFT HALF) ---
  // Blurb Text Safe Area (Top 58%)
  #place(top + left, dx: bleed + 0.55in, dy: bleed + 0.6in)[
    #box(width: trim-w - 1.1in, height: 4.5in, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 6pt, inset: 10pt)[
      #text(size: 10pt, weight: "bold")[BACK COVER BLURB & BULLETS ZONE] \
      #text(size: 8.5pt)[Keep background simple (sky / soft clouds) so back-cover text stays crisp.]
    ]
  ]

  // Peter Panda Spot Illustration Zone (Bottom-Left)
  #place(top + left, dx: bleed + 0.6in, dy: bleed + 5.3in)[
    #box(width: 4.5in, height: 2.7in, stroke: (paint: rgb("#0284c7"), dash: "dashed"), radius: 6pt, inset: 8pt)[
      #align(center + horizon)[
        #text(size: 9.5pt, weight: "bold", fill: rgb("#0284c7"))[SKETCH SPOT ART: PETER PANDA] \
        #text(size: 8pt)[Sitting in grass examining a blade with a magnifying glass]
      ]
    ]
  ]

  // KDP Barcode Exclusion Box (Bottom-Right of Back Cover: 2.0" x 1.2")
  #place(top + left, dx: bleed + trim-w - 0.25in - 2.0in, dy: bleed + trim-h - 0.25in - 1.2in)[
    #box(width: 2.0in, height: 1.2in, fill: rgb("#fef2f2"), stroke: (paint: rgb("#dc2626"), dash: "dashed"), inset: 4pt)[
      #align(center + horizon)[
        #text(size: 8pt, weight: "bold", fill: rgb("#dc2626"))[KDP ISBN BARCODE \ (DO NOT DRAW HERE)]
      ]
    ]
  ]

  // --- FRONT COVER SKETCH ZONES (RIGHT HALF) ---
  // Title & Series Pill Zone (Top 36%)
  #place(top + left, dx: front-x + 0.5in, dy: bleed + 0.5in)[
    #box(width: trim-w - 1.0in, height: 2.7in, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 6pt, inset: 8pt)[
      #align(center + horizon)[
        #text(size: 10pt, weight: "bold")[SERIES PILL & MAIN TITLE ZONE] \
        #text(size: 8.5pt)[Keep sky open above the crate so title letters pop cleanly]
      ]
    ]
  ]

  // Main Action Staging Grid (Center-Lower Front Cover)
  // Toots on top of crate
  #place(top + left, dx: front-x + 3.45in, dy: bleed + 3.45in)[
    #box(width: 1.6in, height: 1.0in, stroke: (paint: rgb("#0284c7"), dash: "dashed"), radius: 4pt)[
      #align(center + horizon)[#text(size: 8pt, weight: "bold", fill: rgb("#0284c7"))[TOOTS \ (On Crate)]]
    ]
  ]
  // Jimmie Pushing (Left of crate)
  #place(top + left, dx: front-x + 0.7in, dy: bleed + 4.3in)[
    #box(width: 2.1in, height: 2.3in, stroke: (paint: rgb("#0284c7"), dash: "dashed"), radius: 4pt)[
      #align(center + horizon)[#text(size: 8.5pt, weight: "bold", fill: rgb("#0284c7"))[JIMMIE \ (Pushing + Red Arrow)]]
    ]
  ]
  // Wooden Crate (Dead Center)
  #place(top + left, dx: front-x + 2.95in, dy: bleed + 4.5in)[
    #box(width: 2.6in, height: 2.0in, stroke: (paint: rgb("#ea580c"), thickness: 1pt, dash: "dashed"), radius: 4pt)[
      #align(center + horizon)[#text(size: 9pt, weight: "bold", fill: rgb("#ea580c"))[WOODEN CRATE \ + Orange Friction Zigzags]]
    ]
  ]
  // Gerry Pulling (Right of crate)
  #place(top + left, dx: front-x + 5.7in, dy: bleed + 4.3in)[
    #box(width: 2.1in, height: 2.3in, stroke: (paint: rgb("#0284c7"), dash: "dashed"), radius: 4pt)[
      #align(center + horizon)[#text(size: 8.5pt, weight: "bold", fill: rgb("#0284c7"))[GERRY \ (Pulling Rope + Arrow)]]
    ]
  ]
  // Louie the Lion (Lower foreground/side)
  #place(top + left, dx: front-x + 1.1in, dy: bleed + 6.65in)[
    #box(width: 6.3in, height: 0.85in, stroke: (paint: rgb("#0284c7"), dash: "dashed"), radius: 4pt)[
      #align(center + horizon)[#text(size: 8pt, weight: "bold", fill: rgb("#0284c7"))[LOUIE THE LION (Cheering beside crate) & GRASS FOREGROUND]]
    ]
  ]

  // Author Credit Banner Safe Box (Bottom Center)
  #place(top + left, dx: front-x + 1.5in, dy: bleed + trim-h - 0.75in)[
    #box(width: 5.5in, height: 0.45in, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt)[
      #align(center + horizon)[#text(size: 8pt, weight: "bold")[AUTHOR CREDIT BANNER ("Written & Illustrated by Matthew Promise")]]
    ]
  ]
]
