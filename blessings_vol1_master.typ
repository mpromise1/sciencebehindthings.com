// ============================================================================
// GOD'S BLESSINGS IN 7 STAGES — VOLUME 1: THE INVITATION (32 PAGES)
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

// Warm, gentle storybook typography (Georgia / Palatino / Baskerville)
#set text(font: ("Georgia", "Palatino", "Times New Roman"), size: 16pt, fill: rgb("#2c2520"))
#set par(leading: 0.9em, justify: false)

// --- GUIDE PLACEHOLDERS (Active whenever img-path is `none`) ---
#let placeholder-single(is-right-page, label) = {
  let trim-dx = if is-right-page { 0in } else { 0.125in }
  let safe-dx = if is-right-page { 0.75in } else { 0.625in }

  box(width: 8.625in, height: 8.75in, fill: rgb("#fdf8f2"))[
    #place(
      top + left,
      dx: if is-right-page { 0in } else { 8.625in - 0.75in },
      rect(width: 0.75in, height: 8.75in, fill: rgb("#efe6d8"))
    )
    #place(
      top + left,
      dx: trim-dx,
      dy: 0.125in,
      rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed"))
    )
    #place(
      top + left,
      dx: safe-dx,
      dy: 0.625in,
      rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted"))
    )
    #place(center + horizon)[
      #align(center)[
        #text(size: 11pt, weight: "bold", fill: rgb("#786858"))[#label] \
        #v(4pt)
        #text(size: 8.5pt, fill: rgb("#dc2626"))[Red Dashed = 8.5" × 8.5" Trim] #text(size: 8.5pt, fill: rgb("#786858"))[ • ]
        #text(size: 8.5pt, fill: rgb("#16a34a"))[Green Dotted = Safe Text/Face Zone]
      ]
    ]
  ]
}

#let placeholder-spread(label) = {
  box(width: 17.25in, height: 8.75in, fill: rgb("#fdf8f2"))[
    #place(top + left, dx: 8.625in - 0.75in, rect(width: 1.5in, height: 8.75in, fill: rgb("#efe6d8")))
    #place(top + left, dx: 8.625in, line(start: (0pt, 0pt), end: (0pt, 8.75in), stroke: 1.2pt + rgb("#c4b5a2")))
    #place(top + left, dx: 0.125in, dy: 0.125in, rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))
    #place(top + left, dx: 8.625in, dy: 0.125in, rect(width: 8.5in, height: 8.5in, stroke: (paint: rgb("#dc2626"), thickness: 1pt, dash: "dashed")))
    #place(top + left, dx: 0.625in, dy: 0.625in, rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted")))
    #place(top + left, dx: 8.625in + 0.75in, dy: 0.625in, rect(width: 7.25in, height: 7.5in, stroke: (paint: rgb("#16a34a"), thickness: 0.9pt, dash: "dotted")))

    #place(top + left, dx: 0.625in, dy: 3.8in, box(width: 7.25in)[
      #align(center)[#text(size: 11pt, weight: "bold", fill: rgb("#786858"))[#label (LEFT PAGE)]]
    ])
    #place(top + left, dx: 8.625in + 0.75in, dy: 3.8in, box(width: 7.25in)[
      #align(center)[#text(size: 11pt, weight: "bold", fill: rgb("#786858"))[#label (RIGHT PAGE)]]
    ])
  ]
}

// --- SOFT PARCHMENT STORY BOX HELPER ---
#let blessing-box(body) = {
  block(
    fill: rgb("#fffdf9").transparentize(8%),
    stroke: 0.75pt + rgb("#d6c7b2"),
    inset: 16pt,
    radius: 10pt,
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

// --- PAGE 32: PARENT BLESSING & KEEPSAKE DEDICATION PAGE ---
#let parent-blessing-page() = {
  box(
    width: 100%,
    height: 100%,
    fill: rgb("#fffdf9"),
    stroke: 1.5pt + rgb("#b08d57"),
    radius: 10pt,
    inset: 18pt,
  )[
    #align(center)[
      #text(size: 10pt, weight: "bold", fill: rgb("#8c6d3f"), tracking: 1pt)[GOD’S BLESSINGS IN 7 STAGES • STAGE 1]
      #v(4pt)
      #text(size: 16pt, weight: "bold", fill: rgb("#2c2520"))[A Parent’s Bedtime Blessing Over You]
      #v(4pt)
      #line(length: 60%, stroke: 0.8pt + rgb("#d6c7b2"))
    ]

    #v(10pt)

    #box(width: 100%, fill: rgb("#faf5ec"), stroke: 0.8pt + rgb("#e6d8c3"), radius: 8pt, inset: 14pt)[
      #text(size: 11pt, style: "italic")[
        "Before you were formed in the womb, the Lord knew your name and numbered your days. We bless your spirit to know that you were wanted, invited, and joyfully welcomed into this family. May you always walk in the truth that you are fearfully and wonderfully made by your Heavenly Father, chosen for a good purpose, and deeply loved—today and always. Amen."
      ]
    ]

    #v(12pt)

    // Keepsake Family Record Box
    #box(width: 100%, fill: white, stroke: 1pt + rgb("#d6c7b2"), radius: 8pt, inset: 12pt)[
      #text(size: 10.5pt, weight: "bold", fill: rgb("#8c6d3f"))[OUR FAMILY KEEPSAKE RECORD]
      #v(8pt)
      #text(size: 10.5pt)[
        *Child’s Full Name:* \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ \
        #v(6pt)
        *Meaning of Your Name:* \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ \
        #v(6pt)
        *Date We First Welcomed You:* \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_ \
        #v(6pt)
        *Our Family Scripture Verse for You:* \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_
      ]
    ]

    #v(1fr)

    #align(center)[
      #text(size: 9pt, fill: rgb("#6b5c4c"))[
        *"For You formed my inward parts; You covered me in my mother’s womb. I will praise You, for I am fearfully and wonderfully made."* — Psalm 139:13–14 (NKJV)
      ]
    ]
  ]
}

// ============================================================================
// COMPLETE 32-PAGE MANUSCRIPT & LAYOUT (PAGES 1–32)
// ============================================================================

// PAGE 1 (Single — Title & Opening)
#bleed-page(none)[
  #blessing-box[
    #align(center)[
      #text(size: 11pt, weight: "bold", fill: rgb("#8c6d3f"))[GOD’S BLESSINGS IN 7 STAGES • VOLUME 1] \
      #v(4pt)
      #text(size: 20pt, weight: "bold")[THE INVITATION]
    ]
  ]
  #v(1fr)
  #blessing-box[
    Before the stars began to shine, \
    Before the sun gave light, \
    God dreamed of you and wrote your name \
    In Heaven’s book so bright.
  ]
]

// PAGES 2–3 (Two-Page Spread — Known Before Time)
#bleed-spread(
  none,
  "SPREAD PAGES 2–3 (Starry Sky & Creation)",
  [
    #v(0.3in)
    #blessing-box[
      He shaped the mountains tall and strong, \
      He painted oceans blue,
    ]
  ],
  [
    #v(1fr)
    #blessing-box[
      And then He smiled and whispered soft, \
      *"Now it is time for you."*
    ]
  ]
)

// PAGE 4 (Single — The Invitation Sent)
#bleed-page(none)[
  #v(1fr)
  #blessing-box[
    You did not come by accident, \
    Nor wander here by chance; \
    Heaven sent an invitation \
    To join life’s wondrous dance.
  ]
]

// PAGE 5 (Single — Parents Praying)
#bleed-page(none)[
  #v(0.25in)
  #blessing-box[
    Your mother and your father prayed \
    And asked the Lord above \
    To send a precious little life \
    To fill their home with love.
  ]
]

// PAGES 6–7 (Two-Page Spread — Knitted in the Womb)
#bleed-spread(
  none,
  "SPREAD PAGES 6–7 (Warm Light & Tiny Seed Awakening)",
  [
    #v(0.25in)
    #blessing-box[
      Inside the quiet, cozy dark, \
      Where only God could see,
    ]
  ],
  [
    #v(1fr)
    #blessing-box[
      His gentle hands began to knit \
      The person you would be.
    ]
  ]
)

// PAGE 8 (Single — Fearfully & Wonderfully Made)
#bleed-page(none)[
  #v(1fr)
  #blessing-box[
    Ten tiny fingers, ten small toes, \
    A heartbeat strong and true— \
    Each eyelash and each gentle breath \
    Was crafted just for you.
  ]
]

// PAGE 9 (Single — Psalm 139 Anchor)
#bleed-page(none)[
  #v(0.25in)
  #blessing-box[
    *"Fearfully and wonderfully made,"* \
    Is what God’s Word declares; \
    He guarded every growing day \
    And answered all our prayers.
  ]
]

// PAGES 10–11 (Two-Page Spread — Hearing Voices Outside)
#bleed-spread(
  none,
  "SPREAD PAGES 10–11 (Parents Singing & Reading by Lamplight)",
  [
    #v(0.25in)
    #blessing-box[
      You listened to our voices sing \
      Sweet lullabies at night,
    ]
  ],
  [
    #v(1fr)
    #blessing-box[
      And kicked a joyful little dance \
      Before you saw the light.
    ]
  ]
)

// PAGE 12 (Single — Blessing of Identity)
#bleed-page(none)[
  #v(1fr)
  #blessing-box[
    We spoke a blessing over you \
    While you were small and near: \
    *"Little one, you are beloved, \
    And you are wanted here."*
  ]
]

// PAGES 13–14 (Two-Page Spread — Nature Mirroring Waiting)
#bleed-spread(
  none,
  "SPREAD PAGES 13–14 (Birds Building a Nest in Spring)",
  [
    #v(0.25in)
#blessing-box[
Just as the robin weaves her nest 
With twigs and softest down,
]
],
[
#v(1fr)
#blessing-box[
We readied every corner bright 
For when you came to town.
]
]
)
// PAGE 15 (Single — Preparing the Nursery)
#bleed-page(none)[
#v(0.25in)
#blessing-box[
A folded blanket, soft and warm, 
A cradle by the wall— 
Every ribbon, every book 
Was waiting for your call.
]
]
// PAGES 16–17 (Two-Page Spread — Midpoint: God's Good Purpose)
#bleed-spread(
none,
"SPREAD PAGES 16–17 (Golden Dawn Breaking Over Hills)",
[
#v(1fr)
#blessing-box[
God placed a spark inside your soul, 
A gift for you to share,
]
],
[
#v(1fr)
#blessing-box[
A special path that only you 
Could walk with Him in prayer.
]
]
)
// PAGE 18 (Single — Blessing of Peace)
#bleed-page(none)[
#v(0.25in)
#blessing-box[
May peace surround your resting head, 
May grace guard every day; 
You belong to Jesus Christ, 
Who guides your steps alway.
]
]
// PAGE 19 (Single — Chosen & Cherished)
#bleed-page(none)[
#v(1fr)
#blessing-box[
Never doubt your worth, sweet child, 
Or wonder why you came— 
The King of Heaven called you forth 
And knows you by your name.
]
]
// PAGES 20–21 (Two-Page Spread — Family Joy)
#bleed-spread(
none,
"SPREAD PAGES 20–21 (Parents Holding Hands Under Evening Stars)",
[
#v(0.25in)
#blessing-box[
We counted down the waiting weeks 
With joy we could not hide,
]
],
[
#v(1fr)
#blessing-box[
Eager for the happy day 
You rested by our side.
]
]
)
// PAGE 22 (Single — Strength & Courage)
#bleed-page(none)[
#v(0.25in)
#blessing-box[
We bless your spirit to be strong, 
Your heart to overflow 
With kindness, wisdom, faith, and hope 
Wherever you may go.
]
]
// PAGE 23 (Single — Angels Watching)
#bleed-page(none)[
#v(1fr)
#blessing-box[
God’s angels camped around your bed 
Before you drew a breath, 
Whispering His promises 
Of life that conquers death.
]
]
// PAGES 24–25 (Two-Page Spread — Almost Time)
#bleed-spread(
none,
"SPREAD PAGES 24–25 (Morning Light Streaming Through Nursery Window)",
[
#v(0.25in)
#blessing-box[
And when the morning finally dawned 
For us to meet your face,
]
],
[
#v(1fr)
#blessing-box[
All Heaven seemed to celebrate 
God’s gift of boundless grace.
]
]
)
// PAGE 26 (Single — First Breath)
#bleed-page(none)[
#v(1fr)
#blessing-box[
You answered God’s sweet invitation 
With your very first small cry— 
And our hearts knew forevermore 
How deeply we were blessed.
]
]
// PAGES 27–28 (Two-Page Spread — Embraced by Family)
#bleed-spread(
none,
"SPREAD PAGES 27–28 (Parents Cradling Newborn in Warm Golden Glow)",
[
#v(0.25in)
#blessing-box[
Wrapped inside our loving arms, 
Safe from every harm,
]
],
[
#v(1fr)
#blessing-box[
You settled on our beating hearts, 
So peaceful, snug, and warm.
]
]
)
// PAGE 29 (Single — Bedtime Closing)
#bleed-page(none)[
#v(0.25in)
#blessing-box[
So close your sleepy eyes tonight 
And let this truth ring clear: 
God invited you to life, 
And we are glad you’re here.
]
]
// PAGES 30–31 (Two-Page Spread — Final Blessing)
#bleed-spread(
none,
"SPREAD PAGES 30–31 (Starry Night Over Peaceful Home)",
[
#v(1fr)
#blessing-box[
You are chosen, you are cherished, 
You are loved beyond all measure—
]
],
[
#v(1fr)
#blessing-box[
Our answer to a thousand prayers, 
Our precious Heavenly treasure.
]
]
)
// PAGE 32 (Left-Hand Closing Page — Parent Blessing & Keepsake Record)
#parent-blessing-page()