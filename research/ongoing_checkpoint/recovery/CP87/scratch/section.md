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
