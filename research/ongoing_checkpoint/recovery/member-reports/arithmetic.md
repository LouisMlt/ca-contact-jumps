# Checkpoint 86 arithmetic work (member-reported, pending independent review)

Target the actual-prime local and diffuse occupancy questions in §§5.1–5.7. Use the fixed-magnitude threshold first and height afterward, then take outer limits. No asserted solution. Initial state is the active CP85 handoff and CP86 interim. No historical records or extra scripts needed.

## Unbounded carrier frequencies and prime phases

In §7.1 assume finite M, D(t)=o(t), use higher-only witnesses E of mass D. Let g be a compactly supported Lipschitz cutoff; no cancellation restriction. For any deterministic complex sender marks |c_e|≤1, frequency ξ=ξ_R with R|ξ|→∞, define
 F(x)=R^{-1}∑ c_e g((x−W_e)/(R w_e)) exp(2πi ξ (x−W_e)/w_e).
Then ∥F∥²₂=o(D), uniformly. For e heavier than h, w_e≥2w_h, overlap restricts h to O_g(Rw_e), and one integration by parts (total variation of the product of envelopes bounded) gives O_g(w_h/(|ξ|R²)). Unit-scale packing sums lighter w_h to O_g(Rw_e), yielding overall O_g(D/(R|ξ|)). Comparable pairs bound absolutely using D(O_g(R))=o(R) (height first). This works with arbitrary ξ_R, crucially including ξ=integer. In particular exp(2πi ξ(x−W_e)/w_e)=exp(2πi ξx/log p_e) at integral ξ since S_e is integer. The endpoint and center transfer should allow all ξ_R=O(1), at least after omitting a negligible comparable band. Next: verify weight prefixes and event transfer, then extract true prime residue consequences.


## Prefix and event transfer proof

Allow frequencies ξ_e varying with sender, ρ≤|ξ_e|≤Aρ for any fixed A≥1, Rρ→∞. Heavy pairs w_e≥2A w_h still have phase derivative ≥πρ/w_h, others cost o_{g,A}(D) by finitely many comparable bands. For a prefix w_e≥u compare its sum at x with the full F averaged over [x−r,x+r], r=u/ρ. Weight ≥u terms differ by O_{g,A}(u/w_e) before division by R, only within O_g(Rw_e) since Rρ→∞. In each dyadic weight class [v,2v) with v≥u, or v≥r/R, at most o_g(R) such centers occur uniformly (recenter and apply D(C_g R) at fixed R after height). The dyadic geometric sum is o(1) after normalization. For weights below u the averaged term is O_g(w_e/u) by one integration by parts. For r/R≤w_e<u again a geometric sum gives o(1). For w_e<r/R, W_e lies within O_g(r) of x, and unit packing bounds the total weight by O_g(r), giving O_g(1/(Rρ)). All errors uniform simultaneously in x and u.

For root f use u≥ρ w_f, so r≥w_f. If some such average at x=W_f exceeds λ in modulus, choose one testing interval, then greedily select disjoint testing intervals in decreasing radii. All deleted centers of a selected interval of radius r lie within 2r of its center, with weights ≤r. Unit packing bounds deleted mass by O(r). Squared average bound gives λ² r≤∫_I |F|², hence bad mass ≤O(λ⁻²∥F∥²)=o(D). Thus for bounded ρ, or at least cutoffs u≥ρ w_f when ρ grows, weighted-typical roots have all these oscillatory prefixes o(R). Sender marks arbitrary deterministic before root draw. For fixed integer m>0 and nonzero k, c_e=e^{2πi kS_e/m} times any desired sender mark and ξ_e=k/m yields exact phases e^{2πi k W_f/(m log p_e)}. Taking u≥w_f in place of ≥ρ w_f costs O_{k,m}(1) in the packing bound. Since R^{-1} weighted-mean incoming count is O(1) by reversal and packing, continuous periodic and interval tests follow by trigonometric approximation and upper/lower sandwiches. No claim is made for all sender assignments after the root is selected.


## High frequencies with selectable spectra

Let 1≤ρ=o(R), and for each e prescribe any set of ≥δρ integers in [ρ,Aρ], δ>0 fixed. There exist simultaneous choices m_e in these sets for which event transfer above holds on all prefixes u≥w_f despite unbounded ρ. Indeed the transfer bad-set estimate costs a factor O(ρ) because selected intervals of radius r now delete centers of weight ≤ρ r; packing gives O(ρ r). But assignments can ensure ρ∥F∥²=o(D). Choose independently uniformly from each sender spectrum. On a distinct comparable pair, conditioning on the other sender, two integrations by parts for C² compact g bound the pair by O((w_h/R) min(1,[R(m_h−m_e w_h/w_e)]⁻²)) for w_h≤w_e; summing the kernel over integer m_h costs O(1), so expectation saves 1/ρ. Ordered separated pairs supply 1/(Rρ) as before. Diagonals cost O(D/R). Thus expected ρ∥F∥²≪D(ρ/R+D(CR)/R+1/R)=o(D). This holds for oscillator marks depending arbitrarily on the chosen frequency, modulus ≤1. Countably many tests by slow diagonal. This is a selection assertion, not an arbitrary prescribed frequency.


## Adaptive oscillatory law with explicit frequency range and duality

The following supersedes the first sketches for bounded or slowly growing frequencies. All constants may depend on fixed support T≥1, uniform envelope Lipschitz and sup bounds and M(1); all estimates hold at high height after fixing R. Put
 δ=(1+D(C_T R))/R,     C_T=20(T+2),
and choose 0<α≤β, Rα→∞, with
 ε=(Rα)⁻¹ + δ[1+log(β/α)+log⁺β] →0.
Each sender has an arbitrary real frequency α≤|ξ_e|≤β, arbitrary complex envelope g_e supported in [−T,T] uniformly bounded and Lipschitz. Write λ_fe=(W_f−W_e)/w_e,
 F(x)=R⁻¹∑_e g_e((x−W_e)/(R w_e)) exp(2πi ξ_e (x−W_e)/w_e).
Then
 ∑_f w_f sup_{u≥w_f}|R⁻¹∑_{w_e≥u} g_e(λ_fe/R) exp(2πi ξ_e λ_fe)|² ≪ ε D.

Proof. Expand ∥F∥² as before. If w_e≥2(β/α)w_h, the phase derivative has modulus at least πα/w_h and one integration by parts gives O(w_h/(R²α)) per overlapping pair. Unit packing of lighter neighbors then gives O(D/(Rα)). For others order by w_e≥w_h and sum first over e for each h. A dyadic class [v,2v) containing such e is within 4TRv of W_h, hence has ≤1+D(C_T R) members by recentering at the heaviest in that class. Pair integrals cost O(w_h/R), thus ∥F∥²≪εD including diagonal.

Compare the prefix at any x and u>0 with the average over the radius r=u/β. For w_e≥u, envelope and phase give error ≪u/w_e per term before normalization because Rβ≥1. For w_e<u, averaging costs ≪min(1,w_e/(αr)) by parts. For w_e≥r/R, any contributing term has |x−W_e|≤(T+1)Rw_e and each dyadic class costs ≤1+D(C_T R) by recentering. Geometric sums above u and below αr and O(1+log(β/α)) intermediate classes contribute O(ε). Smaller w_e have |x−W_e|≤(T+1)r, and packing gives ∑w_e≪r, hence O(1/(Rα)). For u≥max(1,β)w_f use this at x=W_f, r≥w_f. To include w_f≤u<β w_f delete at most O((1+log⁺β)δR) senders by the same dyadic count.

For G_f=sup_{r≥w_f} avg_{[W_f−r,W_f+r]}|F|, and any λ>0, take a witnessing interval for each G_f>λ, then select in decreasing radius deleting intersecting intervals. Deleted centers have weight ≤r within distance 2r of each selected center, total O(r) by unit packing. Since the contribution where |F|≤λ/2 is at most half the threshold, ∑_{G_f>λ} w_f ≪ λ⁻¹∫_{|F|>λ/2}|F|. Multiply by 2λ and integrate in λ to get ∑ w_f G_f²≪∥F∥². This gives the stated strong bound.

For arbitrary prescribed |c_f|≤1 and u_f≥w_f define
 O_e(ξ,g)= (Rw_e)⁻¹∑_{f:u_f≤w_e} w_f c_f g(λ_fe/R) exp(2πi ξ λ_fe).
Then ∑ w_e sup_{α≤|ξ|≤β, g}|O_e(ξ,g)| ≪ √ε D, with the supremum also over all uniformly bounded Lipschitz g on the support. Indeed choose near-maximizers independently per sender, absorb phases into g_e to make each term real nonnegative, interchange sums and apply the incoming bound by Cauchy. Sharp angular intervals with arbitrary endpoints in [−T,T] also give o(D) uniformly in this formula: smooth on strips of width τ, retaining common Lipschitz O(1/τ), and bound the dropped mass per sender by O(τ+1/R) using unit packing (radius τ R w_e, all recipient weights ≤w_e). Take limits before τ↓0.

In particular for each fixed m, the weighted outgoing residues W_f/log p_e modulo m are asymptotically uniform relative to the selected mass for almost every sender, even for arbitrarily chosen nested receiver cutoffs u_f and complex marks c_f. Fourier modes have phases exp(2πi ξ S_e), which are harmless sender factors and exact roots of unity for ξ=k/m. The sup applies simultaneously across all admissible frequencies for outgoing, while incoming needs frequencies chosen before testing roots. No rate in D beyond sublinearity is needed for bounded frequencies, and arbitrary β with log β=o(R/(1+D(C_T R))) is available if α=1.


## Replace the logarithmic frequency cost by one short-band occupancy test

Define
 Q(R,K;E)=(R D)⁻¹∑_e∑_{w_e/K≤w_h≤w_e, |W_h−W_e|≤C_T Rw_e} w_h.
Take K=2 max(β,β/α,1). Then the adaptive oscillatory law holds with error parameter
 ε=(Rα)⁻¹ + Q(R,K;E) + δ²,
instead of the logarithmic cost, even for arbitrarily fast β and arbitrarily small α with Rα→∞. Here δ=(1+D(C_T R))/R as above. Proof: separated-pair estimates unchanged, remaining spatial products sum to O(QD) by absolute integration O(w_h/R). For arbitrary u≥w_f define
 A_f(u)=R⁻¹ # {e:u≤w_e≤Ku, |W_f−W_e|≤(T+1)Rw_e}.
Then ∑ w_f sup_u A_f(u)²≪Q D. Expand into all pairs e,h of senders with ratio ≤K, w_e≥w_h≥w_f. Dropping u and summing w_f in the (T+1)Rw_h neighborhood costs O(Rw_h) by packing, with |W_h−W_e|≤2(T+1)Rw_e. In the prefix comparison first force u≥max(β,β/α,1)w_f, so both r=u/β and αr are ≥w_f. This deletion costs at most A_f(w_f). The intermediate window αr≤w_e<u similarly costs at most A_f(αr). All other errors are bounded uniformly by O(δ+(Rα)⁻¹), as before.

If Q fails to tend to zero in either variable then some e has total mass ≥c Rw_e of neighbors of ratio at most K, in a fixed C_T Rw_e radius, and that sublist plus e has span O_C(D') and cardinality between cR and O(RK) by packing. Hence for any prescribed growing K(R), failure with finite M either has explicit K(R)-bounded local witnesses at arbitrarily large fixed radii (height afterward), or the adaptive law holds for the full band of frequencies (take β=K/2, α=1 for example). Positive limsup D(t)/t itself gives this short-band witness with K=2. Choosing K as a polynomial, exponential, or faster schedule is valid. The law only needs Q→0 on the selected lists, stronger than using worst-case D.


**Removing δ² and D=o(t) entirely.** For 0<c≤1 define A_f^c(v)=R⁻¹ # {e:v≤w_e≤2v, |W_f−W_e|≤(T+1)Rw_e}, v≥c w_f. Pair expansion now allows w_f≤w_h/c, so packing gives ∑w_f sup_{v≥c w_f} (A_f^c(v))²≪(1+1/(cR))QD. The lower classes r/R≤w_e<αr can be grouped into [c αr,2c αr) with c=2^−j, j≥1. Each contributes O(c sup A_f^c), whose normalized L² norms sum to O(√Q) because ∑ c√(1+1/(cR))≪1. Above u use the same geometric bound with c=1 in A and dyadically decaying coefficients. Hence only
 ε=(Rα)⁻¹ + Q
is needed. No hypothesis D=o(t), only finite M(1) and Q evaluated on the list. This works even if global D is large.


## Nonlinear adaptive oscillations

For a fixed degree d arbitrary real P_e(t)=∑_{j=1}^d a_{je} t^j with A_e=max|a_{je}|∈[V,V′], V→∞, the outgoing conclusion holds with exp(2πi P_e(λ_fe/R)) whenever Q(R,K;E)→0 for every fixed multiple K=C max(V′/R,V′/V,1). This includes joint Haar distribution of (λ, λ²/R,…,λ^d/R^{d−1}) mod 1 with only D(t)=o(t) and fixed d. With Q→0 for K=C R^{d−1} one gets the full unscaled powers (λ,…,λ^d), using V≈R and V′≈R^d for fixed Fourier modes.

Proof. Remove the arcs |P_e′(t)|≤2τ A_e on |t|≤T using a smooth cutoff vanishing below τ A_e. The cutoff has bounded Lipschitz constant depending only on τ,d,T. Each removed set has O_d(1) components and length o_{τ→0}(1) uniformly by compactness of normalized polynomials (nonzero derivative a.e.). Their recipient mass is o_τ(1)+O_d(1/R) after normalization by unit packing. On remaining supports slopes in x range between α/w_e and β/w_e with α=τ V/R, β=C_{d,T} V′/R. For separated pairs the derivative of the phase difference has size ≥α/(2w_h) and is monotone on O_d(1) pieces, where supports may first be restricted by the derivative cutoffs (O_d(1) intervals). Integrating by parts on each monotone piece uses bounded total variation of the reciprocal derivative, giving the same O(w_h/(R²α)). The individual average and heavy-prefix variation estimates hold identically. Thus duality applies and then τ↓0. Choosing P_e independently as a near-maximizer gives the outgoing supremum. The incoming statement for untrimmed phases follows in weighted L¹ by reversal on the removed arcs, without a pointwise small derivative assertion.


## Stronger main reduction: flatness inside all offset cells simultaneously

This supersedes ordinary fixed-carrier equidistribution for outgoing tests. In the diffuse setting finite M(1), D(t)=o(t), choose any common ℓ=ℓ(R) bounded below by a positive constant, ℓ=o(R), including ℓ=1. Write
 μ_e(B)=(R w_e)⁻¹∑_{f:u_f≤w_e, λ_fe∈B} w_f c_f
with arbitrary prescribed |c_f|≤1 and u_f≥w_f. Partition [−TR,TR] into ℓ-cells C_{e,j}=a_e+ℓ[j,j+1), retaining all whole cells and allowing sender-dependent shifts a_e. For intervals I⊂[0,1) write μ_{e,j}(I)=μ_e(a_e+ℓ(j+I)), μ_{e,j}=μ_e(C_{e,j}). Then
 D⁻¹ ∑_e w_e [ ∑_j sup_I |μ_{e,j}(I)−|I|μ_{e,j}| + ∑_j |μ_{e,j+1}−μ_{e,j}| ] = o(1),
where both cells of each adjacent pair are retained. The supremum over shifts may be taken per sender, too. Thus on the original unit scale there is true simultaneous angular flatness across almost all occupied cells, not merely aggregate equidistribution modulo one. If ℓ→0, the conclusion also holds provided Q(R,K;E)→0 for every fixed multiple K=C/ℓ (C≥2). All errors are in height-first order.

Proof. Allow arbitrary complex sender profiles g_e supported on [−(T+2)R,(T+2)R] with |g_e|≤C, Lipschitz ≤C/ℓ and all indefinite integrals over intervals bounded by Cℓ. Let F(x)=R⁻¹∑ g_e((x−W_e)/w_e). On overlapping pairs w_h≤w_e, integrate the h-profile against e by parts over the h-support. The primitive is O(ℓ w_h), and the e-profile has variation O(R w_h/(ℓ w_e)) there, so the pair contribution is
 O( w_h/R · (w_h/w_e + ℓ/R) ).
The first summand totals O(δD) by dyadic e-counts at each h and the second O((ℓ/R)D) by packing lighter h at each e. Thus ∥F∥²≪(δ+ℓ/R)D, δ as above with enlarged support constant.

For u≥w_f compare the incoming prefix w_e≥u at x=W_f to F averaged on radius r=ℓu. The errors per summand before normalization are O(u/w_e) above u by Lipschitz and O(w_e/u) below u by the primitive bound. For w_e≥r/R all contributions lie in |W_e−W_f|≤(T+3)Rw_e and dyadic counting gives O(δ) after normalization by geometric summation. The smaller weights lie within (T+3)r and cost O(ℓ/R) by packing. When ℓ is bounded below, the strong maximal proof above applies (r≳w_f); when ℓ→0 first force u≥w_f/ℓ and control the deletion by Q(R,2/ℓ;E) via the preceding pair expansion. Thus the incoming weighted L² norm squared is o(D). Reversal gives
 D⁻¹ ∑_e w_e sup_{g_e}|∫g_e dμ_e| = o(1).
The profile bounds C are fixed before limits.

For the first asserted conclusion use the piecewise profiles on C_{e,j} equal to z_{e,j}(1_{I_{e,j}}−|I_{e,j}|) in the rescaled coordinate, for independent choices of intervals and unit complex numbers z_{e,j}. For adjacent differences use ∑ z_{e,j}(1_{C_{e,j+1}}−1_{C_{e,j}}). Both types are bounded by 2, have all primitive increments O(ℓ) (zero mean per cell in the first case, telescoping in the second), and have O_T(1+R/ℓ) jumps. Smooth by convolution with the uniform probability on [−τℓ,τℓ], τ fixed small. This preserves primitive bounds and gives Lipschitz O(1/(τℓ)), changing the test only within τℓ of a jump. To estimate total error, discard weights w_f>w_e/B. At fixed B≥2 this costs o_B(1) per sender by recentering each fixed dyadic band with D(O_B(R))=o(R). For ℓ→0 take B=C′/ℓ, costing o(1) in weighted mean by the stated Q hypothesis. Remaining strips have mass O_T((1+R/ℓ)(τℓ+1/B)/R)=O_T(τ+1/(Bℓ)) per sender by unit packing. Send B or C′ to infinity, then τ to zero. The dual profile estimate therefore holds for the sharp tests. Choosing the phases and intervals independently per cell proves both claims.

In particular for nonnegative recipient masses, if any fixed positive proportion of the total mass were carried by unit cells each having all their recipients confined to a proper subinterval of relative length ≤1−η (even with adaptive locations), then the first sum would stay positive. For ℓ=1 cells are exactly the integer parts of W_f/log p_e, shifted by the integer S_e. The argument is geometric and does not prove that prime events violate this law.

Member-reported, working algebra checked directly, no numerical scripts or outside references. Remaining gap: exclude the indicated simultaneous cell occupancy or other diffuse laws arithmetically. Finite M and large comparable counts remain untreated. No unconditional solution claimed. Credit balance not visible.

