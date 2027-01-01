# CP89 audit of arithmetic.md

Preliminary verdict. The two-scale torus mechanism checks out, including the final power-band version with p>K²+1. Repeated first or second coordinates are controlled by (341). Since X tends to infinity first, the n=⌈40/ε⌉ factor is constant in the little-oh estimates. The transformed logarithm heights require U=X/R+V, V=P X^{ε/8}+log X. The p_i−1 denominator cannot be dropped. A character collision after a reduced basis change yields |k|K²V≪Σ N_jH_j, while the pure x-direction combination has height O(nMK²U). Both are o(E). Thus exact isolation is valid before taking fractional parts. Exploring removal of the small-p threshold.

**Two simplifications.** First, there is no need for p>K²+1. If c_*ρ_i=p_i^{t_i}/(p_i−1) holds for two rows then
$$
p_i^{t_i}(p_j-1)e_i d_j=p_j^{t_j}(p_i-1)d_i e_j .
$$
Coprimality forces p_i^{t_i}|d_i e_j≤K². But p_i^{t_i}≥c_*/K≫K² in the huge regime. This replaces the fractional parts test.

Second, no (341) or greedy matching is needed. Two pairs sharing the same first or same second base would imply for distinct neighbors q<r that log r/log q differs from c=A/B, A,B≤K², by e^{-Ω(X^{1/2+η})} at most. Indeed the ratios and their inverses cost only polynomial factors. If L=log q≤100K² log X then |B log r−A log q| is a nonzero rational logarithm of height O(K⁴ log X), impossible by isolation. Otherwise (306) gives
$$
 (u-v c)L=\log c+\log(1-1/q)-\log(1-1/r)+o(X^{-10}),
$$
with u,v the exponents. The right side is O(log K+1), forcing u−vc=0, then log c=o(X^{-10}) and c=1, impossible by exponent uniqueness. This argument also covers the e^{-δX} tolerance. The direct generators have injective characters with nonzero q-exponent by considering the largest q_i on the support of a character relation, since q_i>p_i. With zero q-exponent use distinct first primes. Huge generators need only the p_i to be distinct. No loss in reducing to a matching.

**Extension in the complementary large product regime.** For 1≤K≤X^{ε/100}, at most one pair has (log p)(log q)≥X^{1+ε}, with tolerance e^{-X^{1/2+η}} or e^{-δX}. Indeed write L_i=log p_i, M_i=log q_i. Both are ≫X^ε there, and u_i v_i≪X^{1−ε} from u_i L_i,v_i M_i=X+O(log X). Also u_i/v_i∼Rρ_i from the latter bounds. Thus u_i v_j and u_j v_i≪K X^{1−ε}, by multiplying u_i v_i and u_j v_j and using the upper bound K² on the ratio of their slopes. Comparing two scaled ratios via M_i/L_i=(u_i/v_i)(v_i M_i)/(u_i L_i) gives
$$
 \frac{u_i v_j ρ_j}{u_j v_i ρ_i}=1+O(\log X/X).
$$
The denominator is ≪K³ X^{1−ε}, so this ratio equals one. Since the geometric correction is exponentially small, (306) gives
$$
 \log(v_i M_i)=\log X+(\log v_i-\log X)/X+O(\log² X/X²)
$$
and likewise for u_i,L_i. Hence comparing again gives log(u_i v_j/(u_j v_i))=O(log² X/X), forcing u_i v_j=u_j v_i by spacing. Then ρ_i=ρ_j and Proposition 133 excludes the unscaled repetition. All excess from the scaled-ratio theorem thus lies in the critical product strip. In fact for p,q large enough the first spacing domination only needs (log p)(log q)≫K³ X log X with a large implied constant, using the same cross-product inequality.
