#import "style.typ": *
#show: notes.with(topic: "Topic 10: Eigenvalues & eigenvectors")

= Topic 10: Eigenvalues and eigenvectors
#subtitle[Meaning · computing · powers · diagonalizing · definiteness · stability][Quick Problems Week 3, \#1–8]

#v(4pt)
A matrix usually turns vectors as well as stretching them. An *eigenvector* is a special direction that the matrix only *stretches* (or flips), without turning. The *eigenvalue* is the stretch factor:
$ A v = lambda v, quad v != 0 $

== 1. Seeing it

#ex[$A = mat(2, 1; 1, 2)$
#table(columns: (auto, auto, 1fr), inset: 6pt, stroke: 0.5pt + luma(200),
  table.header([*$v$*], [*$A v$*], [*What happened*]),
  [$(1, 0)$], [$(2, 1)$], [direction changed: not an eigenvector],
  [$(1, 1)$], [$(3, 3) = 3 (1, 1)$], [same direction, $times 3$ ⇒ $lambda = 3$],
  [$(1, -1)$], [$(1, -1)$], [unchanged ⇒ $lambda = 1$],
)
So $A$ stretches space $3 times$ along the diagonal $(1, 1)$ and leaves the $(1, -1)$ direction alone.]

Any vector can be split along the eigenvectors, and $A$ then just scales each piece:
$(1, 0) = 1/2 (1, 1) + 1/2 (1, -1)$ ⇒ $A (1, 0) = 3 dot 1/2 (1, 1) + 1 dot 1/2 (1, -1) = (2, 1)$ ✓

== 2. Computing them

+ Solve the *characteristic equation* $det(A - lambda I) = 0$ for $lambda$
+ For each $lambda$, solve $(A - lambda I) v = 0$ for $v$
+ *Check:* $sum lambda_i = tr A$ (sum of the diagonal) and $product lambda_i = det A$

For 2×2 there is a shortcut: $lambda^2 - (tr A) lambda + det A = 0$.

#ex[$A = mat(4, 1; 2, 3)$: #h(4pt) $tr A = 7$, $det A = 10$
+ $lambda^2 - 7 lambda + 10 = 0$ ⇒ $(lambda - 5)(lambda - 2) = 0$ ⇒ $lambda = 5, 2$
+ $lambda = 5$: $A - 5I = mat(-1, 1; 2, -2)$ ⇒ $-x + y = 0$ ⇒ $v = (1, 1)$
+ $lambda = 2$: $A - 2I = mat(2, 1; 2, 1)$ ⇒ $2x + y = 0$ ⇒ $v = (1, -2)$
+ *Check:* $5 + 2 = 7 = tr A$ ✓, $5 dot 2 = 10 = det A$ ✓, $A (1, -2) = (2, -4) = 2 (1, -2)$ ✓
]

*Triangular matrices:* the eigenvalues are just the diagonal entries.

== 3. What the eigenvalues tell you

#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  [$|lambda| > 1$], [stretches along $v$],
  [$0 < |lambda| < 1$], [shrinks along $v$],
  [$lambda = 0$], [crushes $v$ to 0 ⇒ $A$ is *singular* ($det A = 0$, no inverse)],
  [$lambda < 0$], [flips $v$, then scales it],
  [complex $lambda$], [no real direction survives: $A$ rotates],
)

== 4. Powers, inverse and shifts

With the *same* eigenvector $v$:
- $A^k v = lambda^k v$ #h(1fr) _apply $A$ $k$ times_
- $A^(-1) v = (1 slash lambda) v$ #h(1fr) _undo the stretch_
- $(A + c I) v = (lambda + c) v$ #h(1fr) _shift every eigenvalue by $c$_

#ex[Eigenvalues of $A$ are $5, 2$ (from above). Then $A^2$: $25, 4$; #h(4pt) $A^(-1)$: $1/5, 1/2$; #h(4pt) $A - 2 I$: $3, 0$ (so $A - 2I$ is singular).]

== 5. Diagonalizing

If $A$ has $n$ independent eigenvectors (columns of $S$), then
$ A = S Lambda S^(-1), quad Lambda = diag(lambda_1, dots, lambda_n), quad A^k = S Lambda^k S^(-1) $

*It can fail.* $mat(1, 1; 0, 1)$ has $lambda = 1$ twice, but $(A - I) v = 0$ gives only $v = (1, 0)$. One eigenvector is not enough, so it is *not diagonalizable*.

#warn[A repeated eigenvalue does *not* automatically mean "not diagonalizable" ($I$ has $lambda = 1$ twice and is already diagonal). Count the independent eigenvectors.]

== 6. Markov matrices (repeated steps)

If the columns are non-negative and sum to 1, then $lambda = 1$ is always an eigenvalue. Its eigenvector, scaled to sum to 1, is the *steady state*. The other eigenvalue sets the speed: the error shrinks like $|lambda_2|^k$.

#ex[$M = mat(0.8, 0.3; 0.2, 0.7)$: #h(3pt) $tr = 1.5$ ⇒ $lambda = 1$ and $lambda_2 = 0.5$.
Steady state: $(M - I) x = 0$ ⇒ $-0.2 x + 0.3 y = 0$ ⇒ $x = 1.5 y$ ⇒ direction $(3, 2)$ ⇒ $bold((0.6, 0.4))$. The error halves every step.]

== 7. Symmetric matrices and definiteness

If $A = A^T$: the eigenvalues are *real*, and the eigenvectors can be chosen *orthonormal*:
$ A = Q Lambda Q^T = sum_i lambda_i q_i q_i^T $
For a symmetric matrix, $rank$ = number of non-zero eigenvalues.

The *quadratic form* $x^T A x$ has a shape decided by the signs of the eigenvalues:

#table(columns: (auto, auto, auto), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Eigenvalues*], [*Name*], [*Shape of $x^T A x$*]),
  [all $> 0$], [positive definite (PD)], [bowl (unique minimum)],
  [all $>= 0$, some $= 0$], [positive semidefinite (PSD)], [valley (flat direction)],
  [mixed signs], [indefinite], [saddle],
)
*2×2 shortcut:* PD ⇔ $a_(11) > 0$ and $det A > 0$.

#ex[$x^2 + 4 x y + y^2$: split the cross term evenly ⇒ $A = mat(1, 2; 2, 1)$ ⇒ $lambda = 1 plus.minus 2 = 3, -1$ ⇒ mixed signs ⇒ *saddle*.
Check: at $(1, 1)$ the value is $6 > 0$; at $(1, -1)$ it is $-2 < 0$.]

== 8. Gradient descent stability

On $f(x) = 1/2 x^T S x$, one step $x <- x - eta S x$ multiplies each eigen-direction by $(1 - eta lambda_i)$. It is stable only if $|1 - eta lambda_i| < 1$ for every $i$:
$ eta < 2 / lambda_max, quad kappa = lambda_max / lambda_min $

#ex[$S = diag(4, 1)$: #h(3pt) $eta < 2 slash 4 = 0.5$, #h(3pt) $kappa = 4$. A large $kappa$ means the flat direction converges slowly (zig-zagging).]

#key[
- $A v = lambda v$; solve $det(A - lambda I) = 0$, then $(A - lambda I) v = 0$
- Check: $sum lambda = tr A$, $product lambda = det A$; triangular ⇒ diagonal entries
- $A^k$: $lambda^k$; #h(3pt) $A^(-1)$: $1 slash lambda$; #h(3pt) $A + c I$: $lambda + c$
- Diagonalizable ⇔ $n$ independent eigenvectors
- Symmetric: real $lambda$, orthonormal $v$; PD ⇔ all $lambda > 0$; mixed ⇒ saddle
- GD: $eta < 2 slash lambda_max$
]

== Your turn: Quick Problems, Week 3

1. Eigenvalues and eigenvectors of $mat(2, 1; 1, 2)$.
2. Eigenvalues of $mat(3, 5, 7; 0, -1, 2; 0, 0, 4)$. Check them with the trace and det.
3. $A$ has eigenvalues 2 and $-3$. Find the eigenvalues of $A^2$, $A^(-1)$ and $A + 4 I$.
4. Is $mat(0, 1; 0, 0)$ diagonalizable? Why?
5. Markov $M = mat(0.9, 0.2; 0.1, 0.8)$ (columns sum to 1). Find the steady state and the second eigenvalue. How fast is convergence?
6. Positive definite, semidefinite or neither: (a) $mat(2, 1; 1, 3)$, (b) $mat(4, 2; 2, 1)$.
7. Classify the quadratic form $x^2 + 6 x y + y^2$ (bowl, saddle or valley?).
8. Gradient descent on $f(x) = 1/2 x^T S x$ with $S = diag(10, 1)$. What is the largest stable step size $eta$? What is $kappa$?

#pagebreak()
== Answers

*1.* $(2 - lambda)^2 - 1 = 0$ ⇒ $2 - lambda = plus.minus 1$ ⇒ $bold(lambda = 3)$ with $v = (1, 1)$; #h(3pt) $bold(lambda = 1)$ with $v = (1, -1)$. Check: $3 + 1 = 4 = tr$, $3 dot 1 = 3 = det$ ✓

*2.* Triangular ⇒ $3, -1, 4$. Sum $= 6 = 3 - 1 + 4 = tr$ ✓; product $= -12 = det$ ✓

*3.* $A^2$: $4, 9$. #h(6pt) $A^(-1)$: $1/2, -1/3$. #h(6pt) $A + 4I$: $6, 1$.

*4.* *No.* $det(A - lambda I) = lambda^2$, so $lambda = 0$ twice. $A v = 0$ means $(y, 0) = (0, 0)$, so $y = 0$: the only eigenvector direction is $(1, 0)$. A 2×2 matrix needs 2 independent eigenvectors.

*5.* Columns sum to 1 ⇒ $lambda_1 = 1$; #h(3pt) $tr = 1.7$ ⇒ $bold(lambda_2 = 0.7)$.
Steady state: $-0.1 x + 0.2 y = 0$ ⇒ $x = 2y$ ⇒ $bold((2/3, 1/3))$. The error shrinks like $0.7^k$ (about $0.03$ after 10 steps).

*6.* (a) $2 > 0$ and $det = 6 - 1 = 5 > 0$ ⇒ *positive definite*. #h(6pt) (b) $det = 4 - 4 = 0$, $tr = 5$ ⇒ $lambda = 5, 0$ ⇒ *positive semidefinite only*. (It equals $(2x + y)^2$.)

*7.* $A = mat(1, 3; 3, 1)$ ⇒ $lambda = 1 plus.minus 3 = 4, -2$ ⇒ mixed signs ⇒ *indefinite, a saddle*.

*8.* $eta < 2 slash lambda_max = 2 slash 10 = bold(0.2)$; #h(4pt) $kappa = 10 slash 1 = bold(10)$.

#v(8pt)
#text(fill: luma(100))[*You've finished linear algebra.* Next part: multivariable calculus (Quick Problems Weeks 4–6).]
