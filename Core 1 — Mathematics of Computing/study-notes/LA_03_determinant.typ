#import "style.typ": *
#show: notes.with(topic: "Topic 3: Determinant")

= Topic 3: Determinant
#subtitle[2×2 · 3×3 · meaning · rules][Quick Problems Week 1, \#2–4]

#v(4pt)
The determinant $det A$ is one number computed from a *square* matrix. It tells you how much the matrix *scales area* (2D) or *volume* (3D), and whether the matrix can be undone.

== 1. The 2×2 determinant

$ det mat(a, b; c, d) = a d - b c $

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  ex[$A = mat(3, 1; 1, 2)$: #h(4pt) $det A = 3 dot 2 - 1 dot 1 = 5$.

  *Meaning:* the columns $(3, 1)$ and $(1, 2)$ span a parallelogram of area 5. $A$ turns the unit square (area 1) into that parallelogram, so it scales every area by 5.],
  box(width: 4.6cm, height: 3.4cm, {
    let o = (0.5cm, 3.0cm); let s = 0.85cm
    axes(4.6cm, 3.4cm, o)
    let P(p) = pt(p, s, o)
    place(polygon(fill: rgb("#1f5fa8").transparentize(80%), stroke: 0.6pt + blue-c, P((0,0)), P((3,1)), P((4,3)), P((1,2))))
    place(polygon(fill: luma(200), stroke: 0.5pt + luma(120), P((0,0)), P((1,0)), P((1,1)), P((0,1))))
    varrow((0,0), (3,1), s, o, color: blue-c, label: $(3,1)$, lpos: (3pt, -2pt))
    varrow((0,0), (1,2), s, o, color: orange-c, label: $(1,2)$, lpos: (-22pt, -12pt))
    place(dx: 1.5cm, dy: 1.6cm, text(size: 9pt, weight: "bold")[area 5])
  }),
)

=== What the value tells you
#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  [$|det A|$], [the area / volume scale factor],
  [$det A < 0$], [the matrix also *flips* orientation (like a mirror)],
  [$det A = 0$], [space is squashed flat: the columns are dependent, the matrix is *singular* (no inverse)],
)

#ex[$det mat(1, 2; 2, 4) = 4 - 4 = 0$. The columns $(1,2)$ and $(2,4)$ lie on the same line, so the "parallelogram" has zero area.]

== 2. The 3×3 determinant (cofactor expansion)

Expand along the first row with signs $+, -, +$. Each entry multiplies the 2×2 determinant left after deleting its row and column:
$ det mat(a, b, c; d, e, f; g, h, i) = a det mat(e, f; h, i) - b det mat(d, f; g, i) + c det mat(d, e; g, h) $

#ex[$A = mat(2, 1, 0; 1, 3, 1; 0, 1, 2)$
$ det A = 2 (3 dot 2 - 1 dot 1) - 1 (1 dot 2 - 1 dot 0) + 0 = 2 dot 5 - 2 = 8 $]

*Shortcut: triangular matrices.* If everything below (or above) the diagonal is 0, the determinant is just the product of the diagonal:
$ det mat(2, 7, 1; 0, 3, 5; 0, 0, 4) = 2 dot 3 dot 4 = 24 $

== 3. Rules (for $n times n$ matrices)

#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  [$det(A^T) = det A$], [rows and columns behave the same],
  [$det(A B) = det A dot det B$], [scale factors multiply],
  [$det(A^(-1)) = 1 slash det A$], [undoing a scale by 5 scales by $1 slash 5$],
  [$det(c A) = c^n det A$], [*every* one of the $n$ rows gets multiplied by $c$],
  [Swap two rows], [sign flips],
  [Multiply one row by $c$], [determinant multiplied by $c$],
  [Add a multiple of one row to another], [no change (this is why elimination works)],
)

#ex[$A$ is $2 times 2$ with $det A = 3$. Then $det(2 A) = 2^2 dot 3 = 12$, not 6. And $det(A^(-1)) = 1 slash 3$.]

#warn[$det(c A) = c^n det A$, not $c det A$. Also $det(A + B) != det A + det B$.]

#key[
- $2 times 2$: $a d - b c$. #h(4pt) $3 times 3$: cofactor expansion with signs $+ - +$
- Triangular: product of the diagonal
- $det A = 0$ ⇔ singular ⇔ dependent columns ⇔ no inverse
- $det(A B) = det A det B$, #h(2pt) $det A^T = det A$, #h(2pt) $det A^(-1) = 1 slash det A$, #h(2pt) $det(c A) = c^n det A$
]

== Your turn: Quick Problems, Week 1

2. $det mat(1, 2, 3; 0, 4, 5; 0, 0, 6) = ?$
3. $A$ is $3 times 3$ with $det A = 5$. Find $det A^T$, $det A^(-1)$, $det(-A)$, $det(2 A)$.
4. For which $k$ is $mat(1, k; k, 4)$ singular?

#pagebreak()
== Answers

*2.* The matrix is upper triangular, so multiply the diagonal: $1 dot 4 dot 6 = bold(24)$.

*3.* With $n = 3$:
- $det A^T = det A = bold(5)$
- $det A^(-1) = bold(1 slash 5)$
- $det(-A) = (-1)^3 dot 5 = bold(-5)$
- $det(2 A) = 2^3 dot 5 = bold(40)$

*4.* Singular means $det = 0$: $1 dot 4 - k dot k = 4 - k^2 = 0$, so $bold(k = plus.minus 2)$.
For $k = 2$ the matrix is $mat(1, 2; 2, 4)$, whose second row is twice the first.

#next[*Topic 4, solving linear systems* (Quick Problems Week 1, \#1 and \#7).]
