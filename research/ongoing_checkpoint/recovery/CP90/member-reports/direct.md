# CP90 · Direct jump criterion
Member-reported working mathematics, pending review. Protocol and paper read. No credit gauge. Coordinator handles sync. This file records mathematical state, checks and reopeners.

**Direct reading.** In the paper's notation $t_e=W_e+d_e/2+O(d_e/S_e)$ and $W_e=S_e d_e$, with $d_e=\log p_e$. A strict face has $t$-span $<kD_E$, $D_E=\sum_e d_e$. For any fixed $m$, unbounded jumps furnish arbitrarily late strict faces or blocks of size $[m,2m-2]$. Here $D_E=O_m(L)$ with $L=\log T$ and $T=\max_E t_e$. Distinct bases and at most one base for each exponent $a\ge2$ in this window. A cut cannot force the higher events to cluster on their own total mass scale if a single large fresh event absorbs them. The proof burden remains a *simultaneous* arithmetic exclusion in the resulting window. No inference of pairwise finiteness.

**First failed bound.** For $s$ distinct samples $d_i=T/S_i+O_{m,k}(Ld_i/T)$, Dirichlet pigeonholing on $\sum r_i/S_i$ with $|r_i|\le R$ gives only $|\sum r_i d_i|\ll_{m,k} L/R^{s-1}+L^2R/T$. To reach the intrinsic error requires $R\asymp(T/L)^{1/s}$, while using prime independence via a direct integer gap costs $\exp(-R\sum d_i)$. Even arbitrarily large *fixed* $s$ does not help. Next investigate common-variable simultaneous approximation and compare with the current document and ledger. No empirical checks needed for this calculation.

**After active comparison.** §1.2 confirms transfer with level loss, §2.3 records independent higher occupancy, §2.4 separates (56) from the full goal. The failed ledger's generic integer-gap and height objections apply to the first direct estimate. Distinct question from §§7.2, 8.6, 9.8 and 11.3: can products on a fixed list of shifts replace many translates in the monodromy estimate? With fixed $r$ and degree $K$ the monomial count is $\asymp_r K^{r-1}$. A target $o(A)$ for every fixed sufficiently large $r$ could exclude density by elementary averaging. Current obstruction is Taylor length $KA/\log R$ to kill the leading $U^K$ at a continuation radius $R$ whose binomial growth costs $RD$. Need both an inexpensive continuation and a nonvanishing lower estimate. This direction alone would address only (56), not WSC.

**Budget check.** Product lifts with degree $K$ cost leading terms $e^{\Theta(K A)}$. With $M\asymp_r K^{r-1}$ phase amplitudes, the §7.2 binomial-continuation method costs continuation radius $R\asymp M$ for monodromy inversion and Taylor length $\gg K A/\log R$, not $o(A)$ for $K\to\infty$ at fixed $r$. In linear combinations of many tests on $r$ shifts, if there are $s$ holes and $L>s$ rows with coefficients $\le e^{\beta A}$, pigeonholing the hole columns costs combination coefficients about $e^{s\beta A/(L-s)}$. Nonvanishing via ordered size gaps between the $L$ test values still needs total spread $\gtrsim s\beta A$ in their negative logs, reproducing the full minor cost of §8.6. Next re-examine analytic continuation *before* elimination and the proof burden for the independent sparse case.

**New route for (406), conditional on small determinants.** Write $A_i=u_i e_i$, $B_i=v_i d_i$ as in §11.2. If $|D_{ij}|=|A_iB_j-A_jB_i|\le U=(\log X)^\gamma$ and $K\le U$, normalize by any two reference pairs. Coordinates of every $(A_i,B_i)$ are rational with numerators and denominator $\le U$. Use $X(A_i-RB_i)/R=B_i\log(R\rho_i)+O(B_i\log^2 X/X)$. Eliminating the additive constants by $\alpha,\beta$-null combinations produces rational logarithm pairs with heights $O(U^2\log U)$ on a shared line of slope $-B_1/B_2$, with errors $X^{-1+o(1)}$. If these logarithms have high rank then §11.2 interpolation at scale $E=\log X$ may force a very small rational approximant to $B_1/B_2$. Low rank needs analysis, including possible multiplicative dependence of the labels. Stage not yet verified.

**Low-rank resolution plan.** For $i\ge3$ define $\alpha_i=D_{i2},\beta_i=D_{1i}$, $t=B_2/B_1$, $y_i=\log\rho_i$. Then $X_i=\alpha_i(y_i-y_1)$, $Y_i=\beta_i(y_i-y_2)$ obey $X_i+tY_i=O(X^{-1+o(1)})$ when $t=O((\log X)^{O(1)})$. If the pairs span dimension at least $n$ over $\mathbb Q$, §11.2 interpolation forces a character collision, which by rational isolation and $B_i<X^{0.8}$ implies $t$ is a small rational. In bounded dimension the $y_i$ also have bounded dimension, hence a short rational relation among $(y_i-y_1)$. But $(y_i-y_1)/(y_2-y_1)=t\beta_i/(\alpha_i+t\beta_i)+O(X^{-1+o(1)})$ with distinct poles. Thus $t$ is within $X^{-c}$ of some bounded degree algebraic number of polylogarithmic size. A direct quantitative Gelfond–Schneider via determinant on $(m+n\theta,a^m b^n)$, $\theta$ irrational algebraic and $a,b$ small rationals, should force it rational. Use §3.2 Lemma 69 with $IJ\asymp B^2$ rows, $I=B^{1.6},J\asymp B^{0.4}$, then heights and analytic Taylor costs are $o(B^2)$ even after field norm. Next derive a contradiction for $t$ small rational by second-order comparison and spacing of exponent denominators.

## Small determinants in (406) cannot persist
**Written, member-reported, pending review.** In Theorem 167 fix $\epsilon,\delta$ as there. Put $E=\log X$, $U=E^{1/20}$. For $K\le\exp(U)$, every subset of pairs in the residual strip (outside (404)) with all $|D_{ij}|\le U$ has at most 32 members, uniformly in $R$ as $X\to\infty$. The exponent $1/20$ is chosen for margins. This rules out a specific part of the small-determinant alternative (406), without asserting a supply of ratio repetitions.

Suppose 33 such pairs exist along $X\to\infty$. Use §11.2 notation $A_i=u_i e_i$, $B_i=v_i d_i$ for $\rho_i=d_i/e_i$, and write $y_i=\log\rho_i$. We have $\log p_i>X^{1/4-\epsilon}$, $\log q_i<X^{3/4+\epsilon}$ from the strip and $X^{1/4-\epsilon-o(1)}\le B_i\le X^{1/2+\epsilon/2+o(1)}$ using $v_i\log q_i=X+O(\log X)$ and $\log q_i\ge X^{(1-\epsilon)/2}$. The labels are distinct and $D_{ij}\ne0$ as established after (406). Normalize by choosing $B_1$ largest. Write
$$
 t=B_2/B_1,\qquad \alpha_i=D_{i2},\qquad \beta_i=D_{1i}\quad(i\ge3).
$$
Then $D_{12}(A_i,B_i)=\alpha_i(A_1,B_1)+\beta_i(A_2,B_2)$. In particular $|\alpha_i+t\beta_i|=|D_{12}|B_i/B_1\ge X^{-o(1)}$: for $j\ne1,i$, (406) gives $B_i/B_1=(1+o(1))|D_{ij}/D_{1j}|\cdot |(y_1-y_j)/(y_i-y_j)|$, and distinct labels differ in logarithm by $\gg K^{-2}$. The same bound holds for $t$.

The line before (406) gives $X(A_i-R B_i)/R=B_i(\log R+y_i)+O(B_i E^2/X)$. Eliminate the two reference pairs using the displayed integer coefficients, and divide by $B_1$. Thus
$$
 x_i+t z_i=O(U E^2/X),\qquad
 x_i=\alpha_i(y_i-y_1),\qquad z_i=\beta_i(y_i-y_2).
$$
The $x_i,z_i$ are logarithms of positive rationals of heights at most $2U^2$. No nonzero integers $j,k$ (or one of them zero) of size at most $E^{O(1)}$ can have $j-kt=0$. Otherwise $B_1$ divides $k B_2$, hence also $k D_{12}$, which is too small. In particular
$|j-kt|\ge1/B_1\ge X^{-1/2-\epsilon/2-o(1)}$ for such a nonzero pair.

**Large rank.** If the $(x_i,z_i)$ span dimension at least 30 over $\mathbb Q$, choose 30 independent pairs. Apply the interpolation fact in §11.2 to the generators $(\exp z_i,\exp x_i)$ and slope $-t$, with accuracy parameter $E=\log X$, box $B=\lceil E^{1/10}\rceil$, and $H_1=H_2=2U^2$. To be explicit, the same proof applies with these sizes because $B^{30}\ge E^3$, $B^2 H_1H_2=o(E)$, $N_j=\lfloor\sqrt E\rfloor$, $N_1N_2\sim E$, and the errors are at most $e^{-E/2}$. Thus for some $(j,k)\ne(0,0)$ of size at most $\sqrt E$ and integers $|l_i|<B$ not all zero,
$$
 0=\sum_i l_i(jz_i+k x_i)=(j-kt)\sum_i l_i z_i+X^{-1+o(1)}O(1).
$$
We used the original smaller errors here. The resulting bound $|\sum l_i z_i|\le X^{-1/2+\epsilon/2+o(1)}$ forces the sum to vanish, since it is a rational logarithm of height $O(BU^2)=o(E)$, and a nonzero such logarithm has size at least $e^{-o(E)}$. Similarly $\sum l_i x_i=0$, a contradiction.

**Small rank.** Now $y_i-y_1$ for $i\ge3$ have rational span of dimension $\le29$ by projection and division by $\alpha_i$. Take a nontrivial exact relation among the first 30 such differences, with coefficients $m_i\in\mathbb Z$ of size $E^{O(1)}$. Indeed their prime valuation vectors have entries $O(U)$ and the same rational dependencies by unique factorization. On a minimal dependence take the maximal minors on independent rows. The approximation above gives
$$
 \frac{y_i-y_1}{y_2-y_1}=\frac{t\beta_i}{\alpha_i+t\beta_i}+O(X^{-1+o(1)}).
$$
Consequently the integer polynomial
$$
 P(T)=\sum_i m_i T\beta_i\!\prod_{j\ne i}(\alpha_j+T\beta_j)
$$
over these 30 indices has degree $\le30$, coefficients $E^{O(1)}$ and $|P(t)|\le X^{-1+o(1)}$. It is nonzero since the nonzero poles $-\alpha_i/\beta_i$ are distinct by $D_{ij}\ne0$. Some complex root $\theta$ has $|\theta-t|\le X^{-1/31}$ by factorization. Every conjugate of $\theta$ has modulus $\le E^{O(1)}$ and the leading coefficient of $P$ times $\theta$ is an algebraic integer.

**Elementary two-log estimate on this scale.** First suppose $\theta$ irrational. Fix any index $i\ge3$, $a=\exp(z_i)$ and $b=\exp(-x_i)$, so $|\log b-\theta\log a|\le e^{-E/32}$ eventually. Both rationals are nonunits (meaning distinct from 1) of heights $\le 2E^{1/10}$. Their logarithms are rationally independent, since otherwise $\log b/\log a$ is a ratio of two integers of size $O(E^{1/10})$ by taking a prime valuation, contradicting $|x_i+t z_i|\le X^{-1+o(1)}$, the lower bound on $|j-kt|$ and $|z_i|\ge e^{-o(E)}$.

Use the inherited translation rank lemma (§3.2 Lemma 69) on
$$
 \{(m+n\theta,a^m b^n):0\le m,n<C\},\quad
 C=\lfloor E^{2/5}\rfloor,\quad I=\lfloor C^{3/2}/3\rfloor,\quad J=\lfloor C^{1/2}\rfloor,\quad D=IJ .
$$
Both projections are injective by the two independence properties. Since $C^2>2D$, on the doubled set ($m,n<2C$) choose a nonsingular $D$-row minor of the $x^j y^k$ columns with $0\le j<I$, $0\le k<J$. At every conjugate the entries have log-positive sizes $O(I\log E+JC E^{1/10})=o(D)$. The same bound suffices for the log of a common rational integer multiplier making all entries algebraic integers, using the leading coefficient of $P$ to power $I$ in absolute value and the denominators of $a,b$ to power $2CJ$. The determinant therefore has modulus at least $e^{-o(D^2)}$ by the nonzero integral norm, bounded degree and the determinant bound at the other conjugates.

For $w=m+n\theta$ in those rows, replace each entry by $w^j\exp(k w\log a)$ with error $\le e^{-E/33}$. Here $|w|\le 4C$ and $|k w\log a|\ll JC E^{1/10}=o(D)$. Truncate the exponential to powers of degree $<\lfloor D/3\rfloor$. The error is $\le e^{-D}$ by the factorial bound with $I\log E=o(D)$, and the approximating columns have rank $\le D/2$ since all are polynomials in $w$ of degree $<D/3+I$. Hence in the determinant expansion at least $D/2$ columns must be errors of size at most $2e^{-D}$. Since all other entries are $\le e^{o(D)}$, this contradicts the preceding lower bound. This proves the claimed exclusion for irrational $\theta$ without an external transcendence measure.

Finally a rational $\theta$ has numerator and denominator $E^{O(1)}$ by the rational root theorem. Hence $\theta\ne t$ and $|\theta-t|\ge X^{-1/2-\epsilon/2-o(1)}$. The original equation $|x_i+t z_i|\le X^{-1+o(1)}$ and $|\theta-t|\le X^{-1/31}$ force $x_i+\theta z_i=0$: after clearing the denominator this is a rational logarithm. To justify the needed isolation even if the denominator is a large power of $E$, apply (146) from §3.2 to the two rational bases $\exp x_i,\exp z_i$, with exponents $E^{O(1)}$. A nonzero value is bounded below by $\exp(-O(E^{1/5}\log E))$, impossible. Thus $|t-\theta|\,|z_i|\le X^{-1+o(1)}$ contradicts the spacing bound. This completes the proof.

**Consequence.** In particular one may replace the determinant restriction by $K\le E^{1/100}$ and $LM\ge X/E^{1/100}$, because $R B_i^2/X\ll K^2 X/(L_iM_i)$ and $|y_i-y_j|\le 2\log K$, giving $|D_{ij}|\ll E^{3/100}\log E\le U$ eventually. Elsewhere Theorem 167 still applies. The gap is the remaining part of (406) and especially a supply of repeated ratios. No WSC implication is claimed. Checks are symbolic inequalities above only.
