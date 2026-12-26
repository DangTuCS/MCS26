#import "style.typ": *
#show: notes.with(topic: "Topic 5: Inverse matrix")

= Topic 5: The inverse matrix
#subtitle[Meaning · when it exists · 2×2 formula · Gauss–Jordan][Quick Problems Week 1, \#9]

#v(4pt)
For numbers, $5 dot 1/5 = 1$. For matrices, the *inverse* $A^(-1)$ plays the role of $1 slash A$:
$ A^(-1) A = A A^(-1) = I $
If $A$ transforms space, $A^(-1)$ *undoes* the transformation.

== 1. When does the inverse exist?

Only for *square* matrices, and only when nothing is squashed flat. All of these say the same thing:

#block(fill: luma(245), inset: 9pt, radius: 3pt, width: 100%)[
$A$ is invertible #h(4pt) ⇔ #h(4pt) $det A != 0$ #h(4pt) ⇔ #h(4pt) columns are independent #h(4pt) ⇔ #h(4pt) $rank A = n$ #h(4pt) ⇔ #h(4pt) $A x = 0$ only for $x = 0$ #h(4pt) ⇔ #h(4pt) no eigenvalue is 0]

A matrix with no inverse is called *singular*.

== 2. The 2×2 formula

$ mat(a, b; c, d)^(-1) = 1 / (a d - b c) mat(d, -b; -c, a) $

In words: *swap* the diagonal, *negate* the off-diagonal, *divide* by the determinant.

#ex[$A = mat(4, 7; 2, 6)$
+ $det A = 4 dot 6 - 7 dot 2 = 10$
+ Swap $4 <-> 6$ and negate $7, 2$: #h(4pt) $mat(6, -7; -2, 4)$
+ Divide by 10: #h(4pt) $A^(-1) = 1/10 mat(6, -7; -2, 4) = mat(0.6, -0.7; -0.2, 0.4)$
+ *Check:* $A A^(-1) = mat(2.4 - 1.4, #h(4pt) -2.8 + 2.8; 1.2 - 1.2, #h(4pt) -1.4 + 2.4) = mat(1, 0; 0, 1)$ ✓
]

== 3. Gauss–Jordan (any size)

Write $[A | I]$ and row-reduce until the left side becomes $I$. The right side is then $A^(-1)$:
$ [A | I] #h(4pt) arrow.r #h(4pt) [I | A^(-1)] $

#ex[$A = mat(2, 1; 1, 1)$
$ mat(2, 1, |, 1, 0; 1, 1, |, 0, 1) arrow.r^(R_1 slash 2) mat(1, 0.5, |, 0.5, 0; 1, 1, |, 0, 1) arrow.r^(R_2 - R_1) mat(1, 0.5, |, 0.5, 0; 0, 0.5, |, -0.5, 1) $
$ arrow.r^(2 R_2) mat(1, 0.5, |, 0.5, 0; 0, 1, |, -1, 2) arrow.r^(R_1 - 0.5 R_2) mat(1, 0, |, 1, -1; 0, 1, |, -1, 2) $
So $A^(-1) = mat(1, -1; -1, 2)$. The 2×2 formula agrees: $det A = 1$, giving $mat(1, -1; -1, 2)$ ✓]

== 4. Rules

#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  [$(A B)^(-1) = B^(-1) A^(-1)$], [order flips, like taking off socks then shoes],
  [$(A^T)^(-1) = (A^(-1))^T$], [transpose and inverse can be swapped],
  [$(A^(-1))^(-1) = A$], [undoing the undo],
  [$det(A^(-1)) = 1 slash det A$], [scale factors invert],
  [$A x = b$ ⇒ $x = A^(-1) b$], [true, but in practice solve by elimination; it is faster and more accurate],
)

#warn[$(A + B)^(-1) != A^(-1) + B^(-1)$, and you can't divide by a matrix: write $A^(-1) B$ or $B A^(-1)$, which are usually different.]

#key[
- $A^(-1)$ exists ⇔ $det A != 0$
- 2×2: swap diagonal, negate off-diagonal, divide by $det$
- Bigger: $[A | I] -> [I | A^(-1)]$
- Always check: $A A^(-1) = I$
]

== Your turn: Quick Problems, Week 1

9. Find the inverse of $mat(3, 1; 5, 2)$.

#pagebreak()
== Answers

*9.*
+ $det = 3 dot 2 - 1 dot 5 = 6 - 5 = 1$
+ Swap the diagonal, negate the off-diagonal: $mat(2, -1; -5, 3)$
+ Divide by $det = 1$: #h(4pt) $bold(A^(-1) = mat(2, -1; -5, 3))$

*Check:* $mat(3, 1; 5, 2) mat(2, -1; -5, 3) = mat(6 - 5, #h(4pt) -3 + 3; 10 - 10, #h(4pt) -5 + 6) = mat(1, 0; 0, 1)$ ✓

#next[*Topic 6, span, independence and rank* (Quick Problems Week 1, \#8).]
