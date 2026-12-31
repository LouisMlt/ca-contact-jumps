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

**Growing degrees without the exponent coordinate.** For rows $(p,Y)$ use $m=(D+1)^2$, for $(p,Z)$ use $m=(1+2dD)(D+1)$. Write $B=\max L_i+\log(2X)$. If $nmB=o(X)$ then (390) holds with bound $n(m-1)N^{n-1}$, even for growing $n,D,d$ with a common residue. For exact vanishing one can omit $n$ from the budget.

First take $Y$ with respective degrees $U,D$, $m=(U+1)(D+1)$. On any $m$ rows multiply evaluations by $L_i^D$. The model columns are $e^{ut}t^v$, $0\le u\le U$, $0\le v\le D$ up to reordering, with $t=L_i$. For a linear combination $f$ of the model columns,
$$
 \max_{|s|\le1}|f(s)|\le e^{O(mB)}\max_{i\le m}|f(L_i)|.
$$
Divide the model determinant by the Vandermonde $\Delta(t)$ on its nodes. The quotient is positive at positive nodes and its modulus cannot increase upon replacing one positive node by a complex number of no larger modulus. To see this, first use columns $e^{z_jt}$ with distinct increasing nonnegative $z_j$. Expand by Taylor truncation and Cauchy–Binet. The terms of the quotient are
$$
 \frac{\det(z_i^{k_j})}{\prod_j k_j!}\, S_k(t),\qquad
 S_k(t)=\frac{\det(t_i^{k_j})}{\Delta(t)},\qquad
 0\le k_1<\cdots<k_m.
$$
These are polynomials with nonnegative coefficients. Indeed $S_k(t',s)$ is the sum over $k_j\le h_j<k_{j+1}$, $1\le j<m$, of $s^{\sum k-\sum h-(m-1)} S_h(t')$. Multiply through by the Vandermonde and sum the geometric series column by column to obtain the identity, or subtract $s^{k_{j+1}-k_j}$ times column $j$ from column $j+1$ in descending order. This proves positivity by induction. Pass to the full exponential series. Divide by the within-group parameter Vandermondes and coalesce groups of $D+1$ parameters at $0,\ldots,U$. Taylor expansion gives the model columns divided by $v!$. The term $k_j=j-1$ alone retains a positive lower bound for each fixed matrix size. Thus the quotient property passes to the model. In replacing row $i$ by evaluation at $s$, the cost in the Vandermonde is at most
$$
 \prod_{j\ne i}\frac{1+L_j}{|L_i-L_j|}\le e^{O(mB)}.
$$
Here $\min L_i\ge1$ eventually. Row interpolation proves the bound.

Cauchy's estimate now bounds derivatives of orders $<m$ at zero with the same loss, since $\log m=O(B)$. The polynomial in the differentiation operator recovering the coefficient of $e^{ut}t^v$ at zero is
$$
 T(z)=\frac{(z-u)^v}{v!}\,Q_u(z)
 \sum_{j=0}^{D-v}\frac{(1/Q_u)^{(j)}(u)}{j!}(z-u)^j,\qquad
 Q_u(z)=\prod_{\substack{0\le w\le U\\w\ne u}}
 \left(\frac{z-w}{u-w}\right)^{D+1}.
$$
Indeed $T(\partial_t)(e^{wt}t^j)|_{t=0}=T^{(j)}(w)$. The coefficient sum in absolute value is $\le e^{O(m\log(2m))}$ by the product and $|1/Q_u|\le2^m$ on the half-unit circle about $u$. Actual model entry errors are $e^{-X+O((U+D)B)}$ by the formula for $Y$, and row scaling costs $e^{O(DB)}$. Consequently some actual value of any norm-one polynomial on the $m$ rows has modulus at least $e^{-O(mB)}$.

For $Z$ take the root product in **one row**. After clearing, the $p$ degree is at most $dD+rD+D\le2dD$ and the $Y$ degree at most $D$. Its norm is at least $e^{-O(dD\log(2D))}$. Choose $p\in[2,3]$ where some coefficient of $f(Z)=F(p,Z)$ is at least $e^{-O(D\log(2D))}$ in modulus, by interpolation on $D+1$ equally spaced points. Choose $z\in[1,2]$ separated from every root modulus by at least $1/(4(D+1))$ by length. Then for any root $\rho$ and twist $\zeta$,
$|\zeta z-\rho|\ge(1+|\rho|)/(20(D+1))$ by the reverse triangle inequality, splitting at $|\rho|=4$. The leading coefficient in modulus times $\prod_\rho(1+|\rho|)$ dominates every coefficient. Each twist value is therefore at least $e^{-O(D\log(2D))}$ in modulus. Evaluate the cleared product at this $p$ and $Y=z^d p^r/(p-1)\le6^d$ to get the claimed norm bound. On hit rows the clearing monomial and other twists together cost at most $e^{O(dDB)}$. This proves the one-row assertion for $Z$ as well.

Finally the tuple induction loses at most a factor $e^{O(mB)}$ per specialization. Start with a norm-one coefficient polynomial and retain the guaranteed lower bound at each step outside at most $m-1$ bad choices per prefix. The total loss still fits $e^{o(X)}$. Exact zeros need only preservation of a nonzero coefficient at each step.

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

**A joint range at prescribed jump size.** In a jump of size $J\to\infty$ at fixed level take $3\le d=o(\sqrt J)$ and $D\ge1$ with
$$
 d^2D^2=o(J),\qquad dD^2\log J=o(J).
$$
By (328) the retained hits before taking residues have $\max L_i\ll X\log J/J$ and $J\ll X$ by exponent uniqueness. Thus $B\ll X\log J/J$ as $X/\log X$ is eventually increasing. The largest common residue retains $N\gg J/d$ rows. We have $dB=o(X)$, so $\log g_r(p_i)=O(B)=o(\log H)$ uniformly and (389) and the large digit bound still hold with this varying $d$. For fixed $n$, $m=(1+2dD)(D+1)=o(N)$ and $nmB=o(X)$. Even a collection of $o(J/(d^2D^2))$ polynomials of individual degrees $\le D$ in the $(p,Z)$ rows cannot account for positive density at tolerance $e^{-\kappa X}$. The exponent in this last tolerance is measured against $X$, which is $d\log H$.

### 10.4 Counting with selected radii

**Theorem 158 (conditional, written, coordinator-checked).** Assume $M(S)<\infty$ at every fixed radius and $\mathsf F$. Use $A(t)$ with center included as in §9.5. Let $B_j\ge1$ be any valid constant in (377) for $W$ with $\rho=\Lambda+1/j$, and write
$$
 K_j=2+jB_j,\quad
 E(S)=\inf_{j\ge1,\ K_j\le S/4}
 \left(\frac1j+\frac{K_j(1+M(10K_j))}{S}\right).
$$
This is decreasing in the weak sense and tends to zero by fixing $j$ first. Choose $R\ge2$ and **any finite nonempty list** of dyadic tests $t_0,\ldots,t_{k-1}\ge2$ with $t_0\le R$. Set $t_k=H_*\ge\max(1,M_2(2R))$ as a target only. Define
$$
 \delta=E(\min_{i<k}t_i)+\sqrt{\max_{i<k} A(t_i)},\qquad
 F_*=\sum_{i<k} A(t_i)\left(1+\frac{\log t_{i+1}}{\log t_i}\right).
$$
Uniformly as $\delta\to0$,
$$
 \boxed{F_*\gg\log(1/\delta).} \tag{392}
$$
In particular, given finite local counts, bounded cost on any cofinal sequence with $\max A(t_i)\to0$ proves WSC. This needs no estimate for $E$ since $A(t)\ge1/t$. All lists of radii, including their lengths, are chosen before the height limit.

**Proof.** Throughout use the higher extremal lists of §9.4 with coordinates $x_i=W_i$, mass $m$, span $m/\Lambda+o(m)$ and maximal weight $o(m)$. Sample a root with probability $w_f/m$. A subset in length $s$ with weights at most $v$ costs $O(s+v)$ in mass by (377). For fixed $S$ the height upper limit of the probability of mass below $(3\Lambda/2) S w_f$ in the closed interval of radius $S w_f$ is $O(E(S))$. Here is the quantitative argument. For $K=K_j\le S/4$ discard roots having for some $s\ge S w_f$ an $h$ within $4s$ with $w_h\ge s/K$. Each $h$ sees at most $M(4K)+1$ such roots of weight at most $K w_h/S$. Discard roots within $S\max w_i$ of either end at cost $o(m)$. Among remaining deficient intervals select disjoint ones in decreasing order of radius. Their triples cover the deficient roots, each charged weight at most the selected radius, so the deficient mass is $O(\sum s)$ over selected radii. A complementary gap of length $g$ next to a selected interval of radius $s$ has maximum weight $\le(s+g)/K$ by the exclusion at radius $s+g$. Charge it to one such neighbor. Apply (377) on each gap to bound its mass by $(\Lambda+1/j)g+(s+g)/j$. Each selected interval serves at most two gaps. Comparing with the total extremal mass gives $(\Lambda/2)\sum s\ll m/j+o(m)$. This includes the trivial case of no deficient intervals. Take the infimum after the height limit.

For any $u\ge1$ and dyadic $2\le t\le S u$, a useful recentering bound is
$$
 \sum_{\substack{|x_i-x_f|\le S w_f\\ u\le w_f/w_i\le ut}} w_i
 \le 6 A(t) S w_f. \tag{393}
$$
Choose a heaviest remaining member $h$, charge everyone remaining within $t w_h$ to it and delete them. The charge is at most $2A(t)t w_h$ eventually by the definition at the new center, since all weight ratios in the group are at most $t$. The intervals of radii $t w_h/2$ selected this way have disjoint interiors and lie in length at most $3S w_f$. With physical radius $2S w_f$ the same argument gives constant 10.

For a dyadic test $S$, the probability of a neighbor heavier than $S w_f$ inside $S w_f$ is $O((M(1)+1)/S)$ by reversing the count. The mean mass of neighbors $w_f<w_h\le S w_f$ there divided by $S w_f$ is the root mean of
$$
 B(h)=\frac1S\#\{f:w_h/S\le w_f<w_h,\ |x_f-x_h|\le S w_f\}.
$$
Expand $\mathbb E B^2$ and order pairs $f,j$ with $w_j\le w_f$. Common $h$ cost $O(S w_j)$ by packing. Necessarily $w_j\ge w_f/S$ and $|x_j-x_f|\le2S w_f$. Thus
$$
 \mathbb E B^2\ll\frac1{Sm}\sum_f
 \sum_{\substack{w_f/S\le w_j\le w_f\\|x_j-x_f|\le2S w_f}}w_j
 \ll A(S)
$$
by (393). Cauchy and Markov give, outside root mass fraction $O(E(S)+\sqrt{A(S)})$ in height upper limit, at least $\Lambda S w_f$ mass with $w_i\le w_f$ in this interval. All constants are uniform for the fixed failure sequence.

Suppose contrary to (392) that $F_*=o(\log(1/\delta))$. Replace $t_i$ by a run of $r_i=\lceil\log(4t_{i+1})/\log t_i\rceil$ copies, each of cost $A(t_i)$. Total cost is at most $3F_*$. Fix $\gamma>0$ with $6\gamma<\Lambda/2$. Each run costing more than $\gamma/2$ forms a block by itself, split greedily into consecutive chunks costing at most $\gamma$. In each remaining string of runs, group whole consecutive runs greedily up to cost $\gamma$ per block, one chunk per block. The number of chunks is $n=O(1+F_*)$ since individual costs are $o(1)$ and only the last chunk of each split run or remaining string can cost less than $\gamma/2$.

In each chunk use physical radius $S w_f$ where $S$ is the first test of the chunk. Let $P$ be the product of its repeated tests. Remove weight ratios $w_f/w_i$ in $[1,P]$ in successive bands $[u,ut]$, starting with $u=1$ and replacing $u$ by $ut$ after each test. Always $t\le S u$, since at a change of test the previous full run has product at least $4t$. For a split run the test is constant. By (393) the loss is at most $6\gamma S w_f$. Thus outside the exceptional fraction just bounded, eligible children within the radius and with ratio $>P$ have mass at least $(\Lambda/2)S w_f$.

Define success backwards from all terminal vertices. A sender at chunk $j$ succeeds if at least $(\Lambda/4)S_j w_f$ eligible mass succeeds at the next step. At a nonexceptional failure its ball contains at least this much next-failure mass. Select disjoint such balls in decreasing radius. The failed roots charged to a selected ball lie within twice its radius with weights at most the selected weight, so they cost $O(S_j w_f)$ by packing. Disjointness gives the recurrence for the height upper limits of failure probabilities
$$
 u_j\le C(E(S_j)+\sqrt{A(S_j)})+C u_{j+1},\qquad u_{n+1}=0. \tag{394}
$$
In particular $u_1\le C_1^n\delta=o(1)$, so there is a successful initial root.

Follow one successful path until the last block. Within any block the multiplier is constant across chunks, so physical radii contract by at least the factor $T=\min_{i<k}t_i$. Over a whole block the weight decreases by at least four times the next first multiplier, so the first physical radius of the next block is at most $1/(4T)$ of the current first radius. Two geometric sums put every terminal point within $2R w_{\rm initial}$ for large $T$.

Branch only in the last block of $q$ chunks, with common multiplier $S$. At each of its first $q-1$ steps select disjoint closed intervals of radii $2S w_i$ among successful eligible children, heaviest first. The mass charged to one selection is $O(S w_i)$ by packing within $4S w_i$, so selected children have total weight at least $c_0 w_f$ for some fixed $0<c_0<1$. The expanded intervals nest inside the corresponding expanded parent interval since $P\ge2$. At the last step keep **all** successful eligible children. Distinct parents have disjoint intervals, hence distinct children. Total terminal mass is at least $(\Lambda/4)S c_0^{q-1} w_{\rm start}$ with start at this last block. Each endpoint has weight at most $w_{\rm start}/(4H_*)$ by the final full run. Thus there are at least $\Lambda S c_0^{q-1}H_*$ distinct lighter higher neighbors of the initial root. As $\delta\ge1/\sqrt T$ and $q\le n=o(\log(1/\delta))$, the multiplier of $H_*$ tends to infinity. This contradicts $M_2(2R)$ at sufficiently late height and proves (392). $\square$

**Corollary 159 (written, coordinator-checked).** Assume finite $M$ at fixed radii. Any of the following suffices for WSC.

* Along cofinal dyadic $R$, $A(R)\to0$ and $A(R)\log_R\max(1,M_2(2R))=O(1)$.
* For $T_j=R^{2^j}$ put
$$
 b_\epsilon(S)=\min_{\substack{2\le t\le S,\ t\ {\rm dyadic}\\ A(t)\le\epsilon}}
 A(t)\frac{\log S}{\log t},\qquad \min\varnothing=+\infty .
$$
  Along cofinal $R$ with $\epsilon\to0$, $\sum_{j:\,T_j\le\max(R,M_2(2R))} b_\epsilon(T_j)=O(1)$.
* There are dyadic $t_i\to\infty$ with $\sum_{i\ge1}A(t_i)(1+\log t_{i+1}/\log t_i)<\infty$.
* Under hypothetical failure, suppose for some $a>0$ and dyadic $t_i\to\infty$ one can ensure
$$
 E(t_i)+\sqrt{A(t_i)}\ll i^{-a},\qquad
 \sum_{i\le l} A(t_i)(1+\log t_{i+1}/\log t_i)=o(\log l).
$$
  This last test allows a divergent sum. It uses the density modulus, without a prescribed growth bound for $M_2(2R)$.

**Proof.** The first uses one test. For the second let $J$ be the last included index, and choose the smallest minimizing test at each index. Compress consecutive equal choices to one test. If its last index is $m$, the next choice is at most $T_{m+1}$, using target $H_*=T_{J+1}$ at the end. Its contribution to $F_*$ is at most $3b_\epsilon(T_m)$. Conversely for any path with $A(t_i)\le\epsilon$ ending at $H_*\ge\max(R,M_2(2R))$, charge each $T_j<H_*$ in the sum to its first crossing $t_i\le T_j<t_{i+1}$. Their log sum per crossing is at most $2\log t_{i+1}$. Equality $T_j=H_*$ costs at most twice its predecessor by $b_\epsilon(S^2)\le2 b_\epsilon(S)$, or for $H_*=R$ use the first test reaching $R$ from below, with $t_0=R$ handled directly. Thus these costs agree within absolute factors after optimization with that target constraint.

For the third take any sufficiently late starting index and a finite prefix of the remaining tests reaching beyond the finite count at twice the starting radius. Apply (392) as the starting index increases. For the last assertion use (394) on such prefixes. If $i_j$ is the index of the first test of chunk $j$, the grouping gives
$$
 j\ll 1+\sum_{i\le i_j}r_i A(t_i)=o(\log i_j)
$$
uniformly as the starting index tends to infinity. This includes a partially consumed large run, charged at its full cost. Hence $\sum_{j=1}^n C^j i_j^{-a}=o(1)$ by geometric domination, giving success. Also $q\le n=o(\log i_n)$ and $S=t_{i_n}\gg i_n^{2a}$ from $A(S)\ge1/S$. The final count contradiction still applies. $\square$

**Extension.** In the last test put $\delta_i=E(t_i)+\sqrt{A(t_i)}$. It suffices that $\delta_i\to0$ and the partial sum through $i$ be $o(\log(1/\delta_i))$. Indeed $j=o(\log(1/\delta_{i_j}))$ gives $\sum C^j\delta_{i_j}=o(1)$ and $S\ge\delta_{i_n}^{-2}$ gives the terminal contradiction in exactly the same way.

### 10.5 Two integer progressions at one height

**Proposition 160 (written, coordinator-checked).** Let $X\to\infty$, $B=X/A$ sufficiently large, $A\ge1$. Consider higher integer hits $q,b\ge2$ in $|W-e^X|\le e^{(1-\delta)X}$, $\delta>0$ fixed, retaining one sample per exponent. Suppose $b\in[A,2A]$ is confined to one residue modulo $g$ and $q$ to one residue modulo $h$, for arbitrary positive integers $g,h$. Put
$$
 M_*=\log(2+A/(gB)),\qquad V=\max(1,\max\log(q/h)).
$$
For positive integers $m,n$ and $d=mn\ge2$, take a sufficiently small absolute $c>0$ and sufficiently large $t_0$. If
$$
 m/B\le c,\quad M_*\le cnt,\quad V\le cmt,\quad t\ge t_0,\quad
 d(t+\log(2A))=o(X), \tag{395}
$$
then any group with $\log q$ spread at most $m e^{-t}$ has $O(d)$ hits.

**Proof.** Write $u=\log q/B$, $x=b/A$. At samples, $u\in[1/3,2]$ eventually and
$$
 x=\psi(u)+O(e^{-\delta X}/X),\qquad
 \psi(u)=\frac{X-\log(Bu)+\log(1-e^{-Bu}+Bu e^{-X})}{Xu}
$$
by inversion. On a fixed complex neighborhood $\psi$ is close to $1/u$ with its first derivative for large $X$, uniformly for the indicated $B\le X$. On small disks it is bi-Lipschitz with absolute constants by bounding derivative variation, and samples are separated by $\gg1/A$ in $u$ since their exponents differ.

Fix one sample $u_0$ and $q_0=e^{Bu_0}$. Take the columns $\xi^i Q^j$ for $0\le i<m$, $0\le j<n$, with
$$
 \xi=(B/m)(x-\psi(u_0)),\qquad Q=(q-r)/h,\quad 0\le r<h
$$
where $r$ is the base residue. If any $d$-row determinant is nonzero its modulus is at least
$$
 \prod_{i<m}[i!(gB/(Am))^i]^n\ge e^{-O(dm M_*)}.
$$
Indeed use the integral columns $\binom{(b-b_0)/g}{i}Q^j$ with exponent residue $b_0$ and triangular change of basis. The last bound uses $\sum_{1\le i<m}i\log(m/i)=O(m^2)$.

On $|u-u_0|\le100m/B$ the corresponding analytic columns using $x=\psi(u)$ have modulus at most $\exp(O(m+n(V+m)))$ since $|\xi|=O(1)$ and $|Q|\le1+e^{V+100m}$. Divide by such a bound large enough to control the input derivatives up to polynomial factors. Taylor-expand in the disk coordinate to order $d-1$. The row remainder is $O((e^{-t}/100)^d)$ entrywise, including the sample input errors by (395). In the determinant, terms with repeated Taylor orders vanish. With $l$ remainder rows the total order is at least $dl+(d-l)(d-l-1)/2\ge d(d-1)/2$. The log upper bound is therefore
$$
 O(d\log(2d)+d(m+n(V+m)))-td(d-1)/2 .
$$
This contradicts the preceding lower bound by (395), choosing $c$ small then $t_0$ large.

Thus a nonzero polynomial of individual degrees $<m,<n$ vanishes on the sample pairs. Substitute $Q=(q_0/h)\eta-r/h$ **before** normalizing to coefficient norm one, and call the result $P(\xi,\eta)$. Put
$$
 F(u)=P((B/m)(\psi(u)-\psi(u_0)),e^{B(u-u_0)}).
$$
It is bounded by $e^{O(d)}$ on the same disk and by $e^{-\delta X/2}$ at every sample by (395). Its supremum on the disk of radius $10m/B$ is at least $e^{-O(m)}$. Indeed use $u=u_0+\mathrm i(\theta+2\pi l)/B$, $0\le l<m$, $0\le\theta\le2\pi$. The first coordinates have bounded modulus and separation $\gg |l-l'|/m$ while $\eta=e^{\mathrm i\theta}$. Interpolation in the first coordinate costs $e^{O(m)}$ by the factorial denominators $l!(m-1-l)!$ after scaling. Fourier coefficients in $\theta$ then recover every coefficient.

If there were $s=\lceil Kd\rceil$ samples, interpolate $F$ there with remainder on the outer circle. Each lies within $m/B$ of $u_0$. On the smaller disk the interpolation sum is bounded by $s(CA)^{s-1}e^{-\delta X/2}$ by node separation. The Cauchy remainder is bounded by $2e^{O(d)}(11/99)^s$ from the product of the $s$ distance ratios on the contour. For large fixed $K$ these contradict the lower bound. $\square$

**Consequences for $\mathcal W_X$.** One sample per higher exponent is automatic by integer spacing. In any progression $q=q_0+h j$ with $q_0,h$ positive integers and $0\le j\le X^C$, $C$ fixed, the number of higher integer hits is
$$
 \begin{aligned}
 &O_C(\log^2 X) &&\text{in the whole progression},\\
 &O_{C,K}((\log X/\log\log X)^2) &&\text{in any interval of ratio }K>1,\\
 &O_{C,\epsilon}(1) &&\text{in ratio }1+X^{-\epsilon}.
 \end{aligned}\tag{396}
$$
Here $\epsilon>0$ is fixed. If $q_0/h>X^{C+2}$ the log spread is at most $X^{-2}$, so at most one label occurs by the $O(X)$ derivative of the inverse exponent in $\log q\ge\log2$. Else $V\ll_C\log X$.

For $\log q\le C'\log X$ split $b$ dyadically, so $B\ll C'\log X$. Bounded $B$ gives boundedly many integer bases, each supporting at most one hit. For larger $B$ take $m=\lfloor cB/2\rfloor$, $n\asymp\log X$ and a sufficiently large fixed $t$ to meet (395) using $V\le 2B$. A bounded number of intervals of length $m e^{-t}$ covers the log range of that band. Sum $O(B\log X)$ geometrically. For larger bases omit $j=0$ at cost one. The log spread is $\le(C+3)\log X$, hence only boundedly many exponent bands occur by (252). Fix $t\ge t_0$ and take $m,n$ large constant multiples of $\log X$ so $m e^{-t}$ covers that spread. Choose $C'$ sufficiently large afterwards to ensure $m/B\le c$.

For fixed multiplicative width only boundedly many dyadic exponent bands occur. When $B$ exceeds a sufficiently large multiple of $\log X/\log\log X$, take $t=(\log\log X)/2$ and $m,n$ sufficiently large constant multiples of $\log X/\log\log X$. Below that cutoff and for large $B$ take $t=(\log B)/2$, $m\asymp B/\log B$, $n\asymp\log X/\log B$ with large constants. These choices meet (395) using $V\le2B$ in the second range. The allowed log spread eventually covers the width, and $B\log X/\log^2 B$ is within the stated bound. Finally take $t=(\epsilon/2)\log X$ and large fixed $m,n$ for the shrinking width, handling bounded $B$ separately. All uses have $d(t+\log(2A))=o(X)$.

Without a base progression constraint, a subinterval of $[A,2A]$ of length $Ae^{-t}$ for sufficiently large $t$ has
$$
 O\big((1+B/t)(1+M_*/t)\big)
$$
samples. For $t>\log A$ this follows by integrality. Otherwise use (395) with $t/2$ and $m=1+\lceil C_0 B/t\rceil$, $n=1+\lceil C_0 M_*/t\rceil$, $C_0$ sufficiently large. The log spread is $O(Be^{-t})$ by the inverse derivative bound, $V\le2B$, and the small-order requirement follows from $A\to\infty$ and $\log^2(2A)/A\to0$. Bounded $A$ or $B$ is immediate.
