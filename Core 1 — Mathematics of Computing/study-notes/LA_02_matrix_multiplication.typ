#import "style.typ": *
#show: notes.with(topic: "Topic 2: Matrix multiplication")

= Topic 2: Matrix multiplication
#subtitle[Shapes · row × column · order matters · transpose][Quick Problems Week 1, \#5–6]

#v(4pt)
A matrix is a grid of numbers. An $m times n$ matrix has $m$ rows and $n$ columns.
Multiplying matrices is the basic operation behind everything else: solving systems, neural-network layers, changing coordinates.

== 1. When can you multiply? Check the shapes

$ underbrace((m times bold(n)), A) dot underbrace((bold(n) times p), B) = underbrace((m times p), A B) $

The *inner* numbers must match. The *outer* numbers give the shape of the answer.

#ex[
- $(2 times 3)(3 times 4)$ → OK, result is $2 times 4$
- $(2 times 3)(2 times 3)$ → *not allowed* (3 ≠ 2)
- ML: weights $W$ are $128 times 512$, one input $x$ is $512 times 1$ → $W x$ is $128 times 1$
]

== 2. How to compute: row × column

Entry $(i, j)$ of $A B$ is the *dot product* of row $i$ of $A$ with column $j$ of $B$ (Topic 1):
$ (A B)_(i j) = sum_k A_(i k) B_(k j) $

#ex[$A = mat(1, 2; 3, 4)$, #h(4pt) $B = mat(5, 6; 7, 8)$
$ A B = mat(1 dot 5 + 2 dot 7, #h(6pt) 1 dot 6 + 2 dot 8; 3 dot 5 + 4 dot 7, #h(6pt) 3 dot 6 + 4 dot 8) = mat(19, 22; 43, 50) $
Top-left: row 1 of $A$ = $(1, 2)$, column 1 of $B$ = $(5, 7)$, so $1 dot 5 + 2 dot 7 = 19$.]

=== Matrix × vector = a combination of the columns
$ mat(1, 2; 3, 4) vec(x, y) = x vec(1, 3) + y vec(2, 4) $
This view matters later: $A x = b$ asks "which combination of the columns of $A$ gives $b$?"

== 3. Order matters: $A B != B A$ in general

#ex[$A = mat(1, 2; 3, 4)$, #h(4pt) $B = mat(0, 1; 1, 0)$ (swaps things)
$ A B = mat(2, 1; 4, 3) #h(10pt) "(columns of " A " swapped)" $
$ B A = mat(3, 4; 1, 2) #h(10pt) "(rows of " A " swapped)" $
Different results. Multiplying on the *right* acts on columns, on the *left* acts on rows.]

#warn[Never "cancel" or reorder matrices like numbers. $A B = A C$ does *not* imply $B = C$, and $A B = 0$ does *not* imply $A = 0$ or $B = 0$.]

#ex(title: "Example: two non-zero matrices whose product is zero")[
$ mat(1, 1; 1, 1) mat(1, -1; -1, 1) = mat(1 - 1, -1 + 1; 1 - 1, -1 + 1) = mat(0, 0; 0, 0) $]

== 4. Useful rules

#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  [*Identity*], [$I A = A I = A$. $I$ has 1s on the diagonal, 0s elsewhere.],
  [*Associative*], [$(A B) C = A (B C)$, so brackets don't matter, but order does],
  [*Distributive*], [$A (B + C) = A B + A C$],
  [*Transpose*], [$(A^T)_(i j) = A_(j i)$ (rows become columns). #h(4pt) $(A B)^T = B^T A^T$ (order flips!)],
  [*Cost*], [$(m times n)(n times p)$ takes about $2 m n p$ floating-point operations],
)

#key[
- Shapes: $(m times n)(n times p) = (m times p)$; inner numbers must match
- Entry $(i, j)$ = row $i$ · column $j$
- $A B != B A$ in general; $A B = 0$ is possible with $A, B != 0$
- $(A B)^T = B^T A^T$
]

== Your turn: Quick Problems, Week 1

5. $A = mat(1, 2; 0, 1)$, $B = mat(1, 0; 3, 1)$. Compute $A B$ and $B A$.
6. True or false: if $A B = 0$, then $A = 0$ or $B = 0$.

#pagebreak()
== Answers

*5.*
$ A B = mat(1 dot 1 + 2 dot 3, #h(6pt) 1 dot 0 + 2 dot 1; 0 dot 1 + 1 dot 3, #h(6pt) 0 dot 0 + 1 dot 1) = mat(7, 2; 3, 1) $
$ B A = mat(1 dot 1 + 0 dot 0, #h(6pt) 1 dot 2 + 0 dot 1; 3 dot 1 + 1 dot 0, #h(6pt) 3 dot 2 + 1 dot 1) = mat(1, 2; 3, 7) $
Not equal, so the order matters.

*6.* *False.* Take $A = mat(0, 1; 0, 0)$. Then $A A = mat(0 dot 0 + 1 dot 0, #h(4pt) 0 dot 1 + 1 dot 0; 0, 0) = mat(0, 0; 0, 0)$, but $A != 0$.

#next[*Topic 3, determinants* (Quick Problems Week 1, \#2–4).]
