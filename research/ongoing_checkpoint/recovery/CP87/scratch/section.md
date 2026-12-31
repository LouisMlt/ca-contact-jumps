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

### 9.4 All intermediate radii around one root

**Theorem 146 (conditional, written, coordinator-checked).** Assume $M(R)<\infty$ for each fixed $R$ and $\mathsf F$. Then $C_{\rm fin}=\infty$ since the heaviest reference in a bounded list would see all satellites in a fixed ball, and $0<\Lambda<\infty$ by (373) and packing. Choose a higher-only extremal sequence of mass $m$ and span $m/\Lambda+o(m)$ with the extreme vector $p$ of any countable family of bounded local tests $A$ as in §8.3, including $1$. Write $x=W$ or $t$. No hypothesis on $D(t)/t$ is needed. Fix $T<\infty$ and a deterministic cutoff $b_m=o(m)$. For every fixed such test, in probability for a root $e$ drawn with weight $w_e/m$,
$$
 \sup_{\substack{R w_e\le s\le b_m\\ J\text{ interval in }[-T,T]}}
 \left|\frac1s\sum_{x_i-x_e\in sJ}w_i A(i)
       -\Lambda p_A |J|\right|=o(1). \tag{378}
$$
Take height first, then $R\to\infty$. Empty suprema here are zero. One may take $b_m/\max w_i\to\infty$. For $A=1$ this holds on every extremal sequence and includes the version with **all actual prime events** inside the tested intervals.

**Proof.** The compact selection at the start of §8.3 uses only extremality and bounded tests. For fixed $T,\eta>0$ the probability of some $s\ge Rw_e$ with a point $h$ satisfying $w_h\ge\eta s$, $|x_h-x_e|\le Ts$ is at most
$$
 \frac{M(T/\eta+2)+1}{\eta R}
$$
at large fixed $R$ and sufficiently late height. Indeed $w_e\le w_h/(\eta R)$ and each $h$ sees at most the indicated count by recentering, including the $t$ to $W$ correction. Sum the charge over $h$. This estimate has **no upper cutoff** in $s$.

Suppose along a height diagonal with $R\to\infty$ a fixed discrepancy persists on positive root mass. Discard roots within $(T+2)b_m$ of the ends at cost $o(m)$ by packing. Use a slow diagonal in the last probability bound to keep positive bad mass with $w_h=o(s)$ uniformly for $|x_h-x_e|\le(T+4)s$ and every $s\ge Rw_e$. For each retained root choose one failing $s,J$. Select disjoint closed intervals of radii $(T+1)s$ about them greedily in decreasing scale. The sum of selected scales is $\gg m$. Indeed every discarded root lies within twice a selected radius, has weight at most the selected scale, and all such roots there cost $O_T(s)$ by packing.

Partition the span at the selected endpoints and the two test endpoints in each selected interval. The sum of the maximal weights of the pieces inside the selected intervals is $o(m)$ by the uniform smallness just obtained. For each complementary gap of length $g$ use an adjacent selected root of scale $s$ at the enlarged scale $s+g$. Its bound gives maximum $o(s+g)$, still summable to $o(m)$ since each selected interval serves at most two gaps. Atoms on cuts can be assigned either way at total cost $o(m)$ by the same bounds and packing. Applying (377) for every fixed $\rho>\Lambda$ gives
$$
 \sum_B \big|D_B-\Lambda |B|\big|=o(m)
$$
over pieces $B$, first bounding positive excess, then using total mass and length. Here $|B|$ denotes interval length. This proves (378) for $1$.

Restrict each test to the containing piece. Only roots within a fixed multiple of its maximum weight from an endpoint can change, by the fixed ratio and radius of the test. Packing bounds the total affected mass by $o(m)$. Outside pieces of negligible total mass, maximal weight divided by mass tends to zero and mass per unit length tends to $\Lambda$. Their actual span densities also tend to $\Lambda$ by maximality, including the conversion between $t$ and $W$. Their vectors therefore approach the compact set of extremal limit vectors by subsequence extraction. The selected failures have total absolute discrepancy $\gg m$ even after replacing $\Lambda |B|$ by $D_B$ and restricting the tests. Collecting discrepancies of one sign gives a positive mass fraction with mean bounded away from $p_A$. This contradicts extremality of $p$ in the closed convex hull, by taking the means on this fraction and its complement.

Finally complete the extremal list by all prime events in its span. Any added event of weight at least $\eta m$ would see the entire list in a fixed ball, impossible by finite $M$. Hence the enlarged maximum is $o(m)$. Distinct bases follow from the factor of at least two between successive $W$ at a base and $m=o(\min W)$ as in §9.2. The added mass is $o(m)$ by maximality of $\Lambda$. The unmarked proof applies to this completed list and end strips are negligible. $\square$

For example take $x=t$, $|y-t_e|\le Ts$ and triangle radius $s$ as in (378). Both single ratios of (367) at endpoints $y\pm s$ are $\Lambda+o(1)$ uniformly in root probability, allowing either convention at atoms for these finite ratios. Integrate the interval estimates to get numerator $(\Lambda+o(1))s^2/(2y)$ using $u_i=w_i/t_i$, and expand the denominator. This concerns individual triangles. By taking summable exceptional fractions for countably many tests and tolerances and using a slow diagonal, one root sequence realizes (378) for each required accuracy from a fixed sufficiently large lower radius up to the moving cutoff. All weights are included. A cutoff depending on the root's weight could alter this conclusion.

### 9.5 Rank increments and a finite sum test for the diffuse alternative

Retain finite $M$ and failure, and suppose the short lists of Theorem 139, alternative 1, are absent. Return to $x=W$, the order $f<e$ by decreasing weight, and $G,h,d,\Delta_R,Q_R$ of §§8.1–8.2, with $\lambda=\Lambda$. The hypotheses give $D(t)=o(t)$, (362), (363) and $Q_R(R^b)=o(1)$ for every fixed $b>0$. Use the selected extremal sequence of Theorem 146 for local tests, or any extremal sequence for $A=1$.

**Theorem 147 (conditional, written, coordinator-checked).** Let $a>0,T>0$ be fixed. For each sender $f$ take a mesh of whole cells $B$ of length $R^{-a}$ in $[-TR,TR]$ in $z_{fe}$ coordinates as in (363). With $I$ any fixed real interval, $Z$ exponential of mean $\Lambda$, one has
$$
 \mathbb E_f\sum_B\left|
 \frac1{Rw_f}\sum_{\substack{e>f,\ z_{fe}\in B\\ h_e-h_f\in I}}
 w_e A(e)-\frac{\Lambda p_A\Pr(Z\in I)}{R^{1+a}}
 \right|=o(1). \tag{379}
$$
This specifies the conditional increment in incoming rank at the same radius, including the earlier local pattern law.

**Proof.** First take $I=\mathbb R$. Discard recipients with $w_e\ge w_f/R^{a+2}$ at vanishing average cost by the $Q_R$ estimate. Any set of vanishing root probability costs $o(1)$ as recipients by reversing against the incoming count divided by $R$, bounded in root $L^2$ by §§8.1–8.2 (majorize the indicator by a fixed smooth nonnegative envelope). Thus at the same cost discard those failing (378) or its maximum-weight estimate from lower radius $R$ onward, with errors tending slowly to zero. Use $b_m\gg\max w_i$ with ratio tending to infinity. In each remaining occupied cell apply these estimates at a retained $e$ and scale $s=w_f/R^a$. All points in the cell weigh $o(s)$ and therefore follow $f$. Their marked mass is $\Lambda p_A s+o(s)$ uniformly. Cells with no retained point have negligible total expected normalized mass and negligible relative length by the discarded mass bound and (363). This proves the assertion without the increment condition.

Allow arbitrary real coefficients $|c_{fB}|\le1$. Define
$$
 K_f(x)=R^{-1}\sum_B c_{fB}1_B((x-x_f)/w_f),\quad
 (Tb)_e=\sum_{j<e}G_j(x_e)b_j,\quad U_e=\sum_{f<e}K_f(x_e).
$$
Here $T$ in operator notation is distinct from the fixed angular bound. For fixed $s>0$ put $v_e=\sum_{f<e}K_f(x_e)e^{-s(h_e-h_f)}$. On this support $h_e\ge h_f-O_T(\Delta_R)$ by the variation bound of §8.2 for $H_f$. Thus $v$ is bounded in root $L^2$. We claim
$$
 v+sTv=U+o_{L^1}(1). \tag{380}
$$
In $Tv$ replace $K_f(x_j)$ by $K_f(x_e)$ for $f<j<e$ with $G_j(x_e)>0$. The exponential in $v_j$ is bounded on either support by the same variation estimate at $x_j$ with enlarged angular bound. Since $\sum_{e>j}w_eG_j(x_e)=O(w_j)$, the mean error costs at most a constant times $\sum_{f<j} w_j/(Rm)$ over pairs where change is possible. Ratios $w_j/w_f\ge R^{-a-2}$ cost $o(1)$ by $Q_R$. For the rest $x_j$ must be within $w_f/R^{a+1}$ of a cell boundary. Each of $O_T(R^{1+a})$ strips has mass $O(w_f/R^{a+1})$ under the weight cutoff by packing. This costs $O_T(1/R)$ after normalization.

Now interchange sums. For each relevant $f<e$,
$$
 \sum_{f<j<e}G_j(x_e)e^{-s(h_j-h_f)}
 =\int_{h_f}^{h_e}e^{-s(t-h_f)}\,dt+O_{s,T}(\Delta_R+1/R).
$$
Indeed the intervals $[H_j(x_e),H_j(x_e)+G_j(x_e)]$ tile from $H_f(x_e)+G_f(x_e)$ to $h_e$. The left endpoint of the tiled range is $h_f+O_T(\Delta_R+1/R)$ and each positive tile is within $O(\Delta_R+1/R)$ of $h_j$. The relative integrand error is of this order with constant depending on $s$, and the integral stays bounded. Summing with $|K_f|$ proves (380).

Reversal gives $\mathbb E[Tv]=\mathbb E[d v]=\Lambda\mathbb E[v]+o(1)$ by (362) and bounded $d$. Also $\mathbb E[A Tv]=p_A\Lambda\mathbb E[v]+o(1)$ by (360), since the outgoing marked averages are bounded and converge in $L^1$, hence in $L^2$. Put $B_0=\mathbb E_f R^{-1-a}\sum_B c_{fB}$. The unrestricted cell result gives $\mathbb E U=\Lambda B_0+o(1)$ and $\mathbb E[A U]=p_A\Lambda B_0+o(1)$. Take means in (380) first without and then with $A$ to obtain
$$
 \mathbb E[A v]=\frac{p_A\Lambda B_0}{1+s\Lambda}+o(1).
$$
Choosing signs separately for every cell proves the summed absolute error estimate for Laplace tests. Polynomials in $e^{-(h_e-h_f)}$ approximate continuous tests of this variable on $[0,2]$, which covers all relevant pairs eventually. Squeeze interval indicators by continuous functions, controlling the error for signed marks by the unmarked estimate and the continuity of the limiting distribution. This proves (379). $\square$

In particular one can prescribe any fixed finite sequence of strictly increasing positive ranks up to open tolerances, fixed angular intervals of positive length for successive edges, and earlier local tests of positive probability at the successive vertices. Use a sufficiently narrow initial interval and positive increment intervals. By (362) and (361) the initial rank and test occur together with positive probability, using Lipschitz cutoffs and the slowness of $h$. Induct backwards over the remaining vertices using (379). Vanishing exceptional sets of recipients cost $o(1)$ by the same reversal. One can impose each weight ratio $w_e/w_f<R^{-b}$ for any fixed $b$ by $Q_R$. This also realizes finite trees by choosing disjoint angular intervals for siblings and taking $b$ large enough that descendants cannot identify across separated branches.

**Theorem 148 (conditional, written, coordinator-checked).** There is an additional obstruction entirely in terms of local counts. For dyadic $t\ge2$ let
$$
 A(t)=\limsup_{\substack{W_f\to\infty\\ f\ {\rm higher}}}
 \frac1{tw_f}\sum_{\substack{i\ {\rm higher},\ |W_i-W_f|\le tw_f\\
 w_f/t\le w_i\le w_f}}w_i .
$$
Include $f$ itself. For real $R\ge2$ set $T_j=R^{2^j}$, $\alpha_j(R)=\max_{T_j\le t\le4T_{j+1},\ t\ {\rm dyadic}} A(t)$. In the present alternative,
$$
 \boxed{\displaystyle
 \sum_{j:\ T_j\le M_2(2R)}\alpha_j(R)\ \longrightarrow\ \infty .} \tag{381}
$$
Thus under finite $M$, $A(t)\to0$ and boundedness of this **finite** sum along any cofinal sequence suffice for WSC. In particular with $\epsilon(R)=\sup_{t\ge R,\ t\ {\rm dyadic}} A(t)$ failure in this alternative requires $\epsilon(R)\log_2\log_R M_2(2R)\to\infty$.

**Proof.** Dyadic vanishing excludes the short alternative by rounding radii up, so $\sup_j\alpha_j\to0$. Fix $\gamma=\Lambda/64$. At a stage of radius $S=T_l$, group lighter higher recipients in $|x_i-x_f|\le S w_f$ by $T_j\le S w_f/w_i<T_{j+1}$, $j\ge l$. Recenter each group at its heaviest $h$ and round $2S w_f/w_h$ up to a dyadic $t\le4S w_f/w_h$. All ratios inside the group are bounded by $T_j\le t$ and $t\in[T_j,4T_{j+1}]$. Thus group mass is eventually at most $8\alpha_j S w_f$ for each fixed $R,l,j$, using the finite choice of $t$ and $A(t)\ge1/t$.

Let $j_*$ be the first index with $\sum_{j=l}^{j_*}\alpha_j\ge\gamma$. It exists for sufficiently large $R$ at every stage used below. Indeed at each fixed $S$ there are eventually at most $M(S)+1$ points. One can truncate the ratios at a finite bound depending on $S$ at cost at most $\gamma S w_f$. If no such index exists the remaining finitely many groups cost less than $8\gamma S w_f$, contradicting the convergence of normalized outgoing mass to $2\Lambda$ in root $L^1$ as height and then $S$ tend to infinity by (362) and §8.2.

Pass to radius $S'=T_{j_*-1}$. This increases the index for large $R$ and consumes indices $l,\ldots,j_*-2$ carrying sum at least $\gamma-2\epsilon(R)$. Groups $j<j_*$ cost less than $8\gamma S w_f$. Every remaining recipient satisfies $S'w_i\le S w_f/4$ since $T_{j_*}=(S')^2$. Starting at $S_0=R$ iterate to $S_n$ for any **fixed** $n$. These radii depend only on $R$ and the limiting count functions, before any height limit.

At the last stage all but vanishing root mass have outgoing mass at least $\Lambda S_n w_f$. At each preceding stage require one remaining recipient good for the next stage. Reversal against the normalized incoming count of bounded second moment makes the bad recipients cost $o(1)$ in normalized outgoing mass on average. Backwards induction gives success outside vanishing root mass at every stage. By geometric contraction all terminal neighbors lie within $2R w_{\rm initial}$ of the initial sender and all weights decrease. Hence $M_2(2R)\ge\Lambda S_n$ for every sufficiently large $R$. In particular the sum in (381) contains all consumed indices, since the last consumed scale is at most $\sqrt{S_n}$. Its lower limit is at least $n\gamma$ for every fixed $n$, proving the claim. $\square$

There is no uniform error in the depth. For instance the kernel $(1+s\Lambda)G_f(x_e)e^{-s(h_e-h_f)}/\Lambda$ on $f<e$ has outgoing weighted sum $1+o_{L^1}(1)$ for fixed $s$ by (379) and approximation of $g$. Its incoming sum is at most $(1+1/(s\Lambda))\exp(O(s(\Delta_R+1/R)))$ by the same tiling. This controls one reversal. It gives no summability of the outgoing deficiencies when both depth and $s$ grow.

### 9.6 Spacing of the actual geometric sums

**Theorem 149 (unconditional, written, coordinator-checked).** In the $X^3$ window of §1.1 take higher events, even with arbitrary integer bases $\ge2$. For any two different unordered pairs of hits, allowing repeated elements, one has
$$
 |S_i+S_j-S_r-S_s|\gg e^X/X^3 . \tag{382}
$$
With unequal exponent totals the bound is $\gg e^X/X$, even for two sums of up to three terms each. Consequently on $n$ hits the number of ordered additive quadruples with difference smaller than a sufficiently small absolute multiple of $e^X/X^3$ is exactly $n(2n-1)$.

**Proof.** Write $L=\log q$, $z=1/L$, $M_0=1/\log2$. Then
$$
 S/e^X=z+O(X^3e^{-X}),\qquad
 b=Xz+f(z)+O(X^3e^{-X}),\qquad
 f(z)=z\log\big(z(1-e^{-1/z})\big),\quad f(0)=0 . \tag{383}
$$
This follows by taking logs in (265), since $q^{-b}=O(Xe^{-X})$. Direct differentiation gives
$$
 f''(z)=L\left[1-\left(\frac{L}{2\sinh(L/2)}\right)^2\right]>0.
$$
It is bounded below by a positive constant on $(0,M_0+1]$ and $|f'|=O(\log X)$ on $[1/(2X),M_0+1]$.

At fixed sum $s$ of three $z$'s in $[0,M_0]$, convexity bounds the spread of their summed $f$ values by
$$
 j f(M_0)+f(s-jM_0)-3 f(s/3),\qquad j=\lfloor s/M_0\rfloor.
$$
The minimum is the equal triple and the maximum fills endpoints first. On each subinterval the derivative changes sign only from negative to positive, by comparing $s-jM_0$ with $s/3$. Thus the maximum occurs at an integer multiple of $M_0$. The two internal values are $\log_2(12/7)$ and $2\log_2((3/4)/(1-2^{-3/2}))$, both below one. Pad shorter sums with zeros. Compactness keeps a fixed margin below one for sufficiently close $z$ totals. If those totals differ by at most a sufficiently small constant divided by $X$, (383) therefore forces identical integral exponent totals.

For equal exponent totals invert $Xz+f(z)$ on $[1/(2X),M_0+1]$. Its derivative is $X+O(\log X)$ and all hit exponents are interior to its range at large $X$. The inverse $\psi$ has $\psi''\le-c/X^3$ for an absolute $c>0$. Every higher exponent occurs at most once, since even consecutive integer bases give weight spacing $\gg e^{X/2}$ at a hit (use the last power in the forward difference and the smaller base for two hits). Thus distinct pairs with the same exponent sum have different half-spreads about the same midpoint. Their squared half-spreads differ by at least one, since the exponents are integers of fixed sum. Integrating $\psi'(u+t)-\psi'(u-t)\le-2ct/X^3$ from the smaller to the larger half-spread proves (382) after the exponentially small errors. Only the two permutations survive for unequal entries and one for equal entries. $\square$

The triple bound uses the exact spread. The rough chord estimate $0.21$ for $\max_z(zf(M_0)/M_0-f(z))$ is incorrect, since its value at $1/3$ already exceeds $1/4$. For four summands the endpoint spread at total $M_0$ is $\log_2(32/15)>1$. No four-term exponent inference is made.

### 9.7 Simultaneous reciprocal logarithms on an integer span

**Theorem 150 (unconditional, written, coordinator-checked, classical Bézout input).** Fix $d\ge1$. Let $q_i$ be distinct primes, $L_i=\log q_i$, $v_i\in\mathbb Z^d$, $B\in\mathbb R^d$, with $|L_i v_i\cdot B-1|\le e^{-E}$, $E\ge2$. Order the rows $i=0,\ldots,n-1$ by nondecreasing $H_i=\max(1,L_i\|v_i\|_\infty)$. There are constants depending only on $d$ such that for any positive integer sides $M_i$,
$$
 \sum_{i\ge1:\ M_i\ge2}M_i H_i\le c_d E^{1/d}
 \quad\Longrightarrow\quad
 \prod_{i\ge1}M_i\le C_d E^{d-1}. \tag{384}
$$
The number of rows can vary. In particular
$$
 \prod_{i\ge1}\max(1,c_d E^{1/d}/(2nH_i))\le C_d E^{d-1} \tag{385}
$$
by rounding sides up. The vector $B$ has no height restriction.

**Proof.** No row is zero. Omit sides one. For $d=1$, comparing $i$ to $0$ gives
$$
 0<|\log(q_i^{v_i}/q_0^{v_0})|\le 4H_0e^{-E}.
$$
Rational isolation bounds the left side below by $e^{-2H_i}$, since the larger numerator or denominator is at most $e^{2H_i}$. Thus for small $c_1$ and large $E$ there is no active side. Bounded $E$ in every dimension costs only a bounded product by the side budget.

Proceed by induction. Suppose the conclusion fails by an unbounded factor along $E\to\infty$ at the small fixed budget chosen below. Put
$$
 x_i=L_i v_i-L_0v_0,\qquad
 \mathcal A=\{\exp(\sum_{i\ge1}m_i x_i): 0\le m_i<M_i,\ m_i\in\mathbb Z\}.
$$
Exponentials and products on this torus are coordinatewise. Unique factorization makes the grid injective. For any irreducible closed subvariety $Z$ of the complex torus of dimension $h<d$, we claim that at most $O_d(E^{h-1})$ grid elements yield any one translate of $Z$ if $h\ge1$, and at most one if $h=0$.

Indeed ratios of elements in the fiber generate a group stabilizing $Z$. Its Zariski closure has dimension at most $h$ by translating a point of $Z$. The integer characters trivial on the group have rank at least $d-h$. To see this, distinct restricted characters are linearly independent as functions, by translating a shortest relation and subtracting a scalar multiple to cancel one term. Thus the coordinate ring of the closure is the group algebra of the integer character lattice modulo the trivial characters. This quotient is free since the group consists of positive real tuples, so the ring is Laurent polynomial in as many variables as the quotient rank. This proves the rank assertion.

Let $V$ be the common annihilator in $\mathbb R^d$ of those trivial characters, of dimension $h'\le h$. Unique factorization at $q_i$ shows $m_i$ is fixed on the fiber whenever $v_i\notin V$. If $v_0\notin V$ the sum of all $m_i$ is fixed too. For $h'=0$ there is no variation. Otherwise project $V$ injectively onto $h'$ coordinate axes, absorbing the inverse linear map into the linear functional $B$. Heights can only decrease. If $v_0\in V$, apply induction to the rows in $V$ including row zero. If the least projected height occurs at another row, give its side to row zero, whose projected height is at most the original height of that row. This keeps the product unchanged and the budget no larger than the original. If $v_0\notin V$, omit the side at the least projected height among the rows in $V$, since its coordinate is determined by the sum. Apply induction with that row as anchor. Empty sets cost one. The budget suffices because $E^{1/d}=o(E^{1/h'})$. This proves the fiber bound uniformly.

Choose small fixed $a>0$, $N=\lfloor a E^{(d-1)/d}\rfloor$. The monomials of individual degrees $<N$ on the $d$-fold product set $\mathcal A^d$ have full column rank $D=N^d$. Otherwise let a nonzero polynomial $P$ of those degrees vanish there and set
$$
 V_j=\bigcap_{u\in\mathcal A^j}u^{-1}\{P=0\},\qquad 0\le j\le d,\qquad \mathcal A^0=\{1\}.
$$
These are nonempty nested proper closed sets since the grid contains the identity. Two consecutive dimensions agree at some $h<d$. All grid translates of a top component of $V_{j+1}$ are then top components of $V_j$. There are at most $(dN)^{d-h}$ such components. For the input here use Hartshorne, *Algebraic Geometry* (1977), Chapter I, Theorem 7.7, the projective one-hypersurface degree formula. For an irreducible positive-dimensional projective variety over $\mathbb C$ of degree $b$ cut by a degree $u$ hypersurface not containing it, the components have codimension one and their degrees with positive intersection multiplicities sum to $bu$. Homogenize the equations and start from $\mathbb P^d$. At each cut retain contained components, discard excluded points and split the others. The sum of $\deg Z\,(dN)^{\dim Z}$ cannot increase. Restricting to the torus gives the stated cap. For $h=0$ the grid size exceeds $(dN)^d$ by the assumed violation of (384). For $h\ge1$ the fiber bound gives more than any fixed multiple of $E^{d-h}$ translates eventually, again impossible.

Extract a nonsingular $D$-square evaluation matrix. Its rows are $\exp(j\cdot z)$, $0\le j_l<N$, $z=\sum m_i x_i$ with $0\le m_i\le dM_i$. Absolute log sizes and the log of a common denominator for each row are at most
$$
 C'_d N\sum M_i H_i\le C'_d a c_d E .
$$
Indeed bound each prime exponent uniformly over columns by $d^2NM_i\|v_i\|_\infty$, and use $H_0\le H_i$ for the common prime with coefficient $\sum m_i$. Hence the determinant has modulus at least $\exp(-C'_d a c_d ED)$.

Put $s=\lfloor b_d N^{d/(d-1)}\rfloor$, with $b_d$ small so $\binom{s+d-1}{d-1}\le D/2$. Choose $a$ small enough for $20s<E$, then $c_d$ small enough that the log bounds above are at most $10^{-8}s$. Project $z$ to $B^\perp$ by changing one coordinate corresponding to the largest $|B_l|$. The change is $\le4d^2 H_0 e^{-E}\sum M_i$ since $\|B\|_\infty\ge1/(2dH_0)$. Thus each change in the exponent is $e^{-E+O_d(\log E)}$. Taylor truncate the projected exponential at degree $s$. The approximating matrix has rank at most $D/2$ by polynomial dependence on $d-1$ coordinates. The projection error and Taylor remainder together are at most $e^{-10s}$ by the log bounds and $(s+1)!\ge((s+1)/e)^{s+1}$. Each approximate entry is bounded by $e^{s/10}$. By column multilinearity at least $D/2$ error columns are needed in every nonzero term. Thus the determinant is at most $2^D D!e^{-4sD}$, contradicting the lower bound. $\square$

**Corollary 151 (unconditional, written, coordinator-checked).** In one window suppose higher prime hits satisfy $|S_i-v_i\cdot B|\le e^{(1-\delta)X}$ for fixed $0<\delta<1$. Then (384) applies with $E=\delta X/2$ and $B$ rescaled by $e^{-X}$ by (383). In particular the number with $H_i\le X^{1/d-\eta}$ is $O_{d,\delta,\eta}(1)$ for fixed $\eta>0$. The number with $H_i\le c_{d,\delta} X^{1/d}/\log X$ is $O_{d,\delta}(\log X)$ for sufficiently small $c_{d,\delta}$. For the first assertion apply (385) to a fixed number of rows with $(n-1)\eta>d-1$. For the second select $\lceil A\log X\rceil$ rows, $A>(d-1)/\log 2+1$, and use sides two. The same rank test for $L_i|b_i-v_i\cdot B|=O(\log X)$ uses $B/X$ and $E=(\log X)/2$ by (252).

For arbitrary real $\alpha,\beta$, only $O_{\epsilon,\delta}(1)$ higher prime hits can satisfy
$$
 |S_i-\alpha-m_i\beta|\le e^{(1-\delta)X},\qquad
 m_i\in[0,X^{1/4-\epsilon}]\cap\mathbb Z,\quad 0<\epsilon<1/4 . \tag{386}
$$
Indeed $L_i\le X^{1/4}$ is covered by rank two with $v_i=(1,m_i)$. For the rest the $m_i$ are distinct by (382), adding a common summand. For three in increasing order take
$$
 c=(m_3-m_2,-(m_3-m_1),m_2-m_1).
$$
Then $|c\cdot z|=O(Xe^{-\delta X})$ and $|c\cdot f(z)|\ll X^{-\epsilon}\log X=o(1)$ by (383). Integrality gives $c\cdot b=0$. Now $b_2$ is the strict weighted mean of $b_1,b_3$, so the curvature of $\psi$ in Theorem 149 forces
$$
 |c\cdot z|\gg X^{-3}\frac{c_1c_3}{-c_2}(b_1-b_3)^2\gg X^{-3},
$$
a contradiction. With side $c_\delta X^{1/4}/\log X$ the bound becomes $O_\delta(\log X)$ by the second rank estimate and taking $c_\delta$ small enough for $|c\cdot f(z)|<1/2$.

For two integer steps, let $m_i\in\{0,\ldots,N\}^2$ and replace $m_i\beta$ by $m_i\cdot\beta$ with $\beta\in\mathbb R^2$. If $N\le X^{1/9-\epsilon}$, the count is $O_{\epsilon,\delta}(1+N^{2/3})$. At $L_i\le X^{2/9}$ use rank three. Among the rest every affine determinant relation on at most four indices with coefficients $O(N^2)$ carries over to the $b_i$ by (383), as $N^2\log X/X^{2/9}=o(1)$. A collinear triple would contradict curvature as above using one nonconstant coordinate. Given three noncollinear rows, take the signed minors of the rows $(1,m_i)$ with each further row. This shows $b_i$ is affine in $m_i$. The points $(b_i,e^{-X}(\alpha+m_i\cdot\beta))$ therefore are affine images of the $m_i$. By strict inverse curvature and integer spacing all triples retain their strict concave orientation when ordered by exponent, even after the exponentially small errors. Thus the affine map has full rank for three or more points and the $m_i$ are convex vertices. Their polygon has perimeter at most $4N$ by summing horizontal and vertical variations. Its oriented edge vectors are distinct, at most $(2T+1)^2$ of length $\le T$ and at most $4N/T$ longer. Take $T=N^{1/3}$ when $N\ge1$.

### 9.8 Two further restrictions on occupancy

**Proposition 152 (unconditional, written, coordinator-checked).** Consider finitely many centers $e^{X_w}$ with $Y\le X_w\le Y+H$, $Y\to\infty$, and chosen higher prime hits in their respective windows. No prime event may be used twice. Let $N\ge1$ count distinct primes and $L=\sum_w(r_w-1)_+$ where $r_w$ counts incidences at center $w$. Put $h=\lfloor Y/(2\max(1,H))\rfloor$. For $h\ge2$,
$$
 L\le N(1+N^{1/h})/2 . \tag{387}
$$
In particular $H=o(\sqrt Y)$ implies $L\le(1+o(1))N$ uniformly, even if $N$ is large.

**Proof.** On a simple alternating cycle of $j$ centers $w_i$ and primes $q_i$ between $w_i,w_{i+1}$ take exponent differences $d_i=b_{q_i,w_{i+1}}-b_{q_i,w_i}\ne0$. By (306) the prime-dependent correction cancels, giving
$$
 0<\left|\log\prod q_i^{d_i}\right|\ll jY^3e^{-Y}.
$$
The positive and negative variations of the cyclic center logs are equal, the smaller step count at most $\lfloor j/2\rfloor$. Hence the log height is at most $\lfloor j/2\rfloor H+O(jY^3 e^{-Y})$. Rational isolation gives $\lfloor j/2\rfloor H\ge Y-O(\log(jY)+jY^3e^{-Y})$. In particular $j>2h$. All cycle primes have log at most $H+O(Y^3e^{-Y})$, so $\min(N,e^{H+1})\le2h$ even forces a forest and $L\le N-1$.

Replace each nonempty center by a star spanning its primes. The resulting graph has $N$ vertices and $L$ edges and girth $>2h$, since the incidence graph on any at most $2h$ centers and their neighbors is a forest, and star replacement contracts one edge per center. For $L>N$ prune degrees at most one. The remaining graph with $N',L'$ has minimum degree two and average degree $d\ge2L/N$. Start with a uniform directed edge and take $h-1$ uniform nonbacktracking steps. Directed-edge uniformity is stationary. For path probabilities $p$ the mean of $\log(1/p)$ is at least $\log(2L')+(h-1)\log(d-1)$ by Jensen for $x\log(x-1)$ on $x\ge2$. Each ordered endpoint pair admits at most one path by girth, giving mean at most $2\log N'$ by Jensen. Hence $(d-1)^h\le N'\le N$, proving (387). The other case is immediate. Restrict to the $N'$'s worth of repeated primes, more precisely let $N_{\rm rep}$ count primes used at least twice. Then $N_{\rm rep}\le e^{H+1}$ by the same exponent difference estimate. Adding degree-one incidences back costs at most one each, giving $L\le N+N_{\rm rep}(N_{\rm rep}^{1/h}-1)/2$ if $N_{\rm rep}>0$. This proves the uniform assertion. A single large center is compatible with every bound here. $\square$

**Lemma 153 (unconditional auxiliary construction, written, coordinator-checked).** Use §7.2, $A=\sqrt X$, fixed $0<c<C$, $0<\delta<1$, $\eta>0$, $T\ge1$ and sufficiently large fixed $r$. Use the $r$ shifts allowed there and $Y(a)=(y_{a+h})_h$ of exact real inverse bases. At any designated integer starts $a\in[cA,CA]$ suppose arbitrary sets $H_a$ of at least $\delta r$ coordinates have integer approximations $q_{ah}$ with error $\le e^{-\eta X/2}$. Set
$$
 K=\lceil4\log r/\delta\rceil,\quad M=\binom rK,\quad D=\lceil A/\sqrt r\rceil,\quad \beta=r^{-1/4}.
$$
There are at least $(1-O_{\delta,c,C,T}(r^{-1/4}))MD$ linearly independent integer coefficient arrays of the form
$$
 F_a(Z)=\sum_{|I|=K}P_I(a)\prod_{i\in I} Z_i,\qquad
 P_I(a)=\sum_{j<D}c_{Ij}\binom aj,
$$
with $|P_I(a)|\le e^{2\beta A}$ and $|\partial_J F_a(Y(a))|\le e^{-TA}$ on the whole real band for $|J|<K$, differentiating once in each variable in $J$. At every designated start each such form becomes **identically zero in the remaining variables** when $Z_h=q_{ah}$ on $H_a$. In particular for $J$ disjoint from $H_a$ the corresponding derivative at $Y(a)$ has modulus $\le e^{-\eta X/3}$ there. No rank condition on the missing values is used.

**Proof.** Start with coefficients in $[0,\lfloor e^{\beta A}\rfloor]$. On $|t|\le R=r^{1/8}$ the binomial estimate of §7.2 gives $|P_I(Ae^t)|\le e^{2\beta A}$ also for differences, since $D(R+O(\log r))=o(\beta A)$ as $r$ grows after the height limit. Record the exact integers $P_I(a)$ at designated starts where $I$ consists only of holes, meaning indices outside $H_a$. The log cost is $O_{c,C}(\beta A^2 M r^{-4})$ because the fraction of these $I$ is at most $(1-\delta)^K$.

For $|J|=K-s$, $1\le s\le K$, expand products of $s$ inverse bases in the derivative by (350) through total index $L_s=\lceil(s(u+1)+T+10)/l\rceil$, with $l=1/C,u=1/c$. This gives $\sum_{j\le L_s}U^{s-j}Q_{J,j}(t)$. The error on the real band is $\le e^{-(T+4)A}$ since omitted products lose at least $L_s+1$ powers of $U$, with extra log cost at most $2\beta A+O_{c,C,T}(K^2\sigma_r A)+O_r(1)$. On the disk the amplitudes $Q_{J,j}$ are bounded by $e^{3\beta A}$ by the same product estimates. Here $K,L_s$ are fixed before height and $K^2\sigma_r=o(\beta)$.

Box their first $\lceil4(s(u+1)+T+8)A/\log R\rceil$ real Taylor coefficients at side $e^{-(s(u+1)+T+5)A}$. For differences, the low terms on the real interval cost at most this side times $\exp(O_{c,C}((s(u+1)+T+8)A/\log R))$. The tail costs at most $2e^{3\beta A}(\sup_I|t|/R)^{\lceil4(s(u+1)+T+8)A/\log R\rceil}$, with $I=[\log c,\log C]$. Both suffice after multiplying by $U^{s-j}$. The log cost is
$$
 \ll_{c,C,T}\frac{A^2}{\log r}\sum_{s=1}^K(s+1)^3\binom r{K-s}
 \ll_{\delta,c,C,T} MA^2/r,
$$
since the binomial ratio to $M$ is at most $(2K/r)^s$. Total log cost is $O(r^{-1/4})$ times $\beta AMD$. Some fiber has at least $\exp((1-O(r^{-1/4}))\beta AMD)$ arrays. Project its affine span injectively onto pivot coordinates, each having at most $\lfloor e^{\beta A}\rfloor+1$ choices. Differences in that fiber give the claimed independent arrays.

At a designated start replace $Y$ by $Y'$ equal to the integers on hits, at derivative cost $e^{-\eta X/2+O_r(A)}$. In every hole choose either the floor of its coordinate or that floor plus one, independently. In the exact expansion about $Y'$ the degree $K$ terms vanish by the first recording and all lower terms are exponentially small. The value is an integer of modulus less than one, hence zero. Two choices per hole force identical vanishing by multi-affinity. Evaluate the derivative identities at $Y'$ and transfer back. $\square$

**Rank check and limitation.** Let $u_I$ count designated starts where $I$ contains at most $j$ hits. If $u_I\le D$ for all $I$, the equations of degree at least $K-j$ in the free variables are independent after omitting identically empty rows. Indeed interpolate each $P_I$ freely at those $u_I$ starts. At a given start its evaluation belongs to just the row indexed by $I\setminus H_a$, with nonzero coefficient the product of the hit integers. Thus all rows have disjoint supports. For larger $u_I$ the loss in this rank lower bound is at most $\sum_I(u_I-D)_+$ by the same evaluation map.

For example take independent Bernoulli labels with probability $\rho\ge\delta$ on the shifted band, omitting sparse starts. For $j=\lfloor\delta K/8\rfloor$ the probability of at most $j$ hits in a fixed $I$ before omission is at most $e^j(1-\rho(1-e^{-1}))^K\le r^{-2}$ by Markov's inequality. Over starts the variance of the count is $O_r(A)$ by overlap of shifts. Chebyshev and a fixed finite union give $u_I\le D$ simultaneously with probability tending to one. The deeper rows are at most $O_{c,C}(AM(2K/r)^{j+1})$ by binomial comparison. This model checks only the ranks of the mask constraints. The analytic smallness and the exact identities still need a joint nonvanishing argument to prove (56).

### 9.9 Why an a priori weight-ratio range cannot settle the geometry

**Proposition 154 (barrier, written, coordinator-checked).** Fix *any* nondecreasing function $G:[1,\infty)\to[1,\infty)$ finite at every finite argument. There are finite arrays of points $x_i$ with positive weights $w_i$ of total mass bounded below, bounded span and maximum weight tending to zero, with bounded counts at every fixed radius even including heavier neighbors. Yet uniformly in the arrays and centers,
$$
 \frac1{Rw_f}
 \sum_{\substack{|x_i-x_f|\le Rw_f\\ w_f/G(R)\le w_i\le w_f}}w_i
 \ \longrightarrow\ 0 \qquad(R\to\infty). \tag{388}
$$
The arrays depend on the prescribed function. The count inside a fixed radius is allowed to depend on that radius.

**Proof.** Put $U(L)=L+\log_2 G(2^{L+2})+4$, $L\ge0$. Use binary subdivisions of the unit interval before inserting blank spaces. Stage zero is a single midpoint of weight one and has depth bound $B_0=0$. At stage $j\ge1$ choose $K_j$ finite with $(1-2^{-j})^{K_j}\le2^{-j-2}$. Choose increasing integral trial depths $n_i=n_{j,i}$ with
$$
 n_1\ge8(B_{j-1}+j+1),\qquad n_{i+1}>8n_i+2U(4n_i),
 \qquad B_j=B_{j-1}+n_{K_j}.
$$
At depth $n_i$ stop if the last $j$ bits are all zero, using the first successful trial only. Drop the paths with no success. In each stopped dyadic cell run the stage $j-1$ construction afresh, scaling lengths and weights by the cell length. A final leaf at depth $\tau$ has its midpoint marked and weight $2^{-\tau}$. Under uniform length the trials use disjoint independent bits. Thus total mass is at least $\prod_{j\ge1}(1-2^{-j-2})>0$ and the largest weight $v_j$ is at most $2^{-n_{j,1}}$ for $j\ge1$.

Expand the line without contracting any distances. In addition to the insertions internal to scaled copies, at both ends of each first-success cell of raw length $d$ insert blank strips of length $j v_{j-1} d$ each. The total expanded length is at most $1+\sum_{j\ge1}2jv_{j-1}<\infty$ by induction. For fixed $R$, choose $j>R$. In every later array each point's $Rw_f$ neighborhood stays within its own stage $j-1$ copy and its guards, by construction. The finitely many earlier arrays cost a finite bound as well.

Consider a prescribed binary prefix of length $d$ in the raw construction. Conditional on it, the probability of reaching a complete leaf with $\tau-d\in[L,U(L)]$ tends to zero uniformly as $L\to\infty$. A path already dropped or completed by depth $d$ contributes zero. Otherwise the current stage $j$ and number $d'$ of bits consumed in that stage are known. Any contribution has $B_j\ge L$, so $j\to\infty$ uniformly. If the next successful trial has remaining distance $p=n_{j,i}-d'\ge L/2$, there is at most one candidate with $p\le U(L)$ by the spacing rule, since $d'\le n_{j,i}$ and $L\le2n_{j,i}$. Its conditional probability is at most $2^{-\min(j,L/2)}$ from the unexposed bits. If $0<p<L/2$ then $B_{j-1}\ge L/2$ is necessary. Thus $n_{j,1}\ge4L$, leaving at most one trial this close. On its success the fresh stage $j-1$ must contribute depth in $[L/2,U(L)]$. Its stopping depth $n$ must be at least $4L/9$ since the remaining depth is at most $n/8$. There is at most one such $n\le U(L)$ by spacing, with probability at most $2^{-(j-1)}$. This proves the prefix assertion.

Put $s=Rw_f$. For $s\le1$ cover the raw preimage of the tested interval by at most four dyadic cells of common length $2^{-d}\in[s,2s)$, possible because all insertions expand distances. Eligible weights lie between $s/(RG(R))$ and $s/R$. Thus $\tau-d$ lies in $[L,U(L)]$ for $L=\log_2 R$. For large $R$ every contributing leaf is contained in its covering cell. The prefix assertion bounds its total with the others by $o(s)$. For $s>1$ the same conclusion follows from total mass at most one when $s\to\infty$. On a subsequence $1<s\le C$ use the whole unit interval and $L=\log_2(R/C)$ with the following minor adjustment for rapidly growing $G$. Choose the trial spacing from the outset with $U(L)=2L+\log_2 G(2^{2L+2})+4$, which dominates the earlier choice and covers $R\le 2^{2L+2}$ eventually for each fixed $C$. All preceding bounds hold with this larger function. This proves (388). $\square$

The construction permits arbitrary rescaling of each whole array and translation to high positions. It does not impose $w_i=\log q_i$ and $x_i=S(q_i,b_i)\log q_i$. It demonstrates why the dependence on the actual count function in (381) matters. No fixed choice of $G$ made before specifying the arrays gives a purely geometric exclusion.
