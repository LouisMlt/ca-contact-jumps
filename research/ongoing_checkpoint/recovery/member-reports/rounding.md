# CP86 rounding contributor, working mathematics pending review

Target (56) in every compact band. CP85 proves the O(A/log r)
common-translate result on all r shifts. A list of density delta only
guarantees typical rows have about delta*r successes, so the active question
is whether their varying masks permit integer isolation without the full
per-missing-coordinate determinant height. No new claim yet.

Analytic bottleneck. For a fixed finite shift list and t=log(a/A),
the amplitudes U_{a+h}/U_a have leading term exp(-h (A/a)^2),
entire in z=A/a. A polynomial P(a) of degree D gains controlled growth
after multiplying by z^D in this coordinate. The omitted logarithmic
correction (log z)/A leads to a branch and destroys superexponential
Taylor gain. A route past positive-density combinatorial masks would be
o(A) for one fixed-length list of shifts by a branch-removing construction,
since positive density forces many common starts for some fixed shifts.
No bound yet.

Alternative rank route. For many integer polynomial combinations B(a)
with |B(a)y(a)| exponentially small uniformly in a, short integer
combinations eliminating all missing entries at a *single* row may
suffice to span the elimination subspace. This requires a successive
minima estimate, not just pigeonhole, because the exact hit vector
could be orthogonal to every short relation in a proper subspace.
Even assuming success, the row-dependent masks still obstruct zero
counting. No resulting exclusion asserted.

Potential completion target. If positive-density hits imply rational
approximations y_b≈n_b/d_b at *almost every* b, denominator e^{o(A)}
and error e^{-M A} for arbitrary fixed M, CP85 on fixed consecutive
shifts would contradict it. Simple minor inversion loses r*H in
denominator height (H log coefficient), which may exceed M A.
Averaging over alternative short linear forms at each row might avoid
charging r*H individually. No proof of the completion step.

Single-height direct pigeonholing. With δA hits a fixed integer
combination of actual q_a can be made <1 at that height and hence zero.
This cannot itself contradict integer supply since even arbitrary
integers of log size O(A) admit many relations on that support.
To exploit exponential accuracy e^{-A²} one needs simultaneous
cancellation at several starts or a rank argument beyond one relation.

Discrepancy obstacle. Thickening exact hits to |q−y|<r for fixed
small r creates intervals in X of length roughly A exp(−A/c). A
generic oscillatory Fourier saving exp(−A/(2c)) cannot by itself
exclude them. More derivatives generally worsen the exponent.

Multiplicity possibility. To handle a common-start set of density δ^r,
one could try to extract high-order vanishing of one auxiliary at each
of these starts. Differentiating the inverse root introduces log q
factors. The common-weight identity replaces each log q by e^X/S(q,b)
up to tiny error, but clearing S costs e^{A²}. No useful differential
operator with arithmetic coefficients found yet.

Derivative arithmetic refinement. A homogeneous auxiliary of degree d
in the hit roots gives integer divided derivatives of order m≤d. If
all divided derivatives through order m vanish at a hit, the scalar
restriction in a vanishes to that order. However first-layer analytic
growth scales d A, so m≤d does not improve the common-start estimate
enough. Need one arithmetic direction tracking the curve rather than
all formal root derivatives.

Frozen-root derivatives. Requiring P_h^(m)(a)·q_{a+h} small gives
integer constraints after denominator clearing, without differentiating
q. But rank loss requires m at least the number of independent P_h,
since any m×r matrix with m<r automatically has a nonzero kernel.
The Taylor constraints for m≈r derivatives eliminate the large-r gain.

Interchanged rows. Let b range over all hit labels and h over nearby
shifts, viewing y_{b+h}(X) as an analytic vector in h. Every row h
contains δ-fraction integer entries, varying in b. Ordinary pigeonhole
recovers a subspace of relations approximating the vector for all
nearby h, but each row only tests its own support. Seeking a propagation
using the transpose direction.

Lifted matrix M_{a,h,k}=binom(a,k)y_{a+h} has exact integer observed
entries to weight precision; missing entries repeat along a+h constant.
After factoring U_a, CP85 gives low approximate rank O(A/log r)
for k<D=O(A/(r log r)), under fixed exponentially large shift count.
Any elimination should exploit repeated missing diagonals rather than
treating matrix entries as independent unknowns.

Key completion strategy. For each missing coordinate h seek a *single*
integer relation involving h and actual hits only, with nonzero
coefficient at h, error exp(−M A), coefficient height εA. This
directly gives a rational approximation to y_{a+h} small enough for
a later fixed-shift CP85 test. No denominator product over all
unobserved variables is required. Pigeonhole alone gives many
independent relations, but no guarantee of a pivot at h. Need
surjectivity or low-cost iterative closure on masks.

One obstruction to naive rank completion: all missing reals could be
of the form m_i θ+n_i for the same irrational θ. Then a codimension-one
space of integer relations can still fail to recover any of them.
Imposing all but one bad coordinate vanish separately per sample costs
#bad−1 extra constraints for each induced final vanishing, so the
relative gain is only 1/r, smaller than the lost Taylor rank.

Rank route. If missing values share one irrational obstruction m_b θ,
every CP85 combination forces an extra exact equation
∑_h P_h(a)m_{a+h}=0 for each a. A random mask appears to force large
rank, whereas periodic masks already succumb to CP85 by fixed equally
spaced shifts. Looking for a deterministic rank lower bound from
the lack of high-density complete translates.

Krylov interpretation. For bad coefficient row vectors m(a) supported
only at missed shifts, a rank upper bound for
[ m(a), a m(a), ..., a^{D−1}m(a) ] would constrain the combinatorial
zeros. An ordinary rank lower bound for m(a) does not suffice
(m(a)=(1,a,...,a^{r−1}) gives rank growth by one). Need to exploit that
each m_h vanishes on a positive fraction of samples a+h.

Veronese possibility. Suppose at all a, m(a) is an arbitrary linear
combination of k fixed row-polynomials A_h(a) and vanishes on δr
coordinates h, with k≈R and r≫R. The k×k minors only see joint
frequencies δ^k. Instead use symmetric d-th powers of the A_h columns.
All δr hits lie in a hyperplane, whose Veronese space has dimension
fraction (k−1)/(k−1+d). Taking d≫k/δ forces large simultaneous
rank loss, gain potentially proportional d/k per hit after multiplicity.
Need rank lower bound or structured alternative, and small weighted degree.

Cost adjustment. Symmetric determinant degree should be d/k times total
Plücker degree m if monomials balance variables, giving contradiction
against rank-loss multiplicity δ²d/k per sample since m≪A. Full
Veronese rank may fail, requiring a Hilbert-function version.

Equivalent interpolation. Construct F(t,z) homogeneous degree d in
k variables and t-degree E. At each a impose divisibility by
(m(a)·z)^s to multiplicity s−j on the jth t derivative, j<s.
A codimension fraction ≈sk/d suffices. Then F(t,A_h(t)) vanishes to
order s at δA samples, forcing identically zero if E+dD<sδA. Taking
d≈sk/δ works if kD≪δ²A. When columns lie in a variety, seek F nonzero
modulo its ideal. Components entirely inside some hyperplanes matter.

Arithmetic gap. Even if the interpolation argument succeeds, obtaining
the exact vectors m(a) from approximate integer equations requires a
determinant clearance. For coefficient log height H, clearing r rows
costs rH≈R M² A in the naïve CP85 parameter choice for accuracy M A.
Need amortization across a, or a method avoiding exact projected
vectors.

Nonlinear lifting caveat. There are ~r^d formal products of d shifted
roots but only r missing root variables. Eliminating nonlinear unknowns
at one row generally costs d^r in degree, larger than the formal
dimension binom(r+d,d); treating products independently loses the
nonlinear gain.

Global matrix possibility. For N short polynomial combinations P,
the matrix B_{hk,a}=binom(a,k){y_{a+h}} has entries zero at hits and
P B≈integer to exp(−M A). A rank argument should exploit the many
columns a simultaneously, rather than clearing one column at a time.
The obstruction is obtaining many errors in one determinant.

Dual denominator. For one sample a, if an integer D≤exp(MA/2)
has max_{miss} ||D y_{a+h}|| < exp(−2H), then m_h=round(D y_{a+h})
on all h satisfies P(a)m=0 for every short combination P. Ordinary
Dirichlet reaches only O(MA/H) coordinates. Restricting combinations
per sample to h either hit or in this small selected subset avoids
the single-row obstruction but may lose necessary polynomial rank.

Entropy caveat. If P_h(a) values can be assigned independently at
all rows, Dirichlet gives rH≈(u+M)A. Then (1−δ)rH<MA is possible by
taking M≫u/δ and dual denominators fit. But this captures no
cross-row dependence. The challenge is coupling these independently
chosen values while retaining the entropy advantage from δ-fraction hits.

Lifted linear transformations. Seek row space L and column space R so
LMR uses only successes, through exact cancellation of unknown diagonals
a+h constant. The condition for each missed b is
∑_h l(b−h)P_h(b−h)=0 for all retained row vectors l and
column polynomial tuples P. Need both dimensions ≫A/log r.

Current unresolved issue. The masks require exact arithmetic information,
not only approximate rank over reals. The following alternative focuses
on whether CP85 for complete translates has implications for long-range
correlations of the hit indicator beyond a single fixed deficit.

Possible clean criterion. For any many-hit sequence, define completion
profile C(τ,M): labels b where some d≤exp(τ A) has
||d y_b||≤exp(−M A). CP85 should exclude neighborhoods where
C(τ,M) covers all but o(1) of positions. Need a mechanism forcing
such cover from positive hit density, or a stronger low-complexity
correlation test implying many simultaneous completions.

**New partial result direction.** CP85 does not require each y to be
integer if all fractional parts belong up to exp(−M A) to a generalized
arithmetic progression of bounded rank k and side lengths exp(τ A),
even with arbitrary generators chosen separately at each start.
For k=1, a CP85 combination ∑P_h y_{a+h} tiny is either exactly tiny to
the needed exp(−B A) precision, or exposes an exceptional small
denominator approximation to the generator. A finite hierarchy of CP85
tests then handles exceptional generators by reducing rank one at a
time, charging height in the next test. This bypasses missing-coordinate
elimination whenever missing entries have bounded effective additive
rank at small coefficient height.

**Rank theorem draft (pending review).** Fix compact c,C, fixed integer
k≥0 and fixed H>0. There are L>0 and r0 such that for any fixed r≥r0,
r distinct shifts h with |h|≤exp(−1000r)A, the number of starts
a∈[cA,CA] where y_{a+h}=y_{a+h}(e^X) all satisfy
  ||y_{a+h}−∑_{j=1}^k m_{hj} θ_j|| ≤ exp(−L A),
  |m_{hj}|≤exp(H A), m_{hj} integers
is O_{c,C,k,H}(A/log r). Generators and coefficients can depend
arbitrarily on a. The same holds for r≤(log A)^{1/3} uniformly.
Coordinates already genuine hits use all coefficients zero. Other
coordinates may be unconstrained up to k exceptions by taking unit
coefficients.

Gap tests: For each fixed T≥1, CP85 supplies nonzero integer-valued
polynomials P_h(a) with max|P_h|≤exp(2A) on the real band and for
all starts except O_{c,C,T}(A/log r),
  exp(−B(T) A) ≤ |∑P_h(a)y_{a+h}| ≤ exp(−T A).
Here B(T) finite. Details below. Choose k+1 tests with
 T1>k(H+4)+4, T_{i+1}>B(T_i)+k(H+4)+4,
 L=B(T_{k+1})+k(H+4)+7, taking B(T)>T. At a start surviving all tests,
write each sum as λ_i=integer+∑_j c_{ij}θ_j+O(r exp((2−L)A)),
where |c_{ij}|≤exp((H+3) A). The (k+1)×k integer matrix c
has a nonzero left null vector z of sup norm ≤exp(k(H+4)A), by
cofactors on a maximal independent row and column minor (rank zero
uses one unit vector). Thus ∑ z_i λ_i is within
O_k(r exp((k(H+4)+2−L)A)) of an integer and tends to zero.
Its first nonzero summand has modulus ≥exp(−B(T_i)A), all later
ones together are exponentially smaller. The error is smaller too.
Contradiction.

**Gap-test proof.** Use CP85 §7.2 notation l=1/C,u=1/c,
t=log(a/A), I, R=100πr, U,F_{jh},σ_r. Expansion (350) holds
for the exact inverse y at every real start, by the same contraction
and Taylor argument with the hit error omitted. Fix T≥1. Take
 K0 l>T+5, H0>20(K0+1)(u+T+7)^2, B0>3000H0,
 K>K0, (K+1)l>B0+7,
 D=ceil(H0 A/(r log r)), m=ceil(4(u+T+5)A/log r).
All constants precede r, chosen sufficiently large. Use §7.2
integer binomial coefficients c_{hk}∈[0,floor(exp A)] for k<D.
Each P_h, Q_j on |t|≤R is bounded by exp(2A), since the unit-coefficient
bound there is exp(γ A), γ=101πH0/log r<1. Place the first m
Taylor coefficients of Q_0,...,Q_{K0} in boxes of sidelength
exp(−(u+T+3)A). There are at most
exp((u+T+6)A m(K0+1)) boxes, fewer than the exp(A rD) candidate
vectors (or its ceiling). A nonzero difference yields integer-valued
P_h, max ≤exp(2A) on the real band. On I each of Q_0,...,Q_{K0}
has its first m terms bounded together by exp(−(u+T+2)A) for large
r, and the same bound on the tail follows from
2 exp(2A)(max(1,sup_I|t|)/√r)^m as in §7.2. Since
log U=A exp(−t)+o(1), inserting (350) through K0 gives
|λ|=|∑P_h y_{a+h}|≤exp(−T A) everywhere; the remainder is
O_{K0}(r exp((2−K0(l−σ_r))A)).

For the other direction set B(T)=B0+6. Normalize all c_{hk} by
their positive maximum modulus M≥1. The normalized Q_j satisfy
the same bounds as in §7.2, independently of the pigeonhole step.
On every sample with |λ|≤exp(−B(T)A), expansion through K gives
|∑_{j=0}^K U^{-j} Q_j|≤exp(−(B0+5)A) for large r,A:
the exact extra term |λ|/(M U) is ≤exp(−(B0+6)A), and the remainder
is O_K(r exp((−(K+1)l+Kσ_r+γ)A)).
The §7.2 monodromy bound sup_I|Q_0|>exp(−B0 A) uses only
normalization, D and the chosen B0, not hit integrality.
The Taylor truncations T_j of degree ceil(4(B0+8)A/log r)
in §7.2 therefore obey sup_I|T_0|>exp(−B0 A)/2 and
|∑U^{-j}T_j|≤exp(−(B0+4)A) at the small samples.
The §7.2 sample count from exactly these inequalities gives
O_{c,C,T}(A/log r) exceptions. The unit coefficient bound and
monodromy remain uniform for r≤(log A)^{1/3} by the §7.2 addendum,
since all increased parameters are fixed before r. This completes
the proof relative to the written CP85 estimates.

**Consequence.** Failure of (56) in a compact band supplies a sequence
with ≥δ A hit labels. Put r=floor((log A)^{1/3}) and h=0,...,r−1.
Restrict to starts keeping all labels in the band. Counting incidences
gives ≥δ A r−O(r²), so ≫_{c,C,δ} A starts have ≥δ r/(2(C−c+1))
hits. For every fixed k,H the rank theorem excludes the displayed GAP
cover of the missing coordinates on all but o(A) starts, since genuine
hits cost zero coefficients with negligible error. Countably many k,H
positive integers are available on a slow diagonal. Hence one window
sequence has positive hit density and, simultaneously for every fixed
k,H, its missing inverse roots cannot even be approximately covered by
that bounded-rank family at precision exp(−L(k,H)A). Conversely, a bound
on this rank for a positive fraction of such dense starts (fixed H,k,
arbitrarily high exp(−ω(A)) precision) would imply (56). No such
bound has been proved. A fixed number of arbitrary exceptions to the
cover is absorbed by that many extra generators and the new L.

**Final status.** Member-written, pending coordinator review, no new
external input or scripts. Proof checks cover the enlarged pigeonhole
and both normalization bounds, all parameters fixed before the
uniform range of r. This is a new necessary condition on partial masks,
not a deduction of (56), WSC, or a numerical hit survey. Earlier
interpolation and completion ideas above remain unproved; none is
used for the rank theorem. Credit balance not visible.
