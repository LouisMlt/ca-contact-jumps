# CP90 history synthesis, member-reported

Scope is the four active handoff files, including inherited arithmetic and failed ledger. Status NOT YET. One connection under investigation joins Theorems 165, 156, the auxiliary-approximation limitations of §§5,7 and Proposition 171.

## Short kernel duality (proof state)

Take a putative failure, thin to any fixed n with maxima L_i=o(X) and minima p_i,b_i tending to infinity. Replace P_s in (400) by a rational ordinary polynomial P(z) of degree s=o(X) with P(0)=1 and |P(z)-2^z|<exp(-cX) uniformly for |z|≤C max L_i. Taylor truncation plus rational rounding suffices e.g. s=ceil(X/sqrt(log(X/max L_i))), coefficients rounded on a common denominator 2^O(X+s log X). Use independent scales in a string as in §11.5, d=m=0. Then B=exp(c'X) can greatly exceed 2^s, in contrast with §11.1. Congruence at 3 follows from P(0)=1 and denominator prime to 3. Thus every short congruence kernel vector annihilates prime labels p_i p_j-1.

Dual test underway. If all short vectors kill labels, transference for lattices in polynomially many columns gives a single integer t such that t(P(σ h_i+τ h_j)-1) stays modulo 1 within B^{-1+o(1)} of λ(p_i p_j-1) for every column, for arbitrary λ. Because 2^s=o(B), the integer windings then have vanishing finite differences of order s+1, giving exact integer-valued polynomials in the tested scales. One can try to constrain the allowable t modulo p_i^((b_i+1)s) by reading those polynomials from the top coefficients. Still unproved whether the near-constant phases are impossible; short ranges do not permit cheap extrapolation from σ,τ near T/log 2 back to zero.

Only algebra to date, unreviewed. Next step is to quantify the inverse polynomial constraint and exploit the prime-power denominator. No script, credit usage not visible.

## Derivative rigidity (member-reported, conditional, unreviewed)

A useful exact step emerged. Allow string length exp(γX) with 1/2<γ<1 by thinning the 3-adic modulus and B to sufficiently small exp(cX). Suppose the transference conclusion holds throughout that square. Write σ=σ_0+3^a u, τ=τ_0+3^a v and R=t(P(σ h_i+τ h_j)-1)-Q(u,v)-λ(p_i p_j−1). Here Q is an integer-valued polynomial of total degree ≤s and |R|≤exp(-cX) on the grid square. Derivative bounds from interpolation on equispaced nodes give |∂²R|≤exp(-(2γ+c)X+o(X)). At integral nodes the second partial derivatives of Q have denominator dividing lcm(1,…,s)^2=exp(o(X)), by Vandermonde and differentiating the binomial basis. But h_i and h_j have common denominator exp(2X+o(X)) and absolute values exp(-X+o(X)). Therefore h_j Q_uu − h_i Q_uv and h_j Q_uv − h_i Q_vv are rational with denominator ≤exp(2X+o(X)) and modulus ≤exp(-(1+2γ+c)X+o(X)), forcing both to vanish identically. Thus Q is exactly a univariate polynomial in h_i u+h_j v plus an affine form. The corresponding first derivatives alone fail to close by the exponent γ+c<1. Need a polynomial-column transference argument for a sufficiently large grid and an exploitation of the resulting rigidity.

## Refinement of dual test

For all n primes use a single polynomial P on z=∑σ_i h_i and use grids in all variables; the label is ∏p_i−1. For a dual t, Hessian rigidity implies an integer-valued univariate polynomial in A·u plus affine where A is the primitive integer vector proportional to (h_i). Since |A_i|=exp((n−1)X+o(X)), the Hessian entries are not just integral with small denominator but divisible up to that denominator by A_i A_j. More precisely at zero, Taylor coefficients in the primitive variable of orders j≥2 are coefficients of the integer-valued univariate restriction along a Bezout vector. Extrapolation to σ=0 loses exp((1−γ)Xs), so this divisibility only determines orders within O((1−γ)s/n) of the top relative to t modulo D. The derivative constraints in the interior are under study. 

## Sparse grid suffices (member-reported, written)

One does not need exponential dimension in the duality step. On the u-axis take the union of blocks {j 2^k : 0≤j≤2s, 0≤k≤K}, K maximal such that 2s·2^K is within the permitted string. Use Cartesian powers of this grid in any fixed number n of variables. This has polynomial size in X. On every rectangular choice of blocks the integer windings have mixed differences of total order s+1 zero (their moduli are ≤2^(s+1) B^(-1+o(1))<1), so are the evaluations of a polynomial Q of total degree ≤s by Newton interpolation. Adjacent blocks overlap in s+1 points along any differing axis, so give the same polynomial. The all-k=0 rectangle makes Q integer-valued on Z^n by the binomial expansion. The kth largest blocks provide the needed interpolation bounds on residual R at u=0 and on all derivatives of fixed order; indeed the Lagrange basis at equidistant j/(2s), 0≤j≤2s, has coefficients exp(O(s)) by the factorial denominators. For each fixed n this costs exp(o(X)) after tensorization.

A self-contained transference proof uses Gaussian Fourier series. Let dimension m polynomial in X, Λ={v∈Z^m: v·a∈Z}, a rational column of polynomial values, DΛ its common denominator. If c·λz is integral for ∥c∥₁≤B in Λ then use r=B/(m X)^2. The Gaussian sum ∑_{c∈Λ} exp(-π∥c∥²/r²)e(c·λz) differs from its unmodulated value by exp(-Ω(X² m)) since ∥c∥₁>B forces ∥c∥₂>B/√m, and the total remaining half-Gaussian is at most (1+2r)^m. Expand the lattice indicator as the average of e(tc·a), 0≤t<DΛ, and transform each coordinate Gaussian by Fourier series. Some t has ∑_{v∈Z^m} exp(-πr²∥v+ta−λz∥²) ≥ 1/(2r^m). Splitting the Gaussian in half again yields dist(ta−λz,Z^m)≪√(m log r)/r=B^(-1+o(1)). The Gaussian transform identity follows by summing its translates on the real circle and evaluating the Fourier coefficients by ordinary integration.

## Critical dual obstruction (member-reported, written)

Upon rechecking the duality direction there is an automatic scalar. All columns a obtained after subtracting their 2-adic interpolation labels 2^{m+k} are 3^J-integral multiples in the localization at 3, with J≈a. Let D' clear their denominators, prime to 3. For any λ choose u nearest λ·3^J. Choose an integer t solving 3^J t≡u mod D'. Then t a≡u a/3^J mod 1 identically (D' a divisible by 3^J). Thus if a is nearly an integer vector z of norm e^{o(X)}, ta≡ λz to within O(∥a-z∥∞+3^(-J)∥z∥∞) automatically for each λ in [0,1]. For unshifted columns P(z)-1 at degree o(X), this is precisely the natural approximation already present, and is stronger than the Gaussian transference near the stated bounds. Hence the sparsified-grid dual test imposes no extra arithmetic condition on hits by itself. Any useful sharpening must remove this class of automatic characters. 

## Short affine relations in CP89 ratio strip (member-reported, written, unreviewed)

Fix 0<ε<1/40 and K≤X^(ε/100). Use (403) and retain only pairs outside (404), so the labels ρ_i are distinct by Proposition 133. Put A_i=u_i e_i, B_i=v_i d_i, C_i=A_i/B_i and D_ij as in (406). Then
X^(1/4−2ε) ≤ B_i ≤ X^(1/2+2ε),  R B_i² ≤ X^(1+2ε),   1≤|D_ij|≤X^(2ε).
Indeed M_i²=(L_i M_i)·(M_i/L_i)≤X^(3/2+2ε), so v_i≥X^(1/4−ε)(1+o(1)), and R≥1/(2K). Every gcd(B_i,B_j) divides D_ij.

For up to three distinct indices take any nonzero c_i in Z with ∑c_i=0, |c_i|≤X^(1/10). Then ∑c_i log ρ_i cannot lie within X^(-3/4) of zero. Otherwise the expansion preceding (406) implies
|∑c_i C_i| ≪ R[X^(-7/4)+X^(-19/10) log²X].
Clearing ∏B_i costs at most X^(3/2+4ε)/R using the two largest factors for the R estimate. Thus ∑c_i C_i=0 exactly. But clearing and reducing modulo B_i shows B_i divides c_i A_i ∏_{j≠i} B_j. Each gcd(B_i,A_i) divides D_ij, as does each gcd(B_i,B_j), so B_i ≤ X^(1/10+6ε) whenever c_i≠0. This contradicts B_i≥X^(1/4−2ε) since ε<1/40 (tighten to ε<1/60 throughout to make this last inequality strict).

In particular no three of the surviving scaled labels lie in a geometric progression or any rational power orbit (for reduced rational labels of height ≤log K, commensurate ratios have relation coefficients O(log K) by valuations). More generally if R≥X^(8ε) the same method covers four indices with |c_i|≤X^ε and exact ∑c_i log ρ_i=0. Indeed ∏B_i≤X^(2+4ε)/R², hence clearing costs O(X^(5ε) log² X/R)=o(1). The modular size bound becomes B_i≤X^(9ε). Thus in that range the scaled rational labels are multiplicative Sidon. Remaining gap: unrelated rational labels, no reason a growing hit list supplies many pairs in a common table.

## Precision lifting pivot (coordinator request, member-reported proof state)

For large primes one can center V_i=exp(z_i)2^(-k_i) in [1,2), k_i=⌊log₂p_i⌋, with log X budget for z_i=log p_i. The simultaneous pure system z_i exp(b_i z_i−b_j z_j)=z_j then holds to exp(−min L_i+O(log X)) by (306). The shifted lifting theorem, if available, converts all these to exact equations. The lifted pure system is a real one-parameter family; without some pinning of V_i it costs no occupancy. A low polynomial annihilating the rational tuple V_i via degree D in n coordinates by pigeonhole requires D^(n−1) H ≳ max L_i for coefficient log height H, whereas precision u=H^B requires H≤(min L_i)^(1/B), with B depending on n and no available B≤n. Multiple power encodings by shifted exponentials likewise increase the dimension. Investigating a second route via exact pure equations and across-pair consistency. Other agent has complementary CP89 ratio work so that route is paused.

## Geometric factors can be encoded exactly at low budget

Use additional coordinates z_i^- = log(p_i−1), V_i^- = exp(z_i^-) 2^(-k_i) with k_i=⌊log₂ p_i⌋ and the original z_i,V_i. Then (1−p_i^(-1))=V_i^-/V_i costs no coefficient height. For t_ij=b_i z_i−b_j z_j, enforce
z_i V_i V_j^- exp(t_ij)−z_j V_j V_i^-=O(X^C e^{-X}).
Shifted exponentials give this test at budget O(log X) and at full error. The missing step is pinning the rational V_i. For a common-label family one may use k_i=k_*/i for k_* a common multiple of finitely many i within O_F(1) of log₂p; then (V_i−V_i^-)^i=V_1−V_1^- exactly. This preserves a common latent displacement, but there is still a real family of solutions. 

## Stronger application on CP89 ratios (active)

Remove all large prime coefficients and even the log coordinates using y_i=b_i L_i−b_1 L_1 for n labels, y_1=0. When min L_i is a positive power of X, pure equations give v_i=exp(−y_i)=L_i/L_1 to precision exp(−X^η). Hence y_i=L_1(b_i v_i−b_1). The residue locus of (y,v) has dimension ≤n, variables being v_2,…,v_n,L_1. For a common ratio table M_i/L_i=Rρ_i to exp(−δX) with n=2r distinct primes, r≥3, r−1 further relations imply dimension ≤r+1. Shift-free real graph rank via lift Prop 6.6(ii) forces at least r−2 independent short rows m with m·y=0 and v^m=1 on representative, since y=O(log X). Any such m must also satisfy ∑m_i b_i v_i=0 after augmenting m_1 for sum zero. Thus both toric and linear constraints apply; want prove at least r extra codimension on the table unless all ρ_i equal. Investigating now.
