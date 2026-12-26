#import "style.typ": *
#show: notes.with(topic: "Topic 9: Gram–Schmidt & QR")

= Topic 9: Gram–Schmidt and $A = Q R$
#subtitle[Build an orthonormal basis · read off $Q$ and $R$][Quick Problems Week 2, \#7]

#v(4pt)
Orthonormal vectors are convenient (Topic 8). *Gram–Schmidt* turns any independent vectors $a_1, a_2, dots$ into orthonormal vectors $q_1, q_2, dots$ that span the same space.
It only needs two tools you already have: *projection* (Topic 7) and *normalizing* (Topic 1).

== 1. The process

Handle the vectors one at a time:
+ $q_1 = a_1 slash norm(a_1)$ #h(1fr) _normalize the first vector_
+ $v_2 = a_2 - (q_1 dot a_2) q_1$, #h(4pt) $q_2 = v_2 slash norm(v_2)$ #h(1fr) _remove the part along $q_1$, normalize_
+ $v_3 = a_3 - (q_1 dot a_3) q_1 - (q_2 dot a_3) q_2$, #h(4pt) $q_3 = v_3 slash norm(v_3)$ #h(1fr) _remove the parts along $q_1$ and $q_2$_

In general: $v_k = a_k - sum_(j < k) (q_j dot a_k) q_j$, then $q_k = v_k slash norm(v_k)$.

*Idea:* $(q_j dot a_k) q_j$ is the projection of $a_k$ onto $q_j$. Subtracting all of them leaves only the *new* direction.

== 2. Example with two vectors

#ex[$a_1 = (1, 1, 0)$, #h(3pt) $a_2 = (1, 0, 1)$
+ $norm(a_1) = sqrt(2)$ ⇒ $q_1 = 1/sqrt(2) (1, 1, 0)$
+ $q_1 dot a_2 = 1 slash sqrt(2)$, so the part of $a_2$ along $q_1$ is $1/sqrt(2) q_1 = 1/2 (1, 1, 0)$
+ $v_2 = (1, 0, 1) - (1/2, 1/2, 0) = (1/2, -1/2, 1)$
+ $norm(v_2) = sqrt(1/4 + 1/4 + 1) = sqrt(3/2)$ ⇒ $q_2 = 1/sqrt(6) (1, -1, 2)$ #h(4pt) _(multiply top and bottom by 2)_
+ *Check:* $q_1 dot q_2 = (1 - 1 + 0) slash sqrt(12) = 0$ ✓
]

== 3. Example with three vectors

#ex[Add $a_3 = (0, 1, 1)$ to the example above.
+ $q_1 dot a_3 = 1 slash sqrt(2)$ ⇒ part along $q_1$: $1/2 (1, 1, 0) = (1/2, 1/2, 0)$
+ $q_2 dot a_3 = (0 - 1 + 2) slash sqrt(6) = 1 slash sqrt(6)$ ⇒ part along $q_2$: $1/6 (1, -1, 2) = (1/6, -1/6, 1/3)$
+ $v_3 = (0, 1, 1) - (1/2, 1/2, 0) - (1/6, -1/6, 1/3) = (-2/3, 2/3, 2/3)$
+ $norm(v_3) = 2 slash sqrt(3)$ ⇒ $q_3 = 1/sqrt(3) (-1, 1, 1)$
+ *Check:* $q_1 dot q_3 prop -1 + 1 + 0 = 0$ ✓ #h(6pt) $q_2 dot q_3 prop -1 - 1 + 2 = 0$ ✓
]

*If some $v_k = 0$:* then $a_k$ was a combination of the earlier vectors (dependent). Gram–Schmidt therefore also detects the rank.

== 4. Bookkeeping: $A = Q R$

Put the $a$'s as columns of $A$ and the $q$'s as columns of $Q$. Each $a_k$ is built from $q_1, dots, q_k$ only, so the coefficients form an *upper-triangular* $R$:
$ A = Q R, quad R = Q^T A, quad R_(i k) = q_i dot a_k, quad R_(k k) = norm(v_k) $

#ex[For the three-vector example:
$ R = mat(q_1 dot a_1, q_1 dot a_2, q_1 dot a_3; 0, q_2 dot a_2, q_2 dot a_3; 0, 0, q_3 dot a_3) = mat(sqrt(2), 1 slash sqrt(2), 1 slash sqrt(2); 0, sqrt(6) slash 2, 1 slash sqrt(6); 0, 0, 2 slash sqrt(3)) $]

*Why it matters:* least squares becomes $R hat(x) = Q^T b$, solved by back-substitution. This is more stable than $A^T A hat(x) = A^T b$.

#warn[Use the *original* $a_k$ in the dot products $q_j dot a_k$ and normalize every $q$. Forgetting to normalize $q_1$ before using it is the classic error.]

#key[
- $q_1 = a_1 slash norm(a_1)$; #h(3pt) $v_k = a_k - sum_(j<k) (q_j dot a_k) q_j$; #h(3pt) $q_k = v_k slash norm(v_k)$
- Check every pair: $q_i dot q_j = 0$
- $A = Q R$ with $R = Q^T A$ upper triangular
- $v_k = 0$ ⇒ dependent vectors
]

== Your turn: Quick Problems, Week 2

7. Gram–Schmidt on $a_1 = (1, 0, 1)$, $a_2 = (1, 1, 0)$: find $q_1, q_2$.

#pagebreak()
== Answers

*7.*
+ $norm(a_1) = sqrt(2)$ ⇒ $bold(q_1 = 1/sqrt(2) (1, 0, 1))$
+ $q_1 dot a_2 = (1 + 0 + 0) slash sqrt(2) = 1 slash sqrt(2)$, so the part along $q_1$ is $1/2 (1, 0, 1)$
+ $v_2 = (1, 1, 0) - (1/2, 0, 1/2) = (1/2, 1, -1/2)$
+ $norm(v_2) = sqrt(1/4 + 1 + 1/4) = sqrt(3/2)$ ⇒ $bold(q_2 = 1/sqrt(6) (1, 2, -1))$

*Check:* $q_1 dot q_2 = (1 + 0 - 1) slash sqrt(12) = 0$ ✓

#next[*Topic 10, eigenvalues and eigenvectors* (Quick Problems Week 3, \#1–8).]
