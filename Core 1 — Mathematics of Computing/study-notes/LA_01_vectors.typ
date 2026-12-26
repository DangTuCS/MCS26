// Linear Algebra study notes — Topic 1: Vectors
#let blue-c = rgb("#1f5fa8")
#set page(paper: "a4", margin: (x: 22mm, y: 20mm), numbering: "1 / 1",
  header: context { if counter(page).get().first() > 1 [
    #set text(size: 8.5pt, fill: luma(120))
    Linear Algebra · Topic 1: Vectors #h(1fr) Mathematics of Computing
  ] })
#set text(font: ("Helvetica Neue", "Helvetica", "Arial"), size: 10.5pt)
#set par(leading: 0.65em, spacing: 1em)
#show math.equation: set text(size: 1.05em)
#show heading.where(level: 1): it => block(below: 0.8em, text(size: 20pt, weight: "bold", fill: blue-c, it.body))
#show heading.where(level: 2): it => block(above: 1.6em, below: 0.7em, text(size: 14pt, weight: "bold", fill: blue-c, it.body))
#show heading.where(level: 3): it => block(above: 1.1em, below: 0.5em, text(size: 11.5pt, weight: "bold", it.body))

#let ex(title: "Example", body) = block(width: 100%, fill: rgb("#eef3fa"), stroke: (left: 2.5pt + blue-c),
  inset: (x: 10pt, y: 8pt), radius: (right: 3pt), above: 0.9em, below: 0.9em)[
  #text(weight: "bold", fill: blue-c)[#title] \ #body]
#let key(body) = block(width: 100%, fill: rgb("#fdf3e6"), stroke: 0.6pt + rgb("#d9822b"),
  inset: (x: 10pt, y: 8pt), radius: 3pt, above: 0.9em, below: 0.9em)[
  #text(weight: "bold", fill: rgb("#b5541c"))[Remember] \ #body]

// --- tiny vector-diagram helper (no packages) ---
#let arrow(p, q, scale, origin, color: black, label: none, lpos: (0pt, 0pt)) = {
  let (ox, oy) = origin
  let x1 = ox + p.at(0) * scale; let y1 = oy - p.at(1) * scale
  let x2 = ox + q.at(0) * scale; let y2 = oy - q.at(1) * scale
  let dx = (x2 - x1) / 1pt; let dy = (y2 - y1) / 1pt
  let len = calc.sqrt(dx * dx + dy * dy)
  let ux = dx / len; let uy = dy / len
  let h = 7; let w = 3.2
  let bx = x2 / 1pt - ux * h; let by = y2 / 1pt - uy * h
  place(line(start: (x1, y1), end: (bx * 1pt, by * 1pt), stroke: 1.4pt + color))
  place(polygon(fill: color, stroke: none,
    (x2, y2), ((bx - uy * w) * 1pt, (by + ux * w) * 1pt), ((bx + uy * w) * 1pt, (by - ux * w) * 1pt)))
  if label != none { place(dx: x2 + lpos.at(0), dy: y2 + lpos.at(1), text(fill: color, size: 9.5pt, label)) }
}
#let axes(w, h, origin) = {
  let (ox, oy) = origin
  place(line(start: (0pt, oy), end: (w, oy), stroke: 0.5pt + luma(170)))
  place(line(start: (ox, 0pt), end: (ox, h), stroke: 0.5pt + luma(170)))
}

= Topic 1: Vectors
#text(size: 11pt, fill: luma(90))[Length · unit vectors · dot product · angle #h(1fr) Practice: Quick Problems Week 2, \#1–4]

#v(4pt)
A *vector* is an arrow, written as a list of numbers. $u = (3, 4)$ means "go 3 right and 4 up".
Everything in this topic answers two questions: *how long is a vector?* and *how do two vectors point relative to each other?*

== 1. Length (the norm)

The usual length is Pythagoras: square each entry, add, take the square root.
$ norm(u)_2 = sqrt(u_1^2 + u_2^2 + dots + u_n^2) $

There are two other norms you should know:

#table(columns: (auto, 1fr, auto), inset: 7pt, stroke: 0.5pt + luma(200), align: (left, left, left),
  table.header([*Norm*], [*Rule*], [*Picture*]),
  [$ell^2$ #h(2pt) $norm(u)_2$], [square, add, square root], [ordinary straight-line length],
  [$ell^1$ #h(2pt) $norm(u)_1$], [add the absolute values], ["taxicab" distance along a grid],
  [$ell^oo$ #h(2pt) $norm(u)_oo$], [take the largest absolute value], [the biggest single step],
)

#ex[$u = (2, 3, 6)$
- $norm(u)_2 = sqrt(4 + 9 + 36) = sqrt(49) = bold(7)$
- $norm(u)_1 = 2 + 3 + 6 = bold(11)$
- $norm(u)_oo = bold(6)$
]

When a question just says "length" or $norm(u)$, it means the $ell^2$ norm.

== 2. Unit vector

A *unit vector* points the same way but has length 1. Divide the vector by its own length:
$ hat(u) = u / norm(u) $

#ex[$u = (2, 3, 6)$, $norm(u) = 7$, so $hat(u) = (2/7, #h(2pt) 3/7, #h(2pt) 6/7)$.

Check: $(4 + 9 + 36) / 49 = 1$ ✓]

== 3. Dot product

Multiply matching entries, then add:
$ u dot v = u_1 v_1 + u_2 v_2 + dots + u_n v_n $

The result is a single number. Its *sign* tells you how the two vectors point:

#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*$u dot v$*], [*Meaning*]),
  [$> 0$], [roughly the same direction (angle $< 90 degree$)],
  [$= 0$], [*perpendicular*, also called *orthogonal* (angle $= 90 degree$)],
  [$< 0$], [roughly opposite directions (angle $> 90 degree$)],
)

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  ex[$a = (1, 2)$, $b = (4, -2)$
    $ a dot b = 1 dot 4 + 2 dot (-2) = 4 - 4 = 0 $
    The dot product is 0, so $a$ and $b$ are *perpendicular*.],
  box(width: 5.2cm, height: 3.6cm, {
    let o = (1.2cm, 1.9cm); let s = 0.75cm
    axes(5.2cm, 3.6cm, o)
    arrow((0, 0), (1, 2), s, o, color: blue-c, label: $a = (1,2)$, lpos: (4pt, -4pt))
    arrow((0, 0), (4, -2), s, o, color: rgb("#b5541c"), label: $b = (4,-2)$, lpos: (-30pt, 4pt))
    place(dx: 1.2cm + 4pt, dy: 1.9cm - 12pt, text(size: 8pt)[$90 degree$])
  }),
)

== 4. Angle and cosine similarity

The dot product also equals the two lengths times the cosine of the angle between them:
$ u dot v = norm(u) norm(v) cos theta quad => quad cos theta = (u dot v) / (norm(u) norm(v)) $

*Recipe:* (1) compute the dot product, (2) compute both lengths, (3) divide, (4) look up the angle.

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  ex[$a = (1, 0)$, $b = (1, 1)$
    + $a dot b = 1 dot 1 + 0 dot 1 = 1$
    + $norm(a) = 1$, #h(4pt) $norm(b) = sqrt(1 + 1) = sqrt(2)$
    + $cos theta = 1 / sqrt(2) approx 0.707$
    + $theta = bold(45 degree)$],
  box(width: 4.2cm, height: 3.2cm, {
    let o = (0.6cm, 2.7cm); let s = 2cm
    axes(4.2cm, 3.2cm, o)
    arrow((0, 0), (1, 0), s, o, color: blue-c, label: $a$, lpos: (-4pt, 3pt))
    arrow((0, 0), (1, 1), s, o, color: rgb("#b5541c"), label: $b$, lpos: (3pt, -4pt))
    place(dx: 0.6cm + 20pt, dy: 2.7cm - 12pt, text(size: 8.5pt)[$45 degree$])
  }),
)

Memorize these values. They come up constantly:

#table(columns: (auto,) + (1fr,) * 7, inset: 6pt, align: center, stroke: 0.5pt + luma(200),
  [*$cos theta$*], [$1$], [$sqrt(3)/2$], [$sqrt(2)/2$], [$1/2$], [$0$], [$-1/2$], [$-1$],
  [*$theta$*], [$0 degree$], [$30 degree$], [$45 degree$], [$60 degree$], [$90 degree$], [$120 degree$], [$180 degree$],
)

*Why ML cares:* _cosine similarity_ compares two embeddings (two words, two documents) by direction only. Their lengths don't matter.

#key[
- Length: $norm(u) = sqrt(sum u_i^2)$. #h(6pt) Unit vector: $u slash norm(u)$
- Dot product: $u dot v = sum u_i v_i$. #h(6pt) Zero means *perpendicular*
- Angle: $cos theta = (u dot v) / (norm(u) norm(v))$
- Cauchy–Schwarz: $|u dot v| <= norm(u) norm(v)$, which is why $cos theta$ always lies in $[-1, 1]$
]

== Your turn: Quick Problems, Week 2

Try each one on paper before you look at the answers on the next page.

+ Are $u = (1, -1, 2)$ and $v = (3, 1, -1)$ orthogonal?
+ Give the $ell^1$, $ell^2$ and $ell^oo$ norms of $x = (1, -2, 2)$.
+ Find the unit vector in the direction of $(3, 4)$.
+ Find the cosine similarity and the angle between $(1, 1, 0)$ and $(1, 0, 1)$.

#pagebreak()

== Answers

*1.* $u dot v = 1 dot 3 + (-1) dot 1 + 2 dot (-1) = 3 - 1 - 2 = 0$. #h(4pt) *Yes, orthogonal.*

*2.* $norm(x)_1 = 1 + 2 + 2 = bold(5)$; #h(4pt) $norm(x)_2 = sqrt(1 + 4 + 4) = sqrt(9) = bold(3)$; #h(4pt) $norm(x)_oo = bold(2)$.
#h(1fr) _Absolute values: the $-2$ counts as 2._

*3.* $norm((3,4)) = sqrt(9 + 16) = 5$, so the unit vector is $(3/5, #h(2pt) 4/5) = bold((0.6, 0.8))$.

*4.* Dot product $= 1 dot 1 + 1 dot 0 + 0 dot 1 = 1$. Both lengths are $sqrt(2)$.
$ cos theta = 1 / (sqrt(2) dot sqrt(2)) = 1/2 quad => quad theta = bold(60 degree) $

#v(8pt)
#text(fill: luma(100))[Next: *Topic 2, matrix multiplication* (Quick Problems Week 1, \#5–6).]
