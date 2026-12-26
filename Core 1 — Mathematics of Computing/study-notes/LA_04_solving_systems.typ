#import "style.typ": *
#show: notes.with(topic: "Topic 4: Solving linear systems")

= Topic 4: Solving linear systems
#subtitle[Matrix form · Cramer's rule · Gaussian elimination · pivots][Quick Problems Week 1, \#1, \#7]

#v(4pt)
A *linear system* is a set of equations like $2x + y = 5$. Every such system can be written as one matrix equation:
$ A x = b $
- $A$: the coefficients, #h(6pt) $x$: the unknowns, #h(6pt) $b$: the right-hand side

#ex[
$ cases(2x + y = 5, x - y = 1) quad <=> quad underbrace(mat(2, 1; 1, -1), A) underbrace(vec(x, y), x) = underbrace(vec(5, 1), b) $]

There are two methods to know: *Cramer's rule* (quick for 2×2) and *Gaussian elimination* (works for any size).

== 1. Cramer's rule (small systems)

$ x_i = (det A_i) / (det A) $
where $A_i$ is $A$ with *column $i$ replaced by $b$*. It only works when $det A != 0$.

#ex[Solve $2x + y = 5$, #h(3pt) $x - y = 1$.
+ $D = det mat(2, 1; 1, -1) = -2 - 1 = -3$
+ Replace column 1 by $b$: #h(3pt) $D_x = det mat(bold(5), 1; bold(1), -1) = -5 - 1 = -6$ #h(6pt) ⇒ $x = (-6)/(-3) = 2$
+ Replace column 2 by $b$: #h(3pt) $D_y = det mat(2, bold(5); 1, bold(1)) = 2 - 5 = -3$ #h(6pt) ⇒ $y = (-3)/(-3) = 1$
+ *Check:* $2 dot 2 + 1 = 5$ ✓ #h(6pt) $2 - 1 = 1$ ✓
]

== 2. Gaussian elimination (any size)

Work on the *augmented matrix* $[A | b]$. Three moves are allowed, because none of them changes the solution:
- add a multiple of one row to another row
- swap two rows
- multiply a row by a non-zero number

*Goal:* make zeros below the diagonal (upper-triangular form), then solve from the bottom up (*back-substitution*). The first non-zero number in each row of the triangular form is a *pivot*.

#ex[Solve $x + y + z = 6$, #h(3pt) $2x + 3y + z = 11$, #h(3pt) $x + 2y + 3z = 14$.
$ mat(1, 1, 1, |, 6; 2, 3, 1, |, 11; 1, 2, 3, |, 14) #h(4pt) arrow.r^(R_2 - 2 R_1 \ R_3 - R_1) #h(4pt) mat(1, 1, 1, |, 6; 0, 1, -1, |, -1; 0, 1, 2, |, 8) #h(4pt) arrow.r^(R_3 - R_2) #h(4pt) mat(bold(1), 1, 1, |, 6; 0, bold(1), -1, |, -1; 0, 0, bold(3), |, 9) $
Back-substitution, bottom row first:
- $3z = 9$ ⇒ $z = 3$
- $y - z = -1$ ⇒ $y = 2$
- $x + y + z = 6$ ⇒ $x = 1$

Pivots are $1, 1, 3$.]

*Bonus:* if you didn't swap rows, $det A$ = product of the pivots. Above: $det A = 1 dot 1 dot 3 = 3$.

=== Why computers pivot
If a pivot is tiny (like $10^(-20)$), dividing by it blows up rounding errors. *Partial pivoting* swaps in the row with the largest entry first. This is what your Lab 1 shows.

#warn[When you do $R_2 - 2 R_1$, apply it to the *whole row*, including the $b$ column. Forgetting the right-hand side is the most common error.]

#key[
- Write the system as $A x = b$
- Cramer: $x_i = det A_i slash det A$ (column $i$ replaced by $b$)
- Elimination: zeros below the diagonal, then back-substitute from the bottom
- $det A$ = product of the pivots (with no row swaps)
- Always check the answer in the original equations
]

== Your turn: Quick Problems, Week 1

1. Solve by Cramer's rule: $x + 2y = 5$, $3x - y = 1$.
7. Solve by Gaussian elimination and give the pivots: $x + 2y + z = 4$, $2x + 5y + 3z = 10$, $x + 3y + 4z = 8$. What is $det A$?

#pagebreak()
== Answers

*1.*
- $D = det mat(1, 2; 3, -1) = -1 - 6 = -7$
- $D_x = det mat(5, 2; 1, -1) = -5 - 2 = -7$ ⇒ $x = 1$
- $D_y = det mat(1, 5; 3, 1) = 1 - 15 = -14$ ⇒ $y = 2$

So $bold((x, y) = (1, 2))$. Check: $1 + 4 = 5$ ✓, $3 - 2 = 1$ ✓.

*7.*
$ mat(1, 2, 1, |, 4; 2, 5, 3, |, 10; 1, 3, 4, |, 8) #h(4pt) arrow.r^(R_2 - 2 R_1 \ R_3 - R_1) #h(4pt) mat(1, 2, 1, |, 4; 0, 1, 1, |, 2; 0, 1, 3, |, 4) #h(4pt) arrow.r^(R_3 - R_2) #h(4pt) mat(1, 2, 1, |, 4; 0, 1, 1, |, 2; 0, 0, 2, |, 2) $
Then $2z = 2$ ⇒ $z = 1$; #h(3pt) $y + z = 2$ ⇒ $y = 1$; #h(3pt) $x + 2 + 1 = 4$ ⇒ $x = 1$.

So $bold(x = y = z = 1)$. The pivots are *1, 1, 2*, so $det A = 1 dot 1 dot 2 = bold(2)$.

#next[*Topic 5, the inverse matrix* (Quick Problems Week 1, \#9).]
