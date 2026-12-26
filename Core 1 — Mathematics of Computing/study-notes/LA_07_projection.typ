#import "style.typ": *
#show: notes.with(topic: "Topic 7: Projection & least squares")

= Topic 7: Projection and least squares
#subtitle[Closest point · projection matrix · normal equations][Quick Problems Week 2, \#5]

#v(4pt)
*Projection* answers: what is the closest point to $b$ that lies on a line (or a plane)?
It is the "shadow" of $b$ when light shines straight down onto the line. Least squares, the basis of linear regression, is exactly this idea.

== 1. Projecting onto a line

Project $b$ onto the line through $a$. The key fact is that *the error is perpendicular to the line*:
$ e = b - p quad "is perpendicular to" quad a $

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  [
    Write $p = hat(x) a$ (some multiple of $a$). Then perpendicularity gives:
    $ a dot (b - hat(x) a) = 0 #h(4pt) => #h(4pt) hat(x) = (a dot b) / (a dot a) $
    $ p = (a dot b) / (a dot a) #h(2pt) a $
  ],
  box(width: 4.8cm, height: 3.3cm, {
    let o = (0.4cm, 2.9cm); let s = 1.05cm
    axes(4.8cm, 3.3cm, o)
    let P(p) = pt(p, s, o)
    place(line(start: P((-0.3, -0.15)), end: P((4.0, 2.0)), stroke: 0.5pt + luma(150)))
    varrow((0,0), (2,1), s, o, color: blue-c, label: $a$, lpos: (2pt, 2pt))
    varrow((0,0), (1,3), s, o, color: black, label: $b$, lpos: (-10pt, -6pt))
    varrow((0,0), (2,1), s, o, color: orange-c, label: $p$, lpos: (-6pt, 4pt))
    varrow((2,1), (1,3), s, o, color: rgb("#c0392b"), label: $e$, lpos: (14pt, 8pt), dash: "dashed")
  }),
)

#ex[Project $b = (1, 3)$ onto $a = (2, 1)$ (the picture above).
+ $a dot b = 2 + 3 = 5$, #h(4pt) $a dot a = 4 + 1 = 5$
+ $hat(x) = 5 slash 5 = 1$, so $p = 1 dot (2, 1) = (2, 1)$
+ Error $e = b - p = (-1, 2)$. *Check:* $e dot a = -2 + 2 = 0$ ✓ (perpendicular)
]

#ex[Project $b = (2, 3)$ onto the $x$-axis, $a = (1, 0)$: #h(4pt) $hat(x) = 2 slash 1 = 2$, so $p = (2, 0)$. Projecting onto an axis simply keeps that coordinate.]

== 2. The projection matrix

The same projection written as a matrix:
$ P = (a a^T) / (a^T a) quad "so that" quad p = P b $

#ex[$a = (1, 2)$: #h(4pt) $a a^T = mat(1, 2; 2, 4)$, #h(4pt) $a^T a = 5$, #h(4pt) so $P = 1/5 mat(1, 2; 2, 4)$.]

Properties of every projection matrix:
- $P^2 = P$: projecting twice changes nothing
- $P^T = P$: it is symmetric
- Onto a line: $rank P = 1$ and $tr P = 1$

*Onto a plane or bigger subspace* (the column space of $A$): #h(4pt) $P = A (A^T A)^(-1) A^T$. If the columns are orthonormal ($Q$), this simplifies to $P = Q Q^T$.

== 3. Least squares: solving $A x = b$ when there is no exact solution

With more equations than unknowns (more data points than parameters), usually no $x$ fits exactly. Least squares finds the $hat(x)$ that makes $norm(A x - b)^2$ as small as possible. Geometrically, $A hat(x)$ is the *projection of $b$ onto the column space of $A$*, so the error is perpendicular to every column:
$ A^T (b - A hat(x)) = 0 quad => quad bold(A^T A hat(x) = A^T b) quad "(the normal equations)" $

#ex[Fit a line $y = C + D t$ to the points $(t, y) = (-1, 0), (0, 2), (1, 1)$.
$ A = mat(1, -1; 1, 0; 1, 1), quad b = vec(0, 2, 1), quad A^T A = mat(3, 0; 0, 2), quad A^T b = vec(3, 1) $
So $3 C = 3$ and $2 D = 1$, giving $C = 1$, $D = 0.5$. The best line is $y = 1 + 0.5 t$.

Predictions $(0.5, 1, 1.5)$, error $e = (-0.5, 1, -0.5)$. *Check:* $e$ is perpendicular to both columns: $-0.5 + 1 - 0.5 = 0$ ✓ and $0.5 + 0 - 0.5 = 0$ ✓]

#key[
- Onto a line: $p = (a dot b) / (a dot a) a$; the error $b - p$ is perpendicular to $a$
- $P = a a^T slash a^T a$; #h(4pt) $P^2 = P$, $P^T = P$
- Least squares: $A^T A hat(x) = A^T b$; the residual is perpendicular to every column of $A$
]

== Your turn: Quick Problems, Week 2

5. Project $b = (3, 4)$ onto $a = (1, 0)$, then onto $a = (1, 1)$.

#pagebreak()
== Answers

*5.*
- Onto $a = (1, 0)$: #h(3pt) $a dot b = 3$, $a dot a = 1$ ⇒ $p = 3 (1, 0) = bold((3, 0))$
- Onto $a = (1, 1)$: #h(3pt) $a dot b = 3 + 4 = 7$, $a dot a = 2$ ⇒ $p = 7/2 (1, 1) = bold((3.5, 3.5))$

Check the second one: $e = (3, 4) - (3.5, 3.5) = (-0.5, 0.5)$, and $e dot (1, 1) = 0$ ✓

#next[*Topic 8, orthogonal matrices* (Quick Problems Week 2, \#6).]
