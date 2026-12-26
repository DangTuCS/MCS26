#import "style.typ": *
#show: notes.with(topic: "Topic 10: Backpropagation", subject: "Calculus")

= Topic 10: Backpropagation
#subtitle[Computation graph · forward and backward pass][Lecture 3, \#2–4 and 2 more]

#v(4pt)
Backpropagation is how neural networks learn. It is not new maths: it is the chain rule (Topic 4), organised so that nothing is computed twice.

Imagine a cake that came out too salty. You trace back: how much did each step contribute, and how much did each ingredient contribute to that step? Backpropagation passes the "blame" backwards in the same way, from the final error to every parameter.

== 1. The computation graph

Break the formula into tiny steps, each with an easy derivative.

#ex(title: [Example: $f = (x + y) dot z$ at $x = 2$, $y = 1$, $z = 4$])[
#align(center, box(width: 12cm, height: 4.1cm, {
  let s = 1cm; let o = (0cm, 4cm)
  varrow((1.3, 3.2), (3.78, 2.55), s, o, color: luma(110))
  varrow((1.3, 1.7), (3.78, 2.3), s, o, color: luma(110))
  varrow((5.65, 2.3), (7.95, 1.7), s, o, color: luma(110))
  varrow((1.3, 0.55), (7.95, 1.4), s, o, color: luma(110))
  node-at(0.7cm, 0.8cm, $x$); node-at(0.7cm, 2.3cm, $y$); node-at(0.7cm, 3.5cm, $z$)
  node-at(4.7cm, 1.6cm, $q = x + y$, w: 50pt); node-at(8.8cm, 2.45cm, $f = q z$, w: 46pt)
  let fw(x, y, b) = place(dx: x, dy: y, text(size: 8.5pt, fill: blue-c, b))
  let bw(x, y, b) = place(dx: x, dy: y, text(size: 8.5pt, fill: rgb("#c0392b"), b))
  fw(1.5cm, 0.35cm)[2]; bw(2.0cm, 0.35cm)[$overline(x) = 4$]
  fw(1.5cm, 1.75cm)[1]; bw(2.0cm, 1.7cm)[$overline(y) = 4$]
  fw(1.5cm, 2.8cm)[4]; bw(2.0cm, 2.75cm)[$overline(z) = 3$]
  fw(6.3cm, 1.45cm)[3]; bw(6.8cm, 1.45cm)[$overline(q) = 4$]
  fw(9.9cm, 2.3cm)[12]; bw(10.6cm, 2.3cm)[$overline(f) = 1$]
}))
#text(size: 9pt)[#text(fill: blue-c)[Blue: values (forward).] #h(4pt) #text(fill: rgb("#c0392b"))[Red: gradients (backward).] #h(4pt) $overline(q)$, read "q bar", is short for $(partial f)/(partial q)$.]

*Forward* (left to right, compute the values): $q = 2 + 1 = 3$, then $f = 3 dot 4 = 12$

*Backward* (right to left, compute the gradients):
+ Start with $overline(f) = 1$ ($f$ changes one-for-one with itself)
+ $f = q z$: #h(3pt) $overline(q) = z = 4$ #h(3pt) and #h(3pt) $overline(z) = q = 3$
+ $q = x + y$: #h(3pt) $overline(x) = overline(q) dot 1 = 4$ #h(3pt) and #h(3pt) $overline(y) = overline(q) dot 1 = 4$

#mean[nudging $x$ up by 0.01 raises $f$ by about 0.04.]]

== 2. The rule at every node

$ "gradient of an input" = "gradient of the output" times "local derivative" $
If a value is used in *several* places, *add* the gradients that come back from each.

#table(columns: (auto, 1fr, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([*Step*], [*What goes back*], [*In words*]),
  [$c = a + b$], [$overline(a) = overline(c)$, #h(4pt) $overline(b) = overline(c)$], [plus: *copy* to both],
  [$c = a b$], [$overline(a) = overline(c) dot b$, #h(4pt) $overline(b) = overline(c) dot a$], [times: multiply by the *other* one],
  [$c = "ReLU"(a)$], [$overline(a) = overline(c)$ if $a > 0$, else $0$], [a gate: open or closed],
  [$c = sigma(a)$], [$overline(a) = overline(c) dot c (1 - c)$], [uses the stored output],
)

== 3. For whole layers

A linear layer $z = W x$, with the incoming gradient $overline(z)$ (a column vector):
$ overline(W) = overline(z) #h(2pt) x^T, quad quad overline(x) = W^T overline(z) $
Check the shapes: for $W$ of size $m times n$, #h(3pt) $overline(z) x^T$ is $(m times 1)(1 times n) = m times n$ ✓

#ex(title: "Example: a two-layer network, by hand")[$h = "ReLU"(W_1 x)$, #h(3pt) $hat(y) = w_2^T h$, #h(3pt) $L = 1/2 (hat(y) - y)^2$, with
$ x = vec(1, 2), quad W_1 = mat(1, 1; 1, -1), quad w_2 = vec(2, 3), quad y = 4 $
*Forward*
+ $z = W_1 x = (3, -1)$
+ $h = "ReLU"(z) = (3, 0)$ (the second neuron is off)
+ $hat(y) = 2 dot 3 + 3 dot 0 = 6$, #h(4pt) $L = 1/2 (6 - 4)^2 = 2$

*Backward*
+ $overline(hat(y)) = hat(y) - y = 2$
+ $overline(w)_2 = 2 dot h = (6, 0)$
+ $overline(h) = 2 dot w_2 = (4, 6)$
+ $overline(z) = (4, 0)$ (the gate closes for the second neuron)
+ $overline(W)_1 = overline(z) x^T = vec(4, 0) mat(1, 2) = mat(4, 8; 0, 0)$

The output 6 is too high. The gradients are positive, so gradient descent lowers those weights ✓. The bottom row is 0: a neuron that is off learns nothing from this example.]

== 4. Why backwards?

The chain rule is a product of Jacobians. The answer is the same in either order, but the cost isn't.

#table(columns: (auto, 1fr, 1fr), inset: 7pt, stroke: 0.5pt + luma(200),
  table.header([], [*Forward mode*], [*Reverse mode (backprop)*]),
  [One pass gives], [effect of *one input* on all outputs], [effect of *all inputs* on one output],
  [Passes needed], [one per *input*], [one per *output*],
  [Best when], [few inputs, many outputs], [many inputs, few outputs],
  [Price], [little memory], [must store all the forward values],
)

A network has millions of inputs (its weights) and *one* output (the loss). So one backward pass gives every gradient, at a cost of only about 2–4 forward passes.

#warn[Backward needs the *stored* values from the forward pass (such as $z$ and $q$ in the first example). Always do the full forward pass first, and write down each value.]

#key[
- Forward: compute and store values. Backward: start from 1 and multiply by local derivatives
- Plus copies, times swaps, ReLU gates. Several uses ⇒ *add*
- Linear layer: $overline(W) = overline(z) x^T$, #h(3pt) $overline(x) = W^T overline(z)$
- Many inputs and one output ⇒ reverse mode
]

#pagebreak()
== Your turn

+ *(Lecture 3, \#2)* Draw the computational graph of $f(x, y) = (x + y) dot sin(x y)$. Do one forward and one reverse pass by hand at $(1, 2)$. Use $sin 2 approx 0.909$ and $cos 2 approx -0.416$.
+ *(Lecture 3, \#3)* Derive the gradient of softmax cross-entropy with respect to the logits $z$, and show it equals $"softmax"(z) - "onehot"(y)$.
+ *(Lecture 3, \#4)* A network has 1 input and $10^6$ outputs. Which mode is cheaper, and by roughly what factor? Repeat for $10^6$ inputs and 1 output.
+ $f = (a b + c)^2$ at $a = 2$, $b = 3$, $c = -1$. Find all three gradients by backpropagation.
+ $z = W x$ with $x = (1, 3)$ and incoming gradient $overline(z) = (2, -1)$, $W = mat(1, 0; 2, 1)$. Find $overline(W)$ and $overline(x)$.

#pagebreak()

== Answers

*1.* Steps: $a = x + y$, #h(3pt) $b = x y$, #h(3pt) $c = sin b$, #h(3pt) $f = a c$. Both $x$ and $y$ feed into $a$ *and* $b$.
#align(center, box(width: 11cm, height: 2.7cm, {
  let s = 1cm; let o = (0cm, 2.7cm)
  varrow((1.2, 2.1), (3.1, 2.1), s, o, color: luma(110))
  varrow((1.2, 2.0), (3.1, 0.75), s, o, color: luma(110))
  varrow((1.2, 0.7), (3.1, 1.95), s, o, color: luma(110))
  varrow((1.2, 0.6), (3.1, 0.6), s, o, color: luma(110))
  varrow((4.8, 0.6), (5.7, 0.6), s, o, color: luma(110))
  varrow((4.8, 2.1), (8.3, 1.5), s, o, color: luma(110))
  varrow((7.4, 0.7), (8.3, 1.2), s, o, color: luma(110))
  node-at(0.65cm, 0.6cm, $x$); node-at(0.65cm, 2.1cm, $y$)
  node-at(3.95cm, 0.6cm, $a = x + y$, w: 48pt); node-at(3.95cm, 2.1cm, $b = x y$, w: 48pt)
  node-at(6.55cm, 2.1cm, $c = sin b$, w: 48pt); node-at(9.1cm, 1.35cm, $f = a c$, w: 44pt)
}))
- *Forward:* $a = 3$, #h(3pt) $b = 2$, #h(3pt) $c approx 0.909$, #h(3pt) $f approx 2.728$
- *Backward:* $overline(a) = c = 0.909$; #h(4pt) $overline(c) = a = 3$; #h(4pt) $overline(b) = overline(c) cos b = 3 dot (-0.416) = -1.248$
- $overline(x) = overline(a) + overline(b) dot y = 0.909 - 2.497 = bold(-1.588)$ (two routes, so add)
- $overline(y) = overline(a) + overline(b) dot x = 0.909 - 1.248 = bold(-0.339)$

*2.* _Logits_ are the raw scores $z$. _Softmax_ turns them into probabilities: $p_i = e^(z_i) / (sum_j e^(z_j))$. _Cross-entropy_ is $L = -ln p_y$, where $y$ is the correct class. _Onehot_($y$) is a vector with a 1 at position $y$ and 0 elsewhere.
- Insert softmax: $L = -ln p_y = -z_y + ln sum_j e^(z_j)$
- The first part has derivative $-1$ if $i = y$, otherwise 0. That is $-"onehot"(y)$
- The second part, by the chain rule: $1 / (sum_j e^(z_j)) dot e^(z_i) = p_i$

So $(partial L)/(partial z_i) = p_i - "onehot"(y)_i$, that is $nabla_z L = bold("softmax"(z) - "onehot"(y))$ ✓
_It is simply "predicted minus true". With $p = (0.7, 0.2, 0.1)$ and class 1 correct, the gradient is $(-0.3, 0.2, 0.1)$: raise score 1 and lower the others._

*3.* Forward mode needs one pass per input, and reverse mode one per output.
- 1 input, $10^6$ outputs: 1 pass against $10^6$ ⇒ *forward* mode is about $10^6$ times cheaper
- $10^6$ inputs, 1 output: $10^6$ passes against 1 ⇒ *reverse* mode is about $10^6$ times cheaper

*4.* Steps: $p = a b = 6$, #h(3pt) $q = p + c = 5$, #h(3pt) $f = q^2 = 25$.
- $overline(q) = 2 q = 10$; #h(4pt) $overline(p) = 10$ and $overline(c) = bold(10)$ (plus copies)
- $overline(a) = 10 dot b = bold(30)$; #h(4pt) $overline(b) = 10 dot a = bold(20)$ (times swaps)

*5.* $overline(W) = overline(z) x^T = vec(2, -1) mat(1, 3) = bold(mat(2, 6; -1, -3))$; #h(6pt) $overline(x) = W^T overline(z) = mat(1, 2; 0, 1) vec(2, -1) = bold(vec(0, -1))$

#v(8pt)
#text(fill: luma(100))[*You've finished multivariable calculus.* Next part: probability and statistics.]
