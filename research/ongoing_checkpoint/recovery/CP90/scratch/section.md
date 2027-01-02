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
