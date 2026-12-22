// ============================================================================
// FREE WEBSITE LEAD MAGNET: 7-STAGE BEDTIME BLESSING CARDS & NKJV BOOKMARKS
// Standard US Letter (8.5" x 11") — Print on Cardstock & Cut Along Dashed Lines
// ============================================================================

#set page(
  paper: "us-letter",
  margin: 0.4in,
  numbering: none,
)

#set text(font: ("Georgia", "Palatino", "Times New Roman"), size: 9pt, fill: rgb("#2c2520"))

// --- HEADER BANNER ---
#box(width: 100%, fill: rgb("#2c2520"), radius: 8pt, inset: (x: 16pt, y: 9pt))[
  #align(center)[
    #text(fill: rgb("#e6c896"), size: 8pt, weight: "bold", tracking: 1pt)[GOD’S BLESSINGS IN 7 STAGES • FREE FAMILY PRINTABLE] \
    #v(2pt)
    #text(fill: white, size: 14.5pt, weight: "bold")[BEDTIME BLESSING CARDS & SCRIPTURE BOOKMARKS] \
    #text(fill: rgb("#d6c7b2"), size: 8.5pt)[Print on heavy paper, cut along the dashed lines, and speak life over your child each night]
  ]
]

#v(7pt)

// --- HELPER FOR EACH STAGE BLESSING CARD ---
#let stage-card(stage-num, stage-title, prayer-text, ref-text) = {
  box(
    width: 100%,
    height: 112pt,
    fill: rgb("#fffdf9"),
    stroke: (paint: rgb("#b08d57"), thickness: 0.9pt, dash: "dashed"),
    radius: 6pt,
    inset: 8pt,
  )[
    #text(size: 7.2pt, weight: "bold", fill: rgb("#8c6d3f"), tracking: 0.5pt)[STAGE #stage-num] \
    #text(size: 9.5pt, weight: "bold", fill: rgb("#2c2520"))[#stage-title] \
    #v(3pt)
    #text(size: 8pt, style: "italic", fill: rgb("#3f362f"))["#prayer-text"]
    #place(bottom + left)[
      #text(size: 7pt, weight: "bold", fill: rgb("#8c6d3f"))[#ref-text]
    ]
  ]
}

// --- 2-COLUMN × 4-ROW GRID (7 STAGE CARDS + 1 FAMILY PRAYER PROMPT CARD) ---
#grid(
  columns: (1fr, 1fr),
  gutter: 6pt,

  // Stage 1: Conception & Womb
  stage-card(
    "1 • CONCEPTION & WOMB",
    "The Invitation",
    "Lord, thank You for inviting this child into life. We bless their spirit to know they were wanted, planned, and knitted together by Your hands.",
    "Psalm 139:13–14 (NKJV)"
  ),

  // Stage 2: Birth & Infancy
  stage-card(
    "2 • BIRTH & INFANCY",
    "The Grand Welcome",
    "Heavenly Father, we welcome our little one with joy. May they always feel safe, cherished, and deeply at home in Your love and in our family.",
    "Psalm 127:3 (NKJV)"
  ),

  // Stage 3: Early Childhood
  stage-card(
    "3 • EARLY CHILDHOOD",
    "Exploring with Wonder",
    "Lord, bless our child’s curiosity, voice, and growing mind. As they discover Your creation, let them walk in peace and childlike faith.",
    "Matthew 19:14 (NKJV)"
  ),

  // Stage 4: Puberty & Youth
  stage-card(
    "4 • PUBERTY & YOUTH",
    "Strong & Rooted",
    "Father, as our child grows into a young man or woman, anchor their identity in Christ. Give them courage, wisdom, and pure hearts.",
    "1 Timothy 4:12 (NKJV)"
  ),

  // Stage 5: Marriage & Covenant
  stage-card(
    "5 • MARRIAGE & COVENANT",
    "Two Walking as One",
    "Lord, prepare our child’s future path. If You call them to marriage, guide them to a faithful covenant partner who loves You above all.",
    "Ecclesiastes 4:9–12 (NKJV)"
  ),

  // Stage 6: Parenthood & Legacy
  stage-card(
    "6 • PARENTHOOD & LEGACY",
    "Passing the Torch",
    "Father, bless our child to one day raise the next generation with patience, grace, and steadfast truth, leaving a godly legacy.",
    "Proverbs 22:6 (NKJV)"
  ),

  // Stage 7: Old Age & Finish Line
  stage-card(
    "7 • OLD AGE & FINISH LINE",
    "Well Done, Good Servant",
    "Lord, bless our child with long life, enduring joy, and wisdom to share with their grandchildren until they hear You say, ‘Well done.’",
    "Psalm 92:13–14 (NKJV)"
  ),

  // Card 8: How to Use Card
  box(
    width: 100%,
    height: 112pt,
    fill: rgb("#faf5ec"),
    stroke: (paint: rgb("#8c6d3f"), thickness: 0.9pt, dash: "dashed"),
    radius: 6pt,
    inset: 8pt,
  )[
    #text(size: 7.2pt, weight: "bold", fill: rgb("#8c6d3f"), tracking: 0.5pt)[BEDTIME RHYTHM TIP] \
    #text(size: 9.5pt, weight: "bold", fill: rgb("#2c2520"))[How to Speak a Blessing] \
    #v(3pt)
    #text(size: 8pt, fill: rgb("#3f362f"))[
      1. Place a gentle hand on your child’s head or shoulder at bedtime. \
      2. Speak their full name aloud with warmth. \
      3. Read one card slowly so God’s truth settles into their heart before sleep.
    ]
  ]
)

#v(7pt)

// --- BOTTOM SECTION: 2 CUT-OUT NKJV SCRIPTURE BOOKMARKS ---
#text(size: 8.5pt, weight: "bold", fill: rgb("#8c6d3f"))[BONUS CUT-OUT KEEPSAKE BOOKMARKS (Cut along dashed lines)]
#v(3pt)

#grid(
  columns: (1fr, 1fr),
  gutter: 8pt,

  // Bookmark 1: Psalm 139:14 (NKJV)
  box(
    width: 100%,
    height: 118pt,
    fill: rgb("#fffdf9"),
    stroke: (paint: rgb("#b08d57"), thickness: 1pt, dash: "dashed"),
    radius: 6pt,
    inset: 10pt,
  )[
    #align(center)[
      #text(size: 7pt, weight: "bold", fill: rgb("#8c6d3f"), tracking: 0.8pt)[STAGE 1 • IDENTITY BOOKMARK] \
      #v(4pt)
      #text(size: 9pt, style: "italic")[
        "I will praise You, for I am fearfully and wonderfully made; marvelous are Your works, and that my soul knows very well."
      ] \
      #v(4pt)
      #text(size: 8pt, weight: "bold", fill: rgb("#2c2520"))[— Psalm 139:14 (NKJV)]
    ]
    #place(bottom + center)[
      #text(size: 6.8pt, fill: rgb("#8c6d3f"))[SevenStagesBlessing.com • PromiseKidsBooks.com]
    ]
  ],

  // Bookmark 2: Numbers 6:24-26 (NKJV)
  box(
    width: 100%,
    height: 118pt,
    fill: rgb("#fffdf9"),
    stroke: (paint: rgb("#b08d57"), thickness: 1pt, dash: "dashed"),
    radius: 6pt,
    inset: 10pt,
  )[
    #align(center)[
      #text(size: 7pt, weight: "bold", fill: rgb("#8c6d3f"), tracking: 0.8pt)[THE PRIESTLY BLESSING BOOKMARK] \
      #v(4pt)
      #text(size: 8.8pt, style: "italic")[
        "The LORD bless you and keep you; the LORD make His face shine upon you, and be gracious to you; the LORD lift up His countenance upon you, and give you peace."
      ] \
      #v(3pt)
      #text(size: 8pt, weight: "bold", fill: rgb("#2c2520"))[— Numbers 6:24–26 (NKJV)]
    ]
    #place(bottom + center)[
      #text(size: 6.8pt, fill: rgb("#8c6d3f"))[SevenStagesBlessing.com • PromiseKidsBooks.com]
    ]
  ]
)
