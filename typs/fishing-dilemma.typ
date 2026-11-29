#set page(width: 160mm, height: auto, margin: 9mm, fill: black)
#set text(font: "Libertinus Serif", size: 11pt, fill: white)
#set par(leading: 0.6em)

#let muted = white
#let payoff(a, b, label, color: white) = [
  #text(size: 23pt, weight: "bold", fill: color)[#a, #b]
  #v(4pt)
  #text(size: 10pt)[#label]
]

#align(center)[
  #text(size: 10pt, fill: muted)[Individual incentives, shared consequences]
  #v(14pt)

  #table(
    columns: (31mm, 1fr, 1fr),
    align: center + horizon,
    inset: 10pt,
    stroke: 0.5pt + rgb("777777"),
    table.cell(stroke: none)[],
    table.cell(colspan: 2, stroke: none)[#text(weight: "bold")[Fisher B]],
    [#text(weight: "bold")[Fisher A]],
    [*Cooperate* #linebreak() #text(size: 9pt, fill: muted)[Respect the quota]],
    [*Defect* #linebreak() #text(size: 9pt, fill: muted)[Exceed the quota]],
    [*Cooperate* #linebreak() #text(size: 9pt, fill: muted)[Respect the quota]],
    table.cell(fill: rgb("153D2C"))[
      #payoff(3, 3, [Both respect quota; #linebreak() fish population stable])
    ],
    payoff(3, 5, [B exceeds quota; #linebreak() A respects]),
    [*Defect* #linebreak() #text(size: 9pt, fill: muted)[Exceed the quota]],
    payoff(5, 3, [A exceeds quota; #linebreak() B respects]),
    table.cell(fill: rgb("4A2020"))[
      #payoff("−∞", "−∞", [Fish population collapse; #linebreak() starvation])
    ],
  )

  #v(9pt)
  #text(size: 9pt, fill: muted)[
    Both players get the worst outcome if they both exceed the quota. But the worst outcome only influences their decision if the consequences are obvious and immediate.
  ]
]
