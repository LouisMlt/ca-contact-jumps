## 12. Checkpoint 90 — Testing the arithmetic of a common height

### 12.1 The original obstruction and a correction

The objective is bounded $\limsup_j J_j(k,1)$ for **each fixed** positive integer $k$ or a genuine counterexample. For this quantifier the transfer in §1.2 costs nothing essential. A bound for every $k$ excludes every finite span constant by taking a larger fixed level. In particular a direct contact proof would also settle the following difficulty. One fresh event and arbitrarily many distinct higher events at distance $O(\log p)$ from it suffice for failure, even if the combined weight of the latter is $o(\log p)$. Indeed the entire list has weight at least $\log p$. Bounded weight leakage in a contact argument therefore cannot settle the count.

Use $X$ and $\mathcal W_X$ from §1.1. In this section $p_i$ are distinct prime bases, $b_i\ge2$ are integer exponents, $L_i=\log p_i$ and $x_i=b_i L_i$. Equations (252), (306) give
$$
 x_i=X+O(\log X),\qquad
 x_i+\log x_i=X+\log b_i+\log(1-1/p_i)+O(X^3e^{-X}). \tag{414}
$$
In particular on $L_i\ge L\ge10\log X$ the last two terms following $\log b_i$ together are $O(e^{-L})$ since $L\le X/2+O(1)$. The ordering agrees with that of the distinct $b_i$ there and the $x_i$ have spacing $\gg1/X$, by the mean value theorem and $b_i\le 2X$. Passing to unbounded multiplicity in this enlarged window is only a necessary consequence of an unbounded jump. The reverse implication is not claimed.

**Correction to Paper I.5 (written, coordinator-checked).** The displayed clearing of denominators in the proof of (5.1) is incorrect. At level one, with $R=R_E$, $D=D_E$, strictness for the complement gives
$$
 \frac{w_i}D<\frac{R(1-R_i^{-1})}{R-1},
 \qquad W_i+w_i<r_E .
$$
Strictness for the singleton gives $\ell_E<W_i$. Consequently for any $i,j$ and for $h$ attaining the **maximum position** $W_h$,
$$
 W_j-W_i<D-w_j,\qquad
 \operatorname{diam} W(E)<D-w_h<(m-1)\log W_h \tag{415}
$$
at late heights for $m=|E|\ge2$. The last inequality uses $p_i\le S_i$ and $W_i\le W_h$ with $W_i\to\infty$. The stronger deletion of the largest weight in the printed (5.1) has no proof from this argument.

For instance in a real-base model take one fresh prime $p$, $w=\log p$, and real bases with exponents $4,5$ and positions $pw+w/8,pw+3w/4$, respectively. Existence follows by continuity and monotonicity. The higher weights divided by $w$ tend to $1/4,1/5$. The two higher singleton intervals each overlap the interior of the fresh singleton interval. For two overlapping singleton intervals the union of the events has left endpoint below both left endpoints and right endpoint above both right endpoints by direct multiplication in §1.2. Thus either higher singleton has both strict cuts against the other two. For the fresh singleton use that the left endpoint of the pair of higher events is at most the larger of their left endpoints and its right endpoint at least the smaller of their right endpoints, by expanding the products in §1.2. All strict cuts hold, yet the normalized span $3/4$ exceeds $1/4+1/5$. This example only tests the cut algebra.

For $m=3,4$ the corrected (415) suffices for (5.2) by the printed comparison with $T(z)=z\log z$, allowing equality $W_e=T(z_e)$ for a fresh event. Indeed the endpoints have comparable $W$ and $\log W_h\sim\log z_{\min}$, giving a gap $\le m+o(1)$. Three fresh primes would span at least $(4+o(1))\log W_h$. For exactly two, apply (415) to those two in order. The upper bound in units of $\log W_h$ is at most $1+1/2+1/3+o(1)$ by higher exponent spacing, against a lower bound $2+o(1)$. Hence at least two events are higher. After exclusion of two fresh primes, the same upper bound applies to any pair and is strictly below $3$ even with the logarithm taken at the pair maximum. This gives the needed implications under HP(7) or HNC.

To obtain an eventual bound of two under these hypotheses apply the first merge reaching size three in Paper I.5 §3 to **each** late jump of size at least three. This gives a strict block of size three or four in $t$ order and distinct bases by late spacing. To see unordered strictness, at any fixed partial mass the fractional prefix in that order maximizes $U$ because $u_i/w_i=1/t_i$. On each interval of prefix masses the exponential of the interpolated $U$ lies below or on the chord of the two prefix values by convexity. At every interior mass this chord is strictly below the full chord by ordered strictness. This proves every proper subset test. The unconditional transfer and (373) have no need of the larger deletion. The original TeX remains unchanged.

### 12.2 Four nodes and a norm obstruction

**Lemma 173 (unconditional, written, coordinator-checked).** Let $0<m<n<M$ be integers, $b_j$ positive integers at the four indices $j=0,m,n,M$. Suppose $0<z<1,\ t>0$ satisfy
$$
 1+jt=(b_j/b_0)z^j \quad(j=0,m,n,M),\qquad Mt=o(1). \tag{416}
$$
In this asymptotic statement the integers can all vary. Necessarily
$$
 1\ll b_m m(M-m)t . \tag{417}
$$
If the indices have gcd one, $b_j\le 2X$ and $-M\log z=O(\log X)$, then $M=O(\log X)$ as well.

**Proof.** Eliminating $t$ gives the two trinomials
$$
 F_j(Z)=M b_j Z^j-j b_M Z^M-(M-j)b_0,\qquad j=m,n. \tag{418}
$$
Thus $z,t$ are algebraic. At any embedding sending them to $z',t'$ put $p=-2\log|z'/z|/t$. At the four nodes the quadratic $|1+v t'|^2$ agrees with
$$
 f_p(v)=(1+vt)^2 e^{-pvt}.
$$
If $p=0$, $t'=t$ by coefficient comparison. Otherwise by Rolle the third derivative
$$
 -p t^3 e^{-pvt}\big((p(1+vt))^2-6p(1+vt)+6\big)
$$
vanishes on $(0,M)$. Hence $p$ approaches the set $\{3-\sqrt3,3+\sqrt3\}$. In particular the second derivative has size $O(t^2)$ throughout the interval, so $|t'|\ll t$ by Rolle again.

Put $\alpha=b_0(M-m)z^{-m}$ and $\xi=b_M m z^{M-m}$. We have
$$
 \alpha+\xi=M b_m,\qquad
 \alpha^{M-m}\xi^m=(b_0(M-m))^{M-m}(b_M m)^m.
$$
Both are algebraic integers by substitution, since the leading coefficient is a unit. Thus
$$
 \theta=b_m(M-m)-\alpha=\frac{b_m m(M-m)t}{1+mt}
$$
is a nonzero algebraic integer with all conjugates of modulus $\ll b_m m(M-m)t$. Its norm proves (417).

For the last assertion the smaller root for $p$ is impossible. The sign of $f_p''$ is the sign of $2-4p(1+vt)+p^2(1+vt)^2$, negative throughout near $3-\sqrt3$, inconsistent with a matching quadratic of nonnegative second derivative. Near $3+\sqrt3$ there is at most one possible $p$. Indeed the displayed third derivative divided by $t^3$ is strictly decreasing in $p$ there, uniformly for $0\le vt\le Mt$, by differentiation at $vt=0$ and continuity. The difference of two candidate functions would have a third derivative of strict sign despite matching a quadratic at four nodes. For fixed $p$ the quadratic is unique, determining $\Re t'$ and $|t'|$, hence giving at most two choices. Given $t'$, the powers of $z'$ in (416) determine $z'$ by gcd one. Thus $d=[\mathbb Q(z):\mathbb Q]\le3$, and $|z'|\le z$ at every embedding.

Write $|\operatorname{Norm}(z)|=A/B$ in lowest terms, $B>A\ge1$. The norms of $\alpha,\xi$ give $A^m\le(b_0(M-m))^d$ and $B^{M-m}\le(b_M m)^d$. Also $(B/A)^M=X^{O(1)}$ by $-M\log z=O(\log X)$ and the bound on $p$. Multiplying yields $2^M\le B^M\le (2XM)^{2d} X^{O(1)}$. This proves the claim. $\square$

**Theorem 174 (unconditional, written, coordinator-checked).** There is an absolute $c>0$ such that the following holds for large $X$. Choose four higher hits, put $L=\min_i L_i$ and take $E>0$. If all four $x_i$ have distance $\le e^{-E}$ from a common progression
$$
 \{A+k v:0\le k\le M,\ k\in\mathbb Z\},\qquad A,v\in\mathbb R,\quad M\ge1,
$$
then
$$
 M\log X>c\min(E,L). \tag{419}
$$
Primality is unnecessary for this assertion if the integer bases are distinct.

**Proof.** Suppose $M\log X\le c T$, $T=\min(E,L)$, with $c$ small. Thus $T$ exceeds a sufficiently large absolute multiple of $\log X$. By (414) the indices are distinct. Order them increasingly after reflecting if necessary, translate to start at zero and reduce $M$ to the occupied width, writing the indices as $0,m,n,M$. With $u=(x_M-x_0)/M>0$ the errors $x_j-x_0-ju$ are at most $2e^{-E}$ by linear interpolation of the endpoint errors. Put
$$
 z_0=e^{-u},\qquad t_0=u/x_0.
$$
Then $Mu=O(\log X)$, $Mt_0\gg X^{-2}$, and $z_0\ge X^{-O(1)}$. Subtract (414) at zero from the other identities and exponentiate to obtain
$$
 (b_j/b_0) z_0^j=1+jt_0+O(e^{-T}).
$$
Consequently $F_m(z_0),F_n(z_0)=O(X^{O(1)}e^{-T})$ and
$$
 z_0 F_m'(z_0)=-M m b_0(M-m)t_0+O(X^{O(1)} e^{-T}).
$$
The main term has magnitude at least $X^{-O(1)}$. Both polynomials and their first two derivatives are polynomially bounded on $[0,1]$ since $M\le X$. The distances of $z_0$ to both ends exceed an inverse power of $X$. The mean value theorem on either side of $z_0$ therefore gives a real root $z\in(0,1)$ of $F_m$ within $X^{O(1)}e^{-T}$, and $|F_n(z)|\le X^{O(1)}e^{-T}$.

Let $F$ be the primitive irreducible factor of $F_m$ containing $z$, of leading coefficient $a$ and roots $\zeta$. Then
$$
 |a|\prod_{\zeta}\max(1,|\zeta|)\le \sum_j |[Z^j]F_m|\ll MX .
$$
Indeed the expression is multiplicative and at least one for each nonzero integer factor. Its logarithm is the circular mean of the log modulus by factoring and using the power series for $\log(1-w)$ inside the unit disk, or taking radii decreasing to one outside the root moduli equal to one. If $F_n(z)\ne0$, its resultant with $F$ is a nonzero integer, the product $a^M\prod_\zeta F_n(\zeta)$ up to sign. This identity follows by diagonalizing multiplication by $F_n$ at the distinct roots of $F$ in the polynomial quotient, or by the Sylvester determinant. Isolating the small factor gives
$$
 1\le |\operatorname{Res}(F,F_n)|\le \exp(-T+O(M\log X)),
$$
impossible for small $c$. Hence both polynomials vanish exactly. Set $t=((b_M/b_0)z^M-1)/M=t_0+O(X^{O(1)}e^{-T})>0$. Now (416) holds, yet
$$
 b_m m(M-m)t\ll (X/L)M^2\frac{\log X}{MX}\le O(c),
$$
contradicting (417) after decreasing $c$. $\square$

**Corollary 175 (unconditional, written, coordinator-checked, external input (298)).** Fix $0<\epsilon<1$. Uniformly for every such progression with $M\le X^{1-\epsilon}$, only $O_\epsilon(1)$ higher prime hits satisfy the proximity test with $E=X^{1-\epsilon/2}$.

**Proof.** Put $U=X^{1-3\epsilon/4}$. At most three hits with $L_i\ge U$ qualify by (419). Of the others suppose there are $n>2+8/\epsilon$, fixed before the height limit. The matrix with rows $(1,k_i)$ has $n-2$ independent integral left null vectors with entries $O(M)$, by the minors of two rows with different indices, or by differences if all indices coincide. Multiplying their coordinates by $b_i$ gives $n-2$ independent rational forms in the $L_i$ of coefficient height $O(\log X)$ and values $O_n(M e^{-E})$. The logs are rationally independent by prime factorization. Use É. Gaudron, [*Minorations simultanées de formes linéaires de logarithmes de nombres algébriques*](https://arxiv.org/abs/1004.3652v3), Théorème 2.1, pp. 3–4, in the archimedean rational case with auxiliary parameter $e$, zero constant terms, $\log a_i=eU$, $T_u=\mathbb Q^n$ and $s=n-2$. Its negative log bound on the maximum is
$$
 O_n((\log X)^2 U^{n/(n-2)})=o(E),
$$
a contradiction. The theorem statement and specialization were checked in the source. $\square$

**Why three is different (barrier, written).** Even a fixed index pattern $0,1,3$ can occur on the actual geometric curves with real bases. Write
$$
 r+2s\sqrt3=(3+2\sqrt3)(7+4\sqrt3)^j,\qquad
 b_0=s,\quad b_1=(r-1)/2,\quad b_3=3(b_1-1).
$$
Here $r$ is odd, $s$ integral and $r^2-12s^2=-3$. Thus $b_1^2+b_1+1=3b_0^2$ and $b_1^3-b_0^2 b_3=1$. Put $h_i=H(X+\log b_i)$ with $H+\log H$ equal to its argument. For $X=c b_1^{3/2}$ on compact positive $c$-ranges,
$$
 2h_0-3h_1+h_3=(1+o(1))\log(1-b_1^{-3})
       +(1+o(1))\,3(\log\sqrt3)^2/X^2 .
$$
Indeed expand at $X+\log b_0$ with shifts tending to $\log\sqrt3,3\log\sqrt3$, using $H'=H/(1+H)$ and $H''=H/(1+H)^3$. The signs differ for constants $c$ on opposite sides of $\sqrt3\log\sqrt3$. For the exact positive real inverse bases $W(q_i,b_i)=e^X$, each $b_i\log q_i$ differs from $h_i$ by $O(e^{-c'\sqrt{b_1}})$ by (414). Continuity preserves a crossing on the exact curves. The example supplies no nearby primes at the required precision.

### 12.3 How much can exact lifting buy?

**External hypothesis, unverified.** The following implications use two explicit hypotheses. Neither is used in §12.2 or §12.4.

* For each fixed $s$ there is an exponent $B_s\ge8$. Given $H\ge2$, a real $s$-tuple $z$ with $|z_i|,e^{\pm z_i}\le e^H$ and $T\ge H^{B_s}$, there is a real tuple $z'$ at sup distance $\le\exp(-T/H^{B_s/4})$ such that every integer polynomial of total degree and logarithmic coefficient height at most $H$ taking modulus $\le e^{-T}$ on $(z,e^z)$ vanishes on $(z',e^{z'})$. Call this simultaneous lifting. This is a restriction of the claim of K. He and W. Jian, [Hexagon 2612.05839v1](https://hexagonmath.org/2612.05839v1), Definition 1.1 and Theorem 1.2(i),(ii), with no discrete variables or algebraic shifts. Their tests with conjugates preserve realness. We use only sufficiently large budgets and can enlarge the exponent.
* Real Schanuel in fixed dimension says that $r$ rationally independent reals together with their exponentials have transcendence degree at least $r$ over $\mathbb Q$. This is part of the claim in [OpenAI, *Schanuel's conjecture*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf). It also follows from the full He–Jian claim. Indeed if the transcendence degree were smaller, every $r$-coordinate subtuple of the $2r$ entries would have a fixed polynomial equation. Fix a budget containing all these equations and the tuple. Theorem 1.2(iv) with $h=r$ gives a nonzero integer row of bounded size independent of $T$ vanishing on the corrected arguments. As $T\to\infty$ a row recurs, contradicting independence by (i).

**Small bases.** Assuming simultaneous lifting in dimension three, there exists $\delta_0>0$ such that at most one hit has $L_i\le X^{\delta_0}$. Take two such primes $p,q$, arguments $(L,M,t)=(\log p,\log q,a\log p-b\log q)$ with exponents $a,b$. Then $t=O(\log X)$ by (414). Use $H=10(1+\max(L,M)+\log X)$ and $T=X/2$ with $\delta_0 B_3<1$. The tests
$$
 e^L-p,\quad e^M-q,\quad t-aL+bM,\quad
 p(q-1)L e^t-q(p-1)M \tag{420}
$$
fit the budget. The first three vanish and force the real tuple to remain fixed. The last has size $\le e^{-T}$ by subtracting (414) with its geometric terms retained, since $p q=e^{o(X)}$. Exact vanishing would make $L/M$ rational, impossible. This argument specifically encodes the **difference** of the long exponents in one coordinate, so its exponential remains moderate. The coefficient heights of the first two equations still cost $L,M$.
