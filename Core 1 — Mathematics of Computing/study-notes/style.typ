// Shared look for the study notes (LA_* = linear algebra, CA_* = calculus)
#let blue-c = rgb("#1f5fa8")
#let orange-c = rgb("#b5541c")

#let notes(topic: "", subject: "Linear Algebra", body) = {
  set page(paper: "a4", margin: (x: 22mm, y: 20mm), numbering: "1 / 1",
    header: context { if counter(page).get().first() > 1 [
      #set text(size: 8.5pt, fill: luma(120))
      #subject · #topic #h(1fr) Mathematics of Computing
    ] })
  set text(font: ("Helvetica Neue", "Helvetica", "Arial"), size: 10.5pt)
  set par(leading: 0.65em, spacing: 1em)
  show math.equation: set text(size: 1.05em)
  // calculus notes: extra space between list items, so tall fractions and matrices don't touch
  let gap = if subject == "Linear Algebra" { auto } else { 1em }
  set list(spacing: gap)
  set enum(spacing: gap)
  show math.mat: it => math.display(it)
  show math.vec: it => math.display(it)
  show heading.where(level: 1): it => block(below: 0.8em, text(size: 20pt, weight: "bold", fill: blue-c, it.body))
  show heading.where(level: 2): it => block(above: 1.6em, below: 0.7em, text(size: 14pt, weight: "bold", fill: blue-c, it.body))
  show heading.where(level: 3): it => block(above: 1.1em, below: 0.5em, text(size: 11.5pt, weight: "bold", it.body))
  body
}

#let subtitle(left, right) = text(size: 11pt, fill: luma(90))[#left #h(1fr) Practice: #right]

#let ex(title: "Example", body) = block(width: 100%, fill: rgb("#eef3fa"), stroke: (left: 2.5pt + blue-c),
  inset: (x: 10pt, y: 8pt), radius: (right: 3pt), above: 0.9em, below: 0.9em, breakable: false)[
  #text(weight: "bold", fill: blue-c)[#title] \ #body]

#let key(body) = block(width: 100%, fill: rgb("#fdf3e6"), stroke: 0.6pt + rgb("#d9822b"),
  inset: (x: 10pt, y: 8pt), radius: 3pt, above: 0.9em, below: 0.9em, breakable: false)[
  #text(weight: "bold", fill: orange-c)[Remember] \ #body]

#let warn(body) = block(width: 100%, fill: rgb("#fbeaea"), stroke: (left: 2.5pt + rgb("#c0392b")),
  inset: (x: 10pt, y: 7pt), radius: (right: 3pt), above: 0.9em, below: 0.9em)[
  #text(weight: "bold", fill: rgb("#c0392b"))[Common mistake] \ #body]

#let next(body) = { v(8pt); text(fill: luma(100))[Next: #body] }

#let rank = math.op("rank")
#let span = math.op("span")
#let diag = math.op("diag")
#let tr = math.op("tr")

// ---- tiny vector-diagram helpers (no packages) ----
#let pt(p, scale, origin) = (origin.at(0) + p.at(0) * scale, origin.at(1) - p.at(1) * scale)

#let varrow(p, q, scale, origin, color: black, label: none, lpos: (0pt, 0pt), dash: none) = {
  let (x1, y1) = pt(p, scale, origin)
  let (x2, y2) = pt(q, scale, origin)
  let dx = (x2 - x1) / 1pt; let dy = (y2 - y1) / 1pt
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len; let uy = dy / len
  let h = 7; let w = 3.2
  let bx = x2 / 1pt - ux * h; let by = y2 / 1pt - uy * h
  place(line(start: (x1, y1), end: (bx * 1pt, by * 1pt), stroke: (paint: color, thickness: 1.4pt, dash: dash)))
  place(polygon(fill: color, stroke: none,
    (x2, y2), ((bx - uy * w) * 1pt, (by + ux * w) * 1pt), ((bx + uy * w) * 1pt, (by - ux * w) * 1pt)))
  if label != none { place(dx: x2 + lpos.at(0), dy: y2 + lpos.at(1), text(fill: color, size: 9.5pt, label)) }
}

#let axes(w, h, origin) = {
  let (ox, oy) = origin
  place(line(start: (0pt, oy), end: (w, oy), stroke: 0.5pt + luma(170)))
  place(line(start: (ox, 0pt), end: (ox, h), stroke: 0.5pt + luma(170)))
}

// ---- plotting helpers for the calculus notes ----
#let plotfn(f, a, b, scale, origin, color: black, n: 60, thickness: 1.4pt, dash: none) = {
  for i in range(n) {
    let x1 = a + (b - a) * i / n; let x2 = a + (b - a) * (i + 1) / n
    place(line(start: pt((x1, f(x1)), scale, origin), end: pt((x2, f(x2)), scale, origin),
      stroke: (paint: color, thickness: thickness, dash: dash, cap: "round")))
  }
}
#let dot-at(p, scale, origin, color: black, r: 2.4pt) = {
  let (x, y) = pt(p, scale, origin)
  place(dx: x - r, dy: y - r, circle(radius: r, fill: color))
}
#let label-at(p, scale, origin, body, color: black, size: 9pt) = {
  let (x, y) = pt(p, scale, origin)
  place(dx: x, dy: y, text(fill: color, size: size, body))
}
#let ring(rx, ry, scale, origin, color: luma(150)) = {
  let (x, y) = pt((-rx, ry), scale, origin)
  place(dx: x, dy: y, ellipse(width: 2 * rx * scale, height: 2 * ry * scale, stroke: 0.7pt + color))
}
#let node-at(x, y, body, w: 30pt, fill: rgb("#eef3fa")) = place(dx: x - w / 2, dy: y - 9pt,
  box(width: w, height: 18pt, radius: 4pt, fill: fill, stroke: 0.7pt + blue-c, align(center + horizon, text(size: 9pt, body))))
#let mean(body) = [_What this means:_ #body]
