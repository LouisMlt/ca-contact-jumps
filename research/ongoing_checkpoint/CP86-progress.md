# Checkpoint 86 — interim research report

**Working result.** In the diffuse alternative of Theorem 128 with finite local counts and sublinear comparable counts, the incoming neighbors should satisfy an equidistribution law in their signed offsets, even for prefixes ordered by weight. This is stronger than the positive lower bounds in (347). WSC remains open.

Let $E$ be a higher-only witness of mass $D$ and span at most $CD$. For a compactly supported Lipschitz function $g$ of integral zero define
$$
F(x)=R^{-1}\sum_{e\in E}g((x-W_e)/(R w_e)).
$$
The order of limits is height first for each fixed $R$, then $R$ to infinity. On expanding the square integral, a pair with $w_f\le w_e$ contributes at most $O_g((w_f/R)(w_f/w_e))$ by subtracting the value of the heavy factor at $W_f$. Only $|W_f-W_e|\ll_g Rw_e$ matters. Finite $M(1)$ bounds the lighter mass here by $O_g(Rw_e)$ by unit-scale greedy packing. Hence ratios below $1/B$ cost $O_g(D/B)$ in the square integral. Each fixed remaining band costs $o_B(D)$ by $D(t)=o(t)$. Thus $\|F\|_2^2=o(D)$.

To keep only weights above a cutoff $u$, smooth $F$ at radius $Ru$. A much smaller event has mean zero and can contribute only close to the two endpoints of the averaging interval. Local packing controls this error. For much larger events the error is bounded by the Lipschitz constant times $u/w_e$. At each dyadic scale the count is $o(R)$ uniformly, so the geometric sum tends to zero. A maximal-average estimate now controls all cutoffs. The remaining check is to transfer the resulting spatial estimate to weighted event centers and state the exact quantifiers.

**Status.** Coordinator derivation in progress. This report is an early save. The full proof and its limits will be recorded in the active document.
