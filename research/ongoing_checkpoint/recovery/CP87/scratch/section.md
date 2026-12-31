---

## 9. Checkpoint 87 — The first unbounded level and arithmetic of higher hits

**Status.** Written working mathematics, coordinator-checked. No assumption of finite local counts is needed in this section. We give an exact event criterion for every level, including ties, and split the first unbounded level into a bounded-size reference problem and a diffuse density problem. We then prove spacing, rank and incidence restrictions on actual hits. Neither prime problem is resolved. The goal remains **NOT YET**.

### 9.1 A common function for all levels

Use $t_i,w_i,u_i,D_I,U_I,\ell_I,r_I$ from §1.2. Include **all** events. Keep multiplicities when sorting by $t$. For $y>0$ off the atoms put
$$
 P(y)=\sup_{s>0,\ s\ne y}
 \frac{\sum_{\min(s,y)<t_i<\max(s,y)}u_i |t_i-s|}
      {s\log(s/y)-s+y},\qquad P(t_i)=+\infty . \tag{367}
$$
Call the suprema for $s<y$ and $s>y$ the left and right pressures. In an open gap between successive distinct atoms let $p_j$ be the minimum of $P$. Between consecutive equal entries put $p_j=\infty$. For $m\ge2$ write
$$
 K_{n,m}=\max_{n\le j<n+m-1}1/p_j . \tag{368}
$$
Use the extended nonnegative reals with $1/0=\infty$, $1/\infty=0$.

**Theorem 143 (written, coordinator-checked).** At each fixed integer $k\ge1$ the sufficiently late components of $\{P>1/k\}$ are precisely the open intervals $(\ell_E,r_E)$ of the successive jumps. Their atoms, with multiplicity, give the events of $E$. In each open gap the two pressures cross exactly once at the minimum of $P$. Hence $Q(k)$ holds iff for every fixed $m\ge2$ there are arbitrarily large $n$ with $K_{n,m}<k$. This statement uses a strict inequality even when an outer limit equals $k$.

**Proof.** For real $k>0$ form
$$
 G_k(x)=k\sum_i u_i(x-t_i)_+-x\log x+x
       =\max_{n\ge1} k\big(x\log\rho(n)-\log n\big)-x\log x+x,
 \quad \rho(n)=\sigma(n)/n .
$$
For each prime the successive increments of $\log\rho$ are the decreasing $u_i$ and those of $\log n$ are $w_i$. This proves the identity and local finiteness. Interchange suprema and maximize in $x$ for each $n$ to get
$$
 \sup_{x>0}(G_k(x)-\beta x)
   =\max_{n\ge1}\big(e^{-\beta}\rho(n)^k-k\log n\big).
 \tag{369}
$$
The growth bound on $\rho$ in Paper I.5 gives attainment since $\rho(n)^k=o(\log n)$ for fixed $k$. Each maximizer on one side corresponds to one on the other with $x=e^{-\beta}\rho(n)^k$. Such $n$ must optimize the classical CA problem at $x$. An upward derivative jump at an atom forbids an upper supporting line there. Away from the atoms the prefix $n_x$ is unique. Its $\log n_x$ is $O((1+x)^2)$ by counting prime powers with $W\le x$. Thus $\log\rho(n_x)=o(\log x)$ at infinity by the same growth bound.

An upper support at $y$ has slope $\beta=k\log\rho(n_y)-\log y$, tending to $-\infty$ at late support points. In the $(\log n,\rho(n)^k)$ plane the support slope is $k e^\beta$. The finite initial part omitted by the paper's tail convention loses as this slope tends to zero, since there is a fixed later state of larger $\rho$ (the divisor sums of factorials are unbounded after normalization). Conversely slopes at late contacts tend to zero by comparison to one fixed earlier state and sublinear growth. Hence the same correspondences apply on the tail.

Direct subtraction gives $G_k(s)-G_k(y)-(s-y)G_k'(y)$ equal to $k$ times the numerator of (367) less its denominator. Thus a point is supported exactly when $P(y)\le1/k$. For each maximizing state the range of its support slopes is an interval, giving an interval of supported $x$ in its prefix gap. As $\beta$ decreases the maximizing points move to the right by the two optimality inequalities. On compact slope ranges only finitely many $n$ compete by the growth bound. Adjacent supported states meet at a common slope, giving consecutive endpoints $a<b$ of an unsupported interval. Conversely every such interval arises in this way, since the optimizing points go to infinity as $\beta\to-\infty$. Include intermediate maximizing states if slopes tie. Taking the ratio of the two maximizing abscissae and using equal values in (369) gives
$$
 b/a=e^{kU_E},\qquad b-a=kD_E,\qquad (a,b)=(\ell_E,r_E).
$$
Here $E$ consists of all atoms between the prefixes. Equivalently $k\sum_{i\in E}u_i\delta_{t_i}-dt/t$ on $(a,b)$ has zero mass and first moment.

Inside a gap $(t_j,t_{j+1})$ the left maximum may be taken over $[0,t_j]$ with the continuous limit at zero. The right maximum over $[t_{j+1},\infty)$ is attained since its numerator is at most $s\log\rho(n_s)=o(s\log s)$, locally uniformly in $y$, with either prefix convention at an atom. Both maxima are positive and continuous. At a fixed maximizing $s$ the numerator stays constant as $y$ varies in this gap. The denominator increases strictly on the left test and decreases strictly on the right test. Using the attained maxima gives strict decrease of the left pressure and strict increase of the right pressure. At its own end each diverges, by testing a distance comparable with the distance to the nearest atom on the other side of that atom. The opposite pressure stays bounded there. This proves the crossing statement. A gap merges precisely when its minimum exceeds $1/k$, proving the run criterion. $\square$

For real $k>0$ write $Q_*(k)$ for unbounded late component counts in (367). These components nest in those for any fixed larger integer. In particular late components have distinct prime bases and $D_E\ll_k X\log X$, $X=\log\min_E W$, by §5.4. The endpoint and run identities just proved apply to $Q_*(k)$ as well. At a supported point $z$ one has
$$
 r_I\le z\quad(t_i\le z,\ i\in I),\qquad
 \ell_I\ge z\quad(t_i\ge z,\ i\in I) \tag{370}
$$
for every nonempty finite sublist on the indicated side. Indeed removing the positive terms indexed by $I$ from the prefix affine function gives a lower bound for the hinge sum everywhere, as does adding any subset of the right terms with their signs. Comparing each affine choice after adding the entropy term $-x\log x+x$ to the support at $z$ gives respectively $kD_I+ze^{-kU_I}\le z$ and $-kD_I+ze^{kU_I}\le z$ by optimizing in $x$. This argument permits arbitrary subsets. In particular $[\ell_I,r_I]\subseteq[\ell_E,r_E]$ for all nonempty $I\subseteq E$.

### 9.2 A sharp one-sided threshold

A test consists of a reference list $I\ne\emptyset$, a target $y$ and a disjoint list $F$ of further events, all on distinct prime bases. Take sequences with minimum height and $y$ tending to infinity. Require
$$
 \begin{gathered}
 t_i\le y\ (\forall i\in I)\quad\text{or}\quad t_i\ge y\ (\forall i\in I),
 \qquad \max_I |t_i-y|=O(D_I),\\
 |F|\to\infty,\quad D_F=o(D_I),\quad \max_F|t_f-y|=o(D_I).
 \end{gathered} \tag{371}
$$
Call $F$ the satellites. Define $C$ as the infimum of limits of
$$
 \kappa(I,y)=\frac{2}{D_I^2}\sum_{i\in I}w_i|t_i-y| . \tag{372}
$$
Write $C_{\rm fin}$ for the same infimum with $|I|$ bounded along each sequence. Let $\Lambda$ be the supremum of limiting $D_E/\operatorname{diam} W(E)$ on high distinct-base lists with $\max_E w_i=o(D_E)$, called diffuse lists here. Empty infima and suprema are $\infty$ and $0$ respectively. One can use $t$ in this last definition because the two spans differ by $o(D_E)$.

**Theorem 144 (written, coordinator-checked).** The following formulas hold without any local occupancy hypothesis.
$$
 \begin{split}
 C<k &\ \Longrightarrow\ Q_*(k)\ \Longrightarrow\ C\le k\qquad (k>0),\\
 C&=\lim_{m\to\infty}\liminf_{n\to\infty}K_{n,m}
    =\min(C_{\rm fin},1/\Lambda).
 \end{split} \tag{373}
$$
Thus the unconditional bounded-jump assertion at every fixed integer is equivalent to $C_{\rm fin}=\infty$ and $\Lambda=0$. In the second test higher events alone suffice. At the possible boundary $k=C$ use (368) with strict inequalities for the finite runs.

**Local expansion.** In (371), $D_I=o(y)$. Indeed let $T=\max_I t_i$. The higher bases are $O(\sqrt T)$ and their total log weight is $O(\sqrt T\log T)$ by distinctness. Boundedly many fresh events cost $O(\log T)$. On a subsequence of diverging fresh count their total log weight is $o(\operatorname{diam}W_{\rm fresh})=o(T)$ by §5.6. This proves $D_I=o(T)$, whence $y\sim T$. The same fresh estimate proves the higher-only assertion for diffuse lists of positive limiting density, since a bounded fresh count costs $o(D_E)$ and a diverging one costs $o(\operatorname{diam} W(E))$.

For any nonempty sublist $B$ of a list of mass $D=o(y)$ lying within $O(D)$ of $y$ in $t$, put $\bar t_B=\sum_B w_it_i/D_B$. Uniformly,
$$
 \ell_B=\bar t_B-kD_B/2+O_k(D^2/y),\qquad
 r_B=\bar t_B+kD_B/2+O_k(D^2/y). \tag{374}
$$
The implied constant also depends on the window constant. Expand $1/t_i$ at $y$ to obtain $D_B/U_B=\bar t_B+O(D^2/y)$, then expand $kU_B/(e^{kU_B}-1)$. The same estimate applies on late components by localization.

**Strict sufficiency.** Take a test of limiting score $<k$ on the left. If a supported $z$ lies within $o(D_I)$ of $y$, partition at $z$ into $L$ on the left and $R$ on the right. Every $t_i$ of $R$ is within $o(D_I)$ of $z$. By (370) and (374), $D_R=o(D_I)$, including the empty case. On $L$ the same formulas give
$$
 \sum_L w_i(z-t_i)\ge kD_L^2/2-o(D_I^2).
$$
This contradicts (372). For a right test interchange $L,R$ and reverse distances. The entire interval spanned by $y$ and the satellites therefore lies in a single unsupported component eventually, proving $Q_*(k)$.

**Necessity and equality.** Take late components $E$ with counts tending to infinity. Write $D=D_E$, $x_i=(t_i-\ell_E)/D$, $v_i=w_i/D$. After extraction the probabilities $\sum v_i\delta_{x_i}$ converge weakly on $[0,k]$ to $\mu$ of mean $k/2$ by (374). Let $Y$ consist of all $y\in[0,k]$ for which along a further subsequence there are unboundedly many points tending to $y$ in shrinking neighborhoods. This is a nonempty closed set by compactness and diagonalization. At each such point arbitrarily many satellites can be retained with total $v$-mass tending to zero by choosing a slowly growing number of the lightest half.

Suppose $C\ge k$. No $y\in Y$ has positive $\mu$-mass. Otherwise in shrinking neighborhoods with mass bounded below, after removing negligible satellites, one side of $y$ carries a fixed positive mass on a subsequence. It gives score tending to zero at physical target $\ell_E+yD$, a contradiction. Write $a=\mu([0,y])$. If $a>0$, use as reference list the part on the left with the chosen satellites removed. Subset containment at the lower endpoint and (374) give the first inequality below. The definition of $C$ gives the second.
$$
 \int_{[0,y]} x\,d\mu\ge ka^2/2,\qquad
 \int_{[0,y]}(y-x)\,d\mu\ge ka^2/2 .
$$
Thus $y\ge ka$, also true for $a=0$. Reflection at the right endpoint gives $k-y\ge k(1-a)$. Both must be equalities, and so must the individual bounds. In particular
$$
 \mu([0,y])=y/k,\qquad
 \int_{[0,y]} x\,d\mu=y^2/(2k)\qquad(y\in Y). \tag{375}
$$
At least one side has positive mass and realizes score $k$, proving $C=k$ under the stated supposition. This proves necessity. The limit in (373) exists by monotonicity in $m$. Every real level strictly above it has unbounded runs, and every positive level strictly below it lacks them by Theorem 143. Comparison with the two implications proves the first equality, including zero and infinity.

**Splitting the infimum.** Clearly $C\le C_{\rm fin}$. For a diffuse sequence with bounded limiting span divided by mass, normalize by $D_E$ and subtract the minimum $t$ before scaling. Take the weak limit and trim to a slowly shrinking enlargement of the smallest interval containing its support, losing $o(D_E)$ mass. Each endpoint supplies arbitrarily many events at normalized distance $o(1)$ by diffuseness. Remove a slow selection of these of total mass $o(D_E)$ for use as satellites. The two scores at the enlarged endpoints sum to twice the enlarged physical length divided by the remaining mass. Thus $C\le1/\Lambda$.

For the converse fix $0<c<\min(C_{\rm fin},1/\Lambda)$. Take any test (371), in nonnegative distance coordinates $|t_i-y|/D_I$, with weights $w_i/D_I$. Pass to a weak limit on a compact interval and retain limits of all ranked weights and positions in descending weight order. Write the limit as
$$
 \sum_j v_j\delta_{x_j}+\sigma
$$
over the positive limiting ranks. The remainder is the weak limit of the tails after deleting a slowly increasing number of leading ranks, with largest remaining weight tending to zero. This follows by diagonalizing the finite deletions against a countable dense set of continuous tests, padding by zero weights if necessary. For each open interval of length $s$ with positive $\sigma$-mass, its tail sublists have limiting lower mass at least that amount by weak convergence and form diffuse lists. Hence $\sigma\le\Lambda\,dx$.

Put $Z=\{0\}\cup\operatorname{supp}\sigma$. Each point of $Z$ supplies negligible satellites, from (371) at zero and by slow extraction from tail neighborhoods elsewhere. A positive rank cannot lie at such a point by the singleton test. Group the positive ranks by the complementary intervals $(a,b)$ of $Z$ in the half-line. For a finite subset in one gap, of limiting mass $v>0$ and weighted center $\bar x$, the finite tests at $a$ and at $b$ if finite give
$$
 \bar x-a\ge cv/2,\qquad b-\bar x\ge cv/2\quad(b<\infty).
$$
These are genuine one-sided tests since finitely many limiting positions are strictly inside the gap and their total limiting mass is positive. Pass to all ranks in that gap by exhaustion. Replace them by density $1/c$ on the centered interval of length $cv$ about their barycenter. This preserves first moment and mass, stays in the closed gap, and creates no overlap of positive length. Together with $\sigma$ we obtain a probability of density at most $1/c$ on the half-line. Its mean is at least $c/2$, by integrating the survival bound $(1-x/c)_+$. Thus the original limiting score is at least $c$. Varying $c$ proves (373). $\square$

### 9.3 What can survive at the critical level

**Corollary 145 (conditional, written, coordinator-checked).** Suppose $Q_*(k)$ and $C\ge k$. In every limiting profile in the proof of Theorem 144, a gap $(a,b)$ of $\{0,k\}\cup Y$ has mass $(b-a)/k$ at barycenter $(a+b)/2$, counting any atoms at $0,k$ in the adjacent gap if the respective endpoint is outside $Y$. If $C_{\rm fin}>k$ then $\mu=dx/k$. If $\Lambda<1/k$ all mass is on positive limiting ranks and $C_{\rm fin}=k$.

**Proof.** The gap identities follow by differencing (375), using the full and empty lists at the external ends. Decompose $\mu$ by ranked weights as in Theorem 144. The remainder $\sigma$ is supported on $Y$ and satisfies $\sigma\le\Lambda\,dx$. Each gap has at least one endpoint in $Y$. Test finite exhaustions of its positive ranks against this endpoint using negligible satellites. The limiting scores approach $k$ by the gap identities. Hence no gap is possible if $C_{\rm fin}>k$. In the other direction the distribution function of $\mu$ agrees with $y/k$ on $Y$ and has no jumps there. Consequently $\mu|_Y=dx|_Y/k$, by subtracting gap masses up to each $y\in Y$. As no positive rank can lie there, $\Lambda<1/k$ forces $\sigma=0$. Now use (373). $\square$

**Fresh dominance.** Suppose in addition that $k$ is integral and higher events contribute $o(D_E)$. The number of fresh primes is bounded by the divergence in §5.6. Pass to fixed $m\ge1$ of them. Write them as $p+d_i$, where $0=d_1<\cdots<d_m$, and set $L=\log p$. Localization gives $D_E\sim mL$. By the mean value theorem the offsets are bounded and can be fixed. They omit a residue modulo every prime, since the tuple recurs arbitrarily high. With $\bar d$ their mean, (374) and $t_{p+d_i}=(p+d_i+1/2)\log(p+d_i)+o(1)$ give limiting fresh positions $k/2+(d_i-\bar d)/m$. Singleton containment keeps each at least $k/(2m)$ from the ends, so $d_m\le k(m-1)$. Equation (375) forces every $y\in Y$ to equal $kj/m$, with $j$ fresh positions to its left. Consequently higher events $f$ converging to such a point have
$$
 \frac{W_f-pL}{L}\longrightarrow
 \bar d-\frac{km+1}{2}+kj . \tag{376}
$$
Indeed $\ell_E=pL+(\bar d+1/2-km/2)L+o(L)$ and $t_f-W_f=o(L)$. The real inverse of $x\log x=W_f$ is $p$ plus the displayed offset up to $o(1)$. Outside any fixed neighborhood of the finite set of offsets only boundedly many survive by compactness. At $k=1$ even gaps give $m=1$ and offsets $0,1$. At $k=2$ the pattern consists of consecutive even offsets and admissibility modulo three leaves $m\le2$, so the limiting offsets lie in $\mathbb Z+1/2$.

More generally if $\Lambda<1/k$ and $D_E/X\to c\in(0,\infty)$, each positive rank has a fixed exponent $b_i$ after extraction and mass $1/(cb_i)$ by (252) and the fresh log estimate. Thus $c(z-y)=k\sum_{y<x_i<z}1/b_i$ for $y<z$ in $Y$. With finitely many positive ranks, the inverse fresh roots of satellites at these two positions differ by a multiple of $k/\operatorname{lcm}_i b_i$ up to $o(1)$, by the mean value theorem. The sum still converges for infinitely many positive ranks, where the common denominator argument is unavailable.

**Successive deletions.** For $\Lambda<\rho<1/k$ there is $B_\rho<\infty$ with
$$
 D_I\le \rho s+B_\rho\max_I w_i \tag{377}
$$
on every sufficiently high distinct-base list in a $t$-interval of length $s$. Otherwise along failures with $B_\rho\to\infty$ the lists are diffuse with limiting density at least $\rho$. The same holds for $W$ and any finite $\rho>\Lambda$.

Remove any $m$ events of a late component, leaving mass $U>0$ with maximum weight $v$. Apply (367) to the removed events alone, using the finite hinge sum. The proof of Theorem 143 with the finite independent subset choices in place of $n$ gives blocks of total interval length $k(D_E-U)$, at most $m$ of them. They lie in the original component since deleting terms only decreases pressure. Count by $N$ the remaining singleton intervals whose interiors meet these open blocks. All other remaining atoms lie in at most $m+1$ gaps of total length $kU$. Apply (377) on each to obtain
$$
 (1-k\rho)U\le (N+B_\rho(m+1))v .
$$
Thus after deleting any fixed number of heaviest events, either overlap counts are unbounded or a positive fraction of the residual mass stays on the next rank. Under a uniform bound $N\le C_0 m$ at every deletion, the remaining mass fraction after $m$ deletions is $O((1+m)^{-\delta})$, $\delta=(1-k\rho)/(B_\rho+C_0+1)$, by multiplying the successive factors $1-\delta/(1+j)$ from $j=0$. No such uniform overlap bound is assumed in (373).
