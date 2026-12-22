// template.typ — Master Styling for AP Physics C: Mechanics Mastery Vault

#let unit-doc(
  unit-num: "01",
  title: "Unit Title",
  subtitle: "Unit Subtitle",
  body
) = {
  set page(
    paper: "us-letter",
    margin: (top: 0.85in, bottom: 0.85in, left: 0.85in, right: 0.85in),
    header: context {
      if counter(page).get().first() > 1 [
        #set text(size: 8.5pt, fill: luma(110))
        *AP Physics C: Mechanics Mastery Vault* #h(1fr) Unit #unit-num: #title
        #v(-6pt)
        #line(length: 100%, stroke: 0.5pt + luma(200))
      ]
    },
    footer: context {
      set text(size: 8.5pt, fill: luma(110))
      line(length: 100%, stroke: 0.5pt + luma(200))
      v(-4pt)
      [SI Metric Standard Edition #h(1fr) Page #counter(page).display("1 of 1", both: true)]
    }
  )

  set text(font: "New Computer Modern", size: 10.5pt, fill: rgb("#1a1a1a"))
  set par(justify: true, leading: 0.65em)
  set heading(numbering: "1.1")

  block(
    width: 100%,
    fill: rgb("#0f172a"),
    inset: 16pt,
    radius: 5pt,
  )[
    #text(fill: rgb("#93c5fd"), size: 9pt, weight: "bold", tracking: 1pt)[AP PHYSICS C: MECHANICS — CORE CURRICULUM]
    #v(2pt)
    #text(fill: white, size: 20pt, weight: "bold")[Unit #unit-num: #title]
    #v(2pt)
    #text(fill: rgb("#cbd5e1"), size: 10pt)[#subtitle]
  ]

  v(8pt)
  body
}

#let formula-box(title, body) = {
  block(
    width: 100%,
    fill: rgb("#f4f7fa"),
    stroke: (left: 3pt + rgb("#1d4ed8"), top: 0.5pt + rgb("#cbd5e1"), right: 0.5pt + rgb("#cbd5e1"), bottom: 0.5pt + rgb("#cbd5e1")),
    inset: 10pt,
    radius: (right: 4pt),
    breakable: false,
  )[
    #text(weight: "bold", size: 9.5pt, fill: rgb("#1e3a8a"))[#title]
    #v(2pt)
    #body
  ]
}

#let side-note(title, body) = {
  block(
    width: 100%,
    fill: rgb("#fefce8"),
    stroke: (left: 3pt + rgb("#ca8a04"), top: 0.5pt + rgb("#fef08a"), right: 0.5pt + rgb("#fef08a"), bottom: 0.5pt + rgb("#fef08a")),
    inset: 9pt,
    radius: (right: 4pt),
    breakable: false,
  )[
    #text(weight: "bold", size: 9pt, fill: rgb("#854d0e"))[#title]
    #v(2pt)
    #text(size: 9.5pt)[#body]
  ]
}

#let ap-tip(body) = {
  block(
    width: 100%,
    fill: rgb("#f0fdf4"),
    stroke: 0.75pt + rgb("#16a34a"),
    inset: 9pt,
    radius: 4pt,
    breakable: false,
  )[
    #text(weight: "bold", size: 9.5pt, fill: rgb("#15803d"))[AP Exam Strategy: ]
    #text(size: 9.5pt)[#body]
  ]
}
