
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

Indeed test on each cell by an arbitrary unit phase times the centered interval indicator in cell coordinates. For the second sum test by a sum of arbitrary phases times differences of adjacent indicators. These functions have integrals $O(\ell)$ over every interval by centering or telescoping. Convolution with the uniform probability on $[-\tau\ell,\tau\ell]$ gives admissible profiles with enlarged fixed support and Lipschitz constant $O(1/(\tau\ell))$. Discard recipients with $w_f>w_e/B$ if $\ell\ge1$, or $w_f>\ell w_e/B$ otherwise, at mean cost $o_B(1)$ by $Q_R$. The remaining mass affected by smoothing is $O_T(\tau+1/B)$ by packing on $O_T(1+R/\ell)$ strips of width $2\tau\ell w_e$. Pass to the limits before $B\to\infty$ and $\tau\downarrow0$. This proves (355).

**Nonlinear version.** For fixed degree $d$ one may replace the phase in (354) by $P_e(z/R)$ with the largest absolute nonconstant coefficient between $V$ and $V'$, $V\to\infty$, for an $o(1)$ conclusion in incoming $L^1$ and outgoing dual mean, provided $Q_R(K)=o(1)$ at every fixed multiple $K\ge2$ of $\max(1,V'/R,V'/V)$. Normalize by the coefficient maximum and smoothly cut out derivative modulus $\le\tau$, retaining modulus $\ge2\tau$. Removed sets have $O_d(1)$ components and length $o_{\tau\downarrow0}(1)$ uniformly on $[-T,T]$ by compactness, since a limiting normalized derivative has only finitely many zeros. Their outgoing cost is $o_\tau(1)+O_d(1/R)$ by packing, also bounding the incoming $L^1$ loss by reversal. On retained supports take $\alpha=\tau V/R$, $\beta=C_{T,d}V'/R$. On separated pairs the difference derivative in $x$ has modulus at least $\alpha/(2w_h)$ and is monotone on a bounded number of pieces. On each, the reciprocal has variation $O(w_h/\alpha)$, giving the same integration by parts bound, also for the individual kernel averages. The envelope constants can depend on fixed $\tau$. Send $\tau\downarrow0$ last. Thus nontrivial fixed Fourier modes of $(z,z^2/R,\ldots,z^d/R^{d-1})$ vanish under the usual hypotheses, and those of $(z,\ldots,z^d)$ vanish with the additional $Q_R$ condition at multiples of $R^{d-1}$.

### 8.2 Incoming rank and the extremal density

Fix a nonnegative Lipschitz probability density $g$ on $[-1,1]$ vanishing at the endpoints. Here $G_e(x)=g((x-x_e)/(Rw_e))/R$. Order the list by decreasing weight, with $i<j$ meaning earlier. Define
$$
 F_R=\sum_eG_e,\quad H_e=\sum_{i<e}G_i,\quad
 h_e=H_e(x_e),\qquad d_e=\frac1{w_e}\sum_{f>e}w_fG_e(x_f). \tag{356}
$$
Only in §§8.2–8.4, $d_e$ denotes outgoing density and $h_e$ incoming rank, distinct from the contact coordinates. In angular assertions the kernel $g$ is replaced by another fixed test $k$ at the same normalization. The incoming count uses the sender's scale throughout. By (353) and duality, in root $L^1$ each new total equals the corresponding $h_e$ or $d_e$ times $\int k$, up to $o(1)$. This holds with any fixed assignment of bounded endpoint marks on the opposite end and, on incoming sums, uniformly over weight prefixes. First use $k-(\int k)g$ for Lipschitz $k$. Intervals follow by upper and lower smooth approximations with arbitrarily small integral difference, using absolute marks, $\mathbb E h=\mathbb E d=O(1)$ by packing, and then a finite mesh for uniformity on bounded intervals. Diagonal terms cost $O(1/R)$.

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
by Lipschitz variation and a geometric sum over heavier bands. At any $x$ the successive intervals $[H_e(x),H_e(x)+G_e(x)]$ tile $[0,F_R(x)]$ up to endpoints. On each nonempty piece $t=h_e+o(1)$ uniformly. The area measure $dx\,dt/m$ on this region projects onto the root law by the tile label. On extremal lists the horizontal support has length at most $m/\lambda+o(m)$ for each fixed $R$. Hence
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

