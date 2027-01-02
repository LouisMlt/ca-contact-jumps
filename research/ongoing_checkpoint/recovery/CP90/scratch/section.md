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
