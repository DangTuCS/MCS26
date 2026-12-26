#import "style.typ": *
#show: notes.with(topic: "Topic 6: Hessian & critical points", subject: "Calculus")

= Topic 6: The Hessian and critical points
#subtitle[Curvature · minimum, maximum or saddle][Lecture 2, \#1 and 4 more]

#v(4pt)
The gradient tells you how steep the ground is. The *Hessian* tells you how the ground *bends*. When you stand on flat ground ($nabla f = 0$), only the bending can tell you where you are: the bottom of a valley, the top of a hill, or a mountain pass.

== 1. Second derivatives in a matrix

Differentiate twice, and collect every combination:
$ H = mat(f_(x x), f_(x y); f_(y x), f_(y y)) quad quad f_(x y) = "differentiate in" x", then in" y $

For the smooth functions in this course, the order doesn't matter: $f_(x y) = f_(y x)$. So $H$ is *symmetric*, and everything you know about symmetric matrices applies (Linear Algebra, Topic 10).

#ex[$f(x, y) = x^3 + 2 x y^2$
+ First derivatives: $f_x = 3 x^2 + 2 y^2$, #h(4pt) $f_y = 4 x y$
+ Differentiate $f_x$: in $x$ gives $f_(x x) = 6 x$; in $y$ gives $f_(x y) = 4 y$
+ Differentiate $f_y$: in $x$ gives $f_(y x) = 4 y$ (matches ✓); in $y$ gives $f_(y y) = 4 x$
$ H = mat(6 x, 4 y; 4 y, 4 x) $]

== 2. Three kinds of flat point

A *critical point* is where $nabla f = 0$. The signs of the eigenvalues of $H$ there tell you which way the ground bends:

#let shape(fs, body) = box(width: 4.4cm, {
  box(width: 4.4cm, height: 1.9cm, {
    let o = (2.2cm, 1cm); let s = 0.75cm
    for (f, c) in fs { plotfn(f, -1.05, 1.05, s, o, color: c, n: 30) }
    dot-at((0, 0), s, o)
  })
  align(center, text(size: 9pt, body))
})
#align(center, grid(columns: 3, gutter: 10pt,
  shape(((x => x * x, blue-c), (x => 0.5 * x * x, orange-c)), [*minimum:* up both ways]),
  shape(((x => -x * x, blue-c), (x => -0.5 * x * x, orange-c)), [*maximum:* down both ways]),
  shape(((x => x * x, blue-c), (x => -x * x, orange-c)), [*saddle:* up one, down other]),
))
#align(center, text(size: 8.5pt, fill: luma(100))[Blue and orange: the heights you see walking through the point in two different directions.])

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Eigenvalues of $H$*], [*Name*], [*The point is a*]),
  [all $> 0$], [positive definite], [local *minimum*],
  [all $< 0$], [negative definite], [local *maximum*],
  [mixed signs], [indefinite], [*saddle point* (like a mountain pass)],
  [some $= 0$, the rest one sign], [singular], [*inconclusive*: the test can't decide],
)

== 3. The shortcut for two variables

You don't need the eigenvalues themselves. Compute the determinant:
$ D = f_(x x) f_(y y) - (f_(x y))^2 $

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*$D$*], [*$f_(x x)$*], [*Result*]),
  [$D > 0$], [$> 0$], [minimum],
  [$D > 0$], [$< 0$], [maximum],
  [$D < 0$], [any], [saddle],
  [$D = 0$], [any], [inconclusive],
)
*Why:* $D$ is the product of the two eigenvalues. A negative product means opposite signs, which is a saddle. A positive product means the same sign, and $f_(x x)$ tells you which one.

*Recipe:* (1) solve $nabla f = 0$, (2) compute $H$, (3) put in *each* critical point, (4) read the table.

#ex[$f(x, y) = x^3 - 3 x + y^2$
+ $nabla f = (3 x^2 - 3, #h(3pt) 2 y) = (0, 0)$ ⇒ $x = plus.minus 1$, $y = 0$. Two points: $(1, 0)$ and $(-1, 0)$
+ $H = mat(6 x, 0; 0, 2)$, so $D = 12 x$
+ At $(1, 0)$: $D = 12 > 0$ and $f_(x x) = 6 > 0$ ⇒ *minimum*
+ At $(-1, 0)$: $D = -12 < 0$ ⇒ *saddle*]

#warn[$D = 0$ does *not* mean "no minimum". For $f = x^4 + y^4$, $H = 0$ at the origin, so $D = 0$, yet the origin clearly is a minimum. For $f = x^3 + y^2$, $D = 0$ too, but the origin is *not* a minimum. The test simply can't tell.]

== 4. Convex functions: every flat point is the best point

If $H$ has no negative eigenvalue *anywhere* (positive semidefinite everywhere), $f$ is *convex*: one bowl, with no hidden second valley. Then every point with $nabla f = 0$ is a *global* minimum. If $H$ is positive definite everywhere, there is at most one such point.

*Why ML cares:* linear and logistic regression are convex, so training can't get stuck in a bad valley. Deep networks are not convex. In high dimensions most of their critical points are saddles, because *all* the eigenvalues would have to be positive to make a minimum.

#key[
- $H$ = matrix of second derivatives; it is symmetric
- At $nabla f = 0$: all $lambda > 0$ min; all $lambda < 0$ max; mixed signs saddle; otherwise inconclusive
- 2 variables: $D = f_(x x) f_(y y) - f_(x y)^2$, then the sign of $f_(x x)$
- The test only applies *at critical points*. Solve $nabla f = 0$ first
- $H$ PSD everywhere ⇒ convex ⇒ every critical point is a global minimum
]

#pagebreak()
== Your turn

+ *(Lecture 2, \#1)* For $f(x, y) = x^2 y + 3 x y^2 - y$, compute $nabla f$ and $H$. Find and classify all critical points.
+ Find and classify the critical point of $f(x, y) = x^2 + x y + y^2 - 3 x$.
+ Find and classify all critical points of $f(x, y) = x^3 + y^3 - 3 x y$.
+ At a critical point, $H = mat(-3, 1; 1, -2)$. What kind of point is it?
+ Is $f(x, y) = x^2 + 2 x y + 3 y^2$ convex?

#pagebreak()

== Answers

*1.* $nabla f = (2 x y + 3 y^2, #h(4pt) x^2 + 6 x y - 1)$ #h(4pt) and #h(4pt) $H = mat(2 y, 2 x + 6 y; 2 x + 6 y, 6 x)$.

Set the first entry to 0: $y (2 x + 3 y) = 0$, so there are two cases.
- *$y = 0$*: the second entry gives $x^2 = 1$, so $x = plus.minus 1$
- *$x = -3/2 y$*: the second entry gives $9/4 y^2 - 9 y^2 - 1 = 0$, so $-27/4 y^2 = 1$. A square can't be negative, so *no solution*

The critical points are $(1, 0)$ and $(-1, 0)$.
- At $(1, 0)$: $H = mat(0, 2; 2, 6)$, $D = 0 - 4 = -4 < 0$ ⇒ *saddle*
- At $(-1, 0)$: $H = mat(0, -2; -2, -6)$, $D = 0 - 4 = -4 < 0$ ⇒ *saddle*

*2.* $nabla f = (2 x + y - 3, #h(3pt) x + 2 y) = 0$. The second gives $x = -2 y$. Then $-4 y + y = 3$, so $y = -1$, $x = 2$.
$H = mat(2, 1; 1, 2)$, $D = 3 > 0$, $f_(x x) = 2 > 0$ ⇒ $bold((2, -1))$ *is a minimum*, with $f = 4 - 2 + 1 - 6 = -3$.

*3.* $nabla f = (3 x^2 - 3 y, #h(3pt) 3 y^2 - 3 x) = 0$ ⇒ $y = x^2$ and $x = y^2 = x^4$. So $x (x^3 - 1) = 0$, giving $x = 0$ or $x = 1$. The points are $(0, 0)$ and $(1, 1)$. #h(4pt) $H = mat(6 x, -3; -3, 6 y)$.
- At $(0, 0)$: $D = 0 - 9 = -9 < 0$ ⇒ *saddle*
- At $(1, 1)$: $D = 36 - 9 = 27 > 0$, $f_(x x) = 6 > 0$ ⇒ *minimum*

*4.* $D = (-3)(-2) - 1 = 5 > 0$ and $f_(x x) = -3 < 0$ ⇒ *maximum*.

*5.* $H = mat(2, 2; 2, 6)$ at every point. $D = 12 - 4 = 8 > 0$ and $f_(x x) = 2 > 0$ ⇒ positive definite everywhere ⇒ *yes, convex*.

#next[*Topic 7, Taylor approximation.*]
