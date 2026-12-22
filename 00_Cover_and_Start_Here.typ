#set page(paper: "us-letter", margin: (x: 0.75in, y: 0.75in), numbering: none)
#set text(font: "New Computer Modern", size: 10.5pt)
#set par(justify: true, leading: 0.65em)

// ==========================================
// PAGE 1: FLAGSHIP COVER PAGE
// ==========================================
#v(0.6in)
#align(center)[
  #text(size: 11pt, weight: "bold", tracking: 2pt, fill: rgb("#1b365d"))[
    PROMISE MEDIA AND EDUCATION, LLC
  ]
  #v(14pt)
  #line(length: 40%, stroke: 1.5pt + rgb("#1b365d"))
  #v(24pt)

  #text(size: 28pt, weight: "bold", fill: rgb("#1b365d"))[
    AP Physics C: Mechanics
  ]
  #v(6pt)
  #text(size: 20pt, weight: "bold", fill: rgb("#2c5282"))[
    The Complete Calculus-Based Super Vault
  ]
  #v(18pt)
  #text(size: 12pt, style: "italic", fill: rgb("#444444"))[
    Units 1–7 Mastery Guides, 21-Problem FRQ Bank & Official-Style Scoring Rubrics
  ]
]

#v(0.7in)

#align(center)[
  #block(
    width: 85%,
    fill: rgb("#f4f6f9"),
    stroke: 1pt + rgb("#1b365d"),
    inset: 20pt,
    radius: 4pt,
    align(left)[
      #text(size: 11.5pt, weight: "bold", fill: rgb("#1b365d"))[What Is Inside Your Super Vault:]
      #v(8pt)
      - *Complete Units 1–7 Study Guides:* First-principles calculus derivations covering Kinematics, Newton's Laws, Work-Energy, Momentum, Rotation, Oscillations, and Gravitation.
      - *21-Problem FRQ Mastery Bank (315 Points):* Three rigorous, exam-level Free-Response Questions per unit featuring differential equations, vector calculus, and experimental linearization.
      - *Line-by-Line Grading Rubrics:* Point-by-point solutions showing exactly how AP readers award credit for setup, integration limits, and physical justification.
      - *SI Metric Standard:* Built strictly in SI units for seamless alignment with College Board exam conventions.
    ]
  )
]

#v(1fr)

#align(center)[
  #line(length: 100%, stroke: 0.75pt + rgb("#cccccc"))
  #v(8pt)
  #text(size: 10pt, weight: "bold", fill: rgb("#1b365d"))[ScienceBehindThings.com] \
  #v(2pt)
  #text(size: 9pt, fill: rgb("#666666"))[
    © 2026 Promise Media and Education, LLC. Licensed for individual student use only.
  ]
]

#pagebreak()

// ==========================================
// PAGE 2: START HERE & STUDY ROADMAP
// ==========================================
#align(center)[
  #text(size: 18pt, weight: "bold", fill: rgb("#1b365d"))[Start Here: How to Use Your Super Vault] \
  #v(4pt)
  #text(size: 10.5pt, fill: rgb("#555555"))[Your Step-by-Step Protocol for Calculus-Based Mechanics Mastery]
]
#line(length: 100%, stroke: 1pt + rgb("#1b365d"))
#v(10pt)

=== 1. How This Vault Is Organized
Use the clickable *Table of Contents (Bookmarks)* in your PDF viewer's left sidebar to jump directly to any unit guide or Free-Response problem set. Each unit pairs conceptual derivations with three 15-point FRQs designed to mirror the mathematical rigor of the AP Physics C: Mechanics exam.

#v(6pt)
=== 2. The Three-Pass FRQ Training Method
Do not read the scoring rubrics passively. To build genuine exam fluency, work every FRQ in three passes:
1. *Timed Cold Attempt (15 Minutes):* Set a timer for 15 minutes per problem. Write out every step, free-body diagram, and integral limit on blank paper without looking at the rubric.
2. *Rubric Audit:* Grade your own work strictly using the point-by-point table below each problem. Circle every step where you dropped a minus sign, skipped a justification, or missed an integration limit.
3. *48-Hour Re-Derivation:* Two days later, re-solve any problem where you scored fewer than 12 out of 15 points from scratch until the calculus setup feels automatic.

#v(6pt)
=== 3. Recommended 8-Week Mastery Schedule
#table(
  columns: (auto, 1.3fr, 1.5fr),
  inset: 7pt,
  stroke: 0.5pt + rgb("#cccccc"),
  fill: (col, row) => if row == 0 { rgb("#1b365d") } else if calc.odd(row) { rgb("#f9fbfd") } else { white },
  text(fill: white, weight: "bold")[Week],
  text(fill: white, weight: "bold")[Study Guide Focus],
  text(fill: white, weight: "bold")[FRQ Mastery Bank Assignment],
  [*Week 1*], [Unit 1: Kinematics & Differential Equations], [Complete & self-grade Problems 1.1, 1.2, 1.3],
  [*Week 2*], [Unit 2: Newton's Laws & Circular Motion], [Complete & self-grade Problems 2.1, 2.2, 2.3],
  [*Week 3*], [Unit 3: Work, Energy & Potential Curves], [Complete & self-grade Problems 3.1, 3.2, 3.3],
  [*Week 4*], [Unit 4: Linear Momentum & Center of Mass], [Complete & self-grade Problems 4.1, 4.2, 4.3],
  [*Week 5*], [Unit 5: Torque & Rotational Dynamics], [Complete & self-grade Problems 5.1, 5.2, 5.3],
  [*Week 6*], [Unit 6: Oscillations & Physical Pendulums], [Complete & self-grade Problems 6.1, 6.2, 6.3],
  [*Week 7*], [Unit 7: Gravitation & Orbital Mechanics], [Complete & self-grade Problems 7.1, 7.2, 7.3],
  [*Week 8*], [Full Cumulative Review & Weakest Units], [Re-solve all FRQs scored under 12/15 points]
)

#v(10pt)
#block(
  width: 100%,
  fill: rgb("#f4f6f9"),
  stroke: (left: 3pt + rgb("#1b365d")),
  inset: 10pt,
  radius: 3pt,
  [
    *Video Walkthrough Companion:* Need to see these derivations worked step by step? Access your private vault video walkthrough playlist at #link("https://sciencebehindthings.com")[*sciencebehindthings.com*] _(update this link once your unlisted playlist is live)_.
  ]
)