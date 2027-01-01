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

**Allowing unrelated tests in one congruence.** There is no need to use the same $\tau$ on two columns. Index the columns also by all the multiples in any one string inside the stated interval, keeping $D$ unchanged. Equations (400) and (401) still hold for the combined congruence, by the very same termwise estimates. We may restrict further to **two subsets**, using their difference as $c$, and take any $M'\le B$ columns. In that case the short relations with entries $0,\pm1$ already span dimension at least $M'-\log_2 D$, by projection of a largest binary fiber. In particular with fixed $n$ and $M'=N^3$ this is $M'-O_n(N^2)$. It would suffice to find just two subset sums equal modulo $D$ with different sums of the labels $2^k(p_i p_j-1)$. The proof does not establish that the label sums vary in a fiber. For instance many different columns can carry the same label. The dimension argument alone allows every difference to preserve each label total.

**A separate divisibility check on the method.** In the central range of binomial arguments, the outside equality between the first and last sums of (401) already follows from the congruence at 3 and size, without hits. Indeed the difference, if integral, is divisible by $3^{a-\lfloor\log_3 s\rfloor}$ and is bounded by $2B(2^{2s/3}+1)$. Thus it is the comparison with the **middle**, prime-dependent sum that has to fail somewhere. Merely producing nonzero short relations is insufficient.
