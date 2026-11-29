#set page(width: 1200pt, height: 860pt, margin: 0pt, fill: black)
#set text(font: "Libertinus Serif", fill: white, size: 20pt)
#let at(x, y, body) = place(top + left, dx: x * 1pt, dy: y * 1pt, body)
#let ink = rgb("E9E9E3")
#let ember = rgb("EC8058")
#let dim = rgb("77574D")
#let ln(x, y, dx, dy, color: ink, width: 3pt) = at(x, y, line(end: (dx * 1pt, dy * 1pt), stroke: width + color))
#let city(x, y, scale: 1) = {
  // Each skyline and cloud is assembled from editable vector shapes.
  at(x + 58, y + 63, rect(width: 32pt, height: 92pt, fill: rgb("5B3024"), stroke: none))
  at(x + 67, y + 63, rect(width: 14pt, height: 94pt, fill: rgb("A55537"), stroke: none))
  for (dx, dy, w, h) in ((15, 27, 74, 44), (45, 8, 74, 56), (84, 25, 65, 45), (35, 40, 96, 38)) {
    at(x + dx, y + dy, ellipse(width: w * 1pt, height: h * 1pt, fill: rgb("7D3D2B"), stroke: 1.2pt + ember))
  }
  at(x + 42, y + 132, ellipse(width: 70pt, height: 22pt, fill: rgb("B35D39"), stroke: none))
  for (i, h) in (35, 52, 27, 62, 43, 31, 55, 37).enumerate() {
    let bx = x + i * 20
    at(bx, y + 185 - h, rect(width: 17pt, height: h * 1pt, fill: rgb("17191C"), stroke: 0.8pt + dim))
    for wy in range(0, calc.floor((h - 10) / 12)) {
      at(bx + 4, y + 192 - h + wy * 12, rect(width: 3pt, height: 4pt, fill: rgb("A77C56"), stroke: none))
      at(bx + 11, y + 192 - h + wy * 12, rect(width: 3pt, height: 4pt, fill: rgb("A77C56"), stroke: none))
    }
  }
  ln(x - 5, y + 186, 170, 0, color: dim, width: 1pt)
}
// Six separate cities beyond the meeting room.
#city(25, 45)
#city(225, 80)
#city(425, 20)
#city(625, 65)
#city(825, 30)
#city(1025, 75)
// Three airborne robots with arm-mounted guns and thrusters.
#let robot(x, y) = {
  let metal = rgb("A8BEC9")
  at(x + 20, y, rect(width: 25pt, height: 19pt, radius: 3pt, fill: rgb("17232B"), stroke: 1.5pt + metal))
  at(x + 24, y + 6, rect(width: 17pt, height: 4pt, fill: ember, stroke: none))
  at(x + 17, y + 24, rect(width: 31pt, height: 29pt, radius: 4pt, fill: rgb("17232B"), stroke: 1.5pt + metal))
  ln(x + 32, y + 19, 0, 5, color: metal, width: 2pt)
  ln(x + 17, y + 30, -14, 8, color: metal, width: 3pt)
  ln(x + 48, y + 30, 14, 8, color: metal, width: 3pt)
  at(x - 13, y + 34, rect(width: 20pt, height: 8pt, fill: rgb("17232B"), stroke: 1.5pt + metal))
  at(x + 59, y + 34, rect(width: 20pt, height: 8pt, fill: rgb("17232B"), stroke: 1.5pt + metal))
  ln(x - 20, y + 38, 7, 0, color: metal, width: 3pt)
  ln(x + 79, y + 38, 7, 0, color: metal, width: 3pt)
  ln(x + 25, y + 53, -5, 12, color: metal, width: 4pt)
  ln(x + 40, y + 53, 5, 12, color: metal, width: 4pt)
  ln(x + 20, y + 70, -4, 13, color: ember, width: 2pt)
  ln(x + 45, y + 70, 4, 13, color: ember, width: 2pt)
}
#robot(162, 4)
#robot(560, 125)
#robot(963, 8)

#ln(20, 299, 1160, 0, color: rgb("42484D"), width: 2pt)

// Speech bubbles, with clear tails pointing to the speakers.
#at(45, 332, rect(width: 625pt, height: 104pt, radius: 19pt, fill: rgb("101315"), stroke: 1.5pt + ink, inset: 19pt)[
  #text(size: 23pt)[“What if we build a secure fingerprinting system that doesn’t let autonomous—”]
])
#at(730, 345, rect(width: 425pt, height: 100pt, radius: 19pt, fill: rgb("101315"), stroke: 1.5pt + ink, inset: 18pt)[
  #text(size: 24pt)[“What if the robots _get_ fingerprints?”]
])
#ln(240, 436, 20, 137, width: 1.5pt)
#ln(920, 445, -17, 135, width: 1.5pt)

// Third statement, below the first exchange, spoken by the middle-right participant.
#at(350, 470, rect(width: 500pt, height: 65pt, radius: 19pt, fill: rgb("101315"), stroke: 1.5pt + ink, inset: 18pt)[
  #text(size: 24pt)[“Hey guys, have you looked outside?”]
])
#ln(660, 535, 28, 42, width: 1.5pt)

#let head(x, y) = at(x, y, circle(radius: 18pt, fill: black, stroke: 3pt + ink))
// Left speaker, gesturing toward the table.
#head(235, 580)
#ln(253, 617, 0, 77)
#ln(253, 639, 48, 27)
#ln(301, 666, 44, -16)
#ln(253, 642, -38, 35)
#ln(253, 694, 40, 30)
#ln(293, 724, 0, 62)
// Quiet participant.
#head(446, 586)
#ln(464, 623, 0, 69)
#ln(464, 646, -35, 23)
#ln(464, 646, 35, 23)
// Another participant, leaning toward the interruption.
#head(670, 585)
#ln(688, 622, 0, 70)
#ln(688, 642, -36, 29)
#ln(688, 642, 37, 29)
// Right speaker with a raised hand.
#head(881, 587)
#ln(899, 624, 0, 72)
#ln(899, 643, -37, 25)
#ln(862, 668, -27, -44)
#ln(899, 645, 40, 32)
#ln(899, 696, -35, 29)
#ln(864, 725, 0, 61)
// Chairs and the broad foreground conference table.
#ln(215, 670, 0, 67, color: rgb("777F84"), width: 2pt)
#ln(215, 737, 57, 0, color: rgb("777F84"), width: 2pt)
#ln(215, 737, 0, 48, color: rgb("777F84"), width: 2pt)
#ln(940, 670, 0, 67, color: rgb("777F84"), width: 2pt)
#ln(940, 737, -58, 0, color: rgb("777F84"), width: 2pt)
#ln(940, 737, 0, 48, color: rgb("777F84"), width: 2pt)
#at(310, 676, rect(width: 530pt, height: 29pt, radius: 5pt, fill: rgb("282F33"), stroke: 2pt + ink))
#ln(340, 706, 0, 87, width: 4pt)
#ln(810, 706, 0, 87, width: 4pt)
// Documents on the table.
#at(381, 665, rect(width: 48pt, height: 9pt, fill: rgb("B8BEC0"), stroke: none))
#at(588, 665, rect(width: 43pt, height: 9pt, fill: rgb("B8BEC0"), stroke: none))
