#import "style.typ": *
#show: notes.with(topic: "Topic 1: Derivatives refresher", subject: "Calculus")

= Topic 1: Derivatives refresher
#subtitle[Slope · rules · chain rule · max and min][6 problems at the end]

#v(4pt)
A *function* is a machine: put in a number $x$, get out a number $f(x)$. The *derivative* $f'(x)$ answers one question: *if I push $x$ up a tiny bit, how fast does the output change?*

Think of driving. Your position is $f$, and the speedometer reading is $f'$. All of the later topics repeat this idea with more than one input.

== 1. The derivative is a slope

Take a small step $h$, see how much $f$ changed, and divide. Then let the step shrink to 0:
$ f'(x) = lim_(h -> 0) (f(x + h) - f(x)) / h $

#grid(columns: (1fr, auto), gutter: 14pt, align: horizon,
  ex[$f(x) = x^2$ at $x = 1$, where $f(1) = 1$:
    - step $h = 0.1$: #h(3pt) $(1.21 - 1) / 0.1 = 2.1$
    - step $h = 0.01$: #h(3pt) $(1.0201 - 1) / 0.01 = 2.01$
    - as $h$ shrinks, the answer settles at $bold(2)$, so $f'(1) = 2$
    #mean[near $x = 1$, pushing $x$ up by 0.01 pushes $f$ up by about $2 times 0.01 = 0.02$.]],
  box(width: 4.4cm, height: 4.1cm, {
    let o = (1.5cm, 3.4cm); let s = 0.95cm
    axes(4.4cm, 4.1cm, o)
    plotfn(x => x * x, -1.3, 1.8, s, o, color: blue-c)
    plotfn(x => 2 * x - 1, 0.2, 2.1, s, o, color: orange-c, n: 1)
    dot-at((1, 1), s, o)
    label-at((-1.5, 2.6), s, o, $f = x^2$, color: blue-c)
    label-at((1.35, 1.1), s, o, [slope 2], color: orange-c)
  }),
)

#table(columns: (auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*$f'(x)$*], [*Meaning*]),
  [$> 0$], [$f$ is going up as $x$ grows],
  [$< 0$], [$f$ is going down as $x$ grows],
  [$= 0$], [flat: possibly the bottom of a valley or the top of a hill],
)

== 2. The derivatives to know by heart

#table(columns: (1fr,) * 8, inset: 6pt, align: center, stroke: 0.5pt + luma(200),
  [*$f$*], [number $c$], [$x$], [$x^n$], [$e^x$], [$ln x$], [$sin x$], [$cos x$],
  [*$f'$*], [$0$], [$1$], [$n x^(n-1)$], [$e^x$], [$1 slash x$], [$cos x$], [$-sin x$],
)

*Power rule in words:* bring the power down in front, then lower the power by 1. So $x^3 -> 3 x^2$.
It also handles roots and fractions: $sqrt(x) = x^(1/2) -> 1/2 x^(-1/2)$, and $1/x = x^(-1) -> -x^(-2)$.

== 3. Combining rules

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Rule*], [*Formula*], [*Example*]),
  [Sum], [$(f + g)' = f' + g'$], [$(x^2 + sin x)' = 2 x + cos x$],
  [Constant], [$(c f)' = c f'$], [$(5 x^3)' = 15 x^2$],
  [Product], [$(f g)' = f' g + f g'$], [$(x e^x)' = 1 dot e^x + x e^x$],
  [Quotient], [$(f / g)' = (f' g - f g') / g^2$], [$(x / (x + 1))' = ((x + 1) - x) / (x + 1)^2 = 1 / (x + 1)^2$],
)

#warn[$(f g)'$ is *not* $f' g'$. Test it: $(x dot x)' = 2 x$, but $1 dot 1 = 1$.]

== 4. The chain rule: a function inside a function

For $f(g(x))$: take the derivative of the *outside* (leave the inside alone), then multiply by the derivative of the *inside*.
$ (f(g(x)))' = f'(g(x)) dot g'(x) $

*Why multiply?* If gear A turns gear B 3 times as fast, and B turns C twice as fast, then A turns C $3 times 2 = 6$ times as fast. Rates along a chain multiply.

#ex[$y = (3 x + 1)^2$
+ Outside: $("something")^2$, with derivative $2 dot "something" = 2(3 x + 1)$
+ Inside: $3 x + 1$, with derivative $3$
+ Multiply: $y' = 2 (3 x + 1) dot 3 = bold(6(3 x + 1))$

*Check* by expanding: $y = 9 x^2 + 6 x + 1$, so $y' = 18 x + 6 = 6(3 x + 1)$ ✓]

#ex[$y = e^(-x^2)$: the outside $e^("something")$ stays the same, and the inside $-x^2$ gives $-2 x$. So $y' = bold(-2 x e^(-x^2))$.]

== 5. Finding a maximum or minimum

The *second derivative* $f''$ is the derivative of the derivative. It tells you how the curve bends.

+ Solve $f'(x) = 0$. These flat places are called *critical points*.
+ At each one: $f'' > 0$ means it bends up (*minimum*), and $f'' < 0$ means it bends down (*maximum*). If $f'' = 0$, this test can't decide.

#ex[$f(x) = x^3 - 3 x$
+ $f' = 3 x^2 - 3 = 0$ ⇒ $x^2 = 1$ ⇒ $x = 1$ or $x = -1$
+ $f'' = 6 x$: #h(3pt) at $x = 1$ it is $6 > 0$ ⇒ *minimum*; #h(3pt) at $x = -1$ it is $-6 < 0$ ⇒ *maximum*]

*Why ML cares:* training means finding the parameter values that make the error smallest. That is this recipe with millions of inputs.

#key[
- $f'(x)$ = slope = how fast the output changes per unit of input
- Power rule: $x^n -> n x^(n - 1)$; #h(3pt) $e^x -> e^x$; #h(3pt) $ln x -> 1 slash x$
- Product: $f' g + f g'$. #h(3pt) Chain: outside$'$ (inside) $times$ inside$'$
- Max or min: solve $f' = 0$, then look at the sign of $f''$
]

#pagebreak()
== Your turn

Try each one on paper before you look at the answers on the next page. In later topics, problems marked _(Lecture ...)_ come from your lecture pack; all the others are extra practice.

+ $f(x) = 4 x^3 - 5 x + 7$. Find $f'(x)$ and $f'(1)$. Is $f$ going up or down at $x = 1$?
+ Differentiate $x^2 e^x$.
+ Differentiate $(x^2 + 1)^3$.
+ Differentiate $ln(1 + x^2)$.
+ Let $sigma(z) = 1 / (1 + e^(-z))$ (the _sigmoid_, used in neural networks). Show that $sigma' = sigma (1 - sigma)$.
+ Find and classify the critical points of $f(x) = x^2 - 4 x + 1$.

#pagebreak()

== Answers

*1.* $f'(x) = 12 x^2 - 5$ (the constant 7 disappears). $f'(1) = 12 - 5 = bold(7)$, which is positive, so $f$ is *going up*.

*2.* Product rule with $f = x^2$ and $g = e^x$: #h(4pt) $2 x dot e^x + x^2 dot e^x = bold(x (x + 2) e^x)$.

*3.* Outside: $3 ("something")^2$. Inside: $2 x$. Multiply: $3 (x^2 + 1)^2 dot 2 x = bold(6 x (x^2 + 1)^2)$.

*4.* Outside: $1 slash "something"$. Inside: $2 x$. Multiply: $bold((2 x) / (1 + x^2))$.

*5.* Write $sigma = (1 + e^(-z))^(-1)$ and use the chain rule:
- Outside: $-(1 + e^(-z))^(-2)$. #h(4pt) Inside: $-e^(-z)$.
- Multiply: $sigma' = e^(-z) / (1 + e^(-z))^2 = 1 / (1 + e^(-z)) dot e^(-z) / (1 + e^(-z))$
- The first factor is $sigma$. The second is $((1 + e^(-z)) - 1) / (1 + e^(-z)) = 1 - sigma$.

So $sigma' = sigma (1 - sigma)$ ✓. At $z = 0$: $sigma = 0.5$ and $sigma' = 0.25$, its steepest point.

*6.* $f' = 2 x - 4 = 0$ ⇒ $x = 2$. $f'' = 2 > 0$ ⇒ *minimum*, with value $f(2) = 4 - 8 + 1 = bold(-3)$.

#next[*Topic 2, partial derivatives and the gradient.*]
