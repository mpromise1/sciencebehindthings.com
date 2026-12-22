// ============================================================================
// PRINTABLE 1-PAGE ACTION POSE CHEAT SHEET (US LETTER 8.5" x 11")
// Stick-Tube Skeletons & Ruler-Drawn Physics Cues for Rapid Sketching
// ============================================================================

#set page(
  paper: "us-letter",
  margin: 0.45in,
  numbering: none,
)

#set text(font: ("Comic Neue", "Chalkboard SE", "Helvetica Neue"), size: 9pt, fill: rgb("#1e293b"))

// --- HEADER ---
#box(width: 100%, fill: rgb("#0f172a"), radius: 8pt, inset: (x: 16pt, y: 9pt))[
  #align(center)[
    #text(fill: rgb("#38bdf8"), size: 8pt, weight: "bold", tracking: 0.8pt)[THE SCIENCE BEHIND THINGS • ARTIST DESK REFERENCE] \
    #v(2pt)
    #text(fill: white, size: 14pt, weight: "bold")[4 CORE ACTION POSE TEMPLATES & PHYSICS CUES] \
    #text(fill: rgb("#cbd5e1"), size: 8.5pt)[Draw characters with loose black ink • Draw force arrows, ropes & motion lines with a straightedge]
  ]
]

#v(8pt)

// --- 2x2 GRID OF ACTION POSES ---
#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,

  // POSE 1: PUSHING (30-degree forward lean)
  box(width: 100%, height: 185pt, fill: white, stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 9pt)[
    #text(size: 10pt, weight: "bold", fill: rgb("#dc2626"))[1. PUSHING POSE (30° Forward Lean)] \
    #text(size: 8pt, fill: rgb("#475569"))[Straight line from back heel to head • Arms horizontal • Red force arrow]
    #v(4pt)
    #box(width: 100%, height: 112pt, fill: rgb("#f8fafc"), radius: 4pt)[
      // Ground line
      #place(bottom + left, dx: 12pt, dy: -18pt, line(length: 215pt, stroke: 1pt + rgb("#94a3b8")))
      
      // Crate on right
      #place(bottom + right, dx: -24pt, dy: -18pt, rect(width: 68pt, height: 54pt, fill: rgb("#fef3c7"), stroke: 1.4pt + black)[
        #align(center + horizon)[#text(size: 8pt, weight: "bold")[CRATE]]
      ])

      // Orange Friction Zigzag under crate
      #place(bottom + right, dx: -24pt, dy: -11pt)[
        #curve(
          stroke: 1.4pt + rgb("#ea580c"),
          curve.move((0pt, 5pt)), curve.line((8pt, 0pt)), curve.line((16pt, 5pt)),
          curve.line((24pt, 0pt)), curve.line((32pt, 5pt)), curve.line((40pt, 0pt)),
          curve.line((48pt, 5pt)), curve.line((56pt, 0pt)), curve.line((68pt, 5pt)),
        )
      ]

      // Stick-tube character leaning 30 deg forward
      // Back leg
      #place(bottom + left, dx: 52pt, dy: -18pt, line(start: (0pt, 0pt), end: (26pt, -32pt), stroke: 1.8pt + black))
      // Front leg bent
      #place(bottom + left, dx: 96pt, dy: -18pt, line(start: (0pt, 0pt), end: (-4pt, -16pt), stroke: 1.8pt + black))
      #place(bottom + left, dx: 92pt, dy: -34pt, line(start: (0pt, 0pt), end: (-14pt, -16pt), stroke: 1.8pt + black))
      // Tilted Torso
      #place(bottom + left, dx: 76pt, dy: -48pt, rotate(30deg, rect(width: 22pt, height: 32pt, radius: 4pt, fill: white, stroke: 1.5pt + black)))
      // Head
      #place(bottom + left, dx: 92pt, dy: -82pt, circle(radius: 11pt, fill: white, stroke: 1.5pt + black))
      // Horizontal Pushing Arms
      #place(bottom + left, dx: 96pt, dy: -72pt, line(start: (0pt, 0pt), end: (44pt, 0pt), stroke: 1.8pt + black))
      #place(bottom + left, dx: 136pt, dy: -75pt, circle(radius: 3.5pt, fill: white, stroke: 1.3pt + black))

      // Red Force Arrow above arms
      #place(bottom + left, dx: 100pt, dy: -86pt, line(start: (0pt, 0pt), end: (28pt, 0pt), stroke: 2.5pt + rgb("#dc2626")))
      #place(bottom + left, dx: 128pt, dy: -91pt, polygon(fill: rgb("#dc2626"), (0pt, 0pt), (9pt, 5pt), (0pt, 10pt)))
    ]
    #v(2pt)
    #text(size: 7.8pt)[*Tip:* Add 2 sweat drops near forehead for *Frustrated* strain.]
  ],

  // POSE 2: PULLING (30-degree backward lean)
  box(width: 100%, height: 185pt, fill: white, stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 9pt)[
    #text(size: 10pt, weight: "bold", fill: rgb("#dc2626"))[2. PULLING POSE (30° Backward Lean)] \
    #text(size: 8pt, fill: rgb("#475569"))[Heels dug in forward • Torso leaned back • Ruler-straight taut rope]
    #v(4pt)
    #box(width: 100%, height: 112pt, fill: rgb("#f8fafc"), radius: 4pt)[
      // Ground line
      #place(bottom + left, dx: 12pt, dy: -18pt, line(length: 215pt, stroke: 1pt + rgb("#94a3b8")))

      // Crate on right
      #place(bottom + right, dx: -18pt, dy: -18pt, rect(width: 56pt, height: 48pt, fill: rgb("#fef3c7"), stroke: 1.4pt + black)[
        #align(center + horizon)[#text(size: 8pt, weight: "bold")[CRATE]]
      ])

      // Taut Straight Rope (Ruler-drawn!)
      #place(bottom + left, dx: 76pt, dy: -56pt, line(start: (0pt, 0pt), end: (92pt, 12pt), stroke: 1.6pt + rgb("#78350f")))

      // Red Pull Arrow along rope
      #place(bottom + left, dx: 112pt, dy: -66pt, line(start: (0pt, 0pt), end: (28pt, 3pt), stroke: 2.5pt + rgb("#dc2626")))
      #place(bottom + left, dx: 104pt, dy: -71pt, polygon(fill: rgb("#dc2626"), (9pt, 0pt), (0pt, 4pt), (8pt, 10pt)))

      // Stick-tube character leaning 30 deg backward
      // Front braced leg
      #place(bottom + left, dx: 84pt, dy: -18pt, line(start: (0pt, 0pt), end: (-22pt, -30pt), stroke: 1.8pt + black))
      // Back leg
      #place(bottom + left, dx: 44pt, dy: -18pt, line(start: (0pt, 0pt), end: (12pt, -30pt), stroke: 1.8pt + black))
      // Tilted Torso
      #place(bottom + left, dx: 48pt, dy: -46pt, rotate(-28deg, rect(width: 22pt, height: 32pt, radius: 4pt, fill: white, stroke: 1.5pt + black)))
      // Head
      #place(bottom + left, dx: 34pt, dy: -78pt, circle(radius: 11pt, fill: white, stroke: 1.5pt + black))
      // Pulling Arms
      #place(bottom + left, dx: 54pt, dy: -64pt, line(start: (0pt, 0pt), end: (26pt, 8pt), stroke: 1.8pt + black))
      #place(bottom + left, dx: 76pt, dy: -59pt, circle(radius: 3.5pt, fill: white, stroke: 1.3pt + black))
    ]
    #v(2pt)
    #text(size: 7.8pt)[*Tip:* Always draw the rope with a straightedge so tension looks tight!]
  ],

  // POSE 3: LIFTING (Bent knees + Blue gravity arrow)
  box(width: 100%, height: 185pt, fill: white, stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 9pt)[
    #text(size: 10pt, weight: "bold", fill: rgb("#2563eb"))[3. LIFTING POSE (Squat & Upward Lift)] \
    #text(size: 8pt, fill: rgb("#475569"))[Knees bent out • Hands under object • Blue gravity vs. Red lift arrows]
    #v(4pt)
    #box(width: 100%, height: 112pt, fill: rgb("#f8fafc"), radius: 4pt)[
      // Ground line
      #place(bottom + left, dx: 12pt, dy: -18pt, line(length: 215pt, stroke: 1pt + rgb("#94a3b8")))

      // Character Squatting
      // Left bent leg
      #place(bottom + left, dx: 66pt, dy: -18pt, line(start: (0pt, 0pt), end: (-10pt, -14pt), stroke: 1.8pt + black))
      #place(bottom + left, dx: 56pt, dy: -32pt, line(start: (0pt, 0pt), end: (12pt, -12pt), stroke: 1.8pt + black))
      // Right bent leg
      #place(bottom + left, dx: 94pt, dy: -18pt, line(start: (0pt, 0pt), end: (10pt, -14pt), stroke: 1.8pt + black))
      #place(bottom + left, dx: 104pt, dy: -32pt, line(start: (0pt, 0pt), end: (-12pt, -12pt), stroke: 1.8pt + black))
      // Torso
      #place(bottom + left, dx: 68pt, dy: -44pt, rect(width: 24pt, height: 30pt, radius: 4pt, fill: white, stroke: 1.5pt + black))
      // Head
      #place(bottom + left, dx: 69pt, dy: -76pt, circle(radius: 11pt, fill: white, stroke: 1.5pt + black))
      // Lifted Box held in front
      #place(bottom + left, dx: 96pt, dy: -46pt, rect(width: 44pt, height: 32pt, fill: rgb("#fef3c7"), stroke: 1.4pt + black)[
        #align(center + horizon)[#text(size: 7.5pt, weight: "bold")[LOAD]]
      ])
      // Lifting Arms
      #place(bottom + left, dx: 88pt, dy: -62pt, line(start: (0pt, 0pt), end: (16pt, 16pt), stroke: 1.8pt + black))

      // Blue Downward Gravity Arrow (W)
      #place(bottom + left, dx: 156pt, dy: -56pt, line(start: (0pt, 0pt), end: (0pt, 24pt), stroke: 2.5pt + rgb("#2563eb")))
      #place(bottom + left, dx: 151pt, dy: -26pt, polygon(fill: rgb("#2563eb"), (0pt, 0pt), (10pt, 0pt), (5pt, 9pt)))
      #place(bottom + left, dx: 164pt, dy: -44pt, text(size: 7pt, weight: "bold", fill: rgb("#2563eb"))[GRAVITY])

      // Red Upward Lift Arrow (F)
      #place(bottom + left, dx: 118pt, dy: -84pt, line(start: (0pt, 0pt), end: (0pt, -20pt), stroke: 2.5pt + rgb("#dc2626")))
      #place(bottom + left, dx: 113pt, dy: -108pt, polygon(fill: rgb("#dc2626"), (5pt, 0pt), (0pt, 9pt), (10pt, 9pt)))
    ]
    #v(2pt)
    #text(size: 7.8pt)[*Tip:* Keep blue gravity arrow the exact same length across pages.]
  ],

  // POSE 4: SLIPPING / FALLING (45-degree tilt + motion lines)
  box(width: 100%, height: 185pt, fill: white, stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 9pt)[
    #text(size: 10pt, weight: "bold", fill: rgb("#ea580c"))[4. SLIPPING POSE (Low Friction Wipeout)] \
    #text(size: 8pt, fill: rgb("#475569"))[45° backward tilt • Feet kicked in air • Straight speed lines + Starburst]
    #v(4pt)
    #box(width: 100%, height: 112pt, fill: rgb("#f8fafc"), radius: 4pt)[
      // Smooth Ice Line
      #place(bottom + left, dx: 12pt, dy: -18pt, line(length: 215pt, stroke: 1.5pt + rgb("#38bdf8")))

      // Tilted falling character (45 deg)
      #place(bottom + left, dx: 74pt, dy: -34pt, rotate(-48deg, rect(width: 22pt, height: 32pt, radius: 4pt, fill: white, stroke: 1.5pt + black)))
      #place(bottom + left, dx: 48pt, dy: -56pt, circle(radius: 11pt, fill: white, stroke: 1.5pt + black))
      // Feet kicked up into the air!
      #place(bottom + left, dx: 94pt, dy: -36pt, line(start: (0pt, 0pt), end: (26pt, -18pt), stroke: 1.8pt + black))
      #place(bottom + left, dx: 90pt, dy: -30pt, line(start: (0pt, 0pt), end: (30pt, -8pt), stroke: 1.8pt + black))
      // Flailing arms
      #place(bottom + left, dx: 68pt, dy: -52pt, line(start: (0pt, 0pt), end: (-16pt, -20pt), stroke: 1.8pt + black))
#place(bottom + left, dx: 78pt, dy: -58pt, line(start: (0pt, 0pt), end: (12pt, -24pt), stroke: 1.8pt + black))
// Ruler-drawn horizontal speed lines behind character
#place(bottom + left, dx: 132pt, dy: -54pt, line(length: 42pt, stroke: 1.2pt + rgb("#64748b")))
#place(bottom + left, dx: 138pt, dy: -46pt, line(length: 52pt, stroke: 1.2pt + rgb("#64748b")))
#place(bottom + left, dx: 130pt, dy: -38pt, line(length: 36pt, stroke: 1.2pt + rgb("#64748b")))
// Small Impact Starburst near ice
#place(bottom + left, dx: 108pt, dy: -22pt, text(size: 11pt, weight: "bold", fill: rgb("#ea580c"))[WHOOSH!])
]
#v(2pt)
#text(size: 7.8pt)[Tip: Pair with Surprised face (wide dots + open O mouth).]
]
)
#v(8pt)
// --- BOTTOM SECTION: 4 BLANK WARM-UP SKETCH BOXES ---
#box(width: 100%, fill: rgb("#fdfcf8"), stroke: 1pt + rgb("#cbd5e1"), radius: 6pt, inset: 8pt)[
#text(size: 9.5pt, weight: "bold", fill: rgb("#0f172a"))[YOUR 60-SECOND WARM-UP BOXES (Sketch Jimmie, Gerry, or an animal in each pose before drawing page art)]
#v(4pt)
#grid(
columns: (1fr, 1fr, 1fr, 1fr),
gutter: 8pt,
box(width: 100%, height: 115pt, fill: white, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt, inset: 5pt)[
#text(size: 7.5pt, weight: "bold", fill: rgb("#64748b"))[WARM-UP 1: PUSH]
],
box(width: 100%, height: 115pt, fill: white, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt, inset: 5pt)[
#text(size: 7.5pt, weight: "bold", fill: rgb("#64748b"))[WARM-UP 2: PULL]
],
box(width: 100%, height: 115pt, fill: white, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt, inset: 5pt)[
#text(size: 7.5pt, weight: "bold", fill: rgb("#64748b"))[WARM-UP 3: LIFT]
],
box(width: 100%, height: 115pt, fill: white, stroke: (paint: rgb("#94a3b8"), dash: "dashed"), radius: 4pt, inset: 5pt)[
#text(size: 7.5pt, weight: "bold", fill: rgb("#64748b"))[WARM-UP 4: SLIP]
],
)
]