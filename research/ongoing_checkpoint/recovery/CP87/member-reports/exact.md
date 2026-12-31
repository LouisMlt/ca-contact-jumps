# CP87, exact prime-local direction. Member report.

Working target (305), fixed R chosen before taking height. Seek arithmetic use of simultaneous geometric sums and prime logarithms. Status unreviewed. No scripts or credit meter at outset.

At each hit write L_i=log q_i, b_i exponent, Γ_i=log(L_i/(1−1/q_i)). Then b_i L_i+Γ_i=X+O(X³e^{-X}). This gives near linear dependence of small prime logs at a *logarithm of logarithm* target. Telescoping differences of Γ_i on a cycle kills the b_i L_i terms identically. A nontrivial relation on Γ_i modulo logarithms of small rationals would instead suit Matveev (or simultaneous forms), but I have no such supply yet. Useful when L_i≪X^δ. Investigating inhomogeneous approximation and auxiliary products.

Investigated repeated-shift product relations. For D_{i,h}=1−q_i^{−b_i−h}, one exact product relation of small polynomial coefficients gives via the hit
 ∑ m_{ih} L_i q_i^{−h}/(1−1/q_i) = O(X^C e^{-X}),
the leading form. Clearing denominators costs ∑h L_i and Matveev costs ∏ L_i times that height, within X when the supported q_i are sufficiently small. In larger regimes the rational correction need not be negligible, and no supply of exact product relations has been derived. The derivative/log coordinate f(b_i L_i)=X+log(b_i(1−1/q_i))+O(X³e^{-X}) alone cancels only for equal target rationals. Quantitative six-exponential grids lack a noncollapsing second coordinate because S_i L_i ≈ T is a common product.

Hermite possibility investigated. The inverse exponent b(q)=log(1+T(1−1/q)/log q)/log q has
 q b'(q)=(1/(q−1)−b)/L−1/L²+O(X/T)
at a hit with L=log q. Replacing 1/L by S/T introduces a common T but also tall S≈e^X/L. Derivatives of integer-valued auxiliaries in q,b therefore lose e^X per basic jet, absent a stationary combination. Taking N=q^b as auxiliary coordinate gives qN'/N=1/(q−1)−1/L+O(X/T) but clearing its row height still costs X. No jet estimate claimed.

Promising exact exponent structure obstruction. If b_i=a_i B+c_i C for several fixed rows with small integral a_i,c_i, then x_i=a_i L_i−a_0 L_0 and y_i=c_0 L_0−c_i L_i satisfy |θ x_i−y_i|≪log X/max(|B|,|C|) for θ=B/C (swap basis so |θ|≤1). Both exp x_i and exp y_i are rationals of height ≤2H with H=max_i (|a_i|+|c_i|)L_i. Three independent rows give a quantitative six-exponentials obstruction when H is below a power of log X. Unlike single-target linear forms, this removes Γ_i at polynomial relative precision using the exact same exponent span across many primes. Next derive explicit elementary auxiliary bound, generalise to rank k.

**General rank proposition, proof draft.** For fixed k≥2, r>k(k−1), n=r+1, in the X³ window with distinct prime bases and L_i=log q_i, suppose there are real B_1,...,B_k and integer row vectors v_i satisfying b_i=v_i·B. Put H=max(1,max_i ||v_i||_∞ L_i). Then
 H ≫_{k,r} (log X)^{1/k−(k−1)/r}.
For k=1 and r≥1 the bound is H≫log X by direct isolation. More generally one may allow |v_i·B−b_i|L_i ≤O(log X). This is an affine progression obstruction when B includes a common offset.

Suppose along a subsequence H=o((log X)^λ), λ=1/k−(k−1)/r. For all i, (B·v_i)L_i=X+O(log X), hence ||B||∞≳X/H. Write θ=B/||B||∞ and x_i=L_i v_i−L_0 v_0 for 1≤i≤r. Then |θ·x_i|≪H log X/X. For k=1, x_i=log(q_i^{v_i}/q_0^{v_0})≠0 and rational isolation gives |x_i|≥e^{-2H}, impossible.

For 1≤d<k put r_1=1 and r_d=ceil(r(d−1)/(k−1)) for d≥2. Each r_d<rd/k since r>k(k−1), and 1/d−(d−1)/r_d≥λ. By induction at most r_d rows lie in any d-plane through 0. Otherwise select r_d+1, project onto d coordinates injectively on the plane, absorb the inverse linear map into B, and apply rank-d with no height increase. The zero vector cannot occur.

Choose N=ceil(C H^{r(k−1)/(r−k(k−1))}), M=ceil(2k N^{k/r}), C sufficiently large depending on k,r. Use componentwise multiplication on the positive rational torus. Let
 A={exp(∑ m_i x_i): 0≤m_i<M integral}.
It has M^r points by unique factorization. For any complex irreducible proper subvariety Z of (C*)^k of dimension d and any one A-translate, the number of a∈A giving that translate aZ is ≤M^{r_d} when d≥1, and 1 when d=0. Indeed all ratios with the same translate stabilize Z. The subgroup they generate has closure of dimension ≤d (translate by a point of Z). Its trivial integer characters have rank at least k−d: distinct characters of the subgroup are linearly independent as functions on it by the translate-and-subtract argument, so the coordinate ring of the closure is the group algebra of Z^k modulo trivial characters. This quotient is free since all entries are positive reals, and its group algebra is a Laurent polynomial ring whose number of variables is its rank. Unique factorization forces m_i unchanged whenever some trivial character pairs nontrivially with v_i, leaving at most r_d coordinates free. For d=0 none is free.

No nonzero polynomial P of individual degrees <N vanishes on the k-fold product A^k. Otherwise put V_j=∩_{a∈A^j}a^{-1}{P=0} inside the torus for j=0,...,k, A^0={1}. The sets are nonempty and nested, so for some j<k their consecutive dimensions agree at d≤k−1. Every translate by A of a top component of V_{j+1} is then a top component of V_j. The number of top components of V_j is ≤(kN)^{k−d}, by the affine Bézout bound for intersections of hypersurfaces of degree ≤kN. But M^r>(kN)^k for d=0 and M^{r−r_d}>(kN)^{k−d} for 1≤d<k, contradiction.

The monomial evaluation on A^k has full column rank D=N^k. Extract a nonsingular D-square matrix. For each row z=∑ m_i x_i, 0≤m_i≤kM, the entries exp(j·z), 0≤j_s<N, have common rational denominator ≤exp(C_{k,r} NMH), because each q_i-exponent is bounded by O_k(NM||v_i||∞), and q_0 analogously with an extra r. Therefore |det|≥exp(−C_{k,r}D NMH).

Project each z onto θ^⊥ by adjusting a maximum θ-coordinate, changing it by O_{k,r}(MH log X/X). Taylor-truncate exp(j·z') at degree s=floor(c_k N^{k/(k−1)}) with binom(s+k−1,k−1)≤D/2. Polynomial dependence on k−1 coordinates gives rank ≤D/2. Taking C large guarantees C_{k,r}NMH≪s with ratio as small as desired. Taylor's estimate then gives entry error ≤e^{−10s}; projection error is also ≤e^{−10s}, since s=O_{k,r,C}(H^{1/λ})=o(log X). Entries have modulus ≤e^{s/10}. Any nonzero determinant term by column multilinearity between the low-rank and error matrices needs ≥D/2 error columns. Thus |det|≤2^D D! exp(−4sD), impossible. All dimensions other than M,N,D,s are fixed before height. This ends the proof modulo an explicit Bézout citation or self-contained replacement.

Consequence: for fixed k and ε>0 in the small-base range L_i≤(log X)^{1/k−ε}, a fixed-rank k progression of exponent side ≤(log X)^{ε/2} contains only O_{k,ε}(1) hits. No additive structure is supplied for (305).

Bézout input and reduction. Use Hartshorne, Algebraic Geometry (Springer GTM 52, 1977), Chapter I Theorem 7.7 (projective Bézout with one hypersurface): for irreducible projective Y over C of positive dimension s and degree h not contained in a hypersurface of degree u, all irreducible components of the intersection have dimension s−1 and their degrees counted with the positive intersection multiplicities sum to hu. For the needed inequality homogenize all defining polynomials in P^k, starting with P^k and successively intersecting each irreducible piece. Retain pieces contained in the next hypersurface, drop points outside it, and replace other pieces by all nonempty components. Then ∑_Z deg(Z)(kN)^{dim Z} never increases. Restricting to the torus gives at most (kN)^{k−d} components of dimension d. This invokes only the classical one-hypersurface theorem; no group zero estimate needed. Exact source from standard reference, not re-read externally.

**Stronger application, reciprocal lemma at full precision.** The proof actually gives, for distinct primes and nonzero v_i∈Z^k arbitrary and H=max(1,max ||v_i||∞ L_i),
 inf_{B∈R^k} max_i |L_i(v_i·B)−1| ≥ exp(−C_{k,r} H^{1/λ}).
Indeed write the error as e^{-E} and assume E/H^{1/λ} unbounded, giving ||B||∞≥1/(2kH), |θ·x_i|≪H e^{-E}, s=o(E), and the previous proof verbatim (induction needs d-plane thresholds 1/d−(d−1)/r_d≥λ). For k=1, λ=1. Hence rank_Q {1/log q_i} ≥ k+1 whenever n≥k(k−1)+2.

A hit has |L_i S_i/e^X−1|≤X³ e^{-X}. If all n geometric sums admit |S_i−v_i·B| ≤e^{(1−δ)X}, any fixed δ>0, then
 max_i ||v_i||∞ L_i ≫_{k,r,δ} X^{1/k−(k−1)/r}.
This uses full precision instead of log X. In particular any (n−k)×n integer matrix A of rank n−k with maximum absolute entry U satisfies
 ‖A S‖∞ ≤ e^{(1−δ)X} ⇒ U^{n−k} max_i L_i ≫_{k,r,δ} X^{1/k−(k−1)/r}.
To see this assume the bound on U fails by o(1) along a sequence, so U polynomial. Invert a nonsingular (n−k)-minor P and multiply the parametrization by det P: each row vector for dependent coordinates is a row of −adj(P) A_free, and for free coordinates det(P) times the unit vector. Take B=S_free/det P. Entry sizes ≤O_n(U^{n−k}), errors ≤O_n(U^{n−k−1}) e^{(1−δ)X} ≤e^{(1−δ/2)X}. The claimed lower bound follows. Thus no n−k independent additive near-relations with small coefficients when all base logarithms are below X^{1/k−ε} and r≫_{k}1/ε. This differs from earlier rank-one ratio tests and from (345) on reciprocals of sums.
