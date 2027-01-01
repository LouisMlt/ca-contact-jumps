## 11. Checkpoint 89 — Congruences, ratio counts and translated patterns

### 11.1 What a single height must encode

Paper I.5 bounds the size and frequency of jumps. A putative exceptional sequence can still grow arbitrarily slowly. Sections 1–5 give an exact transfer to WSC and the independent counting criterion (304). The extractions of §§7–9 control returns and extremal mass. In particular (305) allows unbounded cardinality at negligible total relative weight. Section 10 gives a simultaneous approximation problem with both numerator and denominator restricted, and rules out certain exceptional equations. There is no supply theorem for those equations.

Here is a different necessary condition involving only integer arithmetic once a scale is specified. We replace each log by a rational argument of the **same** polynomial. Its values carry both an ordinary integer approximation and a separate congruence at 3. We can combine the columns before testing integrality. The resulting condition concerns a single residue map on a large box of integers.

**Theorem 165 (written, coordinator-checked).** Let $N$ be a large integer. Consider distinct primes $p_i>3$ and exponents $b_i\ge2$ with
$$
 p_i\le 2^{N/1000},\qquad 2^{N/2}\le p_i^{b_i}\le2^{2N}.
$$
Write $n$ for the number of primes and put
$$
 h_i=\frac{p_i-1}{p_i^{b_i+1}},\quad s=\lfloor N/10\rfloor,\quad
 m=\lfloor s/2\rfloor,\quad d=\lfloor s/20\rfloor,\quad
 a=\lfloor N/10\rfloor,\quad B=2^{\lfloor s/10\rfloor}.
$$
Use the columns indexed by $i<j$ and $0\le k\le d$. For an integer $\tau$ set
$$
 P_s(x)=\sum_{\nu=0}^s\binom{x}{\nu},\qquad
 A_{ijk}(\tau)=P_s(m+k+\tau(h_i+h_j)),\qquad
 D=s!\left(\prod_i p_i^{b_i+1}\right)^s.
$$
Assume these events are in $\mathcal W_X$ with $2^N\le T=e^X<2^{N+1}$. For **every** multiple $\tau$ of $3^a$ with $|\tau-T/\log 2|\le2^{N/3}$ and every integer vector $\sum|c_{ijk}|\le B$,
$$
 \sum c_{ijk}\,D A_{ijk}(\tau)\equiv0\pmod D
 \quad\Longrightarrow\quad
 \boxed{\sum c_{ijk}2^k(p_i p_j-1)=0.} \tag{400}
$$
In fact the antecedent forces both identities
$$
 \sum c_{ijk} A_{ijk}(\tau)=
 2^m\sum c_{ijk}2^k p_i p_j
 =2^m\sum c_{ijk}2^k. \tag{401}
$$

**Proof.** By construction $DA_{ijk}$ is integral. Write $L_i=\log p_i$. The identity $L_i/h_i=W_i+p_i L_i/(p_i-1)$ gives
$$
 T h_i=L_i+O(N^4 2^{-N}),\qquad
 \tau h_i=\log_2 p_i+O(N^4 2^{-2N/3}).
$$
All binomial arguments $x$ are between $s/3$ and $2s/3$. In this interval
$$
 |2^x-P_s(x)|\le|\tbinom{x}{s+1}|\le2^{-s/2}
$$
eventually. Indeed the binomial series at one has an alternating decreasing tail after order $s$, with the bound obtained first at radius below one and then by passage to the limit. With $l=\lfloor x\rfloor$ the first omitted term is at most $(l+1)!(s-l)!/(s+1)!$ by bounding each factor. Stirling gives the stated estimate since the binary entropy at $1/3$ exceeds $1/2$. Consequently $A_{ijk}$ differs from $2^{m+k}p_i p_j$ by $\le2^{-s/3}$ for large $N$. The left side in (401) is integral by the antecedent, and its difference from the middle is less than one.

For rational $z$ with denominator prime to 3, $\binom{z}{j}$ has denominator prime to 3 as well. Approximate $z$ modulo $3^b$ by nonnegative integers for $b>v_3(j!)$ and clear $j!$ to see this. For $z=\tau(h_i+h_j)$ and $1\le j\le s$ use $\binom zj=(z/j)\binom{z-1}{j-1}$. Vandermonde's formula gives
$$
 A_{ijk}(\tau)\equiv P_s(m+k)=2^{m+k}
 \pmod {3^{a-\lfloor\log_3 s\rfloor}}.
$$
Cancel $2^m$ using the first equality of (401). The integer on the right of (400) has modulus at most $B2^d(1+2^{N/500})<3^{a-\lfloor\log_3 s\rfloor}$. This proves both conclusions. $\square$

**Size of the test.** At any fixed sufficiently large $n$, put $M=\binom n2(d+1)$. The short vectors satisfying the congruence span dimension at least
$$
 M-\frac{\log D}{\log(1+\lfloor B/M\rfloor)}
 \ \ge\ (1-O(1/n))M \tag{402}
$$
for $N$ sufficiently large depending on $n$. Indeed some residue fiber in the integer cube of side $\lfloor B/M\rfloor$ starting at zero has at least $(1+\lfloor B/M\rfloor)^M/D$ points. Project its affine span injectively onto independent coordinates. Differences satisfy the required size bound and congruence. Use $\log D=O(nsN)$ and $\log(1+\lfloor B/M\rfloor)\gg s$. The span assertion needs no hits. A high-dimensional span can still lie inside the hyperplane in (400).

**Corollary 166 (sufficient arithmetic input, open).** It suffices to find one fixed sufficiently large $n$ such that, for every sufficiently large $N$ and every list satisfying the first two size bounds of Theorem 165, every string of $\lfloor2^{N/7}\rfloor$ consecutive multiples of $3^a$ in $[2^N,2^{N+2}]$ contains one $\tau$ and one short vector witnessing failure of (400).

Indeed (328) in an unbounded jump supplies any fixed number of primes and exponents with both minima diverging, $\max\log p_i=o(X)$ and $b_i\log p_i=X+O(\log X)$. Use $N=\lfloor X/\log2\rfloor$. The interval about $T/\log 2$ is interior to the stated range and contains the requisite string since $1/3-(\log_2 3)/10>1/7$. Excluding it settles both alternatives to WSC. This input is stronger than needed since the size conditions forget the location of the original window.

**Allowing unrelated tests in one congruence.** There is no need to use the same $\tau$ on two columns. Index the columns also by all the multiples in any one string inside $|\tau-T/\log 2|\le 2^{N/3}$, keeping $D$ unchanged. Equations (400) and (401) still hold for the combined congruence, by the very same termwise estimates. We may restrict further to **two subsets**, using their difference as $c$, and take any $M'\le B$ columns. In that case the short relations with entries $0,\pm1$ already span dimension at least $M'-\log_2 D$, by projection of a largest binary fiber. In particular with fixed $n$ and $M'=N^3$ this is $M'-O_n(N^2)$. It would suffice to find just two subset sums equal modulo $D$ with different sums of the labels $2^k(p_i p_j-1)$. The proof does not establish that the label sums vary in a fiber. For instance many different columns can carry the same label. The dimension argument alone allows every difference to preserve each label total.

**A separate divisibility check on the method.** In the central range of binomial arguments, the outside equality between the first and last sums of (401) already follows from the congruence at 3 and size, without hits. Indeed the difference, if integral, is divisible by $3^{a-\lfloor\log_3 s\rfloor}$ and is bounded by $2B(2^{2s/3}+1)$. Thus it is the comparison with the **middle**, prime-dependent sum that has to fail somewhere. Merely producing nonzero short relations is insufficient.

### 11.2 A ratio estimate across widely separated bases

**Theorem 167 (written, coordinator-checked).** Fix $0<\epsilon<1/8,\ \delta>0$. Use higher prime hits in one $\mathcal W_X$. Fix **any** $R>0$ and $1\le K\le X^{\epsilon/100}$. For a pair of hits $(p,u),(q,v)$ with $p<q$ write $L=\log p,\ M=\log q$. Allow each pair its own rational $\rho=d/e$, $1\le d,e\le K$ integral. Among pairs with
$$
 |M/L-R\rho|\le e^{-\delta X}, \tag{403}
$$
there are $O_\epsilon(1)$ satisfying at least one of
$$
 LM\le X^{1-\epsilon},\qquad M/L\ge X^{1/2+\epsilon},
 \qquad LM\ge X^{1+\epsilon}. \tag{404}
$$
The last region contributes at most one. For $K=1$ the same bounded count holds over the **entire** window. Replacing $M/L$ by $S(p,u)/S(q,v)$ has the same conclusion by (252) and the original window, decreasing $\delta$ if necessary.

**Interpolation fact.** Put $B=\lceil X^{\epsilon/16}\rceil$, $n=\lceil40/\epsilon\rceil$. Use $n$ pairs of positive rationals $(a_i,b_i)$ of respective logarithmic heights bounded by $H_1,H_2\ge1$. Suppose that for $X^c\ll E\ll X$ with some fixed $c>0$,
$$
 B^2H_1H_2=o(E),\qquad
 \log b_i=\alpha\log a_i+O(e^{-c' E})
$$
with fixed $c'>0$ and polynomially bounded $\alpha$. Set $N_j=\lfloor\sqrt{E H_{3-j}/H_j}\rfloor$. On the products $\Gamma$ with each generator exponent in $[0,B)\cap\mathbb Z$, some nonzero character $x^j y^k$ with $|j|\le N_1,\ |k|\le N_2$ must agree at two different exponent vectors.

To prove this assume injectivity for every such character. The $D=N_1N_2\sim E$ monomials $x^j y^k$, $0\le j<N_1,\ 0\le k<N_2$, have full rank on the pairwise products $\Gamma\Gamma$. Otherwise a nonzero polynomial $F$ of these degrees vanishes there. Strip off monomial factors. Its translates $F(g\cdot)$, $g\in\Gamma$, vanish on $\Gamma$ and include $F$. They share an irreducible factor. Indeed otherwise take a linear combination $G$ coprime to $F$ by avoiding finitely many proper linear conditions. In generic linear coordinates the first coordinate separates $\Gamma$ and both $y$-degrees equal the total degrees. The determinant over $\mathbb C(x)$ of $(A,C)\mapsto AF+CG$ in $y$-degrees $<\deg_y G,<\deg_y F$ into degrees below their sum is nonzero by coprimality. It is polynomial in $x$ of degree $\le2(N_1+N_2)^2$. At any common zero the specialized image is annihilated by evaluation at its second coordinate. This contradicts $|\Gamma|=B^n\ge X^{5/2}$. But a shared factor $P$ gives that many distinct translates $P(g^{-1}\cdot)$ dividing $F$ in the original coordinates. Proportional translates would contradict injectivity for the character given by the difference of two support vectors of $P$. There are at least two such vectors since the axes have been stripped. This proves full rank.

Select a nonsingular $D$-row minor. Each row has a common denominator of log size at most $2nB(H_1N_1+H_2N_2)=o(E)$, also bounding log moduli. Replacing second logarithms by their projections changes entries by $\le e^{-c'E/2}$ eventually. The projected entries are exponentials of a row variable times a column variable, with exponents $o(E)$. Taylor truncation to orders $<\lfloor c''E\rfloor$ with $c''=\min(1/4,c'/8)$ has rank $\le D/2$ and error $\le e^{-2c''E}$ eventually by the factorial bound. In the determinant expansion at least $D/2$ columns must be errors. The factor $2^D D!$ costs $e^{o(ED)}$. This contradicts the lower bound $e^{-o(ED)}$ from clearing denominators and proves the fact.

**Proof of Theorem 167.** Throughout a nonempty family $R,1/R$ cost at most powers of $X$. All first primes are distinct on their side, and likewise the second primes. Indeed repetition gives two distinct neighboring primes $l<l'$ with $\log l'/\log l$ within $e^{-\delta X/2}$ of $c_*=A_*/B_*$ for integers $\le K^2$. If $\log l\le100 K^2\log X$, then $B_*\log l'-A_*\log l$ is the nonzero log of a rational of height $O(K^4\log X)$, impossible by rational isolation. Otherwise, with exponents $b,b'$, (306) gives
$$
 (b-b'c_*)\log l=\log c_*+\log(1-1/l)-\log(1-1/l')+o(X^{-10}).
$$
A nonzero left coefficient has modulus at least $1/K^2$, impossible. Then $c_*=1$ by spacing and $b=b'$, again impossible.

For $LM\le X^{1-\epsilon}$ use the direct generators $(p_i^{d_i},q_i^{e_i})$, slope $R$ and $E=X$. Their height bounds have product $\ll K^3 X^{1-\epsilon}$ since $L_i^2\le2K X^{1-\epsilon}/R$ and $M_i^2\le2KR X^{1-\epsilon}$. Thus $n$ pairs would force a character collision. If the second character exponent is nonzero take the largest $q_i$ on the support of the difference. It appears exactly once and exceeds all first primes there. Otherwise use the distinct first primes. Both contradict the collision.

For $M/L\ge X^{1/2+\epsilon}$ separate $L\in[P,PX^{\epsilon/8}]$ with $P=(\log2)X^{j\epsilon/8}$, $j\ge0$. There are $O(1/\epsilon)$ bands. In one band suppose $n+1$ pairs, indexed from zero. Put
$$
 E=P X^{1/2+\epsilon},\quad V=P X^{\epsilon/8}+\log X,\quad U=X/R+V,\quad
 h=\operatorname{nint}(R),\quad \alpha=R-h .
$$
Here $E\le M_i\ll X$ and $R\gg X^{1/2+\epsilon}/K$. Subtract the original height equations (306), retaining the small-base correction, to obtain
$$
 x_i=\rho_i v_i L_i,\qquad
 y_i=(u_i+1-h\rho_i v_i)L_i-\log(\rho_i(p_i-1)),\qquad
 y_i=\alpha x_i+\log R+O(e^{-cE}). \tag{405}
$$
Indeed $(u_i+1-R\rho_i v_i)L_i=\log(R\rho_i(p_i-1))+O(e^{-cE})$ since $1/q_i\le e^{-E}$. Use generators with log coordinates $(X_i,Y_i)=e_i e_0(x_i-x_0,y_i-y_0)$ for $1\le i\le n$. They are logarithms of positive rationals. For any integral character $(j,k)$ its log height is
$$
 \ll K^2(U|j+k\alpha|+V|k|).
$$
To see this group each prime's power first, using $x_i\ll X/R$ and $(u_i+1-h\rho_i v_i)L_i=\alpha x_i+O(V)$. The rational factors $\rho_i(p_i-1)$ cost $O(V)$ before multiplication by $|k|e_i e_0$.

Take a shortest nonzero vector in the plane lattice $(U(j+k\alpha),Vk)$, complete it to a basis by primitivity, and subtract multiples of the first vector from the second to make its projection at most half the first length. The sine of their angle is at least $\sqrt3/2$, so the product of lengths is $O(UV)$. Use the two corresponding integral characters as new coordinates with height bounds $H_i$ a sufficiently large constant times $K^2$ times the lengths. The coefficients are polynomially bounded. Put the larger absolute $j+k\alpha$ first to give transformed slope of modulus $\le1$ and error $O(e^{-cE/2})$. We have
$$
 U\ll X^{1/2-7\epsilon/8},\qquad
 B^2H_1H_2\ll B^2 K^4 UV=o(E)
$$
using $P\ll X^{1/2-\epsilon}$. The interpolation fact forces a collision.

Pull the colliding nonzero character back to $(j,k)$. Then $K^2V|k|\ll N_1H_1+N_2H_2=o(E/B)$. With integers $|l_i|<B$, not all zero, the collision gives
$$
 (j+k\alpha)\sum_{i=1}^n l_i X_i=O(e^{-c_1 E}).
$$
The sum is a nonzero rational logarithm by distinctness of the first primes. Its height is $O(nBK^2 U)=o(E)$. Thus $k\ne0$ and $R$ differs by $O(e^{-c_2 E})$ from the positive rational $c_*=h-j/k$. Substitute back in the uncentered equation before (405) and multiply by $|k| e_i$. This gives a rational logarithm of height $O(|k|K V)=o(E)$ since $c_*$ has polynomially bounded numerator and denominator and the grouped prime exponent times $L_i$ before clearing is $O(V)$. Rational isolation gives
$$
 c_*\rho_i=\frac{p_i^{t_i}}{p_i-1},\qquad
 t_i=u_i+1-c_*\rho_i v_i\in\mathbb Z_{>0}.
$$
Indeed rationality of the power forces an integral exponent, and $c_*/K\gg K^2$. Comparing two such identities gives $p_i^{t_i}(p_j-1)e_i d_j=p_j^{t_j}(p_i-1)d_i e_j$. Hence $p_i^{t_i}\mid d_i e_j\le K^2$, impossible.

For $LM\ge X^{1+\epsilon}$ we have $L,M\gg X^\epsilon$ and $uv\ll X^{1-\epsilon}$. Two such pairs satisfy $u_i v_j,u_j v_i\ll K X^{1-\epsilon}$ by $u_i/v_i\sim R\rho_i$. Since $u_i L_i,v_i M_i=X+O(\log X)$, comparing (403) gives
$$
 u_i v_j \rho_j/(u_j v_i \rho_i)=1+O(\log X/X).
$$
Its denominator is $\ll K^3 X^{1-\epsilon}$, so it equals one. Here (306) gives $\log(v_i M_i)=\log X+(\log v_i-\log X)/X+O(\log^2 X/X^2)$ and likewise for $u_i L_i$. Comparing $M_i/L_i=(u_i/v_i)(v_i M_i)/(u_i L_i)$ again yields $|\log(u_i v_j/(u_j v_i))|\ll\log^2 X/X$. Rational spacing forces equality of the cross products and then $\rho_i=\rho_j$. Proposition 133 excludes the unscaled repetition, since all four bases exceed $X^3$ and the log ratios of the geometric sums differ by exponentially little. Finally for $K=1$ all pairs outside (404) have $L>X^{1/4-\epsilon}$ by multiplying and dividing the bounds. Proposition 133 permits at most one more. $\square$

**Residual test.** On the remaining strip the $\rho_i$ are distinct by the same proposition. Set $A_i=u_i e_i$, $B_i=v_i d_i$. The expansion just used gives
$$
 A_i/B_i=R\left(1+\log(R\rho_i)/X+O(\log^2 X/X^2)\right).
$$
Consequently the integers
$$
 D_{ij}=A_i B_j-A_j B_i=\frac{R B_i B_j}X
 \log(\rho_i/\rho_j)\left(1+O(K^2\log^2 X/X)\right) \tag{406}
$$
are nonzero for distinct indices, with $|D_{ij}|\ll K^2 X^\epsilon\log X$ by $R B_i^2\asymp A_iB_i\ll K^2X^{1+\epsilon}$ and rational spacing of the labels. Every cross ratio of four $\log\rho_i$ therefore has the same relative approximation by the corresponding quotient of determinant products. The theorem does not force any proposed WSC list to have many pairs in a common table.

### 11.3 Every pattern of hits and separated misses

**Theorem 168 (conditional on positive density, written, coordinator-checked).** Set $A=\sqrt X$, fix $0<c<C,\ \delta>0,\ 0<\gamma<1$. Suppose $B$ is a set of $\ge\delta A$ exponents in $[cA,CA]$ with higher integer hits in $\mathcal W_X$. One may take any such subset of the prime hits. For sufficiently small fixed $\epsilon>0$ take any $r\to\infty$ distinct integral shifts $|h|\le\epsilon A$. Let $u$ range over the integers of $[cA/2,2CA]$. Write $y_b$ for the exact inverse in §3.3 and $\|x\|$ for distance to the nearest integer.

The following holds for $z_{uh}=y_{u+h}$. More generally fix $k\ge0,H>0$ and use
$$
 z_{uh}=y_{u+h}-m_{uh}\cdot\theta_u,\qquad
 \theta_u\in\mathbb R^k,\quad m_{uh}\in\mathbb Z^k,\quad
 |m_{uh}|_\infty\le e^{HA},
$$
where $m_{uh}=0$ at the selected hits $u+h\in B$. There are constants $L>0,\kappa>0$ such that even after deleting any $\le\kappa Ar$ cells one can choose $l\gg\log r$ distinct rows for which **every binary word of length $l$ occurs on $\gg r^{1-\gamma}$ distinct columns**. Only undeleted entries are used. A one must be a selected hit and a zero must satisfy $\|z_{uh}\|>e^{-LA}$. Constants may depend on the fixed parameters. For $k=0$ these zeros exclude even integer hits in any fixed wider window $|W-e^X|\le e^{(1-\eta)X}$, $\eta>0$, eventually.

**Proof.** Choose $L$ from Theorem 142 on the enlarged band and then a fixed $R$ so large that any $R$ columns have fewer than $\delta A/4$ common entries with $\|z_{uh}\|\le e^{-LA}$, using (365). Choose $\epsilon$ sufficiently small for this assertion and for all columns to contain the translated $B$. The inverse error estimate of §7.2 makes every selected hit a member of the broad support and proves the wider-window statement.

Mark hits by one, cells outside the broad support by zero, and all other entries and all deletions by stars. First discard columns losing more than $\delta A/(16R)$ cells. A positive fraction remain for small enough $\kappa$. For a retained column there are fewer than $R$ retained columns with fewer than $\delta A/(4R)$ of its ones opposed by zeros. Otherwise the surviving ones of the first column, after removing all those oppositions and the deleted cells of the $R$ others, give more than $\delta A/4$ sites common to the $R$ broad supports. Greedy selection therefore keeps $N\gg r$ columns with pairwise definite oppositions on at least a fraction $\zeta>0$ of the rows.

Sample $m=\lfloor\gamma\log_3 N\rfloor$ rows independently and uniformly with replacement. Some sample has $\le N^2e^{-c_\zeta m}$ pairs with fewer than $\zeta m/2$ oppositions, by applying Markov to the exponential of minus the opposition count. Discard sampled ternary words occurring fewer than $N/(2\cdot3^m)$ times, losing at most half the columns. On the remaining columns join pairs with fewer than $\zeta m/2$ oppositions. While at least $N/4$ remain, remove a minimum-degree vertex and its neighbors and keep that vertex. Each removal costs $O(1+N e^{-c_\zeta m})$. Thus at least $e^{c'_\zeta m}$ mutually separated words survive, each with the required multiplicity before greedy removal.

For any $k'\ge2$ of these words, some coordinate has at least $\alpha k'$ of each definite bit with $\alpha=\zeta/8$. Indeed the sum over coordinates of the products of the two populations is at least $\binom{k'}2\zeta m/2$. Split at such a coordinate by the two definite values, discarding stars. Count the subsets of positions on which all definite binary patterns occur. Every subset counted by either child works in the parent and those common to both children also work with the splitting position adjoined. Thus the parent count is at least the sum of child counts. The separation persists within either child, measuring distance against the original $m$. Starting with the empty subset for one word gives a lower bound $(k')^{\log 2/\log(1/\alpha)}$ by induction. Hence exponentially many subsets are counted. The inequality $\sum_{i\le j}\binom mi\le(em/j)^j$ for $1\le j\le m$ gives one of size $\gg m$. It cannot contain a repeated sampled row. Each resulting word inherits $\gg N^{1-\gamma}$ original columns from a witnessing ternary word. $\square$

**Corollary 169 (written, coordinator-checked).** Under these hypotheses, if a real matrix $P$ of rank $d$ satisfies $|P_{uh}|\le K$, $K\ge1$, and $\|z_{uh}-P_{uh}\|\le e^{-2LA}$ off at most $\kappa Ar$ cells, then
$$
 d\log(2K)\gg\log r. \tag{407}
$$
In particular an approximation with product $o(\log A)$ at $r\asymp A$ would exclude such density. For $k=0$ the centered fractional parts of the inverse roots, the entries $1-\cos(2\pi y_{u+h})$, and the entries $e^{2\pi\mathrm i y_{u+h}}-1$ each have an $l$-row square submatrix of smallest singular value at least $e^{-3LA}$ on the undeleted entries, for $l\gg\log r$.

**Proof.** Delete the exceptions. On each chosen column the distances of the $l$ selected entries of $P$ to integers lie strictly below $e^{-3LA/2}$ at ones and above at zeros, since hit errors are $e^{-X+O(A+\log X)}$. Cut their column space by the hyperplanes $v_j=b\pm e^{-3LA/2}$ for integral $|b|\le K+1$. Every word requires a different open region. In dimension $1\le d\le l$ there are at most $\sum_{i\le d}\binom{O(lK)}{i}\le(C' lK/d)^d$ regions by adding one hyperplane and counting the regions it cuts on that hyperplane. This implies $l/d\ll\log(2K)$. Dimension zero is impossible, and $d>l$ is immediate. For the other assertion choose the $l$ words with exactly one zero in different positions. The diagonal magnitudes are $\gg e^{-2LA}$ while off-diagonal entries are $e^{-X+O(A+\log X)}$, giving the claim by the operator norm bound on the off-diagonal matrix. $\square$

The row generators may vary arbitrarily with the row, and the real factors in (407) need no integrality. The entry-size charge is essential to the region count. This is a route to the benchmark (56), which by §2.4 alone would still allow sparse unbounded jumps.

### 11.4 Polynomial tests on simultaneous exponent multiples

**Theorem 170 (written, coordinator-checked).** Fix a finite set $F$ of positive integers containing $1$ and a degree $D\ge1$. There are constants $B,C,M$ depending only on these data. At one sufficiently large $X$ fix any positive integer $a$. A row is a positive integer $u$ for which **all** exponents $auf$, $f\in F$, have integer bases $q_{uf}\ge X^B$ in $\mathcal W_X$. Put
$$
 Z_{u,f}=\frac{S(q_{uf},auf)}{auf e^X},\qquad V_{u,f}=\frac{q_{uf}^{\,f}}{q_u}\quad(f\ne1).
$$
For any polynomial of individual degrees $\le D$ and maximum absolute coefficient one in
$$
 \left(u,\log u,(Z_{u,f})_{f\in F},(V_{u,f})_{f\ne1}\right), \tag{408}
$$
at most $M$ rows have absolute value $\le X^{-C}$. The same holds for the tuple (150) alone, changing the constants. The coefficients can be selected after seeing all the rows and must be common to the tested rows. When $F=\{1\}$ the base cutoff can be omitted. For general $F$, dropping the cutoff costs at most $O_{F,D}(\log^2 X)$ further rows by (396) with step one. Discard $u=1$ first if $a=1$, at cost one, so only higher exponents are needed. This convention applies also to the single-label assertion.

**Proof.** Write $H(t)+\log H(t)=t$ for the positive solution. With $y=\log u$, $Y=X+\log a$ and $z_f=H(Y+y+\log f)$ use the model
$$
 e^y,\quad y,\quad 1/z_f,\quad
 \exp\big((z_f-z_1)/(ae^y)\big)\quad(f\ne1). \tag{409}
$$
On the real interval $0\le y\le\log(2X)$, $z_f\asymp X$ and $z_f-z_g\to\log(f/g)$ uniformly, since $a\le2X$ if rows exist. By (252), $auf\log q_{uf}=z_f+O(X^{-B}+X^3 e^{-X})$. The error in any monomial is $O(X^{-B+O_{F,D}(1)})$ using also $S\log q=e^X+O(X^3)$. We choose $B$ last.

Here are two elementary tools for uniformity.

1. In a fixed chain of real analytic functions, each derivative a rational expression of bounded degrees in the variable and the chain up to that function with nonvanishing denominators, every nonidentically zero polynomial expression of bounded degree has boundedly many distinct real zeros on the interval. Constants depend only on chain length and degree bounds. Induct on chain length, then degree in the last function. The base case is a univariate polynomial. Suppress identically zero coefficient functions. For positive last degree remove the boundedly many zeros of the leading coefficient $L$. Differentiate $P$ along the chain, clear a nonvanishing denominator $Q$, divide as a polynomial in the last variable and clear powers of $L$, obtaining
$$
 L^k Q P'=A_0 P+R_0
$$
with strictly smaller last degree for the remainder and bounded degrees elsewhere by long division. If the remainder vanishes identically, uniqueness for a homogeneous linear equation excludes zeros on each remaining interval. Otherwise remove its boundedly many zeros by induction. At every remaining zero of $P$ its slope is nonzero and of fixed sign in that interval, permitting at most one. Count partition points separately. This proves the assertion and applies to rational expressions after clearing denominators.

2. Suppose a family of Wronskians recentered at an arbitrary point has all its derivatives there rational in finitely many complex parameters, with denominators nonzero when a polynomial $Q_0$ is nonzero. Suppose for **every** such parameter the corresponding analytic germ is nonidentically zero. Then some derivative through fixed order has modulus $\ge X^{-C_0}$ whenever all parameters, the denominators of these finitely many derivatives and $1/Q_0$ are polynomially bounded in $X$. Indeed the numerators of the derivatives together with $1-tQ_0$ in one extra variable have no common complex zero. They generate the unit ideal. For completeness, a proper ideal would give a maximal quotient field finitely generated as a complex algebra. Select a transcendence basis from the generators. After inverting one nonzero polynomial in it the remaining generators become integral by clearing leading coefficients. If an integral extension is a field, so is the underlying ring by a monic equation for the inverse of each nonzero element. A polynomial ring in positive dimension with one polynomial inverted is not a field, as some linear factor in the first variable is not inverted. The basis must therefore be empty and the quotient field is $\mathbb C$, giving the forbidden zero. Now the identity for one uses only finitely many numerators. Substitute $t=1/Q_0$ and bound its coefficients to get the derivative assertion.

**Independence for the recentered model.** At $y_0$ put $x=y-y_0$, $s=e^x$, $K=1/(ae^{y_0})$, $w_f=z_f(y_0)$. Normalize the exponential ratios to one at zero. The recentered coordinates are
$$
 e^x,\quad x,\quad 1/z_f,\quad
 \frac{\exp(K(z_f-z_1)/s)}{\exp(K(w_f-w_1))}\quad(f\ne1),
 \qquad z_f e^{z_f}=c_f s,\quad c_f=w_f e^{w_f}.
$$
We prove algebraic independence for arbitrary distinct complex $w_f\notin\{0,-1\}$ and $K\ne0$, even when some $c_f$ coincide. The derivative rule $dz_f/ds=z_f/(s(1+z_f))$ permits continuation on finite piecewise smooth paths avoiding zero and the finitely many critical values $-1/(e c_f)$. If $s=1$ is a critical value on another sheet, first move to an ordinary point arbitrarily near it in the common disk of the given regular germs. A sheet cannot escape to infinity in finite length since the derivative is bounded there along such a path, and ordinary inversion works elsewhere.

At a sufficiently small ordinary $s_*$, the solutions for each distinct $c$ consist of one principal solution near zero and an infinite cycle. Every other solution has $\Re z<-2$ by $|z|e^{\Re z}=|cs_*|$ and inversion at zero. On the closed half-plane $\Re z\le-2$ fix a logarithm. For each integer $k$ the map
$$
 z\longmapsto\log(cs_*)+2\pi\mathrm i k-\log z
$$
takes the half-plane into itself and contracts by at most $1/2$. This gives exactly one such solution for each $k$. A positive rotation at zero increments $k$ and fixes the principal solution. A loop transported to $-1/(ec)$ interchanges the principal solution with one other solution by the simple critical point at $-1$. Approach with $cs$ on the negative real ray from near zero, with tiny detours about the other critical values, removable for the chosen sheet. All other sheets are regular around this critical value and retracing restores them, including those for other $c$. The loop has zero winding about zero. Conjugate it by arbitrary rotations about zero to obtain every principal-to-$k$ transposition for this $c$ alone, preserving $\log s$. These generate every finite permutation of its sheets. Equal $c$ with distinct initial values occupy distinct sheets. Thus one chosen coordinate can be moved through infinitely many unoccupied sheets while all other $z_g$ and $x$ stay fixed.

Take $s_*$ on the ray with $K/s_*$ positive real irrational. For $f\ne1$, varying $z_f$ alone separates all terms in its Laurent powers and powers of the corresponding normalized exponential. Indeed the modulus of $z_f^j\exp(k K z_f/s_*)$ is a fixed positive multiple of $|z_f|^{j-kK/s_*}$, with distinct growth powers. The largest nonzero term cannot cancel as $|z_f|\to\infty$. Hence all coefficient functions in the other arguments vanish at the base point. The same holds on a dense subset of a small segment of the ray, with branches continued consistently, so the coefficients vanish identically. Inductively remove these pairs, then $z_1$ alone. The remaining $x,e^x$ are independent by growth along the positive real line. This proves the claim.

**Uniform evaluation.** Use the monomials of individual degrees $\le D$, ordering the powers of $y$ increasingly within each group of other exponents. Each initial Wronskian is nonidentically zero by analytic independence as in Theorem 156. Recentring acts triangularly, scaling the Wronskian by a nonzero constant at the chosen center of size and reciprocal $X^{O_{F,D}(1)}$. At $x=0$ the recentered Wronskian derivatives are rational functions of $w_f,K$ by $z_f'=z_f/(1+z_f)$ in $x$ and the product rule, since normalized exponential coordinates start at one. Use tool 2 with
$$
 Q_0=K\prod_f w_f(1+w_f)\prod_{f<g}(w_f-w_g).
$$
The parameters and $1/Q_0$ have polynomial bounds since $1/(4X^2)\le K\le1$. Denominators involve only powers of $w_f,1+w_f$ and constants. Thus at every point some derivative of each initial Wronskian through fixed order $J$ is $\ge X^{-C_0}$ in modulus. All derivatives through $J+1$ are $\le X^{C_0}$ after increasing $C_0$.

Every subinterval of length $h=X^{-2C_0-4}$ has supremum of each Wronskian at least $X^{-C_1}$ for fixed large $C_1$. Expand to order $J$ from the left in the scaled coordinate on $[0,1]$. Some coefficient is at least $h^J X^{-C_0}/J!$, with remainder $O(h^{J+1}X^{C_0})$. Fixed-degree interpolation proves the assertion. Thus the region where a Wronskian has absolute value $\le X^{-C_1-1}$ has components shorter than $h$. There are boundedly many by tool 1 applied at both boundary values to the chain $y,e^y,z_f,\exp((z_f-z_1)/(ae^y))$, placing all $z_f$ first. No boundary identity is possible by the supremum bound.

Delete these components for all initial Wronskians. Only boundedly many rows are lost since $\log u$ has spacing at least $1/(2X+1)$. On each remaining interval all initial Wronskians have constant sign and inverse-polynomial lower bounds. On any square of rows of size the number of monomials, the row integrations in Theorem 156, restricted to middle thirds, give determinant modulus at least $X^{-C_2}$ and cofactors at most $X^{C_2}$ for fixed $C_2$. Inversion gives the required bound on some row even after the stated perturbation for large $B$. Each good interval thus costs fewer than this many exceptional rows.

For (150), the first coordinate equals $Z_{u,1}$ to exponential accuracy, the second is $1/(au)$, and each sum ratio is exactly $Z_{u,1}/Z_{u,f}$. Clear denominators by $u^D\prod_{f\ne1} Z_{u,f}^D$. The powers of $u$ and the $Z_{u,f}$ for $f\ne1$ identify the original exponents of the second coordinate and the ratios. Thus terms do not merge and some coefficient has modulus at least $a^{-D}$. Use the enlarged degree bound first, then choose $B,C$ accordingly.

**Small bases for $F=\{1\}$.** In the remaining range $\log 2\le t=\log q\le B\log X$, put $\beta(t)=X+\log(1-e^{-t})-\log t$. The actual coordinates differ by $e^{-X+O(\log X)}$ from
$$
 u(t)=\frac{\beta(t)}{at},\qquad \log u(t),\qquad Z(t)=\frac1{\beta(t)}
$$
by (252). Recenter at $t_0$ with $x=t-t_0$, $w=e^{-t_0}$, $l=1/t_0$, $z=1/\beta(t_0)$. Normalize the two positive coordinates by their initial values and translate the log. This gives
$$
 U=(1+zH)/(1+lx),\qquad \log U,\qquad V=1/(1+zH),\qquad
 H=\log(1-we^{-x})-\log(1-w)-\log(1+lx).
$$
They are algebraically independent for every complex $wlz(1-w)\ne0$. Indeed a loop about one simple zero of $1-we^{-x}$ distinct from $-1/l$ increments $H$ by $2\pi\mathrm i$. Use a path and its reverse with local detours to avoid isolated zeros of $1+zH$ on each sheet. At any ordinary base point near zero, after $n$ such turns $1+zH$ has modulus $\asymp n$. The real part of $\log U$ is $\log n+O(1)$ and its modulus $O(\log n)$, since after finitely many turns the path can be fixed, the log increment from $1+zH$ is $O(1/n)$ per turn, and the denominator has zero winding. In a polynomial identity compare first the largest power of $1+zH$, then the largest power of $\log U$. This forces each coefficient to vanish identically as a function of the base point. For fixed power $i-j$ of $1+zH$ and fixed log power, the factors $(1+lx)^{-i}$ distinguish all monomials $U^i V^j$. This proves independence.

Apply the same two tools. The recentered derivatives are rational in $w,l,z$ with denominators powers of $1-w$. We have $w\ge X^{-B}$, $l\ge1/(B\log X)$ and $z\asymp1/X$. The chain $t,e^{-t},\beta(t),\log u(t)$ has the requisite rational derivatives. The triangular rescalings and their inverses cost powers of $X$. Choose the small length $h$ also below $X^{-B}/2$, the latter a lower bound for integer log spacing. The same sublevel argument and integrations now complete the proof. $\square$

**Consequence for (140).** For fixed $F$ and a fixed positive mark tolerance, enumerate the forward returns as $u_i$ in increasing order. Under the exceptional hypothesis of Theorem 19 one may retain the first $N(X)\to\infty$ sufficiently slowly that every required hit occurs and exceeds the fixed power cutoff, since $\log q_j/\log X\to\infty$ for each fixed label $j$. For any family of $b_X$ polynomials of the indicated degree chosen at this height, the reciprocal mass they can remove at tolerance $X^{-C}$ is at most
$$
 1+\log\max(1,M b_X). \tag{410}
$$
This follows by summing the largest reciprocals of $M b_X$ distinct positive integers. If $\log(1+b_X)=o(\sum_{i\le N(X)}1/u_i)$, almost all the divergent mass survives. No exceptional label is removed in advance. This does not yield a growth rate for the number of returns or an upper bound on the complementary mass.

### 11.5 How often can one relation recur?

**Proposition 171 (written, coordinator-checked).** Take a fixed $n\ge2$ in Theorem 165 along hits with $\min p_i\to\infty$ and $\max\log p_i=o(N)$. Fix any one string as in Corollary 166 inside $|\tau-T/\log 2|\le2^{N/3}$. For a short vector as in Theorem 165 write
$$
 C_{ij}=\sum_k c_{ijk},\qquad E_{ij}=\sum_k 2^k c_{ijk},\qquad
 q=\#\{i<j:E_{ij}\ne0\}. \tag{411}
$$
Extend both arrays and $c$ symmetrically with diagonal zero. There is a subset of relative size $1-o(1)$ in the string, independent of the vector, with these properties for large $N$.

1. If the congruence in (400) holds at one member of the subset, $\sum_j C_{ij}=0$ at every vertex $i$.
2. If the **same vector** works at $n$ distinct members, $\sum_j E_{ij}=0$ at every vertex.
3. If $q>0$ the vector works at most $q-1$ times in the **whole string**.

Thus a vector with $E\ne0$ working at $n$ members of the subset needs $q\ge n+1$. The conditions apply to repetitions of the original coefficient vector. Distinct lifts with the same $E$ can give different polynomials.

**Proof.** Put $Q_i=p_i^{b_i+1},\ Q=\prod_i Q_i,\ L_s=\operatorname{lcm}(1,\ldots,s)$. Keep the members coprime to $Q$ and satisfying
$$
 \sum_{\substack{\ell\le s,\ \ell\ {\rm prime}\\\ell\ne3}}
 v_\ell(\tau)\log_2\ell\le\sqrt N .
$$
Indeed, for each prime $\ell\ne3$ the fraction divisible by $\ell^j$ is at most $\ell^{-j}$ plus the reciprocal string length, since the step is a unit. The coprimality loss tends to zero as $n$ is fixed. For the other restriction the average left side is $O(\log^2 N)$ by summing to $j\le N+2$, using $\sum_{l=2}^s(\log l)/(l-1)=O(\log^2 s)$.

For part 1, multiply the integral sum by $s! Q_i^s$ and reduce at $p_i$ modulo $Q_i$, in rationals with denominator prime to $p_i$. Only the leading power in $s!P_s$ at incident edges survives. This gives
$$
 \big(\tau(p_i-1)\big)^s\sum_j C_{ij}\equiv0\pmod{Q_i}.
$$
The multiplier is a unit and $B<Q_i$. This part uses no approximation to a hit.

For part 2 form
$$
 F(z)=\sum_{i<j,k} c_{ijk}\left[P_s(m+k+z(h_i+h_j))-2^{m+k}\right].
$$
By (401) the $n$ members are roots, as is zero. Since $s!Q^s F$ is an integer polynomial, division by the corresponding monic linear factors gives
$$
 \prod_{\nu=1}^n\tau_\nu\ \mid\ s! Q^s F'(0).
$$
We now use the smaller denominator of this particular derivative. By Vandermonde's formula
$$
 P'_s(l)=\sum_{\nu=1}^s\frac{(-1)^{\nu-1}}\nu P_{s-\nu}(l)
 \quad(0\le l\le s,\ l\text{ integral}),
$$
so $L_sP'_s(l)$ is integral and $|P'_s(l)|\le 2^l(1+\log s)$. Also $L_s\le 2^{2s+O(\log s)}$ by iteration of $L_s\mid L_{\lceil s/2\rceil}\binom{s}{\lfloor s/2\rfloor}$, since every prime power in $(\lceil s/2\rceil,s]$ contributes its prime to the binomial coefficient.

The integer $U=L_s Q F'(0)$, if nonzero, has log base two of its absolute value at least
$$
 nN-n\sqrt N-v_3(s!)\log_2 3\ \ge\ nN-n\sqrt N-(s/2)\log_2 3 .
$$
Indeed retain just 3 and primes above $s$ in the product divisibility, using coprimality to $Q$. On the other hand $Q_i=2^{N+o(N)}$ and $h_i=2^{-N+o(N)}$ by the hit bounds. Thus $|U|\le 2^{(n-1+0.4)N}$ for large $N$ by the derivative estimate and the bounds on $B,L_s,m+d$. This forces $U=0$. Reducing this identity modulo $Q_i$ and cancelling $(p_i-1)Q/Q_i$ gives
$$
 L_s\sum_{j\ne i,k} c_{ijk}P'_s(m+k)\equiv0\pmod{Q_i}.
$$
Again the absolute value is $\le2^{0.4N}$, so the sum vanishes exactly.

For each fixed $j$ and $s/3\le x\le2s/3$ we have
$$
 |P_s^{(j)}(x)-(\log2)^j 2^x|\le 2^{-s/2}
$$
eventually. Indeed the first omitted binomial on $|z-x|\le1/4$ is at most the factorial bound of §11.1 times $s^{O(1)}$, by increasing each positive integer factor of the bound by $1/4$. The ratios of successive absolute terms past that order are $\le 1-s/(4(\nu+1))$ from index $\nu$ to $\nu+1$, using $|\nu-z|\le\nu-x+1/4$. Their products are summable with bounded sum by comparison to $((s+2)/(\nu+1))^{s/4}$. The binomial series thus converges uniformly there and equals $2^z$ by the radial limit. Estimating the Taylor coefficients on the circle proves the assertion by the entropy slack. Replacing $P'_s(m+k)$ in the vanishing sum now gives $(\log2)2^m\sum_j E_{ij}$ of modulus $\le B2^{-s/2}$. Integrality proves part 2.

For part 3 set $w_{ij}=T(h_i+h_j)$. By §11.1 these are within $O(N^4 2^{-N})$ of the logarithms of distinct prime products. They are positive, $o(N)$ and mutually separated by at least $2^{-o(N)}$ by integer spacing. Suppose $q>0$ and there are $q$ roots from the string. The polynomial $2^{-m}F(tT/\log 2)$ has all those roots in $|t-1|\le2^{-2N/3}$. Its derivatives of orders $0,\ldots,q-1$ each vanish somewhere in that interval by Rolle. There, through order $q$, the polynomial and
$$
 G(t)=\sum_{i<j} E_{ij}\big(\exp(w_{ij}t)-1\big)
$$
differ in each derivative by $\le 2^{-m}B2^{-s/2} N^{O_n(1)}$ by the preceding estimate. Derivatives of $G$ through order $q$ are $\le B2^d 2^{o(N)}$. Hence $|G^{(j)}(1)|\le 2^{-cN}$ for $0\le j<q$ and an absolute $c>0$.

Restrict to the $q$ active pairs. Divide each column of this derivative system by $w e^w$ with its own frequency $w$. The entries are
$$
 g(w)=\int_0^1 e^{-uw}\,du,\quad 1,\quad w,\quad\ldots,\quad w^{q-2}
$$
with just $g$ if $q=1$. The determinant in modulus is the Vandermonde product times the absolute leading coefficient of the degree $\le q-1$ interpolant to $g$ on the frequencies. This coefficient is at least $e^{-\max w}/q!$ in modulus by applying Rolle $q-1$ times to the interpolation error and integrating $u^{q-1}e^{-uw}$. Thus the original matrix has inverse entries $\le2^{o(N)}$ by cofactors. All active $E_{ij}$ would have modulus less than one, a contradiction. $\square$

**A smaller search target.** The following version dispenses with identifying individual prime sums in a collision. Keep only strings passing the integer filter
$$
 \lfloor\log_2 p_i\rfloor-1\le \tau h_i\le\lfloor\log_2 p_i\rfloor+2
 \quad\text{for all }i,\tau. \tag{412}
$$
This uses only bit lengths and rational operations. Take columns indexed by $(i,j,k,\sigma,\tau)$ with $\sigma,\tau$ independently in the string and entries $D P_s(m+k+\sigma h_i+\tau h_j)$. Use the same cap $B$ and congruence modulo $D$. Project every such short relation to $E$ by summing $2^k c$ on each pair over the other indices. Let $V$ be the rational linear span of the projections. There is **no size cap on the rational linear combinations taken after projection**.

**Corollary 172 (sufficient arithmetic input, open).** It suffices that for some fixed $n\ge4$, for all sufficiently large $N$, each list and string in Corollary 166 passing (412) has in $V$ at least one vector
$$
 e_{ij}-e_{il}-e_{hj}+e_{hl} \tag{413}
$$
on distinct indices, where $e_{ij}$ denotes an unordered pair coordinate. One can restrict to sequences with $\min p_i\to\infty$ and $\max\log p_i=o(N)$.

**Proof.** The string supplied by the jump passes (412). Both estimates in Theorem 165 work term by term with the two scales independent. The resulting projections, and therefore their entire span, are killed by the linear functional with coefficients $p_i p_j-1$. Its value on (413) is $(p_i-p_h)(p_j-p_l)\ne0$. $\square$

**Why the span matters (barrier, written).** One cannot simply demand (413) as a single short projection. For instance, suppose that (412) holds, choose one string member $\tau_0$ and write $y_i=2^{\tau_0 h_i}$. Then $|(\sigma-\tau_0)h_i|\ll N2^{-2N/3}$ throughout the string by its length, step and (412), since $1/7+(\log_2 3)/10<1/3$. The outside equality after (402) applies without hits and the central approximation gives for every short projection
$$
 \left|\sum_{i<j} E_{ij}(y_i y_j-1)\right|\le 2^{-s/2}
$$
eventually, by dividing by $2^m$ and using $y_i\le4p_i$. If the $y_i$ are separated by at least $1/2$, the left side for (413) is at least $1/4$. The same obstruction applies to any nonzero integer multiple. Linear combinations of unbounded height avoid this direct size argument. In fact to synthesize (413) in this way requires sum of absolute coefficients at least $2^{s/2}/4$. The projected span is the outstanding issue. Many short congruences, even those guaranteed in (402), might contribute only zero or mutually dependent projections.

### 11.6 Proof burden, checks and handoff

**Status.** NOT YET. The target remains $\limsup_j J_j(k,1)<\infty$ for every fixed positive integer $k$ or a genuine prime-event counterexample. By §1.2 and (373) the two requirements are $C_{\rm fin}=\infty$ and $\Lambda=0$. Arbitrarily many light events in one bounded radius and diffuse positive mass with finite local counts both still require exclusion. The one-height routes deliberately give sufficient conditions in a larger window.

**What changed.** In §10 the arithmetic route needed a bound on simultaneous approximations to moving logarithmic targets by ratios of prime powers, or a supply of common exceptional equations. Sections 11.1 and 11.5 give another route through an integer congruence with an explicit size cap. For a fixed number of primes it is enough for the projected rational span to contain just one rectangle as in (413) somewhere in each filtered instance. The arithmetic input in Corollary 172 uses just prime powers, integers, rationals and bit lengths. It imposes no density or return-rate hypothesis on the jump. It could be stronger than necessary. Neither it nor the violation in Corollary 166 has been proved.

**First missing step and next allocation.** Study the image under (411) of the short integer vectors in the congruence kernel. For example fix a bipartition and use its cross pairs. To force a rectangle it would suffice to show that some rectangle is orthogonal to every element of the annihilator of that image. A first concrete test is whether one can even produce a nonzero projection in the mixed-scale kernel uniformly in the filtered strings, then whether its span grows on adjoining independent scales. In this test (402) counts dimensions **before** projection. The identical-vector restriction in Proposition 171 and the size obstruction following (413) explain why repeated use of one vector cannot replace control of the image. Keep the two scales separate at each pair. A proof only for fixed pair labels repeated many times needs a supply lemma. Allocate the first independent check to the projected image, including a search for filtered instances with extra exact annihilators. A structural counterexample to the sufficient test would narrow it without deciding WSC.

**Other directions.** Theorem 167 removes unscaled ratio repetitions up to bounded multiplicity and localizes the remaining scaled problem to a specific strip. Seek either a supply of repeated ratios or an obstruction to the small determinants in (406). A dense critical band would now force every prescribed pattern in Theorem 168. To contradict this by (407) requires a bounded real approximation with $d\log(2K)=o(\log r)$ at the stated precision, even allowing the specified row generators. A density argument alone leaves (305). Theorem 170 allows height-dependent equations on the returns but (410) needs a supply of such equations covering enough reciprocal mass. The short-list and selected-radius alternatives of §10.9 remain available.

**Method and corrections.** Direct Codex work with inherited model and reasoning settings. The coordinator reviewed the active dependency summary through Checkpoint 88 and Paper I.5, developed the integer congruence, repetition and projection arguments and checked the decisive steps of the three parallel directions. Arithmetic, inverse-root patterns and simultaneous returns were initially assigned about 7–10 minutes apiece, then separate readers about 3–4 minutes apiece with follow-up checks. The arithmetic reader also audited the repetition argument and sharpened the bound to $q-1$. The inverse-root review gave the version with row generators and larger separation of the misses. The returns proof includes the regular starting point clarification and discards a possible fresh row. No credit balance was visible. The reviews are internal, with no external peer review or Lean build. The working claims above remain subject to independent review.

The initial moment approach in the scratch notes pays for many high-denominator conditions and has no proof of nonzero evaluation. The single-prime fixed-scale displacement variant forces the count at every prime to vanish by the same leading coefficient argument as part 1 of Proposition 171, even allowing added shifts with denominator a power of two. The proposed single rectangle with tiny displacements also runs into the real size obstruction. Only the displayed versions of the member results are adopted. Wider tolerances, preliminary continuations and other variants in the reports have no separate acceptance here. No earlier result has been retracted.

**Checks.** With integer and rational arithmetic, scripts/interpolation.py checked 175 interpolation values, 72 original and 216 displaced congruences with denominator clearing, 199 tail inequalities at thirds by cubing, four finite-difference identities, 3,320 derivative identities and 80 least-common-multiple divisibilities. These finite checks do not decide existence of a violating vector or a prime-event configuration.
