#import "style.typ": *
#show: notes.with(topic: "Topic 8: Orthogonal matrices")

= Topic 8: Orthogonal matrices
#subtitle[Orthonormal columns · $Q^T Q = I$ · rotations and reflections][Quick Problems Week 2, \#6]

#v(4pt)
An *orthogonal matrix* $Q$ is a square matrix whose columns are *orthonormal*:
- *ortho*: every pair of columns is perpendicular (dot product 0)
- *normal*: every column has length 1

These matrices move space *rigidly*. They rotate or reflect, but never stretch or squash.

== 1. The test: $Q^T Q = I$

Entry $(i, j)$ of $Q^T Q$ is (column $i$) · (column $j$). Orthonormal columns give 1 on the diagonal and 0 elsewhere:
$ Q^T Q = I quad => quad bold(Q^(-1) = Q^T) $
The inverse is free: just transpose. That is why orthogonal matrices are so convenient.

#ex[$Q = 1/5 mat(3, -4; 4, 3)$
- Column 1: $(3, 4) slash 5$, length $sqrt(9 + 16) slash 5 = 1$ ✓
- Column 2: $(-4, 3) slash 5$, length 1 ✓
- Column 1 · column 2 $= (-12 + 12) slash 25 = 0$ ✓

So $Q$ is orthogonal and $Q^(-1) = Q^T = 1/5 mat(3, 4; -4, 3)$.]

#ex(title: "Example: not orthogonal")[$mat(1, 1; 0, 1)$: the columns $(1, 0)$ and $(1, 1)$ have dot product $1 != 0$, and $(1, 1)$ has length $sqrt(2)$. Not orthogonal.]

== 2. What orthogonal matrices preserve

- *Lengths:* $norm(Q x) = norm(x)$
- *Angles and dot products:* $(Q x) dot (Q y) = x dot y$
- *Determinant:* $det Q = plus.minus 1$, because $det(Q^T Q) = (det Q)^2 = det I = 1$

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*$det Q$*], [*Type*], [*Example*]),
  [$+1$], [rotation], [$mat(cos theta, -sin theta; sin theta, cos theta)$; with $theta = 90 degree$: $mat(0, -1; 1, 0)$],
  [$-1$], [reflection (mirror)], [$mat(1, 0; 0, -1)$ flips across the $x$-axis],
)

#ex[$Q = 1/5 mat(3, -4; 4, 3)$ from above: $det Q = (9 + 16) slash 25 = +1$, so it is a *rotation* (by about $53 degree$, since $cos theta = 0.6$).]

*Also orthogonal:* permutation matrices (they reorder coordinates), e.g. $mat(0, 1; 1, 0)$, which swaps $x$ and $y$ and has $det = -1$.

*Why ML and numerics care:* multiplying by $Q$ never amplifies rounding errors ($kappa(Q) = 1$). This is why QR (Topic 9) is preferred to the normal equations.

#key[
- Orthogonal ⇔ orthonormal columns ⇔ $Q^T Q = I$ ⇔ $Q^(-1) = Q^T$
- Preserves lengths and angles
- $det Q = +1$: rotation; #h(3pt) $det Q = -1$: reflection
]

== Your turn: Quick Problems, Week 2

6. Is $Q = 1/sqrt(2) mat(1, 1; 1, -1)$ orthogonal? What is $det Q$, and what does it do geometrically?

#pagebreak()
== Answers

*6.*
- Column 1 $= (1, 1) slash sqrt(2)$, length $sqrt(2) slash sqrt(2) = 1$ ✓
- Column 2 $= (1, -1) slash sqrt(2)$, length 1 ✓
- Dot product $= (1 - 1) slash 2 = 0$ ✓

So *yes, $Q$ is orthogonal* ($Q^T Q = I$).

$det Q = 1/2 (1 dot (-1) - 1 dot 1) = 1/2 (-2) = bold(-1)$, so $Q$ is a *reflection*, not a rotation.
(It mirrors across the line at $22.5 degree$. Notice $Q^T = Q$, so $Q^2 = I$: reflecting twice gets you back.)

#next[*Topic 9, Gram–Schmidt and $A = Q R$* (Quick Problems Week 2, \#7).]
