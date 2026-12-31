# Failed approaches and corrections ledger

Companion to [the active mathematical research document](alpha1-separation.md). References are to the Checkpoint 84 source note (§§1–86); source section numbers are provenance labels. “Closed” below limits a method, not the truth of WSC.

## 1. Closed or restricted routes

| Route | Actual result and precise limitation |
|---|---|
| **Geometry, posets, Ramsey, Rankin tuning** | Real-base Proposition 16 (§17) and abstract prefix trees (§79.3) block a purely geometric solution and make the double-log loss order-sharp. They are not prime models. Under finite $M(R)$, $P_g(R)=P_\perp(R)$ for every nondecreasing $g$ (291), so prescribed slow growth does not ease the local target. |
| **Integral sums without prime-power integrality** | Proposition 103 (§79.10) allows integer, pairwise-coprime $S_i$, $h(S_j/S_i)=(1-o(1))X$, and avoidance (264)/(287), but bases remain real and $x_i^{b_i}$ need not be integral. Simultaneous integrality of $S_i,N_i$ and prime valuations is absent. |
| **Sparse real-base models** | §54 and §79.4 satisfy (31), (56), local count bounds and avoidance with arbitrarily slow growth. They show these conditions do not exclude sparse $\mathsf G$; actual prime roots at exponential precision are not modeled. |
| **Generic determinant/logarithm/S-unit budgets** | §§79.5, 79.8–79.9: reduced heights $X-O(\log X)$ beat analytic savings $\log X$, and clearing can cost $e^{X+o(X)}$. Moving subspace theorems give no common subspace; the encoding $(N_i,-(N_i-1))$ already has rank at least the number of points. Theorems 120–127 improve budgets but do not bound occupancy. Reopen only with new coefficient-height or integrality input. |
| **Checkpoint 84 discarded estimates (§86.7)** | A determinant using the small-base inverse exponent as a function of $\log q$ does not improve the existing $O(U\log(2+X/U^2))$ count on $L_i\asymp U$ below the square-root range. Additive spacing of reciprocals from curvature alone still permits the progressions in (313). Neither estimate is used in the checkpoint. |
| **Cross-height cancellation and derivative descent** | §82.1: formal offset cancellation at one height forces all coefficients to vanish. Identity $R_iC_i=G_i$ (292) reduces cost and saving together. Lemmas 110–111 exclude universal stationary rational auxiliaries and price polynomial jets, but transverse derivatives and clearing costs remain uncontrolled. |
| **Continued fractions and short relations** | Theorems 27–35 and Proposition 102 exclude restricted preceding-denominator and short-relation regimes. A preceding denominator can be comparable to the final prime denominator. Proposition 28 permits positive rational-test density near exponent $2$; long Euclidean algorithms and large partial quotients are compatible with hits. |
| **Nonnegative/subset polynomial tests** | Proposition 18 (§19) gives genuine primes passing the tests outside the weight window. Proposition 26 (§29) shows more subset tests do not improve the individual residual requirement without new arithmetic. Signed interpolation gives no genuine-hit density bound. |
| **Perturbed weights/regularity only** | Proposition 37 (§36) gives positive or full prime density at infinitely many heights for one smooth perturbation, with shared primes and large partial quotients. Fitted events leave the genuine window; the correction uses noninteger powers of $1/x$. Exact geometric-sum or integer-spacing input is indispensable. |
| **Polynomial density estimates** | Theorems 45–47 give only fixed fractional deficits in neighboring bands. The interval overhangs the pilot band and positive density remains possible. The $2.04759$ certificate limits that three-factor test, not prime events. |
| **Fresh-anchor/cyclotomic exclusions** | Theorems 4–6 need a fresh anchor; growing orders can make ceilings vacuous, and the $t=30$ sign example stops the series argument. §84.3 excludes level-one $r=2$ only in its stated normal form, leaving $r=1$ there; actual prime occupancy/global consecutiveness is open. |
| **Fixed polynomials, Ax, cubes, product identities** | Theorems 54–62 cover fixed degrees/coefficients and leave one exceptional label; Theorems 58–59 give lower rank bounds; Theorem 98 covers fixed patterns in a power-sized coefficient box. Variable powers, growing grids/coefficients and large rank remain outside. Exact defining identities may cancel before nonvanishing is tested. |
| **Blanket small-gcd exclusion** | $\prod_{j<J}\gcd(A+j,B)\mid B(J-1)!$ bounds only fixed-array cofactor mass. Maynard gives infinitely many $R=601$ fresh hits with initial $G_j=1$ and a near-ratio edge to $1$: fresh cliques, not independent counterexamples. Generic small gcds leave forms tall; no cofactor supersaturation law is known. |
| **Divided-difference crossings** | §84.4 excludes sufficiently narrow odd crossings for all-odd prime occupancy by parity. Continuous unbounded $Z(X)$ gives integer crossings without integer/prime bases; even crossings remain open. |
| **CA slopes, containment, named families** | §83.5's local slope identity does not prove global supporting lines; Maynard shifts can reverse the sign. §84.5 parent containment does not transport gap mass. Primorial/factorial/lcm exclusions in §84.3 are named-family results only; mixed/higher faces remain open. |
| **Fresh-only constructions** | §84.6 proves $bM=L+\log b+o(1)$, $K/(p/X)\to-b\log b$, and fresh span/mass divergence under its hypotheses. But $\log|K|=X-2\log X+O(1)$ is full height, and one fresh anchor with higher satellites is unresolved. A counterexample needs higher-mass occupancy. |
| **Finite computations and Lean cores** | Finite harnesses check identities/signs only, not asymptotics or prime supply. The reported Lean audit certifies exact binomial/case-II congruences and rational growth bounds only, not hit-scale limits, occupancy, (296), (305), or WSC. Toolchain-failed external builds were not certified. |
| **Swarm exhaustion/branch closure** | §§80, 83–84 record zero accepted solutions and abandoned directions. Resource exhaustion and branch closure are process facts, not mathematical evidence. Only an unconditional proof or genuine prime counterexample meets the acceptance standard. |

## 2. Corrections that must not be lost

* **Localization (§24):** use the direct repair on the original selection, not block completion before splitting on $L_*/D_*$; it gives $D_*=O_C(X\log X)$ in the diffuse case, not WSC.
* **Successor tail (§§54–55):** the infinite-$\mathcal M$ display diverges by (54). Count only finite $\mathcal H(T,a)$ in (178), using the stronger tail (193).
* **Theorem 107 sign (§83.6, §85.7):** after $b_7=kb_6$, $k\ge2$, $\ell_6/\ell_7=k(1+O(\log X/X))$, so $\log(\ell_6/\ell_7)$ is bounded away from zero; the local sign concern is answered at working level, not independently verified globally.
* **Positive-unit branch (§84.2 versus §85):** Theorem 112 excludes (309), and Theorem 113 excludes (310) without small shifts. Do not list the old odd-$q$, case-I, $\beta=0$, $r>2$ residual as open. These are pair exclusions, not occupancy bounds.
* **Fresh scale (§84.6):** use $bM=L+\log b+o(1)$ and $K/(p/X)\to-b\log b$; the older looser displays and B26 quarantine are superseded, with no WSC consequence.
* **Convergents (§84.4):** unqualified eventual $u<v$ is false. Under $G>2Rv$ and $\alpha<1$, $u>v$ is impossible and coprime $u=v$ forces $u=v=1$; the general automatic-independence band remains open.
* **Whole-face budget (§84.5):** use $\mathcal M+\log V\le(1-\varepsilon)X$, $\mathcal M=\max(U\log p_1,V\log p_q)$. $H=O(\log X)$ alone is insufficient because $\log p_i$ can have order $X$.
* **Fresh count versus mass (§85.7):** (328) is a cardinality statement. Do not infer fresh-mass dominance when fresh count is bounded; one fresh anchor with light satellites remains open.
* **Retractions (§80):** the exponential-precision potential claim is retracted to $X^{-1+o(1)}$; the stronger $P_g$ target is neutral by (291); the finite census is not asymptotic evidence. Theorem 108's recorded margins are $-34/75$ and $-84/75$, with no isolated-vertex conclusion.

## Checkpoint 85 additions (local §7)

- **Uniform lower limits.** The abstract construction in §7.1 has finite local counts and sublinear comparable counts, yet every root has sparse outgoing mass at some arbitrarily large scales. A positive lower limit at every scale needs extra input. The positive upper density of successful stages in Theorem 128 survives.
- **Common translates.** Theorem 130 extends the fixed fractional deficit to every compact critical band. The Bernoulli calculation after Corollary 131 shows why the translate bound alone cannot imply (56). A new argument must exploit arithmetic or control partial patterns. Clearing missing coordinates by unrestricted minors loses the exponential budget.
- **Moving supports.** Propositions 132–134 bypass fixed list size for specific product and spacing tests. The obstruction is now supply of relations with the stated coefficient mass or divisor budget. None is automatic from a dense ball.

## Checkpoint 86 additions (local §8)

- **Outgoing weight cutoffs.** The alternating-slot example in §8.4 allows a sender to choose a recipient cutoff separating opposite angular directions. The incoming prefix law and the comparison of each outgoing prefix with its own total survive. A stronger angular law needs extra restrictions on cutoffs or prime input.
- **Conditioning on rare events.** An earlier fixed truncation error in mean need not stay small on increasingly rare later successes. Use full-list score products and fixed-stage approximation as in Corollary 140. This gives no control over arbitrarily heavy senders outside the selected list.
- **Missing translates.** Theorem 142 handles varying masks when missing fractional parts have the bounded-rank approximation (365). Positive hit density alone supplies no such approximation. Reopen with a rank bound on a positive proportion of dense rows or an argument covering unbounded rank.

## Checkpoint 87 additions (local §9)

- **Truncated weight ranges.** For any prescribed nondecreasing finite range $G(R)$ the construction in §9.9 has positive diffuse density and bounded local counts, yet the mass in (388) vanishes uniformly. The arrays depend on $G$. A proof needs actual prime input or a bound involving the count function of the same family, as in (381).
- **Growing depth.** The backward induction in Theorem 148 is for each fixed depth. The exponential kernel after (381) controls one reversal. To force an infinite path one would need quantitative control of accumulated outgoing errors along admissible radii.
- **Arithmetic structure.** Spacing (382), reciprocal rank (384) and short-height cycles (387) are compatible with many unrelated hits in a single window. Reopen with a supply theorem for a short integer span or for repeated primes across centers. The chord error at $1/3$ exceeds $1/4$. The triple exponent test uses the exact spread and does not extend by that argument to four summands.
- **Changing missing coordinates.** Lemma 153 gives exact vanishing after fixing the hits even when the missing coordinates change. In dispersed masks the rows of high degree in the free variables have the elementary rank in §9.8. The next step is nonvanishing using the actual arithmetic of the coefficients or of the hit coordinates. The separate analytic germ approach also lacks a multiplicity or independent gradient bound within its height budget.

## 3. Acceptance rule

Fix structural parameters and height limsups before outer radius limits; recompute independence graphs after recentering. Separate an unconditional WSC/bounded-jump proof or genuine prime counterexample from audits, necessary conditions, models, finite checks, Lean cores, and branch closure. Every claimed breakthrough must state its proof burden before and after.
