#import "style.typ": *
#show: notes.with(topic: "Topic 4: Chain rule", subject: "Calculus")

= Topic 4: The chain rule with several variables
#subtitle[Paths · adding contributions · implicit derivatives][5 problems at the end]

#v(4pt)
Often the inputs themselves depend on something else. Your electricity bill depends on temperature and on price, and *both* of those change with the time of year. How fast does the bill change with time? The change arrives by *two routes*, and you add them up.

== 1. One hidden variable

If $z = f(x, y)$, and $x$ and $y$ both depend on $t$:
$ (d z) / (d t) = f_x dot (d x) / (d t) + f_y dot (d y) / (d t) $

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  [
    *Draw the paths.* Start at $t$ and find every route to $z$.
    - *Along* one route: *multiply* the rates
    - *Across* different routes: *add* the results

    Here there are two routes: $t -> x -> z$ and $t -> y -> z$. This path rule works for every chain-rule question, however complicated.
  ],
  box(width: 6cm, height: 2.7cm, {
    let s = 1cm; let o = (0cm, 1.35cm)
    varrow((0.9, 0.2), (2.4, 0.75), s, o, color: orange-c)
    varrow((0.9, -0.2), (2.4, -0.75), s, o, color: blue-c)
    varrow((3.5, 0.75), (5.0, 0.2), s, o, color: orange-c)
    varrow((3.5, -0.75), (5.0, -0.2), s, o, color: blue-c)
    node-at(0.45cm, 1.35cm, $t$, w: 22pt); node-at(2.95cm, 0.55cm, $x$); node-at(2.95cm, 2.15cm, $y$); node-at(5.45cm, 1.35cm, $z$, w: 22pt)
    place(dx: 1.1cm, dy: 0.25cm, text(size: 8.5pt, fill: orange-c)[$x'(t)$])
    place(dx: 1.1cm, dy: 2.1cm, text(size: 8.5pt, fill: blue-c)[$y'(t)$])
    place(dx: 4.2cm, dy: 0.3cm, text(size: 8.5pt, fill: orange-c)[$f_x$])
    place(dx: 4.2cm, dy: 2.1cm, text(size: 8.5pt, fill: blue-c)[$f_y$])
  }),
)

#ex[$z = x^2 y$, with $x = t^2$ and $y = 3 t$. Find $(d z) / (d t)$ at $t = 1$.
+ Values: at $t = 1$, $x = 1$ and $y = 3$
+ Rates into $z$: #h(3pt) $f_x = 2 x y = 6$, #h(4pt) $f_y = x^2 = 1$
+ Rates from $t$: #h(3pt) $x' = 2 t = 2$, #h(4pt) $y' = 3$
+ Route 1: $6 dot 2 = 12$. #h(3pt) Route 2: $1 dot 3 = 3$. #h(3pt) Total: $12 + 3 = bold(15)$

*Check* by substituting first: $z = (t^2)^2 dot 3 t = 3 t^5$, so $z' = 15 t^4 = 15$ ✓]

== 2. Several hidden variables

If $x$ and $y$ depend on *two* variables $s$ and $t$, use the path rule once for each:
$ (partial z)/(partial s) = f_x (partial x)/(partial s) + f_y (partial y)/(partial s), quad quad
  (partial z)/(partial t) = f_x (partial x)/(partial t) + f_y (partial y)/(partial t) $

#ex[$z = x y$, with $x = s + t$ and $y = s - t$. Here $f_x = y$ and $f_y = x$.
- $(partial z)/(partial s) = y dot 1 + x dot 1 = (s - t) + (s + t) = bold(2 s)$
- $(partial z)/(partial t) = y dot 1 + x dot (-1) = (s - t) - (s + t) = bold(-2 t)$

*Check:* $z = (s + t)(s - t) = s^2 - t^2$ ✓ gives $2 s$ and $-2 t$]

== 3. A small neural network is a chain

One neuron takes an input $x$, multiplies by a weight $w$, squashes the result, and compares it with the target $y$:
$ z = w x, quad a = sigma(z), quad L = 1/2 (a - y)^2 $
Training needs $(partial L)/(partial w)$: *how does the error change if I nudge the weight?* There is one route, $w -> z -> a -> L$, so multiply:
$ (partial L)/(partial w) = underbrace((a - y), partial L slash partial a) dot underbrace(sigma'(z), partial a slash partial z) dot underbrace(x, partial z slash partial w) $

#ex[$x = 2$, $w = 0$, target $y = 1$.
+ Forward: $z = 0$, #h(3pt) $a = sigma(0) = 0.5$, #h(3pt) $L = 1/2 (0.5 - 1)^2 = 0.125$
+ Rates: $a - y = -0.5$, #h(3pt) $sigma'(0) = 0.5 dot 0.5 = 0.25$, #h(3pt) $x = 2$
+ Multiply: $-0.5 dot 0.25 dot 2 = bold(-0.25)$

#mean[the slope is negative, so *increasing* $w$ lowers the error. That is right: the output $0.5$ is too low and should move up towards 1.]]

== 4. Implicit derivatives

Sometimes $y$ is tied to $x$ by an equation $F(x, y) = 0$ that is hard to solve for $y$. You still get the slope:
$ (d y) / (d x) = - F_x / F_y quad quad (F_y != 0) $

*Why:* along the curve $F$ stays at 0, so its total change is 0: $F_x + F_y (d y)/(d x) = 0$. Rearrange.

#ex[Circle $x^2 + y^2 = 25$ at $(3, 4)$. Let $F = x^2 + y^2 - 25$: $F_x = 2 x = 6$, $F_y = 2 y = 8$.
$ (d y)/(d x) = -6/8 = bold(-0.75) $
Moving right on the upper part of the circle takes you down, so a negative slope makes sense ✓]

#key[
- Draw the paths: *multiply along* a route, *add across* routes
- $(d z)/(d t) = f_x x'(t) + f_y y'(t) = nabla f dot (x', y')$
- Implicit: $(d y)/(d x) = -F_x slash F_y$. Don't forget the *minus sign*
- Check by substituting first whenever the functions are simple
]

== Your turn

+ $z = x^2 + y^2$, with $x = cos t$ and $y = sin t$. Find $(d z)/(d t)$ and explain the answer.
+ $z = x y^2$, with $x = 2 t$ and $y = t + 1$. Find $(d z) / (d t)$ at $t = 1$.
+ $z = x^2 + y$, with $x = s t$ and $y = s + t$. Find $(partial z)/(partial s)$ and $(partial z)/(partial t)$.
+ For $x^2 + x y + y^2 = 7$, find the slope at $(1, 2)$.
+ One neuron with no squashing: $z = w x + b$, $L = 1/2 (z - y)^2$. With $x = 3$, $w = 1$, $b = 0$, $y = 5$, find $(partial L)/(partial w)$ and $(partial L)/(partial b)$. Should $w$ go up or down?

#pagebreak()

== Answers

*1.* $(d z)/(d t) = 2 x (-sin t) + 2 y (cos t) = -2 cos t sin t + 2 sin t cos t = bold(0)$.
The point moves around a circle of radius 1, so $z = x^2 + y^2 = 1$ never changes.

*2.* At $t = 1$: $x = 2$, $y = 2$. #h(4pt) $f_x = y^2 = 4$, #h(3pt) $f_y = 2 x y = 8$, #h(3pt) $x' = 2$, #h(3pt) $y' = 1$.
Total: $4 dot 2 + 8 dot 1 = bold(16)$. #h(4pt) Check: $z = 2 t (t + 1)^2$, so $z' = 2 (t + 1)^2 + 4 t (t + 1) = 8 + 8 = 16$ ✓

*3.* $f_x = 2 x = 2 s t$ and $f_y = 1$.
- $(partial z)/(partial s) = 2 s t dot t + 1 dot 1 = bold(2 s t^2 + 1)$
- $(partial z)/(partial t) = 2 s t dot s + 1 dot 1 = bold(2 s^2 t + 1)$

*4.* $F = x^2 + x y + y^2 - 7$. #h(3pt) $F_x = 2 x + y = 4$, #h(3pt) $F_y = x + 2 y = 5$. #h(3pt) So $(d y)/(d x) = bold(-4/5)$.

*5.* Forward: $z = 3$, so $z - y = -2$.
- $(partial L)/(partial w) = (z - y) dot x = -2 dot 3 = bold(-6)$
- $(partial L)/(partial b) = (z - y) dot 1 = bold(-2)$

The slope in $w$ is negative, so raising $w$ lowers the error: $w$ should go *up*. (The output 3 is below the target 5.)

#next[*Topic 5, the Jacobian.*]
