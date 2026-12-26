#import "style.typ": *
#show: notes.with(topic: "Topic 2: Partial derivatives & gradient", subject: "Calculus")

= Topic 2: Partial derivatives and the gradient
#subtitle[One input at a time · gradient · level curves][5 problems at the end]

#v(4pt)
Most real functions have several inputs. A house price depends on size *and* location *and* age. Picture $f(x, y)$ as a landscape: $x$ and $y$ are your position on the map, and $f$ is your height above sea level.

Two questions: *how steep is it if I walk east, or north?* (partial derivatives) and *which way is steepest uphill?* (the gradient).

== 1. Partial derivatives: move one input, freeze the rest

$ (partial f)/(partial x) = f_x: "differentiate in" x", treat" y "as a fixed number" $
$ (partial f)/(partial y) = f_y: "differentiate in" y", treat" x "as a fixed number" $

The curly $partial$ is just the letter d for functions with more than one input.

#ex[$f(x, y) = x^2 y + 3 y^3$
- *$f_x$*: pretend $y$ is a number such as 5. Then $x^2 dot 5 -> 2 x dot 5$, and $3 y^3$ is a constant, so it becomes 0. #h(3pt) $f_x = bold(2 x y)$
- *$f_y$*: pretend $x$ is a number. Then $x^2 dot y -> x^2$, and $3 y^3 -> 9 y^2$. #h(3pt) $f_y = bold(x^2 + 9 y^2)$

At $(x, y) = (2, 1)$: #h(3pt) $f_x = 4$ and $f_y = 4 + 9 = 13$.

#mean[standing at $(2, 1)$, a small step of 0.01 in $x$ raises $f$ by about $0.04$. The same step in $y$ raises it by about $0.13$. So $f$ is more sensitive to $y$ here.]]

#warn[A term *multiplied* by the frozen variable stays: $x^2 y -> 2 x y$. A term made *only* of the frozen variable vanishes: $3 y^3 -> 0$.]

== 2. The gradient: all partials in one vector

$ nabla f = (f_x, f_y) quad quad "in" n "variables:" quad nabla f = ((partial f)/(partial x_1), dots, (partial f)/(partial x_n)) $

The symbol $nabla$ is read "nabla" or "grad". From the example above, $nabla f(2, 1) = (4, 13)$.

The gradient is an arrow drawn on the *map*, not on the hill:

#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  [its *direction*], [the steepest way *uphill*],
  [its *length* $norm(nabla f)$], [how steep that climb is],
  [$-nabla f$], [the steepest way *downhill*; this is the direction training follows],
  [$nabla f = 0$], [flat ground: a possible minimum, maximum or saddle (Topic 6)],
)

== 3. Level curves

A *level curve* joins all points with the same height, like the contour lines on a hiking map. If you walk along one, $f$ doesn't change. So the direction with the most change must be at a right angle to it:

#align(center)[*the gradient is perpendicular to the level curve.*]

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  ex[$f(x, y) = x^2 + y^2$ (a round bowl). Its level curves are circles.
    + $nabla f = (2 x, 2 y)$
    + At $(1, 1)$: $nabla f = (2, 2)$, pointing straight away from the centre
    + Steepness there: $norm(nabla f) = sqrt(4 + 4) = sqrt(8) approx 2.83$
    + The circle runs in direction $(1, -1)$ at this point.
      *Check:* $(2, 2) dot (1, -1) = 0$ ✓ perpendicular],
  box(width: 5cm, height: 5cm, {
    let o = (2.1cm, 2.9cm); let s = 0.95cm
    axes(5cm, 5cm, o)
    ring(0.7, 0.7, s, o); ring(1.414, 1.414, s, o, color: blue-c); ring(2.05, 2.05, s, o)
    varrow((1, 1), (2.2, 2.2), s, o, color: orange-c, label: $nabla f$, lpos: (3pt, -2pt))
    varrow((1, 1), (1.9, 0.1), s, o, color: blue-c, label: [along], lpos: (2pt, 5pt), dash: "dashed")
    dot-at((1, 1), s, o)
  }),
)

== 4. The tangent plane: a good local guess

Close to a point, any smooth landscape looks flat. The gradient gives you that flat piece:
$ f(a + Delta x, #h(2pt) b + Delta y) approx f(a, b) + f_x Delta x + f_y Delta y $

#ex[Estimate $f(2.01, 1.02)$ for $f = x^2 y + 3 y^3$, without a calculator.
+ Start: $f(2, 1) = 4 + 3 = 7$, with gradient $(4, 13)$
+ Changes: $Delta x = 0.01$, $Delta y = 0.02$
+ Estimate: $7 + 4(0.01) + 13(0.02) = 7 + 0.04 + 0.26 = bold(7.30)$

The true value is about $7.3045$, so the guess is off by less than 0.005.]

#key[
- Partial derivative: differentiate in one variable, freeze the others
- $nabla f$ = vector of all partials; it has *one entry per input*
- $nabla f$ points steepest uphill, $-nabla f$ steepest downhill
- $nabla f$ is perpendicular to the level curve
- $f("point" + delta) approx f("point") + nabla f dot delta$
]

== Your turn

+ $f(x, y) = 3 x^2 + 2 x y - y^2$. Find $nabla f$, then evaluate it at $(1, 2)$.
+ $f(x, y) = e^(x y)$. Find $nabla f$.
+ $f(x, y, z) = x y + y z^2$. Find $nabla f$ at $(1, 2, 3)$.
+ $f(x, y) = x^2 + 4 y^2$ at the point $(2, 1)$. In which direction is $f$ increasing fastest, and how steep is it? Give a direction that keeps $f$ unchanged.
+ Use the tangent plane at $(3, 4)$ to estimate $sqrt(3.02^2 + 3.99^2)$.

#pagebreak()

== Answers

*1.* $f_x = 6 x + 2 y$ and $f_y = 2 x - 2 y$, so $nabla f = (6 x + 2 y, #h(2pt) 2 x - 2 y)$. At $(1, 2)$: $(6 + 4, #h(2pt) 2 - 4) = bold((10, -2))$.
_Moving $x$ up raises $f$ quickly; moving $y$ up lowers it slightly._

*2.* Chain rule. The outside $e^("something")$ stays. The inside $x y$ has derivative $y$ (in $x$) and $x$ (in $y$):
$ nabla f = bold((y e^(x y), #h(3pt) x e^(x y))) $

*3.* $f_x = y$, #h(3pt) $f_y = x + z^2$, #h(3pt) $f_z = 2 y z$. At $(1, 2, 3)$: $(2, #h(2pt) 1 + 9, #h(2pt) 12) = bold((2, 10, 12))$.

*4.* $nabla f = (2 x, 8 y) = (4, 8)$ at $(2, 1)$.
- Fastest increase: direction $(4, 8)$, the same as $bold((1, 2))$
- Steepness: $sqrt(16 + 64) = sqrt(80) approx bold(8.94)$
- No change: anything perpendicular, such as $bold((2, -1))$. Check: $4 dot 2 + 8 dot (-1) = 0$ ✓

*5.* Let $f(x, y) = sqrt(x^2 + y^2)$. Then $f_x = x / sqrt(x^2 + y^2)$ and $f_y = y / sqrt(x^2 + y^2)$.
- At $(3, 4)$: $f = 5$ and $nabla f = (3/5, 4/5) = (0.6, 0.8)$
- Changes: $Delta x = 0.02$, $Delta y = -0.01$
- Estimate: $5 + 0.6(0.02) + 0.8(-0.01) = 5 + 0.012 - 0.008 = bold(5.004)$ #h(4pt) _(true value: 5.00405)_

#next[*Topic 3, the directional derivative.*]
