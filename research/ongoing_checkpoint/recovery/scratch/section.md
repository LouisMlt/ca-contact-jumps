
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

