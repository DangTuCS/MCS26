// Mathematics of Computing — 2-page A4 cheatsheet
// Build: typst compile MoC_cheatsheet.typ

#set page(paper: "a4", margin: (x: 6mm, y: 6mm), columns: 3)
#set columns(gutter: 3.5mm)
#set text(font: ("Helvetica Neue", "Helvetica", "Arial"), size: 10pt, lang: "en")
#set par(leading: 0.42em, spacing: 0.5em, justify: false)
#set list(indent: 0pt, body-indent: 2.5pt, spacing: 0.42em, marker: text(fill: luma(120))[•])
#show math.equation: set text(size: 1.03em)

#let c-alg = rgb("#1f5fa8")
#let c-cal = rgb("#b5541c")
#let c-prb = rgb("#2e7d4f")
#let c-sta = rgb("#6a3d9a")

#let sec(t, c) = block(width: 100%, fill: c, inset: (x: 3pt, y: 2.4pt), radius: 1.5pt,
  above: 5pt, below: 3pt, text(fill: white, weight: "bold", size: 1.15em, t))
#let topic(t, c) = block(above: 4.5pt, below: 2pt, sticky: true,
  text(fill: c, weight: "bold", size: 1.08em, t))
#let A(t) = topic(t, c-alg)
#let C(t) = topic(t, c-cal)
#let P(t) = topic(t, c-prb)
#let S(t) = topic(t, c-sta)
#let ex(body) = block(width: 100%, fill: luma(242), inset: (x: 2.5pt, y: 2pt), radius: 1.2pt,
  above: 2.5pt, below: 2pt, text(size: 0.95em)[*Ex.* #body])

#let EE = math.bb("E")
#let Var = math.op("Var")
#let Cov = math.op("Cov")
#let tr = math.op("tr")
#let rank = math.op("rank")
#let diag = math.op("diag")
#let span = math.op("span")
#let argmax = math.op("arg max", limits: true)

#place(top + center, scope: "parent", float: true, clearance: 3pt)[
  #text(size: 10pt, weight: "bold")[Mathematics of Computing — Cheatsheet]
  #h(6pt) #text(size: 6.5pt, fill: luma(100))[Linear Algebra · Multivariable Calculus · Probability & Statistics]
]

// ===================================================================
#sec([LINEAR ALGEBRA], c-alg)

#A[Vectors, angle, norms]
- $u dot v = sum_i u_i v_i = norm(u) norm(v) cos theta$ #h(2pt) ⇒ #h(2pt) $cos theta = (u dot v)/(norm(u) norm(v))$
- Orthogonal ⇔ $u dot v = 0$. #h(3pt) Cauchy–Schwarz: $|u dot v| <= norm(u) norm(v)$
- $norm(x)_1 = sum |x_i|$, #h(2pt) $norm(x)_2 = sqrt(sum x_i^2)$, #h(2pt) $norm(x)_oo = max |x_i|$. #h(2pt) Unit: $u slash norm(u)$
#ex[$(1,1,0), (1,0,1)$: $cos theta = 1/(sqrt(2) sqrt(2)) = 1/2 => theta = 60 degree$]

#A[Determinant & inverse]
- $mat(a, b; c, d)^(-1) = 1/(a d - b c) mat(d, -b; -c, a)$ #h(3pt) Gauss–Jordan: $[A | I] -> [I | A^(-1)]$
- *Invertible* ⇔ $det A != 0$ ⇔ $rank A = n$ ⇔ no $lambda = 0$ ⇔ $A x = 0$ only for $x = 0$
- $(A B)^(-1) = B^(-1) A^(-1)$, #h(2pt) $(A^T)^(-1) = (A^(-1))^T$, #h(2pt) $det A^(-1) = 1 slash det A$
- $det(A B) = det A det B$, #h(1pt) $det A^T = det A$, #h(1pt) $det(c A) = c^n det A$
- Triangular: $det$ = product of diagonal. Row swap flips sign. $det = plus.minus$ product of pivots
- Cramer: $x_i = det A_i slash det A$ ($A_i$: column $i$ replaced by $b$)

#A[Orthogonal matrices]
- $Q^T Q = I$ ⇒ $Q^(-1) = Q^T$; columns are orthonormal
- Keep length & angle: $norm(Q x) = norm(x)$. #h(2pt) $det Q = plus.minus 1$ (+1 rotation, −1 reflection)
- Rotation $mat(cos theta, -sin theta; sin theta, cos theta)$. #h(2pt) Product of orthogonal is orthogonal

#A[Span, independence, basis, rank]
- $span{v_i}$ = all combos $sum c_i v_i$. #h(2pt) Independent ⇔ ($sum c_i v_i = 0 => $ all $c_i = 0$)
- $n$ vectors are a basis of $RR^n$ ⇔ $det[v_1 dots v_n] != 0$. More than $n$ vectors in $RR^n$ ⇒ dependent
- $rank$ = \# pivots = dim col space = dim row space = \# nonzero $sigma_i$
- Rank–nullity: $rank A + dim N(A) = n$ (\# columns)
- $A x = b$ solvable ⇔ $rank A = rank [A | b]$; unique ⇔ also $rank A = n$; else $oo$ many
#ex[$(1,2,3), (4,5,6), (7,8,9)$: $a_1 - 2 a_2 + a_3 = 0$ ⇒ dependent, rank 2]

#A[Gram–Schmidt & $A = Q R$]
- $q_1 = a_1 / norm(a_1)$; #h(2pt) $v_k = a_k - sum_(j<k) (q_j dot a_k) q_j$, #h(2pt) $q_k = v_k / norm(v_k)$
- Subtract projections onto directions already built, then normalize
- $A = Q R$, #h(1pt) $R = Q^T A$ upper triangular, #h(1pt) $R_(i k) = q_i dot a_k$, #h(1pt) $R_(k k) = norm(v_k)$
- $v_k = 0$ ⇒ $a_k$ depends on earlier vectors (Gram–Schmidt finds the rank)
#ex[$a_1 = (1,0,1), a_2 = (1,1,0)$: $q_1 = 1/sqrt(2) (1,0,1)$; $v_2 = a_2 - 1/2 (1,0,1) = (1/2, 1, -1/2)$, $q_2 = 1/sqrt(6) (1,2,-1)$. Check $q_1 dot q_2 = 0$]

#A[Projection]
- Onto line $a$: $p = (a^T b)/(a^T a) a$, #h(2pt) $P = (a a^T)/(a^T a)$ (rank 1, trace 1)
- Onto col($A$): $P = A (A^T A)^(-1) A^T$; #h(2pt) orthonormal $Q$: $P = Q Q^T$
- $P^2 = P$, $P^T = P$. Error $e = b - p$ is $perp$ to col($A$)
#ex[$b = (3,4)$ onto $a = (1,1)$: $hat(x) = 7/2$, $p = (3.5, 3.5)$, $e = (-0.5, 0.5) perp a$]

#A[Least squares]
- $min norm(A x - b)^2$ ⇒ *normal equations* $A^T A hat(x) = A^T b$, #h(2pt) $hat(x) = (A^T A)^(-1) A^T b$
- With $A = Q R$: $R hat(x) = Q^T b$ (more stable; $A^T A$ squares $kappa$)
- Line $y = C + D t$: $A = [bold(1) | t]$, unknowns $(C, D)$. Residual $perp$ every column
- Ridge: $(A^T A + lambda I) x = A^T b$, invertible for every $lambda > 0$
- $kappa(A) = sigma_max / sigma_min$: lose about $log_10 kappa$ digits
#ex[Fit $(-1,0), (0,1), (1,5)$: $A^T A = diag(3,2)$, $A^T b = (6,5)$ ⇒ $C = 2, D = 2.5$]

#A[Eigenvalues & eigenvectors]
- $A v = lambda v$, $v != 0$: $A$ only *scales* direction $v$ by $lambda$ (no turning)
- Solve $det(A - lambda I) = 0$, then $(A - lambda I) v = 0$
- 2×2: $lambda^2 - (tr A) lambda + det A = 0$. #h(2pt) $sum lambda_i = tr A$, #h(2pt) $product lambda_i = det A$
- Triangular ⇒ $lambda$ = diagonal. #h(2pt) $A^k$: $lambda^k$; #h(1pt) $A^(-1)$: $1 slash lambda$; #h(1pt) $A + c I$: $lambda + c$ (same $v$)
- $A = S Lambda S^(-1)$ needs $n$ independent eigvecs ($mat(0,1;0,0)$ fails); $A^k = S Lambda^k S^(-1)$
- *Symmetric*: real $lambda$, orthonormal eigvecs, $A = Q Lambda Q^T = sum lambda_i q_i q_i^T$; rank = \# nonzero $lambda$
- $x^T A x$: all $lambda > 0$ PD (bowl); $lambda >= 0$ PSD; mixed signs indefinite (saddle). 2×2 PD ⇔ $a_(11) > 0$, $det > 0$
- Meaning of $lambda$: $|lambda| > 1$ stretch, $< 1$ shrink, $0$ crush (singular), $< 0$ flip
- Markov: $lambda = 1$ gives steady state; error shrinks like $|lambda_2|^k$
- SVD $A = U Sigma V^T$, $sigma_i = sqrt(lambda_i (A^T A))$; $norm(A)_2 = sigma_1$, $norm(A)_F = sqrt(sum sigma_i^2)$; best rank-$k$ error $= sigma_(k+1)$
#ex[$mat(2,1;1,2)$: $(2-lambda)^2 - 1 = 0$ ⇒ $lambda = 3$, $v = (1,1)$; $lambda = 1$, $v = (1,-1)$. Check $tr = 4$, $det = 3$]

// ===================================================================
#sec([MULTIVARIABLE CALCULUS], c-cal)

#C[Partial derivatives & gradient]
- $f_x = (partial f)/(partial x)$: differentiate in $x$, hold the other variables constant
- $nabla f = ((partial f)/(partial x_1), dots, (partial f)/(partial x_n))$: direction of steepest ascent, $perp$ level sets
- Differentiable: $f(x + delta) = f(x) + nabla f^T delta + o(norm(delta))$. Partials exist $arrow.double.not$ differentiable
#ex[$f = x^2 y + 3 y^3$: $nabla f = (2 x y, #h(1pt) x^2 + 9 y^2)$, $nabla f(2,1) = (4, 13)$]

#C[Directional derivative]
- $D_u f = nabla f dot u$ with $u$ a *unit* vector (normalize first!)
- Max rate $norm(nabla f)$ along $(nabla f) / norm(nabla f)$; min along $-nabla f$; 0 along a level curve
#ex[$f = x^2 + 3 y^2$ at $(1,2)$, $u = 1/5 (3,4)$: $nabla f = (2, 12)$, $D_u f = 54 slash 5 = 10.8$]

#C[Chain rule]
- $z = f(x(t), y(t))$: #h(2pt) $(d z)/(d t) = f_x x'(t) + f_y y'(t)$
- $z = f(x(s,t), y(s,t))$: #h(2pt) $(partial z)/(partial s) = f_x x_s + f_y y_s$
- Vector: $J_(f compose g)(x) = J_f (g(x)) #h(1pt) J_g (x)$; scalar $f$: $nabla (f compose g) = J_g^T nabla f$
- Implicit $F(x, y) = 0$: $(d y)/(d x) = -F_x / F_y$
- Backprop through $z = W x$: $overline(W) = overline(z) x^T$, #h(1pt) $overline(x) = W^T overline(z)$
#ex[$J_g = mat(1,2;3,4)$, $nabla f = (1,-1)$ ⇒ $nabla (f compose g) = J_g^T (1,-1) = (-2,-2)$]

#C[Jacobian]
- $F: RR^n -> RR^m$: $J$ is $m times n$, $J_(i j) = (partial F_i)/(partial x_j)$ (rows = outputs, cols = inputs)
- Linear approx $F(x + delta) approx F(x) + J delta$. Gradient = transpose of a 1-row Jacobian
- $h = sigma(W x)$ elementwise: $J = diag(sigma'(W x)) #h(1pt) W$ (not $W diag$)
- $sigma' = sigma(1 - sigma)$, #h(2pt) $tanh' = 1 - tanh^2$, #h(2pt) ReLU$' = bold(1)[z > 0]$
#ex[$F = (x^2 y, #h(1pt) x + y^2, #h(1pt) sin x)$: $J = mat(2 x y, x^2; 1, 2 y; cos x, 0)$, shape $3 times 2$]

#C[Hessian & second-derivative test]
- $H_(i j) = (partial^2 f)/(partial x_i partial x_j)$; symmetric (Schwarz, if 2nd partials continuous)
- At $nabla f = 0$: $H$ PD ⇒ local min; ND ⇒ local max; indefinite ⇒ saddle; singular ⇒ inconclusive
- 2 vars: $D = f_(x x) f_(y y) - f_(x y)^2$. $D > 0, f_(x x) > 0$: min; #h(1pt) $D > 0, f_(x x) < 0$: max; #h(1pt) $D < 0$: saddle
#ex[$f = x^3 - 3 x + y^2$: $nabla f = (3x^2 - 3, 2y) = 0$ at $(plus.minus 1, 0)$; $H = diag(6x, 2)$ ⇒ $(1,0)$ min, $(-1,0)$ saddle]

#C[Taylor & quadratic approximation]
- 1D: $f(x + h) = f(x) + f'(x) h + 1/2 f''(x) h^2 + O(h^3)$
- Tangent plane: $f(x,y) approx f(a,b) + f_x (x - a) + f_y (y - b)$
- *Quadratic model*: $f(x + delta) approx f(x) + nabla f^T delta + 1/2 delta^T H delta$, error $O(norm(delta)^3)$, exact on quadratics
- Newton step (minimize model): $delta = -H^(-1) nabla f$ (downhill only if $H$ PD)
- $f = 1/2 x^T A x - b^T x$: $nabla f = A x - b$, $H = A$, $x^* = A^(-1) b$
- GD $x <- x - eta nabla f$: stable iff $eta < 2 slash lambda_max$; best $eta = 2 slash (lambda_max + lambda_min)$, rate $(kappa - 1)/(kappa + 1)$
- $e^x = 1 + x + x^2/2 + dots$, #h(1pt) $ln(1+x) = x - x^2/2 + dots$, #h(1pt) $sin x approx x - x^3/6$, #h(1pt) $cos x approx 1 - x^2/2$, #h(1pt) $(1+x)^a approx 1 + a x$
#ex[$e^(0.1) approx 1 + 0.1 + 0.005 = 1.105$; true $1.10517$, error $approx x^3 slash 6$]

#C[Matrix calculus (gradient has the shape of the variable)]
- $nabla_x (a^T x) = a$; #h(2pt) $nabla_x (x^T A x) = (A + A^T) x$ ($= 2 A x$ only if $A$ symmetric)
- $nabla_x norm(A x - b)^2 = 2 A^T (A x - b)$; #h(2pt) $nabla_W norm(W X - Y)_F^2 = 2 (W X - Y) X^T$
- $nabla_X tr(A X) = A^T$; #h(2pt) $nabla_X log det X = X^(-T)$; #h(2pt) $nabla_X tr(X^T A X) = (A + A^T) X$

// ===================================================================
#pagebreak()
#set text(size: 7.6pt)
#sec([PROBABILITY], c-prb)

#P[Sets & axioms]
- De Morgan: $(A union B)^c = A^c inter B^c$, #h(2pt) $(A inter B)^c = A^c union B^c$
- Distributive: $A inter (B union C) = (A inter B) union (A inter C)$, and with $union, inter$ swapped
- Axioms: $P(A) >= 0$, $P(Omega) = 1$; disjoint ⇒ $P(union.big A_i) = sum P(A_i)$
- $P(A^c) = 1 - P(A)$, #h(2pt) $P(emptyset) = 0$, #h(2pt) $A subset.eq B => P(A) <= P(B)$
- $P(A union B) = P(A) + P(B) - P(A inter B)$; #h(2pt) $P(A inter B^c) = P(A) - P(A inter B)$
- 3 sets: $P(A union B union C) = sum P(A) - sum P(A inter B) + P(A inter B inter C)$
- Counting: ordered $n! slash (n-k)!$; unordered $binom(n, k) = n! / (k! (n-k)!)$

#P[Conditional probability & independence]
- $P(A | B) = P(A inter B) / P(B)$, #h(2pt) $P(B) > 0$
- Multiplication: $P(A inter B) = P(A | B) P(B)$; #h(2pt) $P(A inter B inter C) = P(A) P(B | A) P(C | A inter B)$
- *Total probability*: $P(A) = sum_i P(A | B_i) P(B_i)$ for a partition ${B_i}$
- Independent ⇔ $P(A inter B) = P(A) P(B)$ ⇔ $P(A | B) = P(A)$
- Disjoint with $P(A), P(B) > 0$ ⇒ *not* independent. #h(2pt) Pitfall: $P(A | B) != P(B | A)$

#P[Bayes' rule]
- $P(B | A) = (P(A | B) P(B)) / P(A)$, #h(2pt) $P(A) = P(A | B) P(B) + P(A | B^c) P(B^c)$
- Posterior ∝ likelihood × prior: $p(theta | D) prop p(D | theta) #h(1pt) p(theta)$
#ex[Prevalence 0.1%, sensitivity $P(+|D) = 0.99$, specificity $P(-|D^c) = 0.95$: $P(D | +) = (0.99 dot 0.001)/(0.99 dot 0.001 + 0.05 dot 0.999) approx 0.019$. The base rate dominates]

#P[Random variables: PMF, PDF, CDF]
- Random variable: a function $X: Omega -> RR$
- *Discrete* PMF $p(x) = P(X = x)$: $p(x) >= 0$, $sum_x p(x) = 1$
- *Continuous* PDF $f(x) >= 0$, $integral f = 1$, $P(a <= X <= b) = integral_a^b f(x) d x$; $P(X = x) = 0$; $f$ may exceed 1
- *CDF* $F(x) = P(X <= x)$: non-decreasing, right-continuous, $F(-oo) = 0$, $F(oo) = 1$
- $P(a < X <= b) = F(b) - F(a)$; #h(2pt) $f = F'$; discrete $F$ is a step function (jumps $= p(x)$)
- Joint: marginal $p(x) = sum_y p(x,y)$ (or $integral$); conditional $p(y|x) = p(x,y) / p(x)$
- Independent ⇔ $p(x,y) = p(x) p(y)$. #h(2pt) Monotone $Y = g(X)$: $f_Y (y) = f_X (x) |(d x)/(d y)|$

#P[Expectation & variance]
- $EE[X] = sum x #h(1pt) p(x)$ or $integral x f(x) d x$; #h(2pt) LOTUS: $EE[g(X)] = sum g(x) p(x)$
- Linearity (always): $EE[a X + b Y + c] = a EE X + b EE Y + c$; #h(2pt) $EE[X Y] = EE X #h(1pt) EE Y$ if independent
- $Var X = EE[(X - mu)^2] = EE[X^2] - (EE X)^2$; #h(2pt) $Var(a X + b) = a^2 Var X$; #h(2pt) $sigma = sqrt(Var X)$
- $Var(X + Y) = Var X + Var Y + 2 Cov(X, Y)$; #h(2pt) $Cov(X,Y) = EE[X Y] - EE X #h(1pt) EE Y$
- $rho = Cov(X,Y) / (sigma_X sigma_Y) in [-1, 1]$. Independent ⇒ $Cov = 0$, not conversely ($X tilde.op N(0,1), Y = X^2$)
- Tower: $EE[EE[X | Y]] = EE X$; #h(2pt) $Var X = EE[Var(X | Y)] + Var(EE[X | Y])$
- Vectors: $Sigma = EE[(x - mu)(x - mu)^T]$ is PSD; #h(2pt) $Cov(A x) = A Sigma A^T$

#P[Common distributions]
#block(above: 2pt, below: 2pt, table(
  columns: (auto, 1fr, auto, auto),
  inset: (x: 2pt, y: 1.8pt),
  stroke: (x, y) => if y == 0 { (bottom: 0.5pt + c-prb) } else { (bottom: 0.3pt + luma(215)) },
  align: (left, left, center, center),
  table.header([*Name*], [*PMF / PDF*], [*Mean*], [*Var*]),
  [Bernoulli($p$)], [$p^x (1-p)^(1-x)$, $x in {0,1}$], [$p$], [$p(1-p)$],
  [Binomial($n,p$)], [$binom(n,k) p^k (1-p)^(n-k)$], [$n p$], [$n p (1-p)$],
  [Geometric($p$)], [$(1-p)^(k-1) p$, $k >= 1$], [$1 slash p$], [$(1-p) slash p^2$],
  [Poisson($lambda$)], [$e^(-lambda) lambda^k slash k!$], [$lambda$], [$lambda$],
  [Uniform($a,b$)], [$1 slash (b - a)$ on $[a,b]$], [$(a+b) slash 2$], [$(b-a)^2 slash 12$],
  [Exponential($lambda$)], [$lambda e^(-lambda x)$, $F = 1 - e^(-lambda x)$], [$1 slash lambda$], [$1 slash lambda^2$],
  [Normal($mu, sigma^2$)], [$1/(sigma sqrt(2 pi)) e^(-(x - mu)^2 slash 2 sigma^2)$], [$mu$], [$sigma^2$],
))
- Standardize $Z = (X - mu) / sigma tilde.op N(0,1)$; 68–95–99.7 rule for $plus.minus 1, 2, 3 sigma$
- Sum of independent normals is normal. Exponential is memoryless. Binomial $approx$ Poisson($n p$) for large $n$, small $p$

#P[Law of large numbers & central limit theorem]
- iid $X_i$ with mean $mu$, variance $sigma^2$: $EE overline(X) = mu$, $Var overline(X) = sigma^2 / n$, standard error $sigma / sqrt(n)$
- *LLN*: $overline(X)_n -> mu$ as $n -> oo$
- *CLT*: $(overline(X)_n - mu) / (sigma slash sqrt(n)) -> N(0, 1)$, i.e. $overline(X) approx N(mu, sigma^2 / n)$, $sum X_i approx N(n mu, n sigma^2)$, any shape of $X_i$ ($n gt.tilde 30$)
- Chebyshev: $P(|X - mu| >= k sigma) <= 1 / k^2$. #h(2pt) Halving the SE needs $4 times$ the samples

// ===================================================================
#sec([STATISTICS], c-sta)

#S[Point estimation]
- Estimator $hat(theta)$ = function of the data. Bias $= EE hat(theta) - theta$
- $"MSE" = EE(hat(theta) - theta)^2 = "Bias"^2 + Var hat(theta)$. Consistent: $hat(theta)_n -> theta$. A biased estimator can have lower MSE (shrinkage)
- $overline(x)$ unbiased for $mu$. #h(2pt) $s^2 = 1/(n-1) sum (x_i - overline(x))^2$ unbiased; #h(2pt) $hat(sigma)^2_"MLE" = 1/n sum (x_i - overline(x))^2$ biased, $EE = (n-1)/n sigma^2$
- *MLE*: $hat(theta) = argmax_theta sum_i log p(x_i | theta)$; set $ell'(theta) = 0$, check it is a max
- Bernoulli $hat(p) = k / n$; #h(1pt) Normal $hat(mu) = overline(x)$; #h(1pt) Poisson $hat(lambda) = overline(x)$; #h(1pt) Exponential $hat(lambda) = 1 / overline(x)$
- Linear regression with Gaussian noise: MLE = least squares
- *MAP*: $argmax [log p(D | theta) + log p(theta)]$. Gaussian prior → ridge; Laplace prior → LASSO
- Beta($a,b$) prior, $k$ successes in $n$: posterior Beta($a + k, b + n - k$); MAP $= (a + k - 1)/(a + b + n - 2)$
- Method of moments: set $EE X = overline(x)$ (and $EE X^2 = 1/n sum x_i^2$), solve for the parameters
- Fisher $I(theta) = -EE[partial_theta^2 log p(x | theta)]$; Cramér–Rao: unbiased $hat(theta)$ has $Var hat(theta) >= 1 slash (n I(theta))$
#ex[Bernoulli: $ell(theta) = k log theta + (n - k) log(1 - theta)$, $ell' = k/theta - (n-k)/(1-theta) = 0 => hat(theta) = k/n$]

#S[Confidence intervals]
- Shape: estimate $plus.minus$ (critical value) × (standard error)
- Mean, $sigma$ known: $overline(x) plus.minus z_(alpha slash 2) #h(1pt) sigma / sqrt(n)$
- Mean, $sigma$ unknown: $overline(x) plus.minus t_(alpha slash 2, #h(1pt) n-1) #h(1pt) s / sqrt(n)$
- Proportion: $hat(p) plus.minus z_(alpha slash 2) sqrt((hat(p) (1 - hat(p))) / n)$
- $z_(alpha slash 2)$: 90% → 1.645, #h(2pt) 95% → 1.96, #h(2pt) 99% → 2.576
- Sample size for margin $E$: $n = (z_(alpha slash 2) sigma / E)^2$, round up
- Width ∝ $1 slash sqrt(n)$; more confidence ⇒ wider interval
- Meaning: 95% of intervals built this way contain $mu$. It is *not* "$P(mu in$ this interval$) = 0.95$"
#ex[$overline(x) = 50$, $sigma = 10$, $n = 25$, 95%: $50 plus.minus 1.96 dot 10 / 5 = 50 plus.minus 3.92 = [46.08, 53.92]$]

#S[Hypothesis testing]
- $H_0$ (no effect, $mu = mu_0$) vs $H_1$ ($mu != mu_0$, $>$ or $<$)
- Statistic: $z = (overline(x) - mu_0) / (sigma slash sqrt(n))$, #h(2pt) or $t = (overline(x) - mu_0) / (s slash sqrt(n))$ with $n - 1$ df
- Proportion: $z = (hat(p) - p_0) / sqrt(p_0 (1 - p_0) slash n)$
- *p-value* $= P$(statistic at least as extreme as observed $| H_0$). Reject $H_0$ if $p < alpha$
- Two-sided: reject if $|z| > z_(alpha slash 2)$ (1.96 at 5%); one-sided: $z > z_alpha$ (1.645 at 5%)
- Type I error: reject a true $H_0$ (prob. $alpha$). Type II: keep a false $H_0$ (prob. $beta$). Power $= 1 - beta$
- Two-sided test at level $alpha$ rejects ⇔ $mu_0$ lies outside the $(1 - alpha)$ CI
- "Fail to reject" ≠ "$H_0$ is true"
#ex[$mu_0 = 100$, $overline(x) = 103$, $sigma = 10$, $n = 64$: $z = 3 / 1.25 = 2.4 > 1.96$ ⇒ reject at 5%; two-sided $p approx 0.016$]

#S[Critical values]
#let tstroke = (x, y) => if y == 0 { (bottom: 0.5pt + c-sta) } else { (bottom: 0.3pt + luma(215)) }
#block(above: 2pt, below: 3pt, table(
  columns: (1fr, 1fr, 1fr, 1fr, 1fr, 1fr), inset: (x: 2pt, y: 1.6pt), align: center, stroke: tstroke,
  table.header([$z$], [$Phi(z)$], [$z$], [$Phi(z)$], [$z$], [$Phi(z)$]),
  [0.5], [.6915], [1.5], [.9332], [2.33], [.9901],
  [1.0], [.8413], [1.645], [.9500], [2.576], [.9950],
  [1.28], [.8997], [1.96], [.9750], [3.0], [.9987],
  [], [], [2.0], [.9772], [], [],
))
$Phi(-z) = 1 - Phi(z)$. #h(3pt) Two-sided $p = 2(1 - Phi(|z|))$; one-sided $p = 1 - Phi(z)$
#block(above: 3pt, below: 2pt, table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr), inset: (x: 1.5pt, y: 1.8pt), align: center, stroke: tstroke,
  table.header([$t_(q, "df")$], [df 5], [10], [15], [20], [30], [$oo$ ($z$)]),
  [$q = .05$ (90%)], [2.015], [1.812], [1.753], [1.725], [1.697], [1.645],
  [$q = .025$ (95%)], [2.571], [2.228], [2.131], [2.086], [2.042], [1.960],
  [$q = .005$ (99%)], [4.032], [3.169], [2.947], [2.845], [2.750], [2.576],
))

#block(width: 100%, above: 6pt, fill: rgb("#fdf1e4"), stroke: 0.5pt + c-cal, inset: 3.5pt, radius: 1.5pt)[
  #text(weight: "bold", fill: c-cal, size: 1.08em)[Exam pitfalls]
  - Directional derivative: normalize $u$ first
  - Jacobian is outputs × inputs; $nabla (f compose g) = J_g^T nabla f$ (transpose!)
  - $nabla (x^T A x) = 2 A x$ only when $A$ is symmetric
  - Check eigenvalues: sum = trace, product = det
  - Second-derivative test with $D = 0$ (or singular $H$) is *inconclusive*, not "no extremum"
  - $s^2$ divides by $n - 1$; MLE variance divides by $n$
  - $P(A | B) != P(B | A)$; use total probability for the denominator in Bayes
  - $Var(X + Y) = Var X + Var Y$ only if uncorrelated; $Var(a X) = a^2 Var X$
  - Use $t$ (df $= n - 1$) when $sigma$ is unknown and $n$ is small
  - CI: the interval is random, $mu$ is fixed
]
