// Printable 1-Page Character Turnaround & Expression Grid (US Letter 8.5" x 11")
#set page(
  paper: "us-letter",
  margin: 0.45in,
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), size: 9.5pt, fill: rgb("#1a1a1a"))

// --- HELPER: NATIVE CURVED ARC ---
#let simple-arc(w, h, flip: false, thickness: 1.2pt) = {
  let dir = if flip { 1 } else { -1 }
  curve(
    stroke: thickness + black,
    curve.move((0pt, 0pt)),
    curve.quad((w / 2, dir * h), (w, 0pt)),
  )
}

// --- HELPER: VECTOR FACE RENDERER ---
#let draw-face(expr, is-panda: false, is-animal: false) = {
  box(width: 44pt, height: 36pt)[
    // Head outline
    #place(center + horizon, circle(radius: 17pt, stroke: 1.2pt + black, fill: white))
    
    // Panda Eye Patches
    #if is-panda {
      place(center + horizon, dx: -6.5pt, dy: -2pt, rotate(-15deg, ellipse(width: 8pt, height: 10pt, fill: rgb("#222222"))))
      place(center + horizon, dx: 6.5pt, dy: -2pt, rotate(15deg, ellipse(width: 8pt, height: 10pt, fill: rgb("#222222"))))
    }

    // Eyes (Dots)
    #let eye-r = if expr == "surprised" { 2.3pt } else { 1.6pt }
    #let eye-fill = if is-panda { white } else { black }
    #if expr == "frustrated" {
      place(center + horizon, dx: -6.5pt, dy: -2pt, text(size: 8pt, weight: "bold")[>])
      place(center + horizon, dx: 6.5pt, dy: -2pt, text(size: 8pt, weight: "bold")[<])
    } else {
      place(center + horizon, dx: -6pt, dy: -2pt, circle(radius: eye-r, fill: eye-fill))
      place(center + horizon, dx: 6pt, dy: -2pt, circle(radius: eye-r, fill: eye-fill))
    }

    // Eyebrows
    #let brow-y = if is-panda { -9.5pt } else { -7.5pt }
    #if expr == "curious" {
      place(center + horizon, dx: -6pt, dy: brow-y - 1.5pt, line(start: (-3pt, 1pt), end: (3pt, -1pt), stroke: 1.2pt))
      place(center + horizon, dx: 6pt, dy: brow-y, line(start: (-3pt, 0pt), end: (3pt, 0pt), stroke: 1.2pt))
    } else if expr == "frustrated" {
      place(center + horizon, dx: -5.5pt, dy: brow-y + 2pt, line(start: (-3pt, -1.5pt), end: (3pt, 1.5pt), stroke: 1.3pt))
      place(center + horizon, dx: 5.5pt, dy: brow-y + 2pt, line(start: (-3pt, 1.5pt), end: (3pt, -1.5pt), stroke: 1.3pt))
    } else if expr == "surprised" {
      place(center + horizon, dx: -6pt, dy: brow-y - 2pt, simple-arc(6pt, 3pt))
      place(center + horizon, dx: 6pt, dy: brow-y - 2pt, simple-arc(6pt, 3pt))
    } else if expr == "happy" {
      place(center + horizon, dx: -6pt, dy: brow-y - 0.5pt, simple-arc(6pt, 2.5pt))
      place(center + horizon, dx: 6pt, dy: brow-y - 0.5pt, simple-arc(6pt, 2.5pt))
    }

    // Animal Nose
    #if is-animal or is-panda {
      place(center + horizon, dy: 2.5pt, polygon(fill: black, (-2.5pt, -1.5pt), (2.5pt, -1.5pt), (0pt, 1.5pt)))
    }

    // Mouths
    #let mouth-y = if is-animal or is-panda { 7.5pt } else { 6.5pt }
    #if expr == "curious" {
      place(center + horizon, dx: 2pt, dy: mouth-y, circle(radius: 1.8pt, stroke: 1.1pt))
    } else if expr == "frustrated" {
      place(center + horizon, dy: mouth-y + 1pt, simple-arc(8pt, 3.5pt))
    } else if expr == "surprised" {
      place(center + horizon, dy: mouth-y + 0.5pt, ellipse(width: 5pt, height: 6.5pt, stroke: 1.2pt))
    } else if expr == "happy" {
      place(center + horizon, dy: mouth-y - 1pt, simple-arc(10pt, 5pt, flip: true, thickness: 1.3pt))
    }
  ]
}

// --- HEADER ---
#align(center)[
  #text(size: 14pt, weight: "bold")[CAST TURNAROUND & EXPRESSION REFERENCE SHEET] \
  #text(size: 8.5pt, fill: rgb("#555555"))[Keep next to drawing pad • Stick-tube limbs • Mitten hands • Dot eyes & single-curve mouths]
]
#v(6pt)

// --- SECTION 1: RELATIVE SCALE & GEOMETRIC SILHOUETTES ---
#box(stroke: 1pt + rgb("#cccccc"), radius: 6pt, inset: 8pt, width: 100%)[
  #text(weight: "bold", size: 10pt)[1. RELATIVE HEIGHT & GEOMETRIC BASE SHAPES (FRONT / 3/4 / SIDE ANCHORS)]
  #v(4pt)
  #grid(
    columns: (1fr, 1fr, 1fr, 1fr, 1fr),
    gutter: 8pt,
    align: center + bottom,
    // JIMMIE (3.5 heads)
    [
      #box(height: 115pt)[
        #place(bottom + center, dy: -72pt, ellipse(width: 34pt, height: 28pt, stroke: 1.2pt))
        #place(bottom + center, dx: 6pt, dy: -98pt, polygon(stroke: 1.2pt, (-6pt, 4pt), (10pt, 0pt), (2pt, -6pt)))
        #place(bottom + center, dy: -32pt, polygon(stroke: 1.2pt, (-13pt, 0pt), (13pt, 0pt), (16pt, -38pt), (-16pt, -38pt)))
        #place(bottom + center, dx: -7pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -32pt), stroke: 1.2pt))
        #place(bottom + center, dx: 7pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -32pt), stroke: 1.2pt))
      ] \
      *Jimmie (9yo)* \
      #text(size: 8pt)[3.5 heads • Oval + Trapezoid \ Anchor: Forward hair tuft]
    ],
    // GERRY (3.25 heads)
    [
      #box(height: 115pt)[
        #place(bottom + center, dy: -66pt, circle(radius: 14pt, stroke: 1.2pt))
        #place(bottom + center, dx: -16pt, dy: -84pt, circle(radius: 6pt, stroke: 1.2pt))
        #place(bottom + center, dx: 16pt, dy: -84pt, circle(radius: 6pt, stroke: 1.2pt))
        #place(bottom + center, dy: -26pt, polygon(stroke: 1.2pt, (-18pt, 0pt), (18pt, 0pt), (10pt, -38pt), (-10pt, -38pt)))
        #place(bottom + center, dx: -6pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -26pt), stroke: 1.2pt))
        #place(bottom + center, dx: 6pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -26pt), stroke: 1.2pt))
      ] \
      *Gerry (8yo)* \
      #text(size: 8pt)[3.25 heads • Circle + A-line \ Anchor: Pigtails + Glasses]
    ],
    // LOUIE THE LION (Shoulder height)
    [
      #box(height: 115pt)[
        #place(bottom + center, dy: -46pt, circle(radius: 21pt, stroke: (paint: black, thickness: 1.2pt, dash: "dotted")))
        #place(bottom + center, dy: -53pt, circle(radius: 14pt, stroke: 1.2pt, fill: white))
        #place(bottom + center, dy: -16pt, rect(width: 28pt, height: 32pt, radius: 8pt, stroke: 1.2pt))
        #place(bottom + center, dx: -8pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -16pt), stroke: 1.2pt))
        #place(bottom + center, dx: 8pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -16pt), stroke: 1.2pt))
      ] \
      *Louie the Lion* \
      #text(size: 8pt)[Shoulder ht • Cloud + Rect \ Anchor: Mane + Tail tuft]
    ],
    // PETER PANDA (Waist height)
    [
      #box(height: 115pt)[
        #place(bottom + center, dy: -42pt, ellipse(width: 30pt, height: 24pt, stroke: 1.2pt))
        #place(bottom + center, dx: -11pt, dy: -61pt, circle(radius: 4.5pt, fill: black))
        #place(bottom + center, dx: 11pt, dy: -61pt, circle(radius: 4.5pt, fill: black))
        #place(bottom + center, dy: -10pt, ellipse(width: 32pt, height: 34pt, stroke: 1.2pt))
        #place(bottom + center, dx: -8pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -12pt), stroke: 1.2pt))
        #place(bottom + center, dx: 8pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -12pt), stroke: 1.2pt))
      ] \
      *Peter Panda* \
      #text(size: 8pt)[Waist ht • Bean + Pear \ Anchor: Eye patches + Band]
    ],
    // TOOTS THE KOALA (2 heads)
    [
      #box(height: 115pt)[
        #place(bottom + center, dy: -24pt, ellipse(width: 24pt, height: 20pt, stroke: 1.2pt))
        #place(bottom + center, dx: -13pt, dy: -33pt, circle(radius: 6.5pt, stroke: 1.2pt, fill: white))
        #place(bottom + center, dx: 13pt, dy: -33pt, circle(radius: 6.5pt, stroke: 1.2pt, fill: white))
        #place(bottom + center, dy: -6pt, ellipse(width: 18pt, height: 19pt, stroke: 1.2pt))
        #place(bottom + center, dx: -5pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -7pt), stroke: 1.2pt))
        #place(bottom + center, dx: 5pt, dy: 0pt, line(start: (0pt, 0pt), end: (0pt, -7pt), stroke: 1.2pt))
      ] \
      *Toots the Koala* \
      #text(size: 8pt)[2 heads • Triangle + Bean \ Anchor: Big ears + Oval nose]
    ]
  )
]

#v(8pt)

// --- SECTION 2: 4 CORE FACIAL EXPRESSIONS MATRIX ---
#text(weight: "bold", size: 10pt)[2. CORE FACIAL EXPRESSION MATRIX (DOT & SINGLE-CURVE RULES)]
#v(2pt)

#table(
  columns: (1.1fr, 1fr, 1fr, 1fr, 1fr),
  align: center + horizon,
  stroke: 0.75pt + rgb("#bbbbbb"),
  fill: (col, row) => if row == 0 { rgb("#f0f4f8") } else { white },
  inset: 5pt,
  [*Character*], [*Curious* \ #text(size: 7.5pt)[1 high brow + small `o`]], [*Frustrated* \ #text(size: 7.5pt)[Sharp `\` `/` + frown]], [*Surprised* \ #text(size: 7.5pt)[High arcs + big dots]], [*Happy* \ #text(size: 7.5pt)[Soft brows + U-smile]],
  
  [*Jimmie* \ #text(size: 8pt)[Add hair tuft]],
  [#draw-face("curious")], [#draw-face("frustrated")], [#draw-face("surprised")], [#draw-face("happy")],

  [*Gerry* \ #text(size: 8pt)[Add pigtails + glasses]],
  [#draw-face("curious")], [#draw-face("frustrated")], [#draw-face("surprised")], [#draw-face("happy")],

  [*Louie* \ #text(size: 8pt)[Add mane ring]],
  [#draw-face("curious", is-animal: true)], [#draw-face("frustrated", is-animal: true)], [#draw-face("surprised", is-animal: true)], [#draw-face("happy", is-animal: true)],

  [*Peter* \ #text(size: 8pt)[Brows above patches]],
  [#draw-face("curious", is-panda: true)], [#draw-face("frustrated", is-panda: true)], [#draw-face("surprised", is-panda: true)], [#draw-face("happy", is-panda: true)],

  [*Toots* \ #text(size: 8pt)[Add big ears + oval nose]],
  [#draw-face("curious", is-animal: true)], [#draw-face("frustrated", is-animal: true)], [#draw-face("surprised", is-animal: true)], [#draw-face("happy", is-animal: true)],
)

#v(6pt)

// --- SECTION 3: 3-ANGLE HAND-SKETCH BOXES ---
#box(stroke: 1pt + rgb("#cccccc"), radius: 6pt, inset: 7pt, width: 100%)[
  #text(weight: "bold", size: 9.5pt)[3. YOUR MASTER INK TRACE BOXES (Draw once in ink, then trace onto book pages)]
  #v(3pt)
  #grid(
    columns: (1fr, 1fr, 1fr),
    gutter: 8pt,
    box(height: 55pt, width: 100%, stroke: (paint: rgb("#999999"), dash: "dashed"), inset: 4pt)[#text(size: 7.5pt, fill: rgb("#777777"))[FRONT VIEW (Cast Lineup)]],
box(height: 55pt, width: 100%, stroke: (paint: rgb("#999999"), dash: "dashed"), inset: 4pt)[#text(size: 7.5pt, fill: rgb("#777777"))[3/4 VIEW (Action / Pushing)]],
box(height: 55pt, width: 100%, stroke: (paint: rgb("#999999"), dash: "dashed"), inset: 4pt)[#text(size: 7.5pt, fill: rgb("#777777"))[SIDE PROFILE (Walking / Running)]],
)
]