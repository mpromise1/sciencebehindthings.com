// KDP 32-Page 8.5" x 8.5" Premium Color Paperback Wraparound Cover
// Exact Full Dimensions: 17.325104in wide x 8.75in tall
#let spine-w = 0.075104in
#let bleed = 0.125in
#let trim-w = 8.5in
#let trim-h = 8.5in
#let full-w = (2 * bleed) + (2 * trim-w) + spine-w
#let full-h = (2 * bleed) + trim-h

#set page(
  width: full-w,
  height: full-h,
  margin: 0in,
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), fill: rgb("#1e293b"))

// Toggle `show-guides` to `false` right before exporting your final KDP print PDF!
#let show-guides = true

#box(width: full-w, height: full-h, fill: rgb("#e0f2fe"))[
  // 1. OPTIONAL FULL-WRAP BACKGROUND ARTWORK (17.325" x 8.75")
  // Uncomment the line below once your cover illustration PNG is ready:
  // #place(top + left, image("cover_wrap_art.png", width: full-w, height: full-h, fit: "cover"))

  // 2. BACK COVER CONTENT (Left Side: x = 0.125in to 8.625in)
  #place(top + left, dx: bleed + 0.6in, dy: bleed + 0.65in)[
    #box(width: trim-w - 1.2in)[
      #box(fill: rgb("#1e293b"), inset: (x: 12pt, y: 5pt), radius: 5pt)[
        #text(fill: white, size: 12pt, weight: "bold")[BACKYARD SCIENCE ADVENTURES • BOOK 1]
      ]
      #v(10pt)
      #text(size: 16pt, weight: "bold")[Can Jimmie, Gerry, and their animal friends move a giant wooden crate without breaking a sweat?]
      #v(8pt)
      #text(size: 12.5pt)[
        When a heavy telescope crate lands in the backyard, pushing across the thick grass barely moves it an inch! Sliding across smooth ice sends Louie the Lion flying—so how will they ever get it up the porch ramp?
      ]
      #v(10pt)
      #text(size: 12pt, weight: "bold", fill: rgb("#0369a1"))[Inside this book, young readers explore:]
      #v(4pt)
      #text(size: 11.5pt)[
        • How **push and pull forces** work together \
        • Why rough grass creates **friction** while ice slips \
        • How **round wheels** roll right over bumps
      ]
    ]
  ]

  // KDP Barcode Safe Box (Lower-Right of Back Cover: 2.0" x 1.2")
  #place(
    top + left,
    dx: bleed + trim-w - 0.25in - 2.0in,
    dy: bleed + trim-h - 0.25in - 1.2in,
    box(
      width: 2.0in,
      height: 1.2in,
      fill: white.transparentize(15%),
      stroke: if show-guides { (paint: rgb("#dc2626"), dash: "dashed") } else { none },
      align(center + horizon)[
        #if show-guides {
          text(size: 8pt, fill: rgb("#dc2626"), weight: "bold")[KDP ISBN BARCODE ZONE \ (Keep Clear)]
        }
      ]
    )
  )

  // 3. FRONT COVER CONTENT (Right Side: x = 8.700104in to 17.200104in)
  #let front-x = bleed + trim-w + spine-w
  #place(top + left, dx: front-x + 0.5in, dy: bleed + 0.55in)[
    #box(width: trim-w - 1.0in)[
      #align(center)[
        #box(fill: rgb("#dc2626"), inset: (x: 14pt, y: 5pt), radius: 20pt)[
          #text(fill: white, size: 11pt, weight: "bold", tracking: 0.8pt)[THE SCIENCE BEHIND THINGS • KIDS]
        ]
        #v(8pt)
        #text(size: 28pt, weight: "bold", fill: rgb("#0f172a"))[JIMMIE, GERRY, AND THE STUBBORN CRATE]
        #v(4pt)
        #text(size: 13pt, weight: "bold", fill: rgb("#334155"))[A Hands-On Story About Forces, Friction & Wheels]
      ]
    ]
  ]

  // Author Credit at Bottom of Front Cover
  #place(top + left, dx: front-x + 0.5in, dy: bleed + trim-h - 0.75in)[
    #box(width: trim-w - 1.0in)[
      #align(center)[
        #box(fill: white.transparentize(15%), inset: (x: 14pt, y: 6pt), radius: 6pt)[
          #text(size: 13pt, weight: "bold")[Written & Illustrated by Matthew Promise]
        ]
      ]
    ]
  ]

  // 4. KDP TRIM, SPINE & SAFE-ZONE GUIDES (Turn off with `show-guides = false`)
  #if show-guides {
    // Outer Trim Cut Box (Red Dashed)
    place(top + left, dx: bleed, dy: bleed, rect(width: (2 * trim-w) + spine-w, height: trim-h, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))
    // Spine Fold Lines (Blue Solid — NO TEXT ALLOWED INSIDE!)
    place(top + left, dx: bleed + trim-w, dy: 0in, line(start: (0pt, 0pt), end: (0pt, full-h), stroke: 1pt + rgb("#2563eb")))
    place(top + left, dx: bleed + trim-w + spine-w, dy: 0in, line(start: (0pt, 0pt), end: (0pt, full-h), stroke: 1pt + rgb("#2563eb")))
    // Safe Margins (Green Dotted — 0.25" inside trim)
    place(top + left, dx: bleed + 0.25in, dy: bleed + 0.25in, rect(width: trim-w - 0.5in, height: trim-h - 0.5in, stroke: (paint: rgb("#16a34a"), dash: "dotted")))
    place(top + left, dx: front-x + 0.25in, dy: bleed + 0.25in, rect(width: trim-w - 0.5in, height: trim-h - 0.5in, stroke: (paint: rgb("#16a34a"), dash: "dotted")))
  }
]
