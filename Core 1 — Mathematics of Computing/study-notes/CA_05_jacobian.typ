#import "style.typ": *
#show: notes.with(topic: "Topic 5: Jacobian", subject: "Calculus")

= Topic 5: The Jacobian
#subtitle[Many inputs, many outputs · chain rule as matrices][Lecture 2, \#2 and 4 more]

#v(4pt)
So far the output was one number. Now let a function return *several* numbers. A weather model takes (temperature, humidity) and returns (rain, wind, cloud). The *Jacobian* is a table that lists how *every output* reacts to *every input*.

== 1. The table

For $F: RR^n -> RR^m$ ($n$ inputs, $m$ outputs), $J$ is an $m times n$ matrix:
$ J_(i j) = (partial F_i)/(partial x_j) quad quad bold("rows = outputs, columns = inputs") $

Each row is the gradient of one output, written sideways.

#ex[$F(x, y) = (x^2 y, #h(4pt) x + y^2, #h(4pt) sin x)$: 2 inputs and 3 outputs, so $J$ is $3 times 2$.
#table(columns: (auto, auto, auto), inset: 6pt, stroke: 0.5pt + luma(200), fill: white,
  table.header([*Output*], [*in $x$*], [*in $y$*]),
  [$F_1 = x^2 y$], [$2 x y$], [$x^2$],
  [$F_2 = x + y^2$], [$1$], [$2 y$],
  [$F_3 = sin x$], [$cos x$], [$0$],
)
$ J = mat(2 x y, x^2; 1, 2 y; cos x, 0) $
The $0$ says that the third output ignores $y$ completely.]

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Function*], [*Shape of $J$*], [*Also known as*]),
  [1 input, 1 output], [$1 times 1$], [the ordinary derivative],
  [$n$ inputs, 1 output], [$1 times n$], [the gradient, lying on its side ($J = nabla f^T$)],
  [$F(x) = A x$], [same as $A$], [$J = A$: a linear map is its own derivative],
)

== 2. What it is for: predicting small changes

$ F(x + delta) approx F(x) + J delta $

#ex[$F(x, y) = (x^2 y, #h(3pt) x + y^2)$ at $(1, 2)$. The inputs change by $delta = (0.1, -0.1)$.
+ $F(1, 2) = (2, 5)$
+ $J = mat(2 x y, x^2; 1, 2 y) = mat(4, 1; 1, 4)$
+ $J delta = vec(4 dot 0.1 - 0.1, #h(3pt) 0.1 - 4 dot 0.1) = vec(0.3, -0.3)$, so the prediction is $(2.3, 4.7)$

The true value is $F(1.1, 1.9) = (2.299, 4.71)$. Very close ✓]

== 3. The chain rule becomes matrix multiplication

First apply $g$, then $f$. The Jacobians multiply, with the *last* function on the *left*:
$ J_(f compose g)(x) = J_f (g(x)) dot J_g (x) $
"Multiply along routes, add across routes" (Topic 4) is exactly what row × column does.

If the final output is a single number, turn it on its side to get a column gradient:
$ nabla (f compose g) = J_g^T #h(2pt) nabla f $

#ex[$J_g = mat(1, 2; 3, 4)$ and $nabla f = vec(1, -1)$ (evaluated at $g(x)$). Then
$ nabla (f compose g) = J_g^T nabla f = mat(1, 3; 2, 4) vec(1, -1) = vec(1 - 3, 2 - 4) = bold(vec(-2, -2)) $]

#warn[Forgetting the transpose. $J_g nabla f = vec(-1, -1)$ is a *different, wrong* answer, and because the matrix is square the shapes don't warn you.]

== 4. Elementwise functions

A neural network often applies the same function to each entry separately, such as $sigma(z) = (sigma(z_1), sigma(z_2), dots)$. Output 1 depends only on input 1, so everything off the diagonal is 0:
$ J = diag(sigma'(z_1), sigma'(z_2), dots) $
For a full layer $h = sigma(W x)$, the chain rule gives $J = diag(sigma'(W x)) #h(2pt) W$.

== 5. The determinant: how much area is stretched

When $J$ is square, $|det J|$ says how much a tiny patch of area grows (compare Linear Algebra, Topic 3). This is needed when you change variables in an integral.

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  ex[$F(x, y) = (2 x, 3 y)$: $J = mat(2, 0; 0, 3)$, $det J = 6$.
    Widths double and heights triple, so each patch becomes *6 times* larger.],
  box(width: 5.4cm, height: 2.9cm, {
    place(dx: 0.1cm, dy: 1.9cm, rect(width: 0.75cm, height: 0.75cm, fill: rgb("#dbe7f5"), stroke: 1pt + blue-c, align(center + horizon, text(size: 8.5pt)[1])))
    varrow((1.2, 1.2), (2.7, 1.2), 1cm, (0cm, 3.5cm), color: luma(100))
    place(dx: 1.55cm, dy: 1.85cm, text(size: 8.5pt)[$F$])
    place(dx: 3.2cm, dy: 0.4cm, rect(width: 1.5cm, height: 2.25cm, fill: rgb("#fdf3e6"), stroke: 1pt + orange-c, align(center + horizon, text(size: 8.5pt)[area 6])))
  }),
)

#key[
- $J$ is *outputs × inputs*; row $i$ is the gradient of output $i$
- $F(x + delta) approx F(x) + J delta$; #h(3pt) for $F = A x$, $J = A$
- Chain rule: $J_(f compose g) = J_f J_g$ (last function on the left)
- Scalar output: $nabla (f compose g) = J_g^T nabla f$ (*transpose!*)
- Elementwise function ⇒ diagonal Jacobian; #h(3pt) $|det J|$ = local area scale
]

#pagebreak()
== Your turn

+ *(Lecture 2, \#2)* Compute the Jacobian of polar-to-Cartesian, $(r, theta) -> (r cos theta, #h(2pt) r sin theta)$, and its determinant. Explain why $d x #h(2pt) d y = r #h(2pt) d r #h(2pt) d theta$.
+ $F: RR^5 -> RR^3$. What is the shape of $J$? And of the gradient of a function $RR^5 -> RR$?
+ $F(x, y, z) = (x y, #h(3pt) y + z^2)$. Find $J$ at $(1, 2, 3)$.
+ $g(x, y) = (x + y, #h(3pt) x y)$ and $f(u, v) = u^2 + v$. Find $nabla (f compose g)$ at $(1, 2)$ using $J_g^T nabla f$, then check it by substituting.
+ $h = "ReLU"(W x)$ with $W = mat(1, 2; -1, 1)$ and $x = (1, -1)$. ReLU keeps positive numbers and turns negative ones into 0, so its slope is 1 or 0. Find the Jacobian of $h$ with respect to $x$.

#pagebreak()

== Answers

*1.* Rows are the outputs $x, y$; columns are the inputs $r, theta$:
$ J = mat(cos theta, -r sin theta; sin theta, r cos theta), quad det J = r cos^2 theta + r sin^2 theta = bold(r) $

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  [*Why $r$?* Take a tiny patch: move out by $d r$ and turn by $d theta$. One side has length $d r$. The other is a piece of a circle of radius $r$, so its length is $r #h(2pt) d theta$. The area is $d r times r #h(2pt) d theta$. The same turn sweeps a longer arc far from the centre, so patches there are bigger.],
  box(width: 4.2cm, height: 3.2cm, {
    let o = (0.3cm, 2.9cm); let s = 1cm
    axes(4.2cm, 3.2cm, o)
    let P(r, a) = pt((r * calc.cos(a), r * calc.sin(a)), s, o)
    let a1 = 25deg; let a2 = 50deg
    let outer = range(0, 11).map(i => P(3.1, a1 + (a2 - a1) * i / 10))
    let inner = range(0, 11).map(i => P(2.2, a2 - (a2 - a1) * i / 10))
    place(polygon(fill: rgb("#fdf3e6"), stroke: 1pt + orange-c, ..outer, ..inner))
    place(line(start: o, end: P(2.2, a1), stroke: (paint: luma(140), thickness: 0.6pt, dash: "dashed")))
    place(line(start: o, end: P(2.2, a2), stroke: (paint: luma(140), thickness: 0.6pt, dash: "dashed")))
    place(dx: 2.65cm, dy: 1.85cm, text(size: 8.5pt)[$d r$])
    place(dx: 2.95cm, dy: 0.75cm, text(size: 8.5pt)[$r #h(1pt) d theta$])
  }),
)

*2.* $J$ is $bold(3 times 5)$ (outputs × inputs). The gradient has one entry per input: a vector with *5* entries.

*3.* $J = mat(y, x, 0; 0, 1, 2 z)$. At $(1, 2, 3)$: #h(3pt) $bold(mat(2, 1, 0; 0, 1, 6))$, a $2 times 3$ matrix ✓

*4.* At $(1, 2)$: $u = 3$, $v = 2$. #h(4pt) $J_g = mat(1, 1; y, x) = mat(1, 1; 2, 1)$ and $nabla f = vec(2 u, 1) = vec(6, 1)$.
$ J_g^T nabla f = mat(1, 2; 1, 1) vec(6, 1) = bold(vec(8, 7)) $
Check: $(x + y)^2 + x y$ has partials $2(x + y) + y = 6 + 2 = 8$ and $2(x + y) + x = 6 + 1 = 7$ ✓

*5.* $W x = vec(1 - 2, -1 - 1) = vec(-1, -2)$. Both entries are negative, so both slopes are 0:
$ J = diag(0, 0) #h(2pt) W = bold(mat(0, 0; 0, 0)) $
_Both neurons are "off", so small changes in $x$ have no effect on the output. In ML, a neuron that is off for every input is called a dead ReLU: it stops learning._

#next[*Topic 6, the Hessian and critical points.*]
