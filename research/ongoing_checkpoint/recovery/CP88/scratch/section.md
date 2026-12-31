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

**Growing degrees without the exponent coordinate.** For rows $(p,Y)$ there is a direct quantitative version. Let $D$ vary, $m=(D+1)^2$, $B=\max L_i+\log(2X)$. If $nm^2 B=o(X)$ then (390) holds with bound $n(m-1)N^{n-1}$. On any $m$ rows multiply the evaluation matrix by $L_i^D$ in row $i$. Its model columns are $e^{uL_i}L_i^v$, $0\le u,v\le D$ up to reordering. The model determinant has absolute value at least
$$
 \frac{\prod_{i<j}(L_j-L_i)}{\prod_{a<m}a!}
$$
for increasing nodes. Indeed expand $\det(e^{z_j L_i})$ at increasing nonnegative $z_j$ by finite Taylor truncation and Cauchy–Binet, then take limits. All terms are nonnegative. Monomial minors are positive at distinct positive ordered nodes since a nonzero combination of $k$ powers has at most $k-1$ positive roots by dividing out the lowest power and differentiating. The sign follows by coalescence at one, where the falling-factorial determinant is Vandermonde. Keep the term of orders $0,\ldots,m-1$. Divide by the within-group Vandermondes and coalesce groups of $D+1$ parameters at each integer $0,\ldots,D$. This gives the columns divided by $v!$ by Taylor expansion and all remaining between-group differences are at least one.

The lower bound is $e^{-O(m^2B)}$. Entries are $\le e^{O(DB)}$ with relative error $O(D X^3 e^{-X})$. Multilinearity bounds the determinant error by $e^{-X+O(m^2B)}$ and cofactors by $e^{O(m^2B)}$. Thus per specialization the coefficient loss is at most $e^{O(m^2B)}$, including row scaling. In the tuple induction use this loss at each step instead of halving the tolerance, which the hypothesis permits.

For **exact** zeros in $(p,Z)$ the same bound holds with $m=(1+2dD)^2$ under the same budget. Apply the root product in **one row only** after specializing, giving $Y$-degree at most $D$ and $p$-degree at most $dD+rD+D\le2dD$. Use the exact-zero tuple induction. This avoids an exponential degree cost in the tuple length.

### 10.3 Two sufficient arithmetic statements

**Corollary 157 (reductions written and coordinator-checked, inputs open).** Either of the following conclusions would imply WSC, hence $\limsup_j J_j(k,1)<\infty$ at every fixed positive integer $k$.

1. For some fixed $d\ge3$, $0<\lambda<d-2$, $n\ge2$, $D\ge1$ and $\kappa>0$, consider growing lists of distinct primes with common $r$, $b_i=d a_i+r-1$, $\min p_i,\min a_i\to\infty$, $p_i=H^{o(1)}$, $P_i=p_i^{a_i}=H^{1+o(1)}$ as $H\to\infty$. Suppose every pair satisfies (389) with upper bound $H^{-d+\lambda}$. Require that on a subsequence a positive fraction of the ordered distinct $n$-tuples lie within $|F|\le H^{-\kappa}$ for one of $o(N)$ norm-one polynomials of individual degrees $\le D$ in the rows $(p_i,b_i,P_i/H)$. A common collection for the whole list is essential. Its coefficients may vary with the list.
2. Fix some $n\ge2$, $0<\varepsilon<n-1$ and $\eta>0$. For a primitive positive integer vector $U$ let $K=\max U_i$. For distinct primes $p_i\le K^\eta$ and positive integral labels $c_i$ with $p_i^{c_i+1}\mid U_i$ and $U_i/p_i^{c_i+1}\le K^\eta$, put
$$
 \mathcal P=U_1\prod_{i=2}^n|U_i\log p_i-U_1\log p_1|
 \prod_{i=1}^n p_i^{-v_{p_i}(U_i)}. \tag{391}
$$
   Require that the tuples with $\mathcal P\le K^{-\varepsilon}$ and $\log K\in[X/2,2X]$ lie on a bounded number of proper bounded-degree polynomial hypersurfaces in $(p_i,c_i,U_i)_{i\le n}$ homogeneous in the $U$ variables. The bounds are independent of $X$ and the primes. Coefficients may vary per slab.

**Proof.** The first input contradicts (390) summed over the collection, since $\log H=X/d$. For the second, given any ordered $n$-tuple of distinct rows from Proposition 155 take
$$
 D_*=\operatorname{lcm}_{i\le n}(p_i-1),\qquad U_i=D_* V_i,\qquad c_i=b_i.
$$
Here $D_*=e^{o(X)}$. A prime divisor of $D_*$ is absent from the $U_i$ whose $p_i-1$ realizes its maximal valuation. A prime outside $D_*$ cannot divide all $U_i$. Thus the vector is primitive. Each primary part contains $p_i^{b_i+1}=e^{X+o(X)}$, with possible extra factors from $D_*$. The log differences in (391) are $O(D_* X^3)$, so $K=e^{X+o(X)}$ and $\mathcal P\le K^{-(n-1)+o(1)}$. Homogeneity cancels the tuple-dependent common factor $D_*e^X$, reducing to (390) on the $Y$ rows. $\square$

If one allows $\gcd(U_i:i\le n)\le K^\eta$, homogeneity can be dropped. Thin so slowly that $\sum_{i\le N} L_i=o(X)$ and clear once across the list. Every subtuple gcd divides the common multiplier $D_*$ by distinctness of the primes. The change to $Y$ is now common to all tuples and preserves properness.

The gap in both statements is a **uniform** arithmetic estimate. A rational approximation to $L_i/L_j$ before root extraction has numerator and denominator of size $e^{X+o(X)}$ and error only $e^{-X+o(X)}$. Ordinary irrationality gives no suitable lower bound. After extraction one needs control at the moving targets in (389), or in (391) at moving places with logarithmic real coefficients. No algebraic-target approximation theorem is being applied here.
