#import "style.typ": *
#show: notes.with(topic: "Topic 6: Span, independence, rank")

= Topic 6: Span, independence and rank
#subtitle[Linear combinations · basis · rank · none / one / infinitely many][Quick Problems Week 1, \#8]

#v(4pt)
This topic answers one question: *does $A x = b$ have no solution, exactly one, or infinitely many?* The tools are span, independence and rank.

== 1. Linear combinations and span

A *linear combination* of vectors is $c_1 v_1 + c_2 v_2 + dots$ for any numbers $c_i$.
The *span* is the set of *all* such combinations, meaning everywhere you can reach.

#ex[
- $span{(1, 0), (0, 1)}$ = the whole plane $RR^2$
- $span{(1, 2), (2, 4)}$ = only a *line*, because $(2, 4) = 2 (1, 2)$ adds nothing new
- $span{(1, 0), (1, 1)}$ = the whole plane: $(x, y) = (x - y)(1, 0) + y (1, 1)$
]

== 2. Linear independence

Vectors are *independent* if none of them is a combination of the others. Formally:
$ c_1 v_1 + dots + c_k v_k = 0 quad "only when" quad c_1 = dots = c_k = 0 $
If some non-zero choice of the $c_i$ gives 0, the vectors are *dependent*, and that choice is the relation between them.

#ex[
- $(1, 2), (2, 4)$: $2 (1, 2) - (2, 4) = 0$ ⇒ *dependent*
- $(1, 0), (1, 1)$: $det mat(1, 1; 0, 1) = 1 != 0$ ⇒ *independent*
]

*Quick tests:*
- $n$ vectors in $RR^n$: put them as columns; independent ⇔ $det != 0$
- More than $n$ vectors in $RR^n$ are *always* dependent (e.g. 3 vectors in the plane)

A *basis* is a set of independent vectors that spans the space. Every basis of $RR^n$ has exactly $n$ vectors.

== 3. Rank

$ rank A = "number of pivots" = "number of independent columns" = "number of independent rows" $

*How to find it:* do Gaussian elimination and count the non-zero rows.

#ex[$A = mat(1, 2, 1; 2, 4, 2; 1, 0, 1)$
$ arrow.r^(R_2 - 2 R_1 \ R_3 - R_1) mat(1, 2, 1; 0, 0, 0; 0, -2, 0) $
Two non-zero rows, so $rank A = 2$. Row 2 was just $2 times$ row 1, so it added nothing.]

*Rank–nullity:* for $A$ with $n$ columns, $rank A + (dim "of the null space") = n$. The null space is all $x$ with $A x = 0$. Each "missing" pivot gives one free direction.

== 4. None, one or infinitely many solutions

Compare $rank A$ with $rank [A | b]$ (the augmented matrix) and with $n$ (the number of unknowns):

#table(columns: (auto, auto), inset: 8pt, stroke: 0.5pt + luma(200),
  table.header([*Condition*], [*Solutions*]),
  [$rank A < rank [A | b]$], [*none*: elimination gives a row $0 = "non-zero"$],
  [$rank A = rank [A | b] = n$], [*exactly one*],
  [$rank A = rank [A | b] < n$], [*infinitely many* (free variables)],
)

#ex[
- $x + y = 2$, #h(3pt) $2x + 2y = 4$: the second equation is twice the first. $rank A = rank[A|b] = 1 < 2$ ⇒ *infinitely many* (any point on the line $x + y = 2$)
- $x + y = 2$, #h(3pt) $2x + 2y = 5$: $R_2 - 2 R_1$ gives $0 = 1$ ⇒ *no solution* (parallel lines)
- $x + y = 2$, #h(3pt) $x - y = 0$: $rank = 2 = n$ ⇒ *exactly one*, $(1, 1)$
]

#key[
- Span = everything reachable by combinations
- Independent ⇔ only the trivial combination gives 0; for $n$ vectors in $RR^n$, ⇔ $det != 0$
- Rank = number of pivots
- Solvable ⇔ $rank A = rank [A | b]$; unique ⇔ also $rank A = n$
]

== Your turn: Quick Problems, Week 1

8. $A = mat(1, 2, 3; 2, 4, 6; 1, 1, 1)$. What is its rank? Does $A x = (1, 2, 0)$ have none, one or infinitely many solutions? What about $A x = (1, 3, 0)$?

#pagebreak()
== Answers

*8.* Row 2 $= 2 times$ row 1, so eliminate on the augmented matrix:
$ mat(1, 2, 3, |, 1; 2, 4, 6, |, 2; 1, 1, 1, |, 0) #h(4pt) arrow.r^(R_2 - 2 R_1 \ R_3 - R_1) #h(4pt) mat(1, 2, 3, |, 1; 0, 0, 0, |, 0; 0, -1, -2, |, -1) $
- $A$ has two pivots ⇒ $bold(rank A = 2)$
- $b = (1, 2, 0)$: the zero row reads $0 = 0$ (fine), so $rank A = rank [A | b] = 2 < 3$ ⇒ *infinitely many solutions*
- $b = (1, 3, 0)$: the same step gives $3 - 2 dot 1 = 1$ on the right, i.e. the row $0 = 1$ ⇒ *no solution*

#next[*Topic 7, projection* (Quick Problems Week 2, \#5).]
