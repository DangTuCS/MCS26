#import "style.typ": *
#show: notes.with(topic: "Topic 7: Taylor approximation", subject: "Calculus")

= Topic 7: Taylor approximation
#subtitle[Linear model · quadratic model · size of the error][Lecture 2, \#4 and 4 more]

#v(4pt)
A Taylor approximation replaces a complicated function with a simple one that behaves the same *near one point*. Like a street map, it ignores the curve of the Earth, and that is fine as long as you stay in one city.

== 1. One variable

Near a point $x$, take a small step $h$:
$ f(x + h) approx underbrace(f(x), "where you are") + underbrace(f'(x) h, "slope") + underbrace(1/2 f''(x) h^2, "bend") $

Stop after the slope for the *linear* model. Include the bend for the *quadratic* model.

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  ex[Estimate $e^(0.1)$, starting from $x = 0$.
    + $f = f' = f'' = e^x$, and all of them equal 1 at $x = 0$
    + Linear: $1 + 0.1 = 1.1$
    + Quadratic: $1 + 0.1 + 0.01/2 = bold(1.105)$

    True value: $1.10517$. The linear error is about $0.005$, and the quadratic error only about $0.0002$.],
  box(width: 5cm, height: 4.6cm, {
    let o = (2.3cm, 3.9cm); let s = 1cm
    axes(5cm, 4.6cm, o)
    plotfn(x => 1 + x, -1.6, 1.9, s, o, color: luma(130), n: 1, thickness: 1pt)
    plotfn(x => 1 + x + x * x / 2, -2.1, 1.45, s, o, color: orange-c, dash: "dashed", thickness: 1.2pt)
    plotfn(x => calc.exp(x), -2.1, 1.3, s, o, color: blue-c)
    dot-at((0, 1), s, o)
    label-at((0.6, 3.6), s, o, $e^x$, color: blue-c)
    label-at((-2.25, 1.75), s, o, [quadratic], color: orange-c, size: 8.5pt)
    label-at((1.55, 2.25), s, o, [linear], color: luma(110), size: 8.5pt)
  }),
)

*Series worth memorizing* (all near $x = 0$):
#table(columns: (1fr, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  [$e^x approx 1 + x + x^2 / 2$], [$ln(1 + x) approx x - x^2 / 2$],
  [$sin x approx x - x^3 / 6$], [$cos x approx 1 - x^2 / 2$],
  [$(1 + x)^a approx 1 + a x$], [$1 / (1 - x) approx 1 + x + x^2$],
)

== 2. Several variables

The same three pieces. The gradient takes the place of the slope, and the Hessian the place of the bend. With a small step $delta$:
$ f(x + delta) approx f(x) + nabla f^T delta + 1/2 delta^T H delta $

Written out for two variables, with $delta = (h, k)$:
$ f approx f(a, b) + f_x h + f_y k + 1/2 (f_(x x) h^2 + 2 f_(x y) h k + f_(y y) k^2) $

#ex[$f(x, y) = x^2 y$ near $(1, 2)$. Estimate $f(1.1, 2.1)$, so $h = k = 0.1$.
+ Value: $f(1, 2) = 2$
+ Slope: $nabla f = (2 x y, x^2) = (4, 1)$ ⇒ $4(0.1) + 1(0.1) = 0.5$
+ Bend: $H = mat(2 y, 2 x; 2 x, 0) = mat(4, 2; 2, 0)$ ⇒ $1/2 (4 dot 0.01 + 2 dot 2 dot 0.01 + 0) = 0.04$

Linear: $2.5$. #h(6pt) Quadratic: $bold(2.54)$. #h(6pt) True: $1.21 dot 2.1 = 2.541$ ✓]

#warn[Two easy slips: forgetting the $1/2$, and counting the mixed term $f_(x y) h k$ only once. It appears twice, because $H$ contains both $f_(x y)$ and $f_(y x)$.]

== 3. How big is the error?

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Model*], [*Error*], [*If you make the step 10 times smaller, the error gets*]),
  [linear], [$O(norm(delta)^2)$], [about *100* times smaller],
  [quadratic], [$O(norm(delta)^3)$], [about *1000* times smaller],
)
$O(norm(delta)^2)$ is read "order delta squared": for small steps, the error is at most some constant times $norm(delta)^2$.

*In your Week 5 lab* you plot the error against the step size with both axes logarithmic. The power becomes the *slope of the line*: slope 2 for the linear model, slope 3 for the quadratic. If you see slope 1, your gradient is wrong. If the quadratic model gives slope 2, your Hessian is wrong.

*Exact case:* if $f$ is itself a quadratic, the quadratic model has no error at all.

#key[
- $f(x + delta) approx f(x) + nabla f^T delta + 1/2 delta^T H delta$
- Value, then slope, then bend. Don't forget the $1/2$
- Linear error $O(norm(delta)^2)$; quadratic error $O(norm(delta)^3)$
- Only trust it *near* the point you expanded around
- Linear model → gradient descent; quadratic model → Newton's method (Topic 8)
]

== Your turn

+ *(Lecture 2, \#4)* Write the second-order Taylor expansion of $f(x, y) = e^x cos y$ at $(0, 0)$ and use it to estimate $f(0.1, 0.2)$. Compare with the true value $1.08314$.
+ Estimate $sqrt(1.04)$ with the linear and the quadratic model of $sqrt(1 + x)$ at 0.
+ Find the quadratic model of $f(x, y) = ln(1 + x + 2 y)$ at $(0, 0)$.
+ The quadratic model has error $8 times 10^(-4)$ for a step of size $0.1$. Roughly what error do you expect for a step of size $0.05$?
+ Find the quadratic model of $f(x, y) = 3 + x - 2 y + x^2 + x y$ at $(0, 0)$ without doing any calculation. Why is it possible?

#pagebreak()

== Answers

*1.* Everything is evaluated at $(0, 0)$, where $e^0 = 1$, $cos 0 = 1$, $sin 0 = 0$:
- $f = 1$; #h(4pt) $f_x = e^x cos y = 1$; #h(4pt) $f_y = -e^x sin y = 0$
- $f_(x x) = e^x cos y = 1$; #h(4pt) $f_(x y) = -e^x sin y = 0$; #h(4pt) $f_(y y) = -e^x cos y = -1$

$ f(x, y) approx bold(1 + x + 1/2 x^2 - 1/2 y^2) $
At $(0.1, 0.2)$: $1 + 0.1 + 0.005 - 0.02 = bold(1.085)$. The true value is $1.08314$, so the error is about $0.0019$.

*2.* $f = (1 + x)^(1/2)$, $f' = 1/2 (1 + x)^(-1/2)$, $f'' = -1/4 (1 + x)^(-3/2)$. At 0 these are $1, 1/2, -1/4$.
- Linear: $1 + 1/2 (0.04) = bold(1.02)$
- Quadratic: $1.02 + 1/2 (-1/4)(0.0016) = 1.02 - 0.0002 = bold(1.0198)$ #h(4pt) _(true: 1.019804)_

*3.* Use $ln(1 + u) approx u - u^2 / 2$ with $u = x + 2 y$:
$ f approx (x + 2 y) - 1/2 (x + 2 y)^2 = bold(x + 2 y - 1/2 x^2 - 2 x y - 2 y^2) $
_Reusing a known series is much faster than computing five derivatives._

*4.* The error behaves like (step)$""^3$. Halving the step divides the error by $2^3 = 8$: about $bold(1 times 10^(-4))$.

*5.* The model is $f$ *itself*: $3 + x - 2 y + x^2 + x y$. The function is already a quadratic, so its quadratic model at any point is exact.

#next[*Topic 8, gradient descent and Newton's method.*]
