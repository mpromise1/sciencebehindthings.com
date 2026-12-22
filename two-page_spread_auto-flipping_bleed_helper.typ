// KDP 8.5" x 8.5" Full-Bleed Setup (Canvas: 8.625in x 8.75in)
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

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), size: 16pt, fill: rgb("#1a1a1a"))
#set par(leading: 0.8em, justify: false)

// Single-Page Placeholder with KDP Trim (Red) & Safe-Zone (Green) Guides
#let placeholder-single(is-right-page, label) = {
  let trim-dx = if is-right-page { 0in } else { 0.125in }
  let safe-dx = if is-right-page { 0.75in } else { 0.625in }

  box(width: 8.625in, height: 8.75in, fill: rgb("#f4f7fa"))[
    // Shaded Spine Gutter (0.75in on inside binding edge)
    #place(
      top + left,
      dx: if is-right-page { 0in } else { 8.625in - 0.75in },
      rect(width: 0.75in, height: 8.75in, fill: rgb("#e2e8f0"))
    )
    // Red Dashed Trim Line (Exact 8.5" x 8.5" KDP Cut Line)
    #place(
      top + left,
      dx: trim-dx,
      dy: 0.125in,
      rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed"))
    )
    // Green Dotted Safe Zone (All faces & text must stay inside)
    #place(
      top + left,
      dx: safe-dx,
      dy: 0.625in,
      rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted"))
    )
    // Guide Legend
    #place(center + horizon)[
      #align(center)[
        #text(size: 11pt, weight: "bold", fill: rgb("#475569"))[#label] \
        #v(4pt)
        #text(size: 8.5pt, fill: rgb("#dc2626"))[Red Dashed = 8.5" × 8.5" Trim Cut] #text(size: 8.5pt, fill: rgb("#64748b"))[ • ]
        #text(size: 8.5pt, fill: rgb("#16a34a"))[Green Dotted = Safe Text/Face Zone] \
        #text(size: 8.5pt, fill: rgb("#64748b"))[Gray Band = 0.75" Spine Binding Gutter]
      ]
    ]
  ]
}

// Two-Page Spread Placeholder (17.25" x 8.75")
#let placeholder-spread(label) = {
  box(width: 17.25in, height: 8.75in, fill: rgb("#f4f7fa"))[
    // Center Spine Binding Gutter (1.5in total across seam: 0.75in left + 0.75in right)
    #place(top + left, dx: 8.625in - 0.75in, rect(width: 1.5in, height: 8.75in, fill: rgb("#e2e8f0")))
    #place(top + left, dx: 8.625in, line(start: (0pt, 0pt), end: (0pt, 8.75in), stroke: 1.2pt + rgb("#94a3b8")))

    // Red Dashed Trim Lines (Left 8.5" & Right 8.5")
    #place(top + left, dx: 0.125in, dy: 0.125in, rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))
    #place(top + left, dx: 8.625in, dy: 0.125in, rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))

    // Green Dotted Safe Zones (Left & Right)
    #place(top + left, dx: 0.625in, dy: 0.625in, rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted")))
    #place(top + left, dx: 8.625in + 0.75in, dy: 0.625in, rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted")))

    // Labels on Left & Right Halves
    #place(top + left, dx: 0.625in, dy: 3.8in, box(width: 7.25in)[
      #align(center)[
        #text(size: 11pt, weight: "bold", fill: rgb("#475569"))[#label (LEFT HALF)] \
        #text(size: 8.5pt, fill: rgb("#64748b"))[Keep faces & text inside green dotted box]
      ]
    ])
    #place(top + left, dx: 8.625in + 0.75in, dy: 3.8in, box(width: 7.25in)[
      #align(center)[
        #text(size: 11pt, weight: "bold", fill: rgb("#475569"))[#label (RIGHT HALF)] \
        #text(size: 8.5pt, fill: rgb("#64748b"))[Keep faces & text inside green dotted box]
      ]
    ])
  ]
}

// 1. SINGLE FULL-BLEED PAGE HELPER
#let bleed-page(img-path, body) = {
  context {
    let is-right-page = calc.odd(here().page())
    let left-offset = if is-right-page { -0.75in } else { -0.625in }
    let art = if img-path == none {
      placeholder-single(is-right-page, "PAGE " + str(here().page()) + " ARTWORK (8.625\" × 8.75\")")
    } else {
      image(img-path, width: 8.625in, height: 8.75in, fit: "cover")
    }

    place(top + left, dx: left-offset, dy: -0.625in, art)
  }
  body
  pagebreak()
}

// 2. TWO-PAGE SPREAD HELPER (Always call on an EVEN left-hand page)
#let bleed-spread(wide-img-path, left-body, right-body) = {
  let art = if wide-img-path == none {
    placeholder-spread("TWO-PAGE SPREAD (17.25\" × 8.75\")")
  } else {
    image(wide-img-path, width: 17.25in, height: 8.75in, fit: "cover")
  }

  // Left Page (Even)
  place(
    top + left,
    dx: -0.625in,
    dy: -0.625in,
    box(width: 8.625in, height: 8.75in, clip: true)[#art]
  )
  left-body
  pagebreak()

  // Right Page (Odd)
  place(
    top + left,
    dx: -0.75in,
    dy: -0.625in,
    box(width: 8.625in, height: 8.75in, clip: true)[
      #move(dx: -8.625in, art)
    ]
  )
  right-body
  pagebreak()
}

// --- SAMPLE PAGES ---
#bleed-page(none)[
  #v(1fr)
  #block(fill: white.transparentize(10%), inset: 14pt, radius: 8pt)[
    Jimmie stared at the heavy wooden crate on the floor.
  ]
]

#bleed-spread(
  none,
  [
    #v(0.3in)
    #block(fill: white.transparentize(10%), inset: 14pt, radius: 8pt)[
      "Give it a shove, Louie!" Gerry called out.
    ]
  ],
  [
    #v(1fr)
    #block(fill: white.transparentize(10%), inset: 14pt, radius: 8pt)[
      Louie leaned his shoulder against the wood—and slid backward across the smooth ice!
    ]
  ]
)