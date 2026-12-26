#import "style.typ": *
#show: notes.with(topic: "Topic 8: Gradient descent & Newton", subject: "Calculus")

= Topic 8: Gradient descent and Newton's method
#subtitle[Walking downhill · learning rate · conditioning][5 problems at the end]

#v(4pt)
You are on a hill in thick fog and want to reach the valley. You can't see far, but you can feel the slope under your feet. *Gradient descent:* step in the steepest downhill direction, then repeat. *Newton's method:* also feel how the ground bends, and jump to where the bottom should be.

This is how models are trained. The "height" is the error, and the "position" is the list of parameters.

== 1. Gradient descent

$ x_"new" = x - eta #h(2pt) nabla f(x) $

- $nabla f$ points uphill, so the *minus* sign takes you downhill
- $eta$ ("eta") is the *learning rate* or step size. You choose it

#ex[$f(x) = x^2$, so $f'(x) = 2 x$. Start at $x = 4$; the minimum is at 0.
#table(columns: (auto, auto, auto, 1fr), inset: 6pt, stroke: 0.5pt + luma(200), fill: white,
  table.header([*$eta$*], [*Each step multiplies $x$ by*], [*Path*], [*Result*]),
  [$0.05$], [$1 - 0.1 = 0.9$], [$4, 3.6, 3.24, 2.92, dots$], [works, but slowly],
  [$0.25$], [$1 - 0.5 = 0.5$], [$4, 2, 1, 0.5, dots$], [good],
  [$0.9$], [$1 - 1.8 = -0.8$], [$4, -3.2, 2.56, -2.05, dots$], [jumps from side to side, still works],
  [$1.1$], [$1 - 2.2 = -1.2$], [$4, -4.8, 5.76, -6.91, dots$], [*blows up*],
)
First step for $eta = 0.25$: #h(3pt) $4 - 0.25 dot (2 dot 4) = 4 - 2 = 2$.]

== 2. The learning-rate limit

Take the quadratic $f(x) = 1/2 x^T A x - b^T x$, with $A$ symmetric and positive definite. Then:
$ nabla f = A x - b, quad quad H = A, quad quad "minimum at" x^* = A^(-1) b $
Along each eigenvector of $A$, one step multiplies the distance to the minimum by $(1 - eta lambda_i)$. To shrink, that number must lie between $-1$ and $1$ for *every* eigenvalue:
$ bold(eta < 2 / lambda_max) $

#mean[the direction with the *sharpest* bend sets the speed limit for all directions.]

#ex[$f(x, y) = x^2 + 4 y^2$. #h(3pt) $H = diag(2, 8)$, so $lambda_max = 8$ and the limit is $eta < 2 slash 8 = bold(0.25)$.

Start at $(4, 1)$ with $eta = 0.1$:
+ $nabla f = (2 x, 8 y) = (8, 8)$
+ New point: $(4, 1) - 0.1 (8, 8) = bold((3.2, 0.2))$
+ The height $f$ dropped from $16 + 4 = 20$ to $10.24 + 0.16 = 10.4$ ✓

$y$ is nearly solved (factor $0.2$) while $x$ is still far away (factor $0.8$). One learning rate has to serve both.]

== 3. The condition number: why training can be slow

$ kappa = lambda_max / lambda_min quad quad "best fixed step:" #h(3pt) eta^* = 2 / (lambda_max + lambda_min) quad quad "distance factor per step:" #h(3pt) rho = (kappa - 1) / (kappa + 1) $

- $kappa = 1$: a perfectly round bowl. $rho = 0$, so you arrive in one step
- $kappa$ large: a long, narrow valley. $rho$ is close to 1, so you zig-zag and progress is slow

#ex[For $H = diag(2, 8)$: #h(3pt) $kappa = 4$, #h(3pt) $eta^* = 2 slash 10 = 0.2$, #h(3pt) $rho = 3 slash 5 = 0.6$. Each step keeps 60% of the distance to the minimum. Both directions now have the same factor size: $1 - 0.4 = 0.6$ and $1 - 1.6 = -0.6$ ✓]

*Number of steps* to shrink the distance to a fraction $epsilon$, for large $kappa$: #h(3pt) $k approx 1/2 kappa ln(1 slash epsilon)$. Ten times the conditioning costs about ten times the steps.

*In practice:* rescale your input features to a similar size. That lowers $kappa$ and speeds up training.

== 4. Newton's method

Build the quadratic model from Topic 7, and jump straight to its minimum. Setting the model's gradient $nabla f + H delta$ to 0 gives:
$ H delta = -nabla f quad => quad delta = -H^(-1) nabla f $

#ex[Same function, same start $(4, 1)$: $nabla f = (8, 8)$, $H = diag(2, 8)$.
+ $delta = -(8/2, #h(2pt) 8/8) = (-4, -1)$
+ New point: $(4, 1) + (-4, -1) = bold((0, 0))$, the exact minimum *in one step*

The model also predicts how much $f$ will drop: $1/2 nabla f^T H^(-1) nabla f = 1/2 (64/2 + 64/8) = 1/2 (32 + 8) = 20$. The real drop is $20 - 0 = 20$ ✓]

This is exact only because $f$ is a quadratic. On other functions, repeat the step.

#table(columns: (auto, 1fr, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([], [*Gradient descent*], [*Newton*]),
  [Uses], [slope only], [slope and bend],
  [Cost per step], [cheap], [expensive: solve an $n times n$ system],
  [Number of steps], [many, grows with $kappa$], [few, once you are close],
  [Used for], [neural networks (huge $n$)], [small and medium problems],
)

#warn[Newton looks for a *flat point*, not for a minimum. If $H$ has a negative eigenvalue, the step can lead you uphill to a maximum or a saddle. Check that $H$ is positive definite.]

#key[
- GD: $x_"new" = x - eta nabla f$; stable only if $eta < 2 slash lambda_max$
- $kappa = lambda_max slash lambda_min$; best $eta^* = 2 slash (lambda_max + lambda_min)$, rate $(kappa - 1) slash (kappa + 1)$
- Newton: solve $H delta = -nabla f$; exact in one step on a (positive definite) quadratic
- $1/2 x^T A x - b^T x$ has gradient $A x - b$ and Hessian $A$ ($A$ symmetric)
]

#pagebreak()
== Your turn

+ $f(x) = (x - 3)^2$, start at $x = 0$, $eta = 0.25$. Do three steps of gradient descent.
+ $f(x, y) = 1/2 (10 x^2 + y^2)$. Find the largest stable $eta$, then $kappa$, the best $eta^*$ and the rate $rho$.
+ For the same $f$, do one gradient-descent step and one Newton step from $(1, 1)$. Use $eta = 0.1$ for gradient descent.
+ $f(x) = x^4$, start at $x = 3$. Do one Newton step. Why doesn't it reach the minimum in one step?
+ About how many steps does gradient descent need for $kappa = 100$ and $epsilon = 10^(-6)$? Use $ln(10^6) approx 13.8$.

#pagebreak()

== Answers

*1.* $f' = 2(x - 3)$.
- Step 1: $0 - 0.25 dot (-6) = bold(1.5)$
- Step 2: $1.5 - 0.25 dot (-3) = bold(2.25)$
- Step 3: $2.25 - 0.25 dot (-1.5) = bold(2.625)$

The distance to 3 halves each time: $3, 1.5, 0.75, 0.375$. (The factor is $1 - 0.25 dot 2 = 0.5$.)

*2.* $H = diag(10, 1)$, so $lambda_max = 10$ and $lambda_min = 1$.
- Limit: $eta < 2 slash 10 = bold(0.2)$
- Condition number: $kappa = 10 slash 1 = bold(10)$
- Best step: $eta^* = 2 slash (10 + 1) approx bold(0.182)$
- Rate: $rho = 9 slash 11 approx bold(0.82)$: each step keeps 82% of the distance to the minimum

*3.* $nabla f = (10 x, y) = (10, 1)$ at $(1, 1)$.
- GD: $(1, 1) - 0.1 (10, 1) = bold((0, 0.9))$. Perfect in $x$, hardly any progress in $y$
- Newton: $delta = -(10/10, 1/1) = (-1, -1)$ ⇒ $bold((0, 0))$, done

*4.* $f' = 4 x^3 = 108$ and $f'' = 12 x^2 = 108$. #h(3pt) $delta = -108 / 108 = -1$, so the new point is $bold(2)$.
$x^4$ is not a quadratic, so the quadratic model is only an approximation. In general each step gives $x - x/3 = 2/3 x$.

*5.* $k approx 1/2 dot 100 dot 13.8 = bold(690)$ steps.

#next[*Topic 9, matrix calculus.*]
