#import "style.typ": *
#show: notes.with(topic: "Topic 3: Directional derivative", subject: "Calculus")

= Topic 3: The directional derivative
#subtitle[Slope in any direction · steepest ascent][4 problems at the end]

#v(4pt)
Partial derivatives give the slope if you walk due east ($x$) or due north ($y$). But you can walk in *any* direction. The *directional derivative* $D_u f$ is the slope you feel when you walk in direction $u$.

== 1. The formula

$ D_u f = nabla f dot u quad quad "where" u "is a" bold("unit vector") "(length 1)" $

It is a dot product, so it gives a single number: the rise in $f$ for each unit of distance walked.

*Recipe:*
+ Compute $nabla f$ and put in the point
+ *Normalize* the direction: $u = v / norm(v)$
+ Take the dot product $nabla f dot u$

#ex[$f(x, y) = x^2 + 3 y^2$ at the point $(1, 2)$, walking in direction $v = (3, 4)$.
+ $nabla f = (2 x, 6 y) = (2, 12)$
+ $norm(v) = sqrt(9 + 16) = 5$, so $u = (3/5, 4/5) = (0.6, 0.8)$
+ $D_u f = 2 dot 0.6 + 12 dot 0.8 = 1.2 + 9.6 = bold(10.8)$

#mean[walking that way, the ground rises about 10.8 units of height for each 1 unit walked. After a small step of 0.01 you are about 0.108 higher.]]

#warn[Forgetting step 2. Using $v = (3, 4)$ directly gives $2 dot 3 + 12 dot 4 = 54$, which is 5 times too big, because $v$ is 5 units long. We want the slope for *one* unit of distance.]

*Partials are a special case:* walking east means $u = (1, 0)$, so $D_u f = f_x$. Walking north means $u = (0, 1)$, so $D_u f = f_y$.

== 2. Which direction is steepest?

From the angle formula for dot products, with $norm(u) = 1$:
$ D_u f = norm(nabla f) cos theta quad quad (theta = "angle between" nabla f "and your direction") $

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
    table.header([*Angle*], [*Slope*], [*Meaning*]),
    [$0 degree$], [$+norm(nabla f)$], [along the gradient: steepest *up*],
    [$90 degree$], [$0$], [along the level curve: flat],
    [$180 degree$], [$-norm(nabla f)$], [against it: steepest *down*],
  ),
  box(width: 4.6cm, height: 3.6cm, {
    let o = (2.1cm, 2.5cm); let s = 1cm
    varrow((0, 0), (1.2, 1.6), s, o, color: orange-c, label: $nabla f$, lpos: (4pt, -4pt))
    varrow((0, 0), (1.6, 0.3), s, o, color: blue-c, label: $u$, lpos: (4pt, -5pt))
    varrow((0, 0), (-0.6, -0.8), s, o, color: rgb("#c0392b"), label: $-nabla f$, lpos: (-32pt, -6pt))
    plotfn(x => -0.75 * x, -1.5, 1.2, s, o, color: luma(150), n: 1, dash: "dashed", thickness: 0.8pt)
    label-at((-2.0, 1.55), s, o, [flat], color: luma(110), size: 8.5pt)
    label-at((0.42, 0.42), s, o, $theta$)
  }),
)

#ex[Same function and point: $nabla f = (2, 12)$.
- Steepest slope possible: $norm(nabla f) = sqrt(4 + 144) = sqrt(148) approx 12.17$
- Our direction gave $10.8$. That is less than $12.17$ ✓, as it must be
- A flat direction: perpendicular to $(2, 12)$, for example $(6, -1)$. Check: $12 - 12 = 0$ ✓]

*Why ML cares:* a training step should lower the error as fast as possible. This topic proves that $-nabla f$ is the best direction for a tiny step, which is why the method is called _gradient descent_ (Topic 8).

#key[
- $D_u f = nabla f dot u$, with $u$ of length 1. *Normalize first!*
- The largest value is $norm(nabla f)$, in the direction $nabla f slash norm(nabla f)$
- The smallest value is $-norm(nabla f)$, in the opposite direction
- The slope is zero along the level curve
- Quick check: $|D_u f|$ can never be larger than $norm(nabla f)$
]

== Your turn

+ $f(x, y) = x y$ at $(2, 3)$, in direction $(1, 1)$. Find $D_u f$.
+ $f(x, y) = x^2 y$ at $(1, 2)$. Find the slope when walking *from* $(1, 2)$ *towards* $(4, 6)$.
+ $f(x, y) = x^2 - y^2$ at $(3, 1)$. Give the steepest uphill direction (as a unit vector), the largest slope, and a direction with slope 0.
+ At some point the slope is $3$ walking east and $-4$ walking north. What is $nabla f$? What is the slope walking north-east?

#pagebreak()

== Answers

*1.* $nabla f = (y, x) = (3, 2)$. #h(4pt) $u = 1/sqrt(2) (1, 1)$. #h(4pt) $D_u f = (3 + 2) / sqrt(2) = 5 / sqrt(2) approx bold(3.54)$.

*2.* The direction is "end minus start": $v = (4, 6) - (1, 2) = (3, 4)$, so $u = (0.6, 0.8)$.
- $nabla f = (2 x y, x^2) = (4, 1)$ at $(1, 2)$
- $D_u f = 4 dot 0.6 + 1 dot 0.8 = 2.4 + 0.8 = bold(3.2)$

Check: the maximum possible is $sqrt(16 + 1) approx 4.12$, and $3.2$ is below it ✓

*3.* $nabla f = (2 x, -2 y) = (6, -2)$, with length $sqrt(36 + 4) = sqrt(40) = 2 sqrt(10) approx 6.32$.
- Steepest uphill: $1/(2 sqrt(10)) (6, -2) = bold(1/sqrt(10) (3, -1)) approx (0.95, -0.32)$
- Largest slope: $bold(2 sqrt(10) approx 6.32)$
- Slope 0: perpendicular to $(3, -1)$, for example $bold((1, 3))$. Check: $3 - 3 = 0$ ✓

*4.* East is $f_x$ and north is $f_y$, so $nabla f = bold((3, -4))$. North-east is $u = 1/sqrt(2) (1, 1)$:
$ D_u f = (3 - 4) / sqrt(2) = -1 / sqrt(2) approx bold(-0.71) $
_Slightly downhill: the drop towards the north beats the climb towards the east._

#next[*Topic 4, the chain rule with several variables.*]
