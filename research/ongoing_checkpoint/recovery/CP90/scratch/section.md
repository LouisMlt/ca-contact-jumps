## 12. Checkpoint 90 — Testing the arithmetic of a common height

### 12.1 The original obstruction and a correction

The objective is bounded $\limsup_j J_j(k,1)$ for **each fixed** positive integer $k$ or a genuine counterexample. For this quantifier the transfer in §1.2 costs nothing essential. A bound for every $k$ excludes every finite span constant by taking a larger fixed level. In particular a direct contact proof would also settle the following difficulty. One fresh event and arbitrarily many distinct higher events at distance $O(\log p)$ from it suffice for failure, even if the combined weight of the latter is $o(\log p)$. Indeed the entire list has weight at least $\log p$. Bounded weight leakage in a contact argument therefore cannot settle the count.

Use $X$ and $\mathcal W_X$ from §1.1. In this section $p_i$ are distinct prime bases, $b_i\ge2$ are integer exponents, $L_i=\log p_i$ and $x_i=b_i L_i$. Equations (252), (306) give
$$
 x_i=X+O(\log X),\qquad
 x_i+\log x_i=X+\log b_i+\log(1-1/p_i)+O(X^3e^{-X}). \tag{414}
$$
In particular on $L_i\ge L\ge10\log X$ the last two terms following $\log b_i$ together are $O(e^{-L})$ since $L\le X/2+O(1)$. The ordering agrees with that of the distinct $b_i$ there and the $x_i$ have spacing $\gg1/X$, by the mean value theorem and $b_i\le 2X$. Passing to unbounded multiplicity in this enlarged window is only a necessary consequence of an unbounded jump. The reverse implication is not claimed.

**Correction to Paper I.5 (written, coordinator-checked).** The displayed clearing of denominators in the proof of (5.1) is incorrect. At level one, with $R=R_E=A_E$, $R_i=1+1/S_i$, $D=D_E$, strictness for the complement gives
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

For $m=3,4$ the corrected (415) suffices for (5.2) by the printed comparison with $T(z)=z\log z$, allowing equality $W_e=T(z_e)$ for a fresh event. The printed strict lower bound in (4.3) needs this same qualification. Indeed the endpoints have comparable $W$ and $\log W_h\sim\log z_{\min}$, giving a gap $\le m+o(1)$. Three fresh primes would span at least $(4+o(1))\log W_h$. For exactly two, apply (415) to those two in order. The upper bound in units of $\log W_h$ is at most $1+1/2+1/3+o(1)$ by higher exponent spacing, against a lower bound $2+o(1)$. Hence at least two events are higher. After exclusion of two fresh primes, the same upper bound applies to any pair and is strictly below $3$ even with the logarithm taken at the pair maximum. This gives the needed implications under HP(7) or HNC.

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

**Proof.** Suppose $M\log X\le c T$, $T=\min(E,L)$, with $c$ small. Thus $T$ exceeds a sufficiently large absolute multiple of $\log X$. By (414) and the spacing following it, the indices are distinct. Order them increasingly after reflecting if necessary, translate to start at zero and reduce $M$ to the occupied width, writing the indices as $0,m,n,M$. With $u=(x_M-x_0)/M>0$ the errors $x_j-x_0-ju$ are at most $2e^{-E}$ by linear interpolation of the endpoint errors. Put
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

**Theorem 176 (conditional on real Schanuel, written, coordinator-checked).** Fix $\delta>0$. Let $N$ distinct integers $1\le b_i\le X^{1-\delta}$ have positive reals $\xi_i=X+O(\log X)$ satisfying
$$
 \xi_i+\log \xi_i=C+\log b_i . \tag{421}
$$
For fixed $N$ and sufficiently large $X$, the rational row space
$$
 \{d\in\mathbb Q^N:\ \sum d_i=0,\ \sum d_i\xi_i=0\}
$$
has dimension at most one. Further, the ratios $\xi_i/\xi_0$ have transcendence degree at least $N-3$. The model allows $C$ to vary freely.

**Proof.** Choose an affine basis $\xi_0,\ldots,\xi_r$ over $\mathbb Q$, so the differences $u_i=\xi_i-\xi_0$, $1\le i\le r$, are rationally independent. Put $t_i=u_i/\xi_0$, $t_0=0$. Since $e^{-u_i}=b_0(1+t_i)/b_i$, real Schanuel implies
$$
 \operatorname{trdeg}_{\mathbb Q}\mathbb Q(t_1,\ldots,t_r)\ge r-1 . \tag{422}
$$
A further node $\xi_a=\sum_{i=0}^r a_i\xi_i$ with rational $\sum a_i=1$ has $A=\sum a_i t_i$. By (421),
$$
 (1+A)\prod_{i=0}^r(1+t_i)^{-a_i}
   =b_a\prod_{i=0}^r b_i^{-a_i}.
$$
Clear powers by a common denominator. Differentiating this algebraic identity over $\mathbb Q$ gives
$$
 \sum_{i=1}^r a_i(t_i-A)\,\frac{dt_i}{1+t_i}=0 . \tag{423}
$$
These are formal field differentials. Indeed derivatives independently prescribed on a transcendence basis extend over each algebraic generator by differentiating its minimal polynomial, whose derivative is nonzero in characteristic zero. The evaluations on the $t_i$ therefore have rank at least $r-1$. Hence the rows in (423) have rank at most one over the field of the $t_i$. Including index zero preserves this, since the entries $a_i(t_i-A)$ including that index sum to zero. No row is zero and its support is exactly the support of $a$ by distinctness of the nodes.

Suppose two further nodes have coordinates $a,d$, with corresponding values $A,D$. The rows are proportional, say $a_i(t_i-A)=\lambda d_i(t_i-D)$, and have identical support $I$. On it
$$
 t_i=A+(D-A)c_i,\qquad c_i=\frac{\lambda d_i}{\lambda d_i-a_i}.
$$
The denominators are nonzero since $A\ne D$. All $c_i$ are distinct and nonzero. Taking the $a$-weighted sum gives
$$
 \sum_{i\in I}\frac{a_i d_i}{\lambda d_i-a_i}=0 .
$$
The poles $a_i/d_i$ are distinct, with nonzero residues, so $\lambda$ and the $c_i$ are algebraic. With $h=(\xi_d-\xi_a)/\xi_a$ we have $\xi_i/\xi_a=1+c_i h$ on $I$ and
$$
 \prod_{i\in I}(1+c_i h)^{l a_i}=\prod_{i\in I}(b_i/b_a)^{l a_i}
$$
for a common positive denominator $l$. The left side is a nonconstant rational function of $h$ with distinct linear factors. Thus $h$ is algebraic. All the indicated ratios to $\xi_a$, including $\xi_d/\xi_a$, are now algebraic. The corresponding differences are algebraic multiples of $\xi_a$, with algebraic exponentials by (421). Two rationally independent differences would contradict real Schanuel in dimension two. They therefore lie on a rational line. This includes at least four distinct nodes since $|I|\ge2$.

Order these points starting at the smallest and express them as $\xi_*+j u$ with $u>0$ and primitive nonnegative integer indices. Take four of them, including the endpoints, and divide their indices by their gcd, rescaling $u$. With $t=u/\xi_*$ and $z=e^{-u}$, (421) gives (416). Lemma 173 gives $M\ll\log X$, then $b_m m(M-m)t\ll X^{-\delta}(\log X)^2$, a contradiction. Thus $r\ge N-2$ and (422) proves the second claim. $\square$

**Corollary 177 (conditional on both hypotheses, written, coordinator-checked).** Fix $N\ge4$. For some $\eta>0$, any $N$ higher hits with $L_i>X^{\delta_0}$ have a simultaneous perturbation of their $L_i$ by $\le e^{-X^{\delta_0/2}}$ such that all the following tests vanishing to tolerance $e^{-X^{\delta_0}/2}$ become exact. Use integer polynomials in the $L_i$ of total degree and logarithmic coefficient height at most $X^\eta$. At the new point the $x_i=b_i L_i$ have at most one rational affine dependence and the $L_i/L_0$ have transcendence degree at least $N-3$.

Indeed apply lifting to $z_i=\log L_i$, with exponentials $L_i$, and include the equations
$$
 b_i e^{z_i}+z_i-b_0 e^{z_0}-z_0=0 .
$$
The errors are $O(e^{-X^{\delta_0}})$ by (414). Use $T=X^{\delta_0}/2$, $H=2X^\eta$, $\eta B_N<\delta_0/2$. The budget covers both types of tests. Exponentiating the displaced coordinates costs $O(X)$ in the error. The resulting $\xi_i=b_i e^{z_i'}$ satisfy (421) exactly for a common $C$, and $b_i\le X^{1-\delta_0/2}$ eventually. Apply Theorem 176.

For example, under these assumptions no two independent integer rows with zero row sums and coefficients $\le e^{X^{\eta/2}}$ in absolute value can both kill the vector $(x_i)$ to the stated tolerance. More generally, if $N$ hits are all approximated in $x$ by one real affine combination of $d$ integer columns with entries of size at most $e^{X^{\eta/2}}$ and errors $\le e^{-X^{\delta_0}}$, then $N\le d+2$. Indeed for $d\le N-3$ take two independent rows from the left kernel of the columns and the constant column using maximal minors. The fixed-size determinant cost fits the budget.

In (403)–(406), fix $0<\epsilon<1/60$. On the strip outside (404), $L>X^{1/4-\epsilon}$, so the small-base threshold can be taken below this power. Four edges forming a forest on the primes are impossible under the two hypotheses. Use their vertices as the list and cross multiply the equalities of the four normalized ratios $(M_i/L_i)/\rho_i$ with the first. The resulting three tests have height $O(\log X)$ and exponentially small errors. After lifting, the ratios at every vertex relative to vertex zero are rational functions over $\mathbb Q$ of the common ratio and the root ratio of each component other than the one containing zero, by following the forest. There are $N-4$ components. This gives transcendence degree at most $N-4$, contradicting Corollary 177. Thus the remaining graph has at most six edges, since each component of $v$ vertices costs $v-1$ forest edges and has at most $\binom v2$ edges. Together with §11.2 this would remove the restriction (404) for this range of $\epsilon$. Nothing in the argument forces a common ratio table in an unbounded jump.

### 12.4 What is lost by coarsening the window?

**Proposition 178 (barrier, written, coordinator-checked, inherited short-interval prime theorem).** Fix $n\ge2$, distinct positive integers $d_1,\ldots,d_n$ and $D\ge1$. Let $T\to\infty$ and take **any** integer $a=a(T)\to\infty$ with $Y=T/a$ satisfying $Y/\log T\to\infty$. Put $b_i=a d_i$. There exist constants $\rho>\sigma>\kappa>0$ depending only on the fixed data, distinct primes $p_i$ and $X\asymp T$ such that $L_i=\log p_i\asymp Y$,
$$
 |\log W(p_i,b_i)-X|\le e^{-\rho Y},
 \qquad
 |P(L_2/L_1,\ldots,L_n/L_1)|>e^{-\sigma Y} \tag{424}
$$
for **every** nonzero integer polynomial $P$ of total degree $\le D$ and coefficient modulus $\le e^{\kappa Y}$. One can ensure that even the first two positions are farther apart than any fixed power of $T$. Thus even in a prescribed pattern of exponent multiples, passing to this coarser scale can destroy the possibility of forcing a bounded-degree equation. This is not a counterexample to WSC.

**Proof.** Vary $X$ on $[T,2T]$. Put $h=H(X+\log a)$, $\xi_i=H(X+\log b_i)$, $\lambda_i=\xi_i/b_i$. The ratios $\lambda_i/\lambda_1$ are analytic germs in $z=1/h$ at zero, since
$$
 \xi_i=h+u_i,\qquad u_i+\log(1+zu_i)=\log d_i .
$$
The $n-1$ ratios are algebraically independent as germs over $\mathbb C$. Indeed a relation would give a polynomial relation in the $\xi_i$ by clearing powers of $\xi_1$. With $s=e^{X-X_0}$ near one at any sufficiently large real $X_0$ and $a$ held fixed, the equations are $\xi_i e^{\xi_i}=a d_i e^{X_0}s$. The single-coordinate sheet permutations proved in §11.4 apply at distinct positive starting values. Moving one sheet through infinitely many values while fixing the others forces every coefficient polynomial in the remaining variables to vanish, first at ordinary points of a small arc and then identically. Induction excludes the relation. This argument uses just the inverse functions and their analytic continuation.

Let $F_i(z)$ denote the $m=\binom{n-1+D}{D}$ monomials in these ratios. For $m$ distinct points in the indicated $z$ interval,
$$
 |\det(F_i(z_j))|\gg T^{-C}\prod_{i<j}|z_j-z_i|
$$
with fixed $C$. Indeed take a constant change of basis to germs of distinct initial Taylor orders $k_1<\cdots<k_m$, rescale $v=Tz$ in a fixed compact subinterval of $(0,\infty)$ and scale column $i$ by $T^{k_i}$. The columns converge with $m$ derivatives to nonzero multiples of $v^{k_i}$. After division by the Vandermonde, convergence is uniform also at collisions, by successive divided differences and their integral formula obtained by iterating the fundamental theorem of calculus. The limiting quotient never vanishes. At repeated nodes use successive derivatives divided by factorials in each cluster. A nonzero sum of $m$ distinct powers cannot have $m$ positive zeros with multiplicity, by dividing out the smallest power, differentiating and using Rolle inductively. Compactness proves the bound.

Fix $\sigma>0$ small, chosen below. If a polynomial of coefficient norm at least one had modulus $\le2e^{-\sigma Y}$ at $m$ points of spacing $\ge e^{-\sigma Y/(2m^2)}$, matrix inversion by cofactors would contradict the norm, since $\log T=o(Y)$. Its exceptional set is therefore covered by at most $m-1$ intervals of twice that spacing. There are at most $\exp(m\kappa Y+O_m(1))$ tests. For $\kappa<\sigma/(4m^3)$ the union has length $o(1/T)$ while the possible $z$ interval has length $\asymp 1/T$. Choose $X$ outside the exceptional sets in this coordinate.

Put $q_i=\exp(\lambda_i)$, so $q_i^{b_i}\log q_i=e^X$ and $\lambda_i\ge c_0Y$ for fixed $c_0>0$. Use R. C. Baker, G. Harman and J. Pintz, [*The Difference Between Consecutive Primes, II*](https://doi.org/10.1112/plms/83.3.532), Proc. London Math. Soc. **83** (2001), 532–562, in the form of §3.4. Assume $d_2>d_1$ for the description of the rounding, interchanging the displacement choices for labels 1 and 2 otherwise and keeping the ratio tests unchanged. Choose a prime within $O(q_i^{0.525})$ below $q_i$ for $i\ne2$, and below $q_2-q_2^{0.7}$ within $O(q_2^{0.525})$ of that value for $i=2$. These are distinct because the log bases are separated on scale $Y$. The log errors are $O(e^{-0.3c_0 Y})$. The log of the geometric correction is $O(1/q_i)$ and the derivative of $\log W(e^v,b_i)$ is at most $b_i+1/v$. Thus the first bound of (424) holds for $\rho=c_0/5$. The change in each test is $O_D(e^{\kappa Y-0.3c_0Y})$ with constants also depending on the fixed labels and $n$, giving the second bound with $\sigma=\rho/2$. For the separation clause with $d_2>d_1$, the displacement of the second log position is $(1+o(1))b_2 q_2^{-0.3}$ in magnitude, dominating the first error. Its absolute position displacement is $\exp(X-o(X))$ since $a\to\infty$. This proves the assertion. $\square$

The construction works in the compact band by taking $a\asymp\sqrt T$, or with $a$ tending to infinity arbitrarily slowly. For fixed $n\ge3$, taking $D=1$ also rules out the grid in Corollary 175 at tolerances much finer than $e^{-\sigma Y}$ and polynomial index size, by the same two-column minors. The true window has logarithmic error $O(X^3e^{-X})$. The distinction is especially important when the proof retains only $\log W_i-X=O(e^{-cY})$ before attempting to produce short relations.

### 12.5 Strategic assessment and transfer of proof methods

**Verdict.** The original proof burden is essentially unchanged. There is a new unconditional obstruction to four accurately aligned log powers, and a way to detect the loss of information in one proposed route to alignment. Neither establishes an alignment mechanism. No family constructed here violates WSC. The cut correction in §12.1 repairs a sufficient criterion. Even a proof for level one alone would leave the quantifier over levels open.

**Which target survives the reassessment?** We used the dependency synthesis of the original §§1–86 through CP84, the corrections ledger, Paper I.5 and the full subsequent arguments in §§7–11. This is a reassessment of the available mathematical content. The compaction does not contain every early proof. Three distinctions change the priority order.

1. The transfer in §1.2 and CP87 (373) give two genuinely necessary tasks, $C_{\rm fin}=\infty$ and $\Lambda=0$. One cannot discard the first by improving the diffuse bound. In the counting language (304), even one fixed radius with unbounded cardinality defeats the assertion, while the mass condition needs only a liminf over radii. A uniform bound in the whole $X^3$ window, a summable majorant (296) and pair separation at all heights are stronger objectives in their respective uses. The one-height benchmark (56) alone is too weak. The independent selections from §§2.3 and 4.3 explain why increasingly sharp bounds on components or on a common table can miss the whole witness. The graph may have only isolated vertices.
2. The early common-anchor selection (54), (140), (247) is stronger than a recurring pattern at a few offsets. It gives repeated tests with divergent reciprocal mass under the special premise excluding (31) everywhere. CP85–86 developed related offset laws, and CP87–88 made the selected-radius distinction usable under finite local counts. CP89 §11.4 exploits the common anchor to test height-dependent polynomials. Here the same analytic independence, combined with short-interval primes, produces (424). In particular there is no general justification for extracting a low-degree equation from a **fixed** pattern at that coarser tolerance. This does not treat the infinite return system or every exponential constant. There is still no uniformity for a growing pattern, and no reason for the light lists in (305) to obey the common-anchor premise.
3. The viable part of CP88–89 is the retention of a common height with arithmetic data. The tests (389) and (391) keep the large prime powers. The new comparison (420) retains the full exponential precision using one additional small argument. By contrast passing from (414) to the pure inverse curves uses up much of that precision. The new norm argument gets past the difficulty of ruling out an accurately supplied progression even with **moving** labels. The Pell example shows why simply reducing the four nodes to three fails on real bases. Proposition 178 also tests the opposite hypothesis that (414) at the scale of its geometric correction might itself force many small equations.

**Two attempts to force structure.** The first attempted to extract information by taking a dual to the CP89 congruence. Here is an obstruction for the central columns of (400), even when their scales vary. Write $a_i^*=A_{ijk}(\tau)-2^{m+k}$ and $Z_i^*=2^{m+k}(p_i p_j-1)$, with the subscript now denoting the entire column. Take $J=s-\lfloor\log_3 s\rfloor$. By the local calculation in §11.1 a common denominator $Q$ prime to 3 clears all $a_i^*$ with $3^J\mid Qa_i^*$. For **any** $\lambda\in[0,1]$ choose $u$ nearest $\lambda 3^J$ and an integer $t$ with $3^J t\equiv u\bmod Q$. Then $t a_i^*\equiv u a_i^*/3^J\bmod1$ for every column. On hits,
$$
 \|t a_i^*-\lambda Z_i^*\|\le 2\cdot 2^{-s/3}+3^{-J}|Z_i^*|=o(B^{-1})
$$
uniformly, since $|Z_i^*|\le 2^{m+d+N/500}$. Thus even simultaneous approximation to every scalar multiple of the label vector at this precision is automatic. This calculation alone says nothing about a rectangle in the projected span. A useful dual argument must extract additional constraints, for instance on the permitted representatives $t$, or prove an image bound after (411). The dimension estimate (402) cannot substitute for this step.

The second attempted to encode many primes by one cheap polynomial on normalized rational coordinates. There is an intrinsic cost even **assuming** the full He–Jian claim. Its exponent $B$ in dimension $(0,s,0)$ must satisfy $7B/8\ge s+2$. To see this, fix $s$ distinct primes. Their logs are algebraically independent under the claim by §12.3, and the tests fixing their exponentials pin the real arguments. Take $D=\lfloor H\rfloor$ and polynomials of total degree $\le D$ on these arguments with each coefficient of the form
$$
 \sum_{j=0}^{D-1}a_j2^{j/D},\qquad 0\le a_j\le\lfloor e^{H/2}\rfloor,\quad a_j\in\mathbb Z .
$$
The field has degree $D$ by Eisenstein. Differences of coefficients are algebraic integers with all conjugates bounded by $2D e^{H/2}$, so have logarithmic height at most $H$ eventually. Independence over the algebraic numbers follows by multiplying conjugate equations. Thus $\exp(\Omega_s(H^{s+2}))$ distinct real values lie in an interval of length $\exp(O_s(H))$, with the primes fixed. Two differ by at most $\exp(-c_s H^{s+2})$. At $T=H^B$ the full Theorem 1.2(ii) allows algebraic coefficients and uses threshold $\exp(-H^{7B/8})$. If $7B/8<s+2$ it forces equality at this pinned point, a contradiction.

For example with $n$ primes of log size $\asymp L$ take $p_i/2^{\lfloor L_i/\log2\rfloor}$. At degree $D\le H$ a direct count compares $\exp(O_n(D^n H))$ polynomials of logarithmic height $\le H$ with a grid of spacing $2^{-D\max_i\lfloor L_i/\log2\rfloor}$ in an interval of length $\exp(O_n(H))$. The guarantee by this count requires $D^{n-1}H\gtrsim_n L$. For $s\ge n$ and $H^B=O(L)$ this misses by a power. This limits the counting argument only. A special equation or an estimate restricted to a much smaller family of tests could behave differently.

**Outside proofs and the transfers attempted.** The following are proof readings and checks of individual steps. An author's report of Lean verification is distinguished from a local build. None was rebuilt here. The published results of Gaudron and Baker–Harman–Pintz cited above are the external estimates used in the unconditional arguments. No recent AI proof or unreviewed headline result is needed for those arguments.

- **Selected scales and a private modulus.** G. Tsoukalas et al., [AlphaProof Nexus, arXiv:2605.22763v2](https://arxiv.org/abs/2605.22763v2), Appendix B.4, Erdős 12(i) and 125, pp. 31–35, report Lean proofs. In the [Lean file for 125](https://github.com/google-deepmind/alphaproof-nexus-results/blob/main/APNOutputs/ErdosProblems/erdos_125.variants.positive_lower_density.lean) (blob dd6f9a90a4699f4e8508c04d0c7202525bddf16d), we checked the statements of `density_multi_scale` with factor $11/12$ and `target_theorem_0` on lower density. In [125](https://www.erdosproblems.com/125), fix the old cutoff $N_0$ first. Choose $3^k,4^m$ close with minimum $M$ so that $N_0|3^k-4^m|/M$ is small. The upper digits still give an admissible sum below $N_0$. The residual width is at most $N_0|3^k-4^m|+(3^k-1)/2+(4^m-1)/3$. This contracts the count divided by scale by $5/6+o(1)$ along chosen scales, sufficient for zero **lower** density. Applied to (304), the direction of the limit is right. But dividing an event into high and low digits does not give a new event at the lower scale, and a collection of returns (140) supplies no such map for all hits. In 12(i) ternary digits prevent carries inside a block, while a new odd prime modulus divides that block and every later block is 1 modulo it. In our congruence test only the interpolation columns have a freely chosen multiplier. The prime powers already have prescribed sizes. The automatic phases above illustrate what goes wrong when using a common modulus.
- **An integer tail.** T. Feng et al., [arXiv:2601.22401v3](https://arxiv.org/abs/2601.22401v3), §2.2, pp. 11–15, Erdős 1051. Remark 2.2 flags a strict inequality error in the original output and reports Barreto's Lean formalization. With $P_n=\prod_{j\le n} b_j$, rationality with denominator $q$ puts the scaled tail $K_n=qP_n R_n$ in the positive integers. Telescoping gives $K_{n+1}\le qP_n$ and $b_{n+1}K_n=qP_{n-1}+K_{n+1}$. Thus $P_{n+1}\ll P_n^2$, making $2^{-n}\log P_n$ convergent after a summable one-sided adjustment. The improved tail bound then forces $L^2\ge L^3$ for the resulting limit $L$ of $b_n^{1/2^n}$, contrary to $L>1$. We lack nested denominators from one height to the next. The usable idea was to force a positive integer **at one height**, in (417), with the other nodes controlling all its conjugates. The trinomials avoid a product of denominators over an unbounded list.
- **Consistency from overlaps.** For Aletheia see [arXiv:2602.10177v3](https://arxiv.org/abs/2602.10177v3), §3.3, and the actual FirstProof problem 9 argument in [Feng et al., arXiv:2602.21201v3](https://arxiv.org/abs/2602.21201v3), Appendix C.5. The latter reports four positive expert reviews for solution A. Compare D. Miao, G. Lerman and J. Kileel in [Abouzaid et al., arXiv:2602.05192v2](https://arxiv.org/abs/2602.05192v2), Appendix B.9. The $5$-minors in the four flattenings force a rank bound of four. Injective three-dimensional blocks then overlap in dimension at least two, making separate scalings consistent despite missing entries. We used the rank principle in (423). One possible differential relation forces any two extra rows to have identical support, then their common scalar satisfies a rational equation. The price is (422), currently conditional.
- **Killing exceptional restrictions at once.** From [Noemesis](https://github.com/kbr-/noemesis) we followed the mathematical work of K. Braun, [arXiv:2609.23015v2](https://arxiv.org/abs/2609.23015v2), §§2.3, 7, Lemma 7.4 and Theorem 7.8, with Lean verification reported. Restricting a polynomial linear in each row to each of $M$ high-rank flats costs at most an $e^{-k^2/m}$ fraction of the dimension. A single multiplier survives the joint kernel when $k^2\ge m\log(4M)$. The Boolean identities control its use on the other constraints. For the masks in §9.8 one can impose vanishing on a collection of missing patterns this way. Nonzero as a polynomial is insufficient. Every useful evaluation on hits might vanish as well. This requires a rank bound for the specialized evaluations. The analogous loss occurs in (402).
- **Four corners and digit witnesses.** O. Bordellès, [arXiv:2612.50033v1](https://arxiv.org/abs/2612.50033v1), §2.1, Lemma 1, uses a mixed finite difference within $4\delta$ of an integer. A derivative between $\lambda$ and $c_1\lambda$ rules out sides $a,b$ with $4\delta<\lambda ab\le c_1\lambda ab<1/2$. For the array $x_i-x_j$ the difference is identically zero. For $p_i p_j$ it is an integer product with no small upper bound. In (416) a different cancellation, subtracting a quadratic before differentiating three times, works without a rectangular array. S. Korsky, [Hexagon 2701.00892v1](https://hexagonmath.org/2701.00892v1), Lemmas 2.1 and 3.1 and §6, uses first nonzero digits and witness maps to control reuse of a color in Schur constructions. An attempted use on exponent labels would need control of carries through the map $b\mapsto H(X+\log b)$. That map has no digit compatibility in our hypotheses. Both works were treated as preprints.
- **Exact cancellation.** Q. Tang, L. Wu and S. Xu, [Hexagon 2612.01271v1](https://hexagonmath.org/2612.01271v1), Lemmas 2.1–2.2, report AI discovery and a Lean formalization of their product-form Lang–Waldschmidt counterexample. For $\mathcal L(t^j)=(4^{-j}-1)/(2j+1)$, fix four nodes $0,1,1/4,3/20$ and solve for the last quadratic factor of the monic node polynomial $P$ so $\mathcal L(P)=\mathcal L(tP)=0$. This gives $5/8,11/12$. The first error $\mathcal L(t^2P)=-23/921600$ fixes the leading term of a logarithmic form. We checked these identities independently. The nodes and weights can be designed there. For (389) both are constrained by prime powers. Bounds depending on a conjectural product of heights need independent justification, and the example is no counterexample to separation here.
- **Interpolating at moving scales.** See OpenAI, [*The irrationality exponent of π is 2*](https://github.com/openai/math/blob/main/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/paper.pdf), §2, Theorem 2.1, and S. Krisman, [Hexagon 2612.00577v1](https://hexagonmath.org/2612.00577v1), Theorem 2.1 citing Liu–Jiang–Zhang and Lemma 3.1. The interpolation weights are separated before choosing approximations to one period. The denominator argument also uses valuations at a fixed finite set of primes. In (391) the real coefficients move, the important primes vary, and the supposedly distinct scales have bit lengths $X+o(X)$. Even very different base logs do not remedy the last defect. We used neither interpolation theorem. Krisman reports Lean verification with the scope specified there.
- **Finite precision on an exponential graph.** In OpenAI, [*Effective Zilber–Pink for mixed Shimura varieties*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf), §7.4, Theorem 7.6(ii) and §9.1, the discrepancy between an algebraic and a horizontal frame has an algebraic logarithmic derivative. Bounding successive orders of this discrepancy against dimension is relevant to lifting. Low complexity there is subpower. The difference between subpower and sublinear is decisive here. He–Jian, cited in §12.3, use that comparison and a shared set of columns for the short-row condition. We checked the logical specialization, including the scale and the real constraints, without verifying the deep comparison theorem or its claimed consequences. This is why the lifting and Schanuel arguments have separate evidence labels.
- **Back at contact sets.** L. Milhiet, [Hexagon 2612.07269v1](https://hexagonmath.org/2612.07269v1), §§5–7, uses Maynard clusters free of higher transitions and a strict clean-block slope comparison for $\alpha<1$. See also [2612.07311v1](https://hexagonmath.org/2612.07311v1), Theorems 2–4, on conservation, density and conditional Borel statistics, and [2701.00531v2](https://hexagonmath.org/2701.00531v2), Theorems 1–3, on curvature and sieve bounds for margins. The linear abscissa at this endpoint has zero curvature. Density estimates allow exceptional jumps of arbitrarily sparse occurrence. The arguments inspected in these preprints therefore furnish no endpoint exclusion.

For provenance, direct requests to the Erdős Problems site, problem 125 and its forum were blocked (HTTP 403). We used the [community problem database](https://github.com/teorth/erdosproblems) for context and the authors' actual proof texts above. We also checked the [First Proof Project's official commentary](https://1stproof.org/documents/FirstProofSolutionsComments.pdf), §4.9. Kileel discusses a different test answer using the same minors and a torus stabilizer. That evaluation is distinct from the expert reports in the Aletheia paper. We do not infer acceptance by a website from a manuscript or infer formal verification of an adaptation from that of the source proof.

### 12.6 Proof burden, checks and handoff

**Status and next allocation.** NOT YET. Neither an unconditional bound for every fixed positive integer $k$ nor a genuine counterexample has been obtained. Before and after this checkpoint one must handle both the fixed-radius cardinality obstruction and diffuse positive mass. We should keep the exact transfer but give priority to a comparison at the original arithmetic precision. A further improvement to a ratio table, or to the width of the forbidden grid, is low priority until a source of such structure is proved.

There is a useful exact scale check for any proposed replacement. Put $G_i=p_i^{b_i+1}L_i/(p_i-1)$, including fresh events. Then $0<G_i-W_i\le 2L_i$, so the two diameters differ by at most $2D_E$. Consequently WSC for $G$ is **equivalent** to WSC for $W$ with the original joint limit. For any one index $j$,
$$
 G_i-G_j=\frac{e^{x_j}}{(p_i-1)(p_j-1)}
 \left[p_i(p_j-1)L_i e^{x_i-x_j}-p_j(p_i-1)L_j\right].
$$
It suffices and is necessary that the maximum absolute value of these differences divided by $D_E$ tend to infinity, since that maximum lies between half and all of the diameter. This is just bookkeeping, but identifies the family and the size of the tests one actually needs. In particular allowing a change of the level constant is harmless here. Losing a factor $e^{o(X)}$ in the permitted absolute diameter is not harmless.

A specific, **stronger** sufficient estimate for (328) would be that in every growing list of distinct primes with both minima diverging, $\max L_i=o(X)$ and $x_i=X+O(\log X)$ uniformly, at least one of the displayed brackets exceeds $e^{-X/2}$ in modulus. Indeed the lists of higher hits from (328) have all brackets $\le e^{-X+o(X)}$. Even this sufficient estimate needs only one pair in the list. It does not demand that every pair separate, or prescribe a rate of growth of the list. The next question is whether the sparse four-term graph tests (420), sharing an anchor, admit a separation estimate that costs essentially the sum of the **base** log heights and $\log X$, instead of a power of the largest such height. The generic exponent calculation in §12.5 shows why merely increasing the number of coordinates in unrestricted lifting is unlikely to work. A separate possible route is an arithmetic contradiction to the very small simultaneous product in (391) that is uniform at moving primes. No such input is known here.

For a counterexample the task is to place actual primes on the exact geometric curves with common absolute error $O(D_E)$ on a growing list, or to build diffuse positive mass directly. The rounding error in §12.4 is exponentially too large. For the recurrent case, reopen a selected-radius descent if a map taking actual high events to actual lower-scale events with a strict count contraction is found. For the CP89 congruence, reopen on new control of the image in (411) or of the mixed-scale arithmetic beyond the automatic phases. For the CP90 grid exclusion, reopen if the hits themselves force sufficiently accurate integer-indexed approximations. None of these reopening conditions is assumed necessary for the original problem.

**Research and reviews.** Codex used inherited settings, with three independent directions initially allocated roughly 10–14 minutes each and two subsequent proof readers roughly 3–6 minutes each. No credit balance was visible. The coordinator reassessed the active dependency record, read outside proofs, developed the lifting, norm, resultant and differential arguments, and checked the versions adopted here. The first three working records cover the following.

- The direct investigation reconsidered the jump test, compared moving-center estimates and attacked (406). The history investigation combined the short congruence, rational compression and affine restrictions. Their conditional approaches to the strip were superseded in the main text by the common forest argument. The automatic scalar obstruction is retained.
- The adversarial investigation tested strict cuts, possible prime constructions and what could actually disprove the conjecture. The clearing error led to (415) and a check of the downstream sufficient criteria. No change was made to the read-only Paper I.5.
- Following interruption, one reader checked the four-node and rank arguments and sharpened the degree and norm step. The other checked the cuts and lifting budget and developed the prime barrier. The displayed arguments include the coordinator's rederivations. The second derivative sign, the uniqueness of the nontrivial conjugate modulus, the factor height in the resultant and the uniformity at colliding determinant nodes matter to these versions.

Two members encountered usage limits before final delivery in the initial round. We recovered all three saved mathematical records and the coordinator notes. Unsaved work cannot be certified or recovered. Auxiliary determinant estimates for (406), further three-point tests, polynomial winding calculations and stronger variants in the reports remain working notes without separate acceptance. No candidate unconditional proof is awaiting a verdict. Reviews were internal. No new result was formally verified or externally peer-reviewed.

**Checks.** With assertions enabled, the CP90 script checked the symbolic third derivative, 168 pairs of planted and perturbed resultant examples with the norm identities, 32 exact Pell recurrences and three rational quadrature identities. It numerically bracketed 30 inverse roots of the full geometric sum for the two choices $c=0.7,1.3$ at $j=3,\ldots,7$. At $j=3$ both signs are negative. The first test incorrectly expected the asymptotic signs at every sampled index. The geometric correction to the largest exponent still matters there. The exception is retained in the script. At $j=4,\ldots,7$ the signs are opposite. These are finite checks only. The asymptotic assertion uses the expansion in §12.2.
