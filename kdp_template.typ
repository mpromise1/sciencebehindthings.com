// KDP 8.5" x 8.5" Trim with Full Bleed
// Canvas = Trim + Bleed: Width = 8.5 + 0.125 (outside) = 8.625in | Height = 8.5 + 0.25 (top+bottom) = 8.75in
#set page(
  width: 8.625in,
  height: 8.75in,
  // Safe margins: 0.5in inside trim + 0.125in bleed = 0.625in outer/top/bottom; 0.75in inside gutter for binding safety
  margin: (
    inside: 0.75in,
    outside: 0.625in,
    top: 0.625in,
    bottom: 0.625in,
  ),
  numbering: none, // Children's picture books typically omit page numbers
)

#set text(
  font: "Comic Neue", // Clean, readable children's font (swap for any installed system font)
  size: 16pt,
  fill: rgb("#1a1a1a"),
)

#set par(
  leading: 0.8em,
  justify: false,
)

// Helper function for a full-bleed background image
#let bleed-image(path) = {
  place(
    top + left,
    dx: -0.75in, // Adjusts back to true canvas edge on odd pages (use page.binding logic for spreads)
    dy: -0.625in,
    image(path, width: 8.625in, height: 8.75in, fit: "cover")
  )
}

// --- SAMPLE PAGE 1 ---
// #bleed-image("page01.png")

#v(1fr)
#block(
  fill: white.transparentize(15%),
  inset: 14pt,
  radius: 8pt,
)[
  Jimmie looked at the heavy wooden block. No matter how hard he pushed, it wouldn't budge an inch.
]
