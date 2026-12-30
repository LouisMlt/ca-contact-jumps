
## 8. Checkpoint 86 — Offset laws and recurrence of local prime patterns

**Goal ledger — NOT YET.** No unconditional resolution and no prime counterexample. In the diffuse case we replace the two positive lower bounds of (347) by prescribed incoming densities with complementary outgoing lower bounds, matching frequencies of earlier local patterns and equidistribution even inside individual unit cells. One can continue from *any* earlier pattern of positive limiting probability. A short range of weight ratios or an exponential law suffices for the new dichotomy. The comparable case has a different all-large-scales test in §8.5. Section 8.6 addresses missing translates in (56). The light cardinality obstruction remains separate.

### 8.1 From spatial cancellation to the event centers

Write $x_e=W_e$, $m=D_E$, $\mathbb E$ for the root law $w_e/m$ on a high finite higher-only list $E$ with distinct bases, and $\mathrm e(t)=\exp(2\pi i t)$. In §§8.1–8.4 assume finite $M$ at fixed radii and $D(t)=o(t)$ unless explicitly weakened. Take height limsup **first** at each fixed $R$, then $R\to\infty$. Lists and marks may vary with height. Put
$$
 z_{ef}=(x_f-x_e)/w_e,\qquad
 G_e(x)=R^{-1}g_e((x-x_e)/w_e).
$$
Profiles $g_e$ may be complex, uniformly bounded, supported on $[-TR,TR]$, $T\ge1$ fixed. Constants may depend on fixed profile bounds, $T$ and $M(1)$. Two estimates will be used repeatedly.

* A sublist of weights $\le v$ in an interval of length $s$ has mass $O(s+v)$. Select disjoint intervals of radii $w_e/2$ heaviest first, deleting intersecting intervals. A selection charges at most $(M(1)+1)w_e$ eventually. The selected lengths sum to at most $s+v$.
* A band $(v/2,v]$ in length $C Rv$ has at most $1+D(2CR)$ members eventually by recentering at its heaviest. Write $\Delta_R=(1+D(C_T R))/R$ with $C_T=20(T+2)$.

**Theorem 135 (written, coordinator-checked).** Let $B_f=\sup_{u\ge w_f}|\sum_{w_e\ge u}G_e(x_f)|$. Then
$$
 \mathbb E B_f^2=o(1) \tag{353}
$$
for mean-zero profiles with Lipschitz constant $O(1/R)$. It also holds for profiles with Lipschitz constant $O(1/\ell)$ and integral over *every interval* bounded by $O(\ell)$, where $\ell=o(R)$ and $\ell\ge1$. For $\ell<1$ the second version holds if $Q_R(2/\ell)=o(1)$, where
$$
 Q_R(K)=\frac1{Rm}\sum_e\sum_{\substack{w_e/K\le w_h\le w_e\\ |x_h-x_e|\le C_T Rw_e}}w_h .
$$
For $g_e(z)=a_e(z/R)\mathrm e(\xi_e z)$ with uniformly bounded Lipschitz envelopes and arbitrary sender frequencies $\alpha\le|\xi_e|\le\beta$, $0<\alpha\le\beta$, $R\alpha\ge1$, with **only** $M(1)<\infty$,
$$
 \mathbb E B_f^2\ll (R\alpha)^{-1}+Q_R(2\max(1,\beta,\beta/\alpha)). \tag{354}
$$
Under the usual assumptions $Q_R(K)\ll(1+\log K)\Delta_R$ by counting heavier senders at each $h$. No span hypothesis is needed. Senders can carry arbitrary scalar coefficients of modulus at most one, chosen for the whole test before selecting a recipient.

**Proof.** Write $F=\sum_eG_e$. For $w_h\le w_e$, overlap requires $|x_h-x_e|\le2TRw_e$. In the mean-zero case subtract the heavy factor at $x_h$ in the integrated product. Its modulus is $O((w_h/R)(w_h/w_e))$. The sum is $O(m\Delta_R)$ by summing geometrically over heavier bands at each $h$. For the second version integrate by parts on the lighter support. Before division by $R^2$ the primitive is $O(\ell w_h)$ and the heavier variation is $O(Rw_h/(\ell w_e))$, with a possible boundary term $O(\ell w_h)$. This adds $O(m\ell/R)$ by packing the lighter neighbors at each $e$.

For oscillation, at $w_e\ge2(\beta/\alpha) w_h$ the absolute phase derivative in cycles is at least $\alpha/(2w_h)$. Integration by parts against the product of envelopes, of total variation $O(R^{-2})$, costs $O(w_h/(R^2\alpha))$. Pack the $h$ as above. The other pairs cost $O(mQ_R(K))$ by absolute integration, with $K$ from (354).

Here is the transfer missing from the interim report. Fix a nonnegative Lipschitz probability kernel $\phi$ on $[-1,1]$, extended by zero as a Lipschitz function. Compare the prefix at $x_f$ to $\phi_r*F(x_f)$, where $\phi_r(t)=\phi(t/r)/r$. In the mean-zero case take $r=Ru$. The retained terms differ by $O(u/(Rw_e))$ each, costing $O(\Delta_R)$ by a geometric band sum. For $w_e<u$ subtract the value of the averaging kernel at the sender center, giving $O((w_e/u)^2/R)$ per term, supported within $(T+1)Ru$ of $x_f$. Weights below $u/B$ cost $O(1/B)$ by packing. The remaining finitely many bands cost $o_B(1)$ by recentering at radii $O_T(BR)$. Send $B\to\infty$ last.

For oscillation first increase $u$ if needed to $(K/2)w_f$. Take $r=u/\beta$. Retained terms again cost $O(u/(Rw_e))$ each. Averaged omitted terms cost $O(R^{-1}\min(1,w_e/(\alpha r)))$ by parts, including the derivative of $\phi_r$. For $w_e<r/R$ packing within $(T+1)r$ costs $O(1/(R\alpha))$ in total. For $w_e\ge r/R$ contributing centers are within $(T+1)Rw_e$ of $x_f$. To treat these terms without $D$, let $A_f^c$ be the supremum of the count under this last distance restriction divided by $R$ in any band $[v,Kv]$, $v\ge c w_f$, $0<c\le1$. Then
$$
 \mathbb E(A_f^c)^2\ll (1+1/(cR))Q_R(K).
$$
Expand into all possible sender pairs of ratio at most $K$, charging their common recipients to the lighter $h$ by packing $O(Rw_h+w_h/c)$ mass. The initial cutoff change and the intermediate range $\alpha r\le w_e<u$ each cost $O(A_f^1)$ since $\alpha r\ge w_f$. Above $u$ sum geometrically against $A_f^1$. Below $\alpha r$ the bands $[c\alpha r,2c\alpha r)$, $c=2^{-j}$, $j\ge1$, cost $O(cA_f^c)$ each. Their root $L^2$ norms sum to $O(\sqrt{Q_R(K)})$.

For the bounded-primitive version use $r=\ell u$, raising $u$ first to at least $w_f/\ell$ if $\ell<1$, at cost $A_f^1$ with $K=2/\ell$. The same bounds apply with $\alpha=\beta=1/\ell$ by the Lipschitz and primitive hypotheses, using integration by parts on the averaging kernel. At $\ell\ge1$ use $K=2$.

In every comparison $r\ge w_f$. For $P_f$ the supremum of centered averages of $|F|$ there over radii $\ge w_f$, select a witnessing interval for each $P_f>t$ and retain disjoint intervals greedily in decreasing radius. Selected radius $r$ charges weight $O(r)$, since deleted centers have weights $\le r$ and lie within $2r$. On that interval the integral on $|F|>t/2$ is at least $rt$. Hence
$$
 \sum_{P_f>t}w_f\ll t^{-1}\int_{|F|>t/2}|F|.
$$
Integrating against $2t\,dt$ gives $\sum w_fP_f^2\ll\int|F|^2$. The smoothed values are bounded by $2\|\phi\|_\infty P_f$. This proves both estimates. $\square$


**Corollary 136 (written, coordinator-checked, duality and individual cells).** For prescribed $|c_f|\le1$ and tags $u_f\ge w_f$ define
$$
 \mu_e(B)=\frac{1}{Rw_e}\sum_{f:\,u_f\le w_e,\ z_{ef}\in B}w_fc_f .
$$
For any one of the vanishing bounds above, $\mathbb E_e\sup_{g_e}|\int g_e\,d\mu_e|=o(1)$ over that profile class. Choose near maximizers and phases independently at the senders, transpose the sum, and apply Cauchy–Schwarz to $B_f$. Thus outgoing frequencies can be optimized at each sender, whereas the incoming frequency assignment precedes the root choice. For example $\alpha=1$ allows $\log^+\beta=o(1/\Delta_R)$.

Partition $[-TR,TR]$ into whole cells $C_{ej}=a_e+\ell[j,j+1)$, with arbitrary translations per sender and discarded end fragments. Put $\mu_{ej}(I)=\mu_e(a_e+\ell(j+I))$, $\mu_{ej}=\mu_e(C_{ej})$. For $\ell=o(R)$, $\ell\ge1$, or also for $\ell<1$ if $Q_R(B/\ell)=o(1)$ for every fixed $B\ge2$,
$$
 \mathbb E_e\left[\sum_j\sup_{I\subset[0,1)}
 |\mu_{ej}(I)-|I|\mu_{ej}|+\sum_j|\mu_{e,j+1}-\mu_{ej}|\right]=o(1). \tag{355}
$$
Here $I$ ranges over intervals and both cells of each adjacent pair must be present. With $\ell=1,a_e=0$ the cell index is exactly $\lfloor W_f/\log p_e\rfloor-S_e$.

Indeed test on each cell by an arbitrary unit phase times the centered interval indicator in cell coordinates. For the second sum test by a sum of arbitrary phases times differences of adjacent indicators. These functions have integrals $O(\ell)$ over every interval by centering or telescoping. Convolution with the uniform probability on $[-\tau\ell,\tau\ell]$ gives admissible profiles on support enlarged to $T+1$ (still within the slack in $C_T$) and Lipschitz constant $O(1/(\tau\ell))$. Discard recipients with $w_f>w_e/B$ if $\ell\ge1$, or $w_f>\ell w_e/B$ otherwise, at mean cost $o_B(1)$ by $Q_R$. The remaining mass affected by smoothing is $O_T(\tau+1/B)$ by packing on $O_T(1+R/\ell)$ strips of width $2\tau\ell w_e$. Pass to the limits before $B\to\infty$ and $\tau\downarrow0$. This proves (355).

**Nonlinear version.** For fixed degree $d$ one may replace the phase in (354) by $P_e(z/R)$ with the largest absolute nonconstant coefficient between $V$ and $V'$, $V\to\infty$, for an $o(1)$ conclusion in incoming $L^1$ and outgoing dual mean, provided $Q_R(K)=o(1)$ at every fixed multiple $K\ge2$ of $\max(1,V'/R,V'/V)$. Normalize by the coefficient maximum and smoothly cut out derivative modulus $\le\tau$, retaining modulus $\ge2\tau$. Removed sets have $O_d(1)$ components and length $o_{\tau\downarrow0}(1)$ uniformly on $[-T,T]$ by compactness, since a limiting normalized derivative has only finitely many zeros. Their outgoing cost is $o_\tau(1)+O_d(1/R)$ by packing, also bounding the incoming $L^1$ loss by reversal. On retained supports take $\alpha=\tau V/R$, $\beta=C_{T,d}V'/R$. On separated pairs the difference derivative in $x$ has modulus at least $\alpha/(2w_h)$ and is monotone on a bounded number of pieces. On each, the reciprocal has variation $O(w_h/\alpha)$, giving the same integration by parts bound, also for the individual kernel averages. The envelope constants can depend on fixed $\tau$. Send $\tau\downarrow0$ last. Thus nontrivial fixed Fourier modes of $(z,z^2/R,\ldots,z^d/R^{d-1})$ vanish under the usual hypotheses, and those of $(z,\ldots,z^d)$ vanish with the additional $Q_R$ condition at multiples of $R^{d-1}$.

### 8.2 Incoming rank and the extremal density

Fix a nonnegative Lipschitz probability density $g$ on $[-1,1]$ vanishing at the endpoints. Here $G_e(x)=g((x-x_e)/(Rw_e))/R$. Order the list by decreasing weight, with $i<j$ meaning earlier. Define
$$
 F_R=\sum_eG_e,\quad H_e=\sum_{i<e}G_i,\quad
 h_e=H_e(x_e),\qquad d_e=\frac1{w_e}\sum_{f>e}w_fG_e(x_f). \tag{356}
$$
Only in §§8.2–8.4, $d_e$ denotes outgoing density and $h_e$ incoming rank, distinct from the contact coordinates. In angular assertions the kernel $g$ is replaced by another fixed test $k$ at the same normalization. The incoming count uses the sender's scale throughout. By (353) and duality, in root $L^1$ each new total equals the corresponding $h_e$ or $d_e$ times $\int k$, up to $o(1)$. This holds with any fixed assignment of bounded endpoint marks on the opposite end and, on incoming sums, uniformly over weight prefixes. In these versions compare to the $g$ sum with the very same marks and truncation. First use $k-(\int k)g$ for Lipschitz $k$. Intervals follow by upper and lower smooth approximations with arbitrarily small integral difference, using absolute marks, $\mathbb E h=\mathbb E d=O(1)$ by packing, and then a finite mesh for uniformity on bounded intervals. Diagonal terms cost $O(1/R)$.

**Lemma 137 (written, coordinator-checked).** Suppose $\mathsf F$ holds. By Theorem 128 there are higher-only witnesses with $w_{\max}=o(m)$. Let $\lambda$ be the supremum of limiting mass/span among higher-only witnesses. It is finite and positive by packing. A diagonal realizes it. Call any such realizing sequence extremal. For every fixed interval $J$,
$$
 \sup_e\frac{1}{Rw_e}\sum_{w_f\le w_e,\ z_{ef}/R\in J}w_f
 \le\lambda |J|+o(1),\qquad d_e\le\lambda+o(1). \tag{357}
$$
Indeed, a fixed excess along increasing radii at arbitrarily high lists gives sublists of diverging size and higher limiting density. Upper step sums give the second assertion. More generally, mass in an interval of length $s$ for lists with $w_{\max}\le s/B$ is at most $(\lambda+o(1))s$ as height then $B$ tend to infinity, by the same diagonal argument.

For bounded $T$ and $|x-x_e|\le TRw_e$,
$$
 |H_e(x)-h_e|\ll_T (1+D(C_T R))/R=o(1)
$$
by Lipschitz variation and a geometric sum over heavier bands. At any $x$ the successive intervals $[H_e(x),H_e(x)+G_e(x)]$ tile $[0,F_R(x)]$ up to endpoints. On each positive-length piece $t=h_e+o(1)$ uniformly. The area measure $dx\,dt/m$ on this region projects onto the root law by the tile label. On extremal lists the horizontal support has length at most $m/\lambda+o(m)$ for each fixed $R$. Hence
$$
 \mathbb P(h\in I)\le |I|/\lambda+o(1),\qquad
 \mathbb E[1_{h\in I}d]=\int_I\mathbb P(h>t)\,dt+o(1) \tag{358}
$$
for bounded intervals $I\subset[0,\infty)$. For the identity transpose the outgoing sum to $f$ and use the tiling up to $h_f$ at $x_f$. Endpoint errors cost at most twice the uniform vertical displacement per endpoint. In fact for the angular interval $J$ the normalized incoming count at $f$ of earlier $e$ with $h_e\in I$ is
$$
 |J|\,|I\cap[0,h_f]|+o_{L^1}(1)
$$
by (353). A weight interval of senders further restricts $[0,h_f]$ to the corresponding contiguous subinterval of the tiling. This proves the prefix assertion with the correct endpoints.

Uniform integrability needed below follows already from $\int F_R^2=2\sum w_e h_e+o(m)=O(m)$ by the area comparison and packing. In fact $\mathbb E h^2=O(1)$ by transposing the expansion of $h_f^2$ into pairs $i\le j<f$: recipients for each pair cost $O(Rw_j)$ mass and for $i$ fixed the $j$ in range cost $O(Rw_i)$ mass. The same proof bounds the second moment of any fixed bounded angular count divided by $R$.

A useful tradeoff follows. For $0\le a<b<\lambda$ and $0<\eta<\lambda-b$,
$$
 \mathbb P(a<h<b,\ d\ge\lambda-b-\eta)
 \ \ge\ (b-a)\eta/\lambda^2-o(1). \tag{359}
$$
Indeed the integral in (358) is at least $(b-a)(1-b/\lambda)-o(1)$. Subtract $(\lambda-b-\eta)\mathbb P(a<h<b)$ and use (357). No identity $h+d=\lambda$ is asserted. $\square$


### 8.3 Transmission of arbitrary earlier local patterns

A fixed local test at $e$ is any bounded real function of the rooted list
$$
 \{i:\ K_0^{-1}\le w_i/w_e\le K_0,\quad |x_i-x_e|\le r_0w_e\},
$$
including exact prime and exponent data, for fixed finite $K_0,r_0$. Labels that are fixed functions of the events may be used. Local tests with several fixed nested steps are included by increasing the two constants. An independence test must recompute its graph at its own center. A list-dependent external coloring cannot silently be treated as intrinsic.

**Theorem 138 (written, coordinator-checked, conditional on failure).** For any prescribed countable family of such tests there is one extremal sequence on which their root means converge, say to $p_A$ for test $A$. For every fixed Lipschitz angular kernel $k$ of compact support the two quantities
$$
 \begin{split}
 &\mathbb E_f\sup_{u\ge w_f}\left|
 \frac1R\sum_{w_e\ge u}(A(e)-p_A)k(z_{ef}/R)\right|,\\
 &\mathbb E_e\sup_{0<v\le w_e}\left|
 \frac1{Rw_e}\sum_{w_f\le v}w_f(A(f)-p_A)k(z_{ef}/R)\right|
 \end{split} \tag{360}
$$
tend to zero for every test in the family. Bounded angular intervals are allowed as in §8.2. In particular the *same* pattern law occurs on both sides. For incoming prefixes the corresponding unmarked angular totals are equidistributed. For outgoing prefixes (360) compares to each prefix's own angular total.

**Proof, selection.** Normalize all tests to modulus at most one. Form the compact set of vectors of limiting test means on extremal sequences, using diagonal subsequences for closedness. Take its closed convex hull in the countable product of compact intervals. Maximize coordinates successively on the previous maximizing face. Nested compactness gives a single vector $p$ which is extreme. It belongs to the original set: for the first coordinate its maximizing face is the closed convex hull of original maximizers, since a fixed deficit has vanishing weight in any convex combinations approaching the maximum, and near maximizers approach the compact maximizing subset. Repeat for finitely many coordinates, then use compactness. Fix a realizing sequence.

Here and below an iterated $o(1)$ for a bounded quantity is uniform over all sufficiently high indices at each sufficiently large fixed radius. Call $b_e\in[0,1]$ slow if for every fixed $K_0,r_0$,
$$
 \mathbb E_e\sum_{i\text{ in the fixed rooted list}} |b_e-b_i|=o(1).
$$
Then
$$
 \mathbb E[b(A-p_A)]=o(1). \tag{361}
$$
To prove it, cut by a uniform threshold on $[0,1]$ into two colors according as $b_e$ exceeds the threshold or not. For a fixed auxiliary $r$ form the union of intervals $[x_e-rw_e,x_e+rw_e]$ in each color. Expected length of overlap is at most
$$
 2r\sum_{\substack{w_i\le w_e\\ |x_i-x_e|\le2rw_e}} w_i|b_i-b_e|=o_r(m)
$$
where here the error vanishes at fixed $r$ as height and then $R$ tend to infinity. Indeed bounded ratios use slowness and ratios $>K_0$ cost $O_r((M(2r)+1)m/K_0)$ before $K_0\to\infty$.

Split each union into connected components of lengths $s$. Total expected length is at most $m/\lambda+o_r(m)$ by the span and overlap bounds. Each component list has $w_{\max}\le s/(2r)$, hence mass $\le(\lambda+o(1))s$ by (357) as $r\to\infty$ last. Since masses add to $m$, lists with density bounded below $\lambda$ by any fixed amount carry vanishing expected mass. All remaining component lists with density tending to $\lambda$ approach the original compact set of test vectors: cardinality diverges, span is at most $s$, and any excess density over span contradicts maximality. For each fixed local test, restrict to $r>r_0$. A root sees the same list for this test unless its neighborhood crosses a color, which costs vanishing expected root mass by slowness.

Thus if (361) fails, pass to a diagonal with $r$ tending to infinity slowly, enforcing the fixed tests and estimates in order. Take the expected mass-weighted vectors of components in each color, normalized by that color's expected mass. Any limit for a color of positive limiting fraction belongs to the closed convex hull just constructed, by the preceding concentration (equivalently, test finite linear combinations of coordinates). Their mixture is $p$. Extremality forces each such limit to be $p$. Colors of vanishing fraction contribute zero. Averaging the threshold proves (361). By clipping and scaling, (361) also applies to slow real or complex quantities bounded in root $L^2$, since the clipped tails cost $O(1/B)$ in $L^1$ at level $B$.

**Proof, reversal.** The number of neighbors and reverse neighbors in a fixed bounded-ratio packet is bounded by a constant depending on $K_0,r_0$, by finite $M$ and recentering at the heaviest. Replacing a root by any of these neighbors therefore costs only a bounded factor in root-averaged errors. We need two small-band estimates.

1. At any recipient a fixed-factor band of senders above its weight costs $O_{K_0}(\Delta_R)$ in normalized count on a fixed angular range, by the dyadic bound.
2. At any sender a fixed-factor band of recipients below its weight costs $o(1)$ in normalized mass **uniformly in band location**. Discard $w_f<w_e/H_R$ with $H_R$ so large at fixed $R$ that $(M(TR)+1)/(R H_R)=o(1)$. For the finitely many remaining dyadic bands $(2^{-j-1},2^{-j}]w_e$ recenter to obtain a bound $2^{-j}(1+D(C_T 2^j R))/R$ each. Its supremum tends to zero by sublinearity. Only boundedly many bands meet a given fixed-factor interval.

Dualize the second absolute supremum of (360) by choosing thresholds $v_e\le w_e$ and signs $\sigma_e$ at each sender. Its transpose multiplying $A(f)-p_A$ is
$$
 b_f=R^{-1}\sum_{e:\,v_e\ge w_f}\sigma_e k(z_{ef}/R).
$$
This has bounded second moment by Lemma 137. Moving $f$ within a fixed packet changes common terms by $o(1)$ by Lipschitz variation summed over heavier bands. Eligibility can change only when $v_e$ is within a factor $K_0$ of $w_f$. Charge each changed term at the endpoint where eligible, enlarging the fixed angular support if necessary. After reversal its mean cost is $o(1)$ by estimate 2 and bounded packet degrees. Thus $b$ is slow.

For the first supremum the transpose with tags $u_f\ge w_f$ is
$$
 b_e=(Rw_e)^{-1}\sum_{f:\,u_f\le w_e}w_f\sigma_f k(z_{ef}/R).
$$
It is bounded by packing. Moving the sender within a fixed packet changes eligibility at mean cost $o(1)$ by estimate 1 after reversal. With the original eligible set kept, a center shift costs $O_{r_0,K_0}(1/R)$ by packing. A weight change by a factor $a\in[1/K_0,K_0]$ replaces $k(t)$ by $a^{-1}k(t/a)$. The difference has mean zero. Apply the dual of (353) with tags $u_f$ and marks $\sigma_f$, uniformly in the chosen dilations since the profile bounds are common. Hence this $b$ too is slow. Applying (361) twice proves (360). Supremum over bounded angular intervals follows by a finite mesh, controlling the omitted strips by the full absolute counts and §8.2. $\square$

**Scope of the selection.** At any fixed bounded ratio and radius the extremal list agrees with the full higher-prime neighborhood at all but $o(m)$ root weight. For clarity put $T=\min W$, $s=\operatorname{diam} W\le Cm$ and localize directly. In $[T,T+s]$ there are $O(\log(T+s))$ possible exponents, and at most $1+(T+s)^{1/2}O(1)$ bases per higher exponent, giving $s=O(\sqrt{T+s}\log^2(T+s))$. Thus $s=o(T)$. Each exponent contributes $O(1+s/\sqrt T)$ bases since successive weights differ by at least $T/q\gg\sqrt T$ there. Absorb the resulting $O(s\log^2 T/\sqrt T)$ in $s\le Cm$ to obtain $s=O(\log^2 T)$, sufficient here. The enlarged window by $O_{K_0,r_0}(w_{\max})$ still has distinct bases. Adding missing neighbors costs $o(m)$ mass by maximality, and bounded reverse degrees give the assertion. This does not justify adding unrestricted heavier senders. For fixed $R$ one may truncate to ratio $H$ before taking high lists: either direction loses $O_T((M(TR)+1)/(RH))$ in mean by packing the bottom tail by count and reversing. Thus all fixed bounded continuous functions of finitely many such totals can be included by countably many local approximations.


### 8.4 The short-ratio alternative and an exponential law

**Theorem 139 (written, coordinator-checked, conditional).** In the diffuse setting of §8.1 suppose $\mathsf F$ holds. Then either

1. for some $c>0$ at arbitrarily large fixed $R$ there are arbitrarily high higher centers with lighter higher neighbors of total mass at least $cRw_e$ in $|z_{ef}|\le R$ and $w_e/R\le w_f\le w_e$, or
2. the first configuration is absent and on **every** extremal sequence
$$
 \mathbb P(h>t)\longrightarrow \exp(-t/\lambda)\quad(t\ge0),\qquad
 \mathbb E|d-\lambda|\longrightarrow0. \tag{362}
$$
In the second case, for every fixed $T$, partition $[-TR,TR]$ into whole cells $C_j$ of length $1/R$ in $z$ coordinates, with arbitrary translations per sender. With $u_f=w_f,c_f=1$ in Corollary 136,
$$
 \mathbb E_e\sum_j|\mu_e(C_j)-\lambda/R^2|=o(1). \tag{363}
$$
In fact **every fixed power** $R^{-a}$, $a>0$, works as cell length, with $\lambda/R^{1+a}$ on the right inside the absolute value. Thus almost every sender has mass in almost every one of order $R^{1+a}$ consecutive cells, in the sense of a vanishing fraction of exceptions in root probability. The full unscaled polynomial phase conclusion of §8.1 holds in every fixed degree. Either the first configuration or even a positive outgoing lower bound over one fixed angular interval in the second gives $\mathsf F$ by a height diagonal. The first configuration has between $cR$ and $O(R^2)$ neighbors by packing. It need not be comparable in the sense of (294).

**Proof.** In the absence of 1, $Q_R(BR)\to0$ for every fixed $B\ge2$ and every fixed support constant. Otherwise one sender suffices, increasing the tested radius to $\max(B,C_T)R$ and adjusting $c$.

There is a useful amplification. At any fixed support size, apply the maximal band estimate for $A_f^1$ in the proof of (354) with $K=R$ and a sufficiently enlarged support constant. The maximal normalized incoming count in any band $[v,Rv]$ above $w_f$ tends to zero in root $L^2$. Split $[w_f,R^a w_f]$ into at most $\lceil a\rceil$ such bands and reverse the sum. This proves $Q_R(R^a)=o(1)$ for **every** fixed $a>0$, even though only the first power was tested. It gives the polynomial phase assertion immediately.

Fix an arbitrary subsequential root limit of $h$ in the stated limit order, with survival function $S(t)$. Tightness and a bounded density $\rho(t)\le1/\lambda$ follow from Lemma 137. Equivalently one can take diagonals with the fixed estimates below for each integer auxiliary radius and each required fixed ratio, since their height thresholds come after $R$. By (358) and (357),
$$
 S(t)\le\lambda\rho(t)\quad\text{a.e.}
$$

To reverse this inequality consider the ordinary line length of $\{F_R>t+2\epsilon\}$ for fixed $\epsilon>0$. At an auxiliary fixed radius $r$ color the intervals $[x_f-rw_f,x_f+rw_f]$ by $h_f\ge t$ or $h_f<t$. The union in the first color has length $m(S(t)/\lambda+o(1))$ and the uncovered part of the list span has length $o(m)$, where $r\to\infty$ **last**. Indeed the colors are slow for fixed packets: $h$ varies by $o(1)$ there by the estimate for $H$ and the bounded number of intervening dyadic bands, and threshold ties cost $o(1)$ by (358). The overlap of the two unions is negligible by the same bounded-ratio and $M(2r)$ argument as in (361). Each union needs length at least its mass divided by $\lambda+o(1)$ by the component bound. Their combined length is at most the extremal span plus negligible errors, proving the assertions without any extreme vector selection.

On a low-color interval containing $x$ the contribution to $F_R(x)$ from senders heavier than $f$ is $h_f+o(1)$ by the variation estimate. For fixed $B\ge2$ the contribution from $w_f/(BR)\le w_e\le w_f$ has square bounded pointwise by
$$
 \sum_{1/(BR)\le w_i/w_j\le BR} G_i(x)G_j(x).
$$
Its integral is $O(mQ_R(BR))$ by overlap and the pair bound from §8.1. This estimate holds even if the covering $f$ varies with $x$. Finally any contributing $e$ below $w_f/(BR)$ has $|x_e-x_f|\le(r+1)w_f$. The union of their supports over all $f$ has length at most $2(M(r+1)+1)m/B$ by the count bound. Send $B\to\infty$ after the radius limit at fixed $r$, then $r\to\infty$. The support outside the list span costs $o(m)$. Consequently
$$
 \limsup |\{F_R>t+2\epsilon\}|/m\le S(t)/\lambda .
$$
By the area comparison in Lemma 137, for $0<a<b$ the limiting integral of $|\{F_R>y\}|/m$ over $[a,b]$ is $\int_a^b\rho(y)\,dy$. Bound it by $(b-a)S(a-2\epsilon)/\lambda$ for $0<2\epsilon<a$. Continuity and differentiation give $\rho\le S/\lambda$ a.e. Hence $S'=-S/\lambda$, $S(0)=1$. All subsequential limits agree. Bounded second moments give $\mathbb E d=\mathbb E h\to\lambda$, and (357) gives the $L^1$ conclusion.

For (363) discard recipients of ratio $w_e/w_f<BR$ at mean cost $o(1)$. Each remaining cell has mass at most $(\lambda+o(1))/R^2$ by the interval bound after (357), since its physical length is $w_e/R$ and its largest retained weight at most $w_e/(BR)$. Here $B\to\infty$ last. End fragments obey the same upper bound by enlargement. By angular convergence and (362) the total over $[-TR,TR]$ tends in root $L^1$ to $2T\lambda$. The sum of positive excesses tends to zero by the cell bounds, hence so does the sum of deficits. For the finer meshes repeat with threshold $BR^a$, using the amplification at power $a+1$. $\square$

**Corollary 140 (written, coordinator-checked, recurrence and proof burden).** Take any prescribed radii tending to infinity. In the general diffuse case, from any positive-probability fixed local restriction in Theorem 138 one can continue at every sufficiently large radius to an incoming value in a prescribed open subinterval of $(0,\lambda)$ about $t$ and outgoing value at least $\lambda-t-\epsilon$, for any $\epsilon>0$. In case 2 of Theorem 139 one may prescribe **any** $t>0$, with outgoing value within $\epsilon$ of $\lambda$. In both cases each of finitely many prescribed earlier tests can simultaneously be required to have its limiting proportions (360) to any fixed positive accuracy, together with the angular and cell conclusions (353), (355), and in case 2 also (363). The assertion for (353) uses a fixed finite collection of sender assignments, with errors tending to zero in the specified limit. Thus a single sequence of roots can realize a prescribed succession of such tests at every member of a sufficiently thinned subsequence. There is no claim of success at all original radii.

Indeed use a bounded Lipschitz cutoff in $(h,d)$ supported on the desired open ranges and equal to one on a slightly smaller range of positive lower probability, by (359) or (362). Both coordinates are slow by the proof of (360) with constant marks and ordinary thresholds. Apply (361) to the earlier restriction to obtain a positive lower bound for the joint probability. All stipulated mean errors can be made smaller than any fixed fraction of this probability. This proves extension, including any finite set of earlier positive-probability restrictions tested separately. For iteration use a countable family closed in advance under finite rooted tests with rational bounds at the designated radii. Include only intrinsic assignments in conditions to be reused. Use bounded Lipschitz success scores supported strictly inside the desired tolerances. Include local approximations to these scores and their finite products in the selection, with all integral ratio cutoffs. Rational parameters and uniform approximation suffice. At each fixed earlier stage the full-list scores have converging means and inherit (361) by root $L^1$ approximation as the ratio cutoff tends to infinity, by the tail estimate after (361). For (355) and supremum errors this uses the triangle inequality, since removing mass changes the error by at most a constant times that mass. Thus a product of earlier full-list scores of positive limiting mean has positive limiting mean also after multiplication by a suitable next score at a sufficiently late radius. At that step one can also multiply by a score for a sufficiently large finite ratio cutoff, losing arbitrarily little mean by the same estimate, choosing nested tolerances with slack. This avoids conditioning a fixed tail error on arbitrarily rare future successes. The finite packets can be required to agree with the actual higher-prime neighborhoods by the completion observation. A height diagonal realizes every fixed stage eventually, without adding unrestricted heavier events from outside the lists. The errors need not be uniform in a growing list of tests.

In particular one can seek a contradiction by excluding **one split of the density with one earlier pattern of positive frequency** in the respective alternatives. The same probabilities apply to congruences of $(q,b,S)$ and to nested finite neighborhoods, with frequencies given by the selected law. No particular congruence is assumed to have positive frequency. The earlier criterion (347) did not require these proportions, the individual-cell law or continuation from arbitrary positive-probability restrictions.


**Sharpening the short test.** Given *any* fixed $\delta>0$ the two alternatives of Theorem 139 exhaust failure under finite $M$ alone if in 1 we replace $R$ as weight ratio by $R^\delta$, allowing a new positive constant. Indeed for $\delta<1$ split the original range $[1/R,1]$ into $\lceil1/\delta\rceil$ bands of multiplicative width at most $R^\delta$. One carries a fixed fraction of the mass. Recenter at its heaviest $g$ and round $2Rw_e/w_g$ up to a dyadic $t\le4R^2$. The new mass is $\gg_\delta ct w_g$ within radius $t$, and all ratios are at most $t^\delta$. There are finitely many possible dyadics at each fixed $R$, so one recurs arbitrarily high. The converse implication needed here is simply that absence of the shortened test implies absence of 1. For $\delta\ge1$ this is immediate. Positive $\limsup D(t)/t$ itself gives the shortened test by comparability, so its absence supplies $D(t)=o(t)$. A short list now has cardinality between $c_\delta t$ and $O(t^{1+\delta})$. No uniform lower constant as $\delta\downarrow0$ is claimed.

**Barrier to interchanging the prefix quantifiers (written, coordinator-checked).** The following abstract example explains the qualification in (360). Start with a unit mass at $1/2$. At step $j$ on $[0,1]$ use alternating equal slots of types A and B of length $s$, with $1/s$ even. In each slot insert disjoint scaled copies of the previous array, scaling both weights and lengths, covering at least $(1-2^{-j-3})s$ by copy intervals with guards at both ends of at least $j$ copy lengths. In A use common scale $\alpha_j s$, possible by taking $\alpha_j$ sufficiently small. Choose $R_j\to\infty$ with $R_j\alpha_j\min w_{\rm prev}\ge100j$, then choose $s$ so $R_j\alpha_j s\le1/(100j)$. In each B slot use a common scale sufficiently small that all its weights are less than one fourth the least A weight and, successively from left to right, less than one fourth the minimum in the preceding B slot. These choices permit the required guards and coverage by fitting as many copies as possible.

Mass stays between $1/2$ and $1$ by the product of coverage fractions. For fixed $R$ take $j>R$. In every later copy of array $j$ a point's $Rw_e$ neighborhood stays in its own slot and meets at most $2R+3$ copies of array $j-1$, giving finite local counts. In array $j$ the total weight in any $[u/2,u]$ is at most $2^{-j}$ by induction, since only the A slots or one B slot contribute, with total copy lengths at most $1/2$. In later arrays cover points of this band in length $2tu$ by their disjoint copies of array $j$. Each contributing copy has length $\le u/\min w_j$, so the count is $\le 2^{1-j}(2t+2/\min w_j)$. Send $t\to\infty$ then $j\to\infty$ to obtain sublinear comparable counts.

For an A point away from the array endpoints by $R_jw_e$, each side reaches at least $100j$ slot lengths. Choose a sender-specific recipient cutoff below the A weights separating the B slots to left and right. Among recipients below this cutoff the left mass is zero and right mass at least $R_j w_e/8$ for large $j$. Endpoint exceptions cost $O(1/j)$ mass since the outer strips meet only slots of that total length. Such A points retain uniformly positive mass in every later array by coverage. Thus unrestricted angular cancellation for these outgoing prefixes fails. This concerns real marked arrays only.

### 8.5 A simultaneous comparable test

**Proposition 141 (written, coordinator-checked).** Suppose $M$ is finite and $\limsup D(t)/t>0$. Use lists with all higher weights in $(u/2,u]$ for some reference $u$ per list. For any countable collection of bounded local tests as in §8.3 (now also allowing the reference $u$), there are such lists, roots $e$, a density $\lambda_c>0$ and means $p_A$ so that for any fixed bounded interval $J$ of positive length,
$$
 \frac1{tu}\sum_{x_i-x_e\in tuJ} w_i A(i)
     =\lambda_c |J| p_A+o(1),\qquad A=1\ \text{included}. \tag{364}
$$
This holds **simultaneously for all sufficiently large $t$ up to a cutoff tending to infinity**. Precisely, for each fixed test, interval and tolerance there is a fixed lower endpoint beyond which the error is within tolerance up to the moving cutoff on all sufficiently late lists. Conversely (364) for $1$ alone implies failure. Unlike the diffuse statement there is no thinning of the radii within the growing range.

**Proof.** The premise gives positive limiting mass/span on comparable lists of diverging size by diagonal extraction. Let $\lambda_c$ be the maximal limiting density on that class. Repeat the compact extreme-vector selection of §8.3 with $\lambda_c$, keeping $u$ on sublists. On an extremal sequence of span $s$, $s/u\to\infty$ and all intervals of length $L\ge Bu$ have mass at most $(\lambda_c+o(1))L$ as height and then $B$ tend to infinity. This follows by sublist extraction as for (357).

Take the moving cutoff $\sqrt{s/u}$. For one fixed test, $J$ and tolerance, the mass fraction of roots failing at some $t$ between $B$ and this cutoff tends to zero as height then $B$ tend to infinity. Otherwise choose a diagonal with $B\to\infty$. Discard roots within $O_J(\sqrt{su})$ of the ends at negligible cost by packing. From each bad root choose a failing interval. Greedily select disjoint such intervals in decreasing length. Their total length is $\gg s$, since each discarded root lies within $O_J(1)$ selected lengths of its selecting interval and packing bounds the mass there. Partition the span into selected intervals and gaps. Endpoint conventions cost $O(u)$ per piece. Gaps shorter than $\sqrt B u$ cost $o(s)$ in total length and mass by packing and the $O_J(s/(Bu))$ bound on the number of pieces. In the remaining pieces the uniform density upper bound and total extremality force density $\lambda_c+o(1)$ outside pieces of negligible total length, by summing deficits. Fixed local tests change only within $O_A(u)$ of the cuts, also negligible. Thus the original extreme vector is the limiting mass-weighted mixture of asymptotically extremal piece vectors. On a positive fraction of the mass the chosen test mean differs from $p_A$ by a fixed amount with the same sign, by the selected failures and density convergence (for $A=1$ the density convergence alone contradicts failure). Separating this fraction from the rest contradicts extremality exactly as in (361). This proves the claimed maximal estimate.

Use summable exceptional fractions for countably many tests, rational intervals and tolerances and a slow diagonal to obtain one root sequence. Arbitrary intervals follow by approximation using packing. Taking $t$ tending to infinity on this sequence proves the converse. $\square$


### 8.6 Varying missing translates at one height

**Theorem 142 (written, coordinator-checked relative to the analytic estimates of §7.2).** Use $A=\sqrt X$, $0<c<C$ and the exact inverses $y_b=y_b(e^X)$ from §3.3. Fix $k\ge0$ integral and $H>0$. There exist $L>0$ and $r_0$ depending only on these parameters and the band such that for $r_0\le r\le(\log A)^{1/3}$, any $r$ distinct integral shifts $|h|\le e^{-1000r}A$ have only $O_{c,C,k,H}(A/\log r)$ integral starts $a\in[cA,CA]$ satisfying
$$
 \left\|y_{a+h}-\sum_{j=1}^k m_{hj}\theta_j\right\|\le e^{-LA}
 \quad\text{for all }h,\qquad
 m_{hj}\in\mathbb Z,\quad |m_{hj}|\le e^{HA}. \tag{365}
$$
The real generators and the matrix may change completely at every start. Thus arbitrary holes in up to $k$ positions are allowed by using unit vectors, and many more holes are allowed if their fractional parts have the displayed low-rank description. At genuine hits take the zero row, by the inverse error estimate of §7.2. No primality is needed.

**Proof.** We first extract a two-sided estimate from §7.2. Given any fixed $T\ge1$ there is $B(T)>T$ and a family of integer-valued polynomials $P_h$ bounded in modulus by $e^{2A}$ on the real band such that
$$
 e^{-B(T)A}<\left|\sum_h P_h(a)y_{a+h}\right|\le e^{-TA} \tag{366}
$$
outside $O_{c,C,T}(A/\log r)$ starts. The threshold on $r$ may depend on $T$.

Here are the changes and budgets. In the notation of §7.2, (350) holds for the exact inverse at every real start, omitting the hit error. Use $l=1/C,u=1/c$. Choose $K_0l>T+5$, $H_0>20(K_0+1)(u+T+7)^2$, $B_0>3000H_0$, $K>K_0$ with $(K+1)l>B_0+7$, taking the expansion orders integral. Put
$$
 D=\left\lceil H_0 A/(r\log r)\right\rceil,\qquad
 m_0=\left\lceil4(u+T+5)A/\log r\right\rceil.
$$
Use the binomial polynomials of §7.2 with $D$ coefficients each in $[0,\lfloor e^A\rfloor]$. On $|t|\le100\pi r$ their bounds and those of the corresponding $Q_j$ are $e^{2A}$ since the unit-coefficient bound is $e^{\gamma A}$, $\gamma=101\pi H_0/\log r<1$ for large $r$. Box the first $m_0$ Taylor coefficients of $Q_0,\ldots,Q_{K_0}$ at side $e^{-(u+T+3)A}$. The number of boxes is at most $\exp((u+T+6)A m_0(K_0+1))$, smaller than the number of choices, at least $\exp(A rD)$. A nonzero difference yields $P_h$ with the stated bound. On $I$ the first $m_0$ terms for each difference together are bounded by $e^{-(u+T+2)A}$ for large $r$, and the tail satisfies the same bound by $2e^{2A}(\max(1,\sup_I|t|)/\sqrt r)^{m_0}$. Insert (350) through $K_0$. Since $\log U=Ae^{-t}+o(1)$ and the remainder is $O_{K_0}(r\exp((2-K_0(l-\sigma_r))A))$, this proves the upper bound everywhere.

For the other direction set $B(T)=B_0+6$. Divide coefficients by their positive maximum modulus $M\ge1$. On samples violating the strict lower bound, (350) through $K$ gives for the normalized functions
$$
 \left|\sum_{j=0}^K U^{-j}Q_j\right|\le e^{-(B_0+5)A}.
$$
Indeed the extra term is at most $e^{-B(T)A}/(MU)$ and the remainder is $O_K(r\exp((-(K+1)l+K\sigma_r+\gamma)A))$. The monodromy lower bound $\sup_I|Q_0|>e^{-B_0A}$ of §7.2 uses only coefficient normalization, the same $D$ and $B_0>3000H_0$. It uses no hit information. Its Taylor truncations at degree $\lceil4(B_0+8)A/\log r\rceil$ therefore satisfy $\sup_I|T_0|>e^{-B_0A}/2$ and $|\sum U^{-j}T_j|\le e^{-(B_0+4)A}$ on the exceptional samples. These are precisely the two inequalities used in §7.2, “Counting the remaining samples”. That argument gives the stated exception count. The uniform growth addendum applies because all increased constants precede $r$.

Choose $k+1$ tests (366) with $J=k(H+4)$, $T_1>J+4$, $T_{i+1}>B(T_i)+J+4$. Set $L=B(T_{k+1})+J+7$, and take the largest required $r_0$. At a start surviving all tests, (365) writes their respective sums as
$$
 \lambda_i=n_i+\sum_j c_{ij}\theta_j+O(r e^{(2-L)A}),\qquad
 n_i,c_{ij}\in\mathbb Z,\quad |c_{ij}|\le e^{(H+3)A}.
$$
The $(k+1)\times k$ matrix has a nonzero integral left null vector $z$ with sup norm at most $e^{JA}$. Use signed maximal minors on independent columns and one more row than the rank, including a nonzero maximal minor, or a unit vector for rank zero. Then $\sum z_i\lambda_i$ tends to zero and differs from an integer by $O_k(r e^{(J+2-L)A})$. This integer must be zero. But the first nonzero summand has modulus at least $e^{-B(T_i)A}$ and all later summands together, as well as the error, are exponentially smaller. This contradiction proves the theorem by union over the fixed tests. $\square$

**Consequence for (56).** If a compact band has $\ge\delta A$ hits, take $r=\lfloor(\log A)^{1/3}\rfloor$ and shifts $0,\ldots,r-1$. Starts staying inside the band give at least $\delta A r-O(r^2)$ incidences. Thus $\gg_{c,C,\delta}A$ starts have at least $\delta r/(2(C-c+1))$ hits. For every fixed $k,H$, all but $o(A)$ starts escape (365). Consequently there must be dense rows whose missing coordinates simultaneously escape every fixed such description, using a slow diagonal over integer $k,H$ and their corresponding $L$. A bounded-rank cover at this precision on a positive proportion of dense rows would suffice to prove (56). Positive density by itself supplies no such cover.

