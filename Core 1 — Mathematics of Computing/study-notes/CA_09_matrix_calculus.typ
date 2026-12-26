#import "style.typ": *
#show: notes.with(topic: "Topic 9: Matrix calculus", subject: "Calculus")

= Topic 9: Matrix calculus
#subtitle[Gradients of vector and matrix formulas][Lecture 2, \#3 · Lecture 3, \#1 · 3 more]

#v(4pt)
A model can have thousands of parameters. Writing one partial derivative at a time is hopeless. Matrix calculus gives *all of them in one line*. There are only a few rules to learn, and most of them look like the ones you already know.

== 1. The shape rule

$ bold("The gradient has the same shape as the variable.") $

If $w$ is a vector with 5 entries, so is $nabla_w f$. If $W$ is a $3 times 4$ matrix, so is $nabla_W f$. Each entry answers: "if I nudge *this* parameter, how does the output change?" Checking shapes catches most mistakes.

== 2. Three rules for vectors

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Function*], [*Gradient*], [*Compare with one variable*]),
  [$a^T x$], [$a$], [$(a x)' = a$],
  [$x^T A x$], [$(A + A^T) x$, #h(3pt) or $2 A x$ if $A = A^T$], [$(a x^2)' = 2 a x$],
  [$norm(A x - b)^2$], [$2 A^T (A x - b)$], [$((a x - b)^2)' = 2 a (a x - b)$],
)

#ex(title: "Example: why the first rule is true")[$a = (3, 5)$: #h(3pt) $a^T x = 3 x_1 + 5 x_2$. The partial in $x_1$ is 3, and in $x_2$ it is 5. So the gradient is $(3, 5) = a$ ✓]

#ex(title: "Example: the second rule")[$A = mat(1, 2; 0, 3)$: #h(3pt) $x^T A x = x_1^2 + 2 x_1 x_2 + 3 x_2^2$.
- One at a time: $(2 x_1 + 2 x_2, #h(4pt) 2 x_1 + 6 x_2)$
- With the rule: $A + A^T = mat(2, 2; 2, 6)$, times $x$ gives $(2 x_1 + 2 x_2, #h(4pt) 2 x_1 + 6 x_2)$ ✓]

#warn[$nabla (x^T A x) = 2 A x$ is only true when $A$ is *symmetric*. Above, $2 A x = (2 x_1 + 4 x_2, #h(3pt) 6 x_2)$, which is wrong.]

== 3. The most useful one: least squares

Linear regression picks $x$ to make the squared error $norm(A x - b)^2$ as small as possible. Set the gradient to 0:
$ 2 A^T (A x - b) = 0 quad => quad bold(A^T A x = A^T b) $
These are the *normal equations* from Linear Algebra, Topic 7. There we found them with a right-angle argument. Here calculus gives the same answer.

#ex[Fit $y = C + D t$ to $(-1, 0), (0, 2), (1, 1)$. Start from the guess $C = 0, D = 0$.
$ A = mat(1, -1; 1, 0; 1, 1), quad b = vec(0, 2, 1), quad A x - b = vec(0, -2, -1) $
+ Gradient: $2 A^T (A x - b) = 2 vec(0 - 2 - 1, #h(3pt) 0 + 0 - 1) = vec(-6, -2)$
+ Both are negative, so $C$ and $D$ should both *increase*
+ At the solution $C = 1, D = 0.5$, the error is $A x - b = (0.5, -1, 0.5)$. The gradient is $2 (0.5 - 1 + 0.5, #h(3pt) -0.5 + 0 + 0.5) = (0, 0)$ ✓ the bottom of the bowl]

*The Hessian* of $norm(A x - b)^2$ is $2 A^T A$. It is always positive semidefinite, because $v^T A^T A v = norm(A v)^2 >= 0$. So least squares is convex: any solution you find is the best one.

== 4. When the variable is a matrix

#table(columns: (auto, auto, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Function*], [*Gradient in the matrix*], [*Note*]),
  [$a^T X b$], [$a b^T$], [column times row gives a matrix],
  [$tr(A X)$], [$A^T$], [$tr$ = sum of the diagonal],
  [$norm(X W - Y)_F^2$], [in $W$: #h(2pt) $2 X^T (X W - Y)$], [$norm(dot)_F^2$ = sum of all squared entries],
  [$log det X$], [$X^(-T)$], [inverse, then transpose; needs $det X > 0$],
)

#ex[$f(X) = a^T X b$ with $a = (1, 2)$ and $b = (3, 4)$.
- Written out: $f = 3 X_(11) + 4 X_(12) + 6 X_(21) + 8 X_(22)$
- So the gradient is $mat(3, 4; 6, 8)$, and $a b^T = vec(1, 2) mat(3, 4) = mat(3, 4; 6, 8)$ ✓ the same shape as $X$]

== 5. If you forget a rule

+ *Pretend everything is a number* and differentiate: $(x w - y)^2 -> 2 x (x w - y)$
+ *Fix the order and transposes* until the shape matches the variable: $2 X^T (X W - Y)$
+ *Test it* on a small case

Step 2 gives you a good guess, not a proof. Step 3 is what makes you sure.

#key[
- The gradient has the *same shape* as the variable
- $a^T x -> a$; #h(4pt) $x^T A x -> (A + A^T) x$; #h(4pt) $norm(A x - b)^2 -> 2 A^T (A x - b)$
- $a^T X b -> a b^T$; #h(4pt) $tr(A X) -> A^T$; #h(4pt) $log det X -> X^(-T)$
- Gradient $= 0$ for least squares gives $A^T A x = A^T b$; the Hessian is $2 A^T A$
]

#pagebreak()
== Your turn

+ *(Lecture 2, \#3)* Derive the gradient and Hessian of $f(w) = norm(X w - y)^2 + lambda norm(w)^2$. Show that the Hessian is positive definite for $lambda > 0$, so the minimum is unique.
+ *(Lecture 3, \#1)* Derive $nabla_W L$ for $L = norm(X W - Y)_F^2$, with $X$ of size $n times d$ and $W$ of size $d times k$. Check every shape.
+ Find the gradient of $f(x) = x^T mat(2, 1; 3, 4) x$ at $x = (1, 1)$.
+ Find the gradient of $f(x) = norm(x)^2$ and of $f(x) = norm(x)$, for $x != 0$.
+ $f(x) = 1/2 x^T A x - b^T x$ with $A = mat(3, 1; 1, 2)$, $b = (5, 5)$. Find the minimum.

#pagebreak()

== Answers

*1.* Treat the two parts separately.
- $norm(X w - y)^2$ has gradient $2 X^T (X w - y)$. #h(4pt) $lambda norm(w)^2 = lambda w^T w$ has gradient $2 lambda w$
$ nabla f = bold(2 X^T (X w - y) + 2 lambda w), quad quad H = bold(2 X^T X + 2 lambda I) $
Positive definite: for any $v != 0$,
$ v^T H v = 2 norm(X v)^2 + 2 lambda norm(v)^2 >= 2 lambda norm(v)^2 > 0 $
The bowl bends up in every direction, so the minimum is unique. Setting $nabla f = 0$ gives $w = (X^T X + lambda I)^(-1) X^T y$. _This is ridge regression._

*2.* Let $R = X W - Y$ (the errors). Then $L = sum_(i j) R_(i j)^2$.
- Nudging $W_(a b)$ changes $R_(i b)$ by $X_(i a)$, for every row $i$
- Chain rule, adding over all routes: $(partial L)/(partial W_(a b)) = sum_i 2 R_(i b) X_(i a) = 2 (X^T R)_(a b)$

So $nabla_W L = bold(2 X^T (X W - Y))$. #h(4pt) Shapes: $underbrace(X^T, d times n) #h(3pt) underbrace((X W - Y), n times k) = d times k$, the same as $W$ ✓

*3.* $A$ is not symmetric, so use $A + A^T = mat(4, 4; 4, 8)$. Times $(1, 1)$: $bold((8, 12))$.
Check: $f = 2 x_1^2 + 4 x_1 x_2 + 4 x_2^2$ has partials $4 + 4 = 8$ and $4 + 8 = 12$ ✓

*4.* $norm(x)^2 = x^T I x$ ⇒ gradient $bold(2 x)$. #h(4pt) For $norm(x) = sqrt(norm(x)^2)$, the chain rule gives $1 / (2 norm(x)) dot 2 x = bold(x / norm(x))$.
_This is a unit vector pointing away from the origin: moving straight out increases the distance at rate 1._

*5.* $A$ is symmetric, so $nabla f = A x - b = 0$, which means $3 x_1 + x_2 = 5$ and $x_1 + 2 x_2 = 5$. The solution is $bold(x = (1, 2))$.
$H = A$ has $det = 5 > 0$ and $a_(11) = 3 > 0$, so it is positive definite and this is the minimum ✓

#next[*Topic 10, backpropagation.*]
