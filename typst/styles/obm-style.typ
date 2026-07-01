#let obm-book(body) = {
  set document(
    title: "Order Before Meaning",
    author: "Karl Schultze",
  )

  set page(
    width: 6in,
    height: 9in,
    margin: (x: 0.75in, y: 0.82in),
    header: [
      #set text(size: 8pt, fill: rgb("#8b8173"))
      #align(center)[Order Before Meaning]
    ],
    footer: [
      #set text(size: 8pt, fill: rgb("#8b8173"))
      #align(center)[#context counter(page).display()]    ],
  )

  set text(
    font: "Times New Roman",
    size: 11pt,
    fill: rgb("#1f2933"),
  )

  set par(
    first-line-indent: 1.15em,
    leading: 0.62em,
    justify: true,
  )

  show heading.where(level: 1): it => [
    #pagebreak()
    #v(0.35in)
    #align(center)[#text(size: 22pt, weight: "bold")[#it.body]]
    #v(0.25in)
  ]

  body
}

#let obm-title-page() = [
  #align(center)[
    #v(0.7in)
    #text(size: 11pt, fill: rgb("#8b8173"))[BOOK ONE]
    #v(0.3in)
    #text(size: 34pt, weight: "bold")[Order Before Meaning]
    #v(0.14in)
    #text(size: 14pt, fill: rgb("#5c5348"))[Reader Circle Edition]
    #v(0.55in)
    #box(
      width: 4.55in,
      height: 3.1in,
      stroke: (paint: rgb("#d7c9b1"), thickness: 0.7pt),
      radius: 10pt,
      inset: 16pt,
    )[
      #align(center + horizon)[
        #text(size: 20pt, fill: rgb("#c8b690"))[Reader Draft Watermark Placeholder]
        #v(0.2in)
        #text(size: 54pt, fill: rgb("#ded4c2"))[â—‹ â–¡ â–³ âœ¶]
      ]
    ]
    #v(0.45in)
    #text(size: 14pt)[Karl Schultze]
    #v(0.45in)
    #text(size: 9pt, fill: rgb("#8b8173"))[English Â· Draft 1.0 Â· M1]
  ]
]

#let obm-preface(body) = [
  #pagebreak()
  #align(center)[
    #v(0.45in)
    #text(size: 24pt, weight: "bold")[Preface]
  ]
  #v(0.35in)
  #body
]

#let obm-contents() = [
  #pagebreak()
  #align(center)[
    #v(0.35in)
    #text(size: 24pt, weight: "bold")[Contents]
  ]
  #v(0.45in)

  #set par(first-line-indent: 0pt, leading: 0.8em)

  Chapter One â€” Noticing Difference

  Chapter Two â€” The Same Things, A Different Story

  Chapter Three â€” Stepping Back

  Chapter Four â€” Following the Rules

  Chapter Five â€” Turning Things Around

  Chapter Six â€” Coming Home Again

  Chapter Seven â€” What Never Changes?

  Chapter Eight â€” Seeing the Whole Picture
]

#let obm-chapter-opener(chapter, title, subtitle, icon) = [
  #pagebreak()
  #align(center)[
    #v(0.44in)
    #text(size: 9pt, fill: rgb("#8b8173"))[#chapter]
    #v(0.18in)
    #text(size: 24pt, weight: "bold")[#title]
    #v(0.18in)
    #line(length: 1.1in, stroke: (paint: rgb("#b69b5e"), thickness: 0.8pt))
    #v(0.45in)
    #box(
      width: 4.55in,
      height: 3.45in,
      stroke: (paint: rgb("#d7c9b1"), thickness: 0.65pt),
      radius: 10pt,
      inset: 18pt,
    )[
      #align(center + horizon)[
        #text(size: 24pt, fill: rgb("#d8cdbb"))[#icon]
      ]
    ]
    #v(0.45in)
    #text(size: 11pt, style: "italic", fill: rgb("#5c5348"))[#subtitle]
  ]
  #pagebreak()
]

