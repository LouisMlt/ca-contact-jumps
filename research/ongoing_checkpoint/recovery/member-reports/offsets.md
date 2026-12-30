# CP86 incoming angular law — member-reported, pending review

Let x_e = W_e. Write m for D_E and use a higher-only array with finite M(1), D(t)=o(t). No span hypothesis is needed for the angular estimate. Height limsup precedes the large-R limit throughout. The aim is angular discrepancy o(1) averaged with w_f/m for incoming arrows, allowing arbitrary scalar weights |a_e|≤1 on senders, all cutoffs w_e≥u≥w_f for each recipient f. A first consequence by duality should be angular discrepancy with arbitrary weights on recipients averaged at outgoing roots. In progress. No script, credit information unavailable.

**Proof of incoming law.** Put g supported on [-A,A], Lipschitz, mean zero. Fix R≥1. For all high lists every sublist of weights ≤u and positions in an interval of length s has mass O(s+u) by heaviest-first disjoint packing with intervals of radius w/2 (each deletion costs ≤(M(1)+1)w). Any band (v/2,v] in length C R v has ≤D(2 C R)+1 points eventually by recentering at its heaviest. Write ε_R=(D(C'R)+1)/R→0 for sufficiently large C' depending only on A.
Let F(x)=R^{-1}∑_e a_e g((x−x_e)/(R w_e)), |a_e|≤1. For w_h≤w_e the integrated product with h is zero unless |x_e−x_h|≤2A R w_e, and subtracting the e factor at x_h bounds it by O((w_h/R)(w_h/w_e)). Summing over dyadic h-bands directly gives ||F||₂²/m=o(1) in the iterated limit: w_h≤w_e/B costs O(1/B) by packing, each of finitely many remaining bands costs o_B(1) via D(4ABR)+1.

Fix any u≥w_f and |x−x_f|≤w_f/2. With φ a fixed nonnegative Lipschitz probability density supported on [-1,1], compare
 I_f(u) = R^{-1}∑_{w_e≥u} a_e g((x_f−x_e)/(Rw_e))
to (φ_{Ru}*F)(x), φ_s(y)=φ(y/s)/s. For w_e≥u, each difference costs O(u/(R w_e)), and each doubling band meets O(R ε_R) senders since |x_e−x_f|≪R w_e there. The total is O(ε_R). For w_e<u, mean cancellation against φ gives O((w_e/u)^2/R) per sender, with |x_e−x_f|≪Ru. Those w_e<u/B cost O(1/B) by packing and the remaining finitely many bands cost o_B(1). Thus
 sup_{u≥w_f}|I_f(u)| ≤ C inf_{|x−x_f|≤w_f/2} M_HL F(x) + o(1)
uniformly, with M_HL the centered maximal operator on |F|; one may include or exclude equality at cutoffs by taking limits.

For any λ, f with this infimum > λ have total weight ≤(M(1)+1)|{M_HL F>λ}| by heaviest disjoint packing inside that superlevel set. Layer integration and ||M_HL F||₂²≪||F||₂² yield
 ∑_f w_f sup_{u≥w_f}|I_f(u)|²=o(m).
For a self-contained maximal bound take intervals of average > λ covering any compact subset of the superlevel set. Use a finite subcover and greedily retain disjoint intervals in decreasing length; triple enlargements cover. Each interval has integral over |F|>λ/2 at least λ/2 times its length. Hence level length ≤6 λ^{-1}∫_{|F|>λ/2}|F|, and integrating against 2λ gives the L² estimate.

**Dual conclusion.** Uniformly for arbitrary |b_f|≤1 and u_f≥w_f, summing with w_f b_f and choosing the phase of a_e per sender gives
 ∑_e w_e |(Rw_e)^{-1} ∑_{f:u_f≤w_e} w_f b_f g((x_f−x_e)/(Rw_e))|=o(m).
Each g fixed, no limit rate in height. This includes outgoing angular discrepancy with any recipient-dependent minimum weight of sender.

**New exact distribution law (member-reported).** Now assume diffuse span ≤Cm and w_max=o(m). Use nonnegative Lipschitz probability g supported on [-A,A], F=∑ G_e, G_e(x)=R^{-1}g((x−x_e)/(Rw_e)). Order from heaviest to lightest and write H_e(x)=∑_{j<e}G_j(x), h_e=H_e(x_e). On supp G_e (or any fixed Rw_e enlargement),
 |H_e(x)−h_e|≪(D(C'R)+1)/R
by the same geometric sum. Since ||G_e||∞≤||g||∞/R, for every bounded Lipschitz ψ the change of variables from increments gives
 m^{-1}∑ w_e ψ(h_e) = m^{-1}∫∫_0^{F(x)} ψ(t)dt dx + o(1).
Indeed decompose each vertical interval [0,F(x)] into [H_e,H_e+G_e], replace ψ by ψ(h_e) and use ∫G_e=w_e. Thus every joint limit of root incoming counts has decreasing density t↦lim |{F≥t}|/m (weakly at discontinuities), bounded by C globally since |supp F|≤Cm+O(Rw_max). Exact at finite size up to horizontal displacement O_g((D(C'R)+1)/R). In particular all h-slabs of width δ have mass ≤(C+o(1))(δ+o(1))m, and the incoming distribution has no atom. An L² bound for F follows from ∫F²≈2∑w_e h_e and ∑w_e h_e≪m by packing. Next derive joint outgoing control and sharper WSC criteria.

**Rank-coordinate extension.** For any fixed bounded positive-offset or negative-offset interval J, any bounded vertical slab I, incoming at f from e with h_e∈I and (x_f−x_e)/(R w_e)∈J equals R |J| |I∩[0,h_f]|+o(R) in root L¹. Indeed first use incoming angular cancellation with g_J−|J|g for smooth approximation to the interval and a_e=1_{h_e∈I}, u=w_f. At x_f the boxes of predecessors tile [0,h_f], so replacing membership h_e∈I by t∈I in their vertical lengths costs O((D(CR)+1)/R) independent of I. Smooth upper and lower bounds then squeeze the indicator, as |I| bounded. Uniform on bounded I,J by finite meshes. The statement even holds for e in an arbitrary weight interval by using both endpoints of the incoming prefix theorem and intersecting with the corresponding contiguous subinterval of [0,h_f].

For outgoing from e in J to lighter f of h_f∈I, use w_f/(R w_e) weights. Replace each w_f by ∫G_f and positions x_f by x in supp G_f. Ratios w_f>w_e/B cost o_B(1) by D(CBR), so the change costs O(1/B)+o_B(1) at interval endpoints by packing for w_f≤w_e/B. At each x∈x_e+Rw_e J, the vertical lengths for f after e tile [H_e(x)+G_e(x), F(x)] with H_e+G_e=h_e+o(1). Restricting to h_f∈I therefore yields outgoing mass
 (Rw_e)^{-1} ∫_{x_e+Rw_e J} |I∩[h_e,F(x)]| dx + o(1)
uniformly over e,I,J in bounded ranges. In particular it is ≤|J| |I∩[h_e,∞)|+o(1). Outgoing angular discrepancy by duality applied to b_f=1_{h_f∈I} shows the J-average of this expression asymptotically independent of J in weighted L¹. Thus the outgoing vertical profile on [h_e,∞) has nonincreasing density ≤1 independent of the angle at typical roots. All formulas simultaneous for finitely many prescribed tests. If the upper terminal F(x) varies with x one cannot assume it constant.

**Slow-coordinate observation.** For fixed earlier r and fixed K, if w_f/w_e∈[1/K,1] and |x_f−x_e|≤r w_e then |h_e(R)−h_f(R)|→0 uniformly as R→∞ after height: intermediate weights cost ≤O_K(D(CKR)+1)/R and heavier variation O((r/R) ε_R). Thus every later coordinate h(R) is asymptotically constant on every bounded earlier packet. In particular at nested radii one can include all earlier success/height bits as later angular colors and inherit the later vertical coordinates when descending a finite bounded packet. Seek precise multiscale laws, including how later vertical coordinates exhaust previous density.

**Saturation at the extremal density, pending independent review.** Under finite M let λ be supremum of diffuse higher witness mass/span in the limit. λ positive if failure, finite by packing. A diagonal of witnesses gives span/m→1/λ. Along that diagonal, for every fixed J, outgoing mass in J per Rw_e is uniformly ≤λ|J|+o(1): if violated at a sequence of fixed radii tending to infinity and arbitrarily high lists, the selected outgoing sets have cardinalities tending to infinity and contradict the supremum. The same holds for any compactly supported nonnegative Lipschitz probability g by upper sums. For h_e∈[0,δ], root mass ≤δ/λ+o(1). Yet with d_e^g=∑_{f>e}w_f G_e(x_f)/w_e we have
 m^{-1}∑_{h_e≤δ}w_e d_e^g = m^{-1}∑_f w_f min(h_f,δ)+o(1) ≥ δ−δ²/(2λ)−o(1),
by the vertical tiling at x_f and integrating the small-rank bound. Hence root mass =δ/λ+O(δ²)+o(1) there, and d_e^g saturates λ on all but a vanishing fraction of these roots in the subsequent δ↓0 limit. For any finite collection of intervals J the same saturation at λ|J| follows by angular discrepancy. Thus arbitrarily large fixed scales simultaneously generate many disjoint asymptotically extremal outgoing sublists on both sides, inside each small slab. Dynamic refinement in progress.

**Independence of the initial slab from later tests.** In an extremal witness let b_e∈[0,1] be any later mark varying by o(1) uniformly whenever weights are within a fixed factor K and |x_f−x_e|≤r w_e times a fixed constant. This holds for any fixed bounded Lipschitz function of h_e(R) as R→∞ with r fixed, then r→∞. Under finite M, pairs of weight ratio >K carry o_K(1) of all r-arrow mass after height at fixed r, by M(Ar)/K. Thus |b_e−b_f| costs o(1) in r-arrow mass. Weight the preceding earliest-slab identity by b:
 E[b_e 1_{h_e(r)≤δ} d_e^g(r)] = E[b_e min(h_e(r),δ)] + o(1).
Near-saturation and slab bound imply
 E[b_e 1_{h_e(r)≤δ}] = (δ/λ) E[b_e] + O_λ(δ²) + o(1)
uniformly over such b. Here limits are height first, later R→∞, then r→∞. Later slab indicators allowed by smoothing with the universal anti-concentration bound. Hence fixed finite nested scales with sequentially chosen sufficiently small δ_i support simultaneous near-maximal outgoing marks. Choose initial δ_1 small relative to later success probability. This gives positive-mass extremal recurrence on every finite sequence of sufficiently separated scales. No contradiction with the adaptive low-mass barrier of CP85.

**Strengthening to a uniform conditional bound.** For fixed earlier r, later binary mark b_e with vanishing average variation across overlapping r-tubes (including any finite pattern of h and d^g slabs at later radii at continuity endpoints), define F_i=∑_{b_e=i} G_e^{(r)}, i=0,1. Then
 m^{-1}∫F_0F_1=o(1)
by direct overlap bound O_g(w_f/r) for lighter f and slow variation. Consequently ∫min(F_0,F_1)=o(m) by support size. For b=1, with p=E b, the preceding vertical identity yields
 E[b 1_{h≤s}]≥s p/(λ+s)−o(1)
because d≤λ+o(1), min(h,s)≥s 1_{h>s}. Equivalently ∫min(s,F_1)≥m(s p/(λ+s)−o(1)) via tiling only in that class: deleting opposite-color predecessors changes ranks in weighted mean by o(1) from the same arrow bound, and rank thresholds are continuous. Similarly ∫min(s,F_0)≥m(s(1−p)/(λ+s)−o(1)). For fixed s, on the disjoint set {F_1≥F_0}∩supp F, length is at least m(p/(λ+s)−o(1)), and the opposite set has the analogous lower bound. Letting s↓0 after scale limits and using |supp F|≤m(1/λ+o(1)), the available spatial lengths are exactly p m/λ and (1−p)m/λ up to o(m). Thus for every bounded rank interval I,
 E[b 1_{h(r)∈I}]≤p |I|/λ+o(1).
Apply the vertically weighted identity with b. For δ small fixed,
 E[b 1_{h≤δ}(λ−d)]≤p δ²/(2λ)+o(1),
 E[b 1_{δ/2<h≤δ}]≥p (δ/(2λ)−δ²/(2λ²))+o(1).
Hence for fixed ε>0 all sufficiently small fixed δ>0,
 E[b 1_{δ/2<h≤δ, d≥λ−ε}]≥p δ/(4λ)−o(1).
No lower bound on p needed, unlike the previous absolute error bound. This implies simultaneous near-extremal returns with a uniform lower incoming bound on every member of an infinite sufficiently lacunary subsequence, by compactness of finite-dimensional laws and induction.

To justify d^{g}(R) as slow: for a pair of earlier points with |x_f−x_e|≤C r w_e and weights comparable by K, centers shift o(Rw_e), and changing lighter threshold costs O_K((D(C'KR)+1)/R). Comparing angular test g at scales differing by ≤K costs o(1) in weighted L¹ by outgoing angular discrepancy for a finite net of dilations and uniform packing. The exceptional set costs o(1) on fixed earlier packets by their bounded degree for comparable K. Upper radii go to infinity first, then r, all after height. For discontinuous marks choose continuity thresholds of the later limiting laws, or use smooth cutoffs.

**Quantifier caveat.** The conditional estimate is in the iterated limit for each fixed finite pattern, and yields lower probability (δ/(4λ))^k for simultaneous success in the iterated limits for k stages. A subsequence with a common root sequence succeeding at all its indices also follows by the positive one-stage lower bound and CP85's success-string argument. One must not assert simultaneous success at all indices of an arbitrary prescribed lacunary sequence on the basis of iterated limits only. Stronger density conclusions need additional extraction.
