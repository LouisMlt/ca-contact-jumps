## 10. Checkpoint 88 — Prime power convergents and selected radii

### 10.1 What an unbounded jump would imply

**Proposition 155 (conditional, written, coordinator-checked).** Assume $\mathsf F$. Fix **any** integer $d\ge3$. At arbitrarily large $X$ there are lists of $N\to\infty$ higher hits in $\mathcal W_X$, all on different primes $p_i$, with $\min p_i,\min b_i\to\infty$ and a common $r\in\{0,\ldots,d-1\}$ such that $b_i+1=d a_i+r$. Put
$$
 L_i=\log p_i,\quad V_i=\frac{p_i^{b_i+1}}{p_i-1},\quad
 P_i=p_i^{a_i},\quad H=e^{X/d},\quad
 g_r(p)=\left(\frac{p^r\log p}{p-1}\right)^{1/d}.
$$
Uniformly, $p_i=H^{o(1)},\ P_i=H^{1+o(1)}$. **Every** ordered pair $i\ne j$ satisfies
$$
 \left|\frac{g_r(p_i)}{g_r(p_j)}-\frac{P_j}{P_i}\right|
 \le H^{-d+o(1)}. \tag{389}
$$
The reduced fraction is a regular continued fraction convergent of the indicated irrational, with next partial quotient at least $H^{d-2-o(1)}$.

**Proof.** Use the equivalence in §1.2 and the localization and extraction (328) of §5.4. In an unbounded jump all but a vanishing fraction can be taken higher with both labels tending to infinity. Keep a largest residue class and take a subsequence to fix $r$. This thinning need only preserve the common window. By (252), $\max L_i=o(X)$. The exact identity
$$
 V_i L_i=W_i+\frac{p_i L_i}{p_i-1}
$$
gives $P_i g_r(p_i)=H(1+O_d(X^3e^{-X}))$. Each $g_r(p_i)$ and its reciprocal are $H^{o(1)}$, which proves (389). The $d$th power of the target is a positive rational times $L_i/L_j$, irrational by unique factorization.

For completeness a reduced positive fraction $u/v$ with $v>1$ has two finite continued fraction expansions by splitting the final digit $c\ge2$ into $c-1,1$. The preceding fractions $u'/v'$ lie on opposite sides, with $|uv'-u'v|=1$ and $0<v'<v$, by the two-term recurrence. Appending a real tail $z>1$ gives $(uz+u')/(vz+v')$, sweeping the open segment to the mediant on each side. Each segment has length $1/(v(v+v'))>1/(2v^2)$. Thus (389) places the irrational on one of them with $v=P_i$. The distance exceeds $1/((\lfloor z\rfloor+2)v^2)$, proving the digit bound. $\square$

A sufficient input would bound the size of such complete sets for **one** $d$ and all residues. For example, with $d=3$ it would suffice to find in every growing set as above one pair for which the fraction is absent from the convergents or the next digit is at most $P_i^{0.99}$. All primes, targets and denominators may move together. The identity paying for the large exponent in (389) also changes the target when $d$ changes.

### 10.2 Uniform escape from polynomial exceptions

**Theorem 156 (written, coordinator-checked).** On any such lists in the window with the indicated escaping minima, put $Y_i=e^{-X}V_i$ and $Z_i=P_i/H$. Use rows $(p_i,b_i,Y_i)$ or $(p_i,b_i,Z_i)$. For the first choice no residue restriction is needed. Fix $n,D\ge1$ and $\kappa>0$. Let $F$ be any real polynomial in $n$ rows of individual degrees $\le D$, of maximum absolute coefficient one. Even if chosen after seeing the whole list, it satisfies
$$
 \#\{(i_1,\ldots,i_n): |F(\text{rows }i_1,\ldots,i_n)|\le e^{-\kappa X}\}
 \ll_{n,D,d} N^{n-1}. \tag{390}
$$
For $Y$ the constant can be $n((D+1)^2(2D+1)-1)$.

**Proof.** First take one $Y$ row. At $t=L_i$,
$$
 Y_i=t^{-1}(1+O(X^3e^{-X})),\qquad
 b_i=\frac{X+g(t)}t+O(X^3e^{-X}),\qquad
 g(t)=-\log t+\log(1-e^{-t}).
$$
Hence $p^u b^sY^v$ is, to $e^{-X+o(X)}$, a combination of the following $m=(D+1)^2(2D+1)$ functions, in lexicographic order:
$$
 e^{ut}t^{-k}g(t)^j,\qquad
 0\le u,j\le D,\qquad 0\le k\le 2D.
$$
For fixed $u,k=s+v$ the combinations use distinct powers $(X+g)^s$. Translation back by $X$ recovers their coefficients with norm loss at most polynomial in $X$.

Every initial Wronskian is eventually nonzero and both its modulus and reciprocal are $e^{o(X)}$ throughout $[\min L_i,\max L_i]$. First replace $g$ by $-\log t$. The resulting analytic functions are independent by taking largest $u$, then smallest $k$, then largest $j$ in any dependence as $t\to\infty$. An independent analytic family has nonidentically zero Wronskian. Indeed constant column operations on its Taylor series at an interior point give distinct leading orders, with leading determinant a nonzero Vandermonde in those orders. After factoring out the column exponentials, each Wronskian is a nonzero polynomial in $1/t,\log t$, eventually bounded above and below in modulus by fixed powers of $t$. Restoring $g$ costs $e^{-t}$ times a polynomial bound there, including the fixed derivatives needed. This proves the assertion.

On any $m$ distinct increasing nodes from the list the evaluation determinant has modulus at least $e^{-o(X)}$. Divide the columns by the first function $f_1$, difference consecutive rows from bottom to top and expand on the constant column. The remaining determinant is the integral over consecutive node intervals of the evaluation determinant of $(f_j/f_1)'$, $j\ge2$. The new initial Wronskians of size $h$ are $W(f_1,\ldots,f_{h+1})/f_1^{h+1}$ by the product rule. Induction therefore gives a fixed sign on increasing nodes, so we may restrict each integral to the middle third. Initial spacings are at least $e^{-\max L_i}$ by integer spacing of primes. At each of the fixed number of steps these lower bounds lose at most a constant factor. The integrals and extracted pivots thus give the claimed bound. Cofactors are $e^{o(X)}$. Inversion and coefficient recovery preclude exponentially small values at all $m$ nodes.

For $n$ rows take a coefficient in the last row variables which as a polynomial of the preceding rows has norm one. By induction at most $(n-1)(m-1)N^{n-2}$ preceding tuples give it modulus $\le e^{-\kappa X/2}$. Else normalize the specialized last-row polynomial and apply the one-row assertion with $\kappa/2$. This gives the stated constant.

For $Z$ take the product of $F(p,b,\zeta Z)$ over the $d^n$ independent choices of $d$th roots of unity, one per coordinate. This nonzero real polynomial is invariant in each variable and hence polynomial in the $Z_i^d$. Substitute
$$
 Z_i^d=(p_i-1)Y_i/p_i^r
$$
and multiply by $\prod_i p_i^{rD d^{n-1}}$. The resulting polynomial is nonzero by invertibility over the rational function field in the $p,b$ variables. Its degrees are bounded and its norm is bounded below uniformly by continuity on the compact unit sphere of coefficients. The clearing factor and the other evaluations have size at most $e^{o(X)}$. Apply the first half with $\kappa/2$. $\square$
