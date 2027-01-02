# CP91 independent attempt

Direction: original WSC by subtraction of neighboring powers and simultaneous small-height rational targets. Member-reported working mathematics, unreviewed. NOT YET. Credit balance not visible. No scripts. First question is how to recover arithmetic precision at moving exponents without a rate of divergence.

Take $x_i=b_i\log p_i$, $R_i=p_i^{b_i}/p_1^{b_1}$, $c_i=b_i(1-p_i^{-1})/(b_1(1-p_1^{-1}))$, $h=x_1$. Then $R_i\log R_i=h(c_i-R_i)+O(e^{-X+O(\log X)})$. As analytic functions of $h$, the $R_i$ start from 1 at 0 and have Taylor coefficients rational in $c_i$. With a common root extraction of degree $d$ from neighboring exponents, the $v_i$ equal to ratios of lower prime powers have denominator dividing $P_1=e^{X/d+o(X)}$. Thus a multivariate polynomial of total degree $m<d$ evaluated on $(v_i)$ has denominator only $P_1^m$. Testing a high Taylor order using $\binom{n+m}m$ coefficients runs into $c_i$ heights times the order and analytic continuation losses from $0$ to $h\asymp X$. Looking for a way round this. No conclusion yet.

At comparable $b_i$ choose $B=\min b_i$ and put $U_i=p_i^{b_i-B}$, ordinary integers of log size $\le(\max b_i-B)\max L_i$. Then $U_iL_i=T p_i^{-B}(1-1/p_i)+O(X^{O(1)}p_i^{-B})$. Hence we can reduce one side's coefficient cost to $o(X)$ when $\max b_i/B\to1$, but $p_i^{-B}$ on the other side still costs $\sim X$. For simultaneous hits without comparability, touching a common tangent only retains the $X$-sized denominator cost. Working on analytic approximants with asymmetrical support. No claim.

Actual weighted shifts when $L_i\gg b_i$ give
$$
p_i^{b_i}\log(p_i-k)=p_i^{b_i}L_i-\sum_{j=1}^{b_i}\frac{k^j p_i^{b_i-j}}j+O\left(\frac{|k|^{b_i+1}}{p_i}\right)
$$
uniformly at $|k|\le p_i^{1/(2b_i+2)}$. The harmonic denominator is at most $\exp(O(b_i))$. Equivalently $\sum_{k=1}^{b_i}(-1)^{k-1}\binom{b_i}{k}\log(1+k/p_i)$ has leading term $(b_i-1)!p_i^{-b_i}$. It can be represented exactly by integrating $(b_i-1)!/(p_i+\sum t_j)^{b_i}$ on $[0,1]^{b_i}$. At a hit the latter after factorial normalization is $\sim L_i/T$ whenever $b_i^2=o(p_i)$. But to recover full $T$ cancellation one would need nonlinear products with $L_j$ or an arithmetic coupling of the shifted logarithms across distinct primes. No such coupling yet. As a secondary check, expressing every prime as a product of few rationals of tiny real log and bounded height requires unusually large linear relations among their divisor vectors. Full rank alone cannot give this.
