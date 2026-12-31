# Independent audit of count.md and cover.md

Verdict. The final thresholded-minimum criterion checks out. The arbitrary-radii version in cover.md generalizes it and gives a simpler proof, including a quantitative lower bound. No rank or moment argument is needed for propagating success. The only required branching occurs within the **last block**, where all sender radii use the same multiplier. Earlier blocks each require only a single path. This avoids any assumption that the last edge of a long run contracts immediately on transition to a much larger radius.

## Quantitative version

Suppose finite M and failure of WSC, with extremal higher lists and E as in count.md. Put t_0≤R, take any finite sequence of dyadic tests t_0,…,t_{k−1} (k≥1), and t_k=H≥R max(1,M₂(2R)) as a target only. Write

    δ = E(min_{i<k} t_i) + √max_{i<k} A(t_i),
    F = ∑_{i<k} A(t_i) (1 + log t_{i+1}/log t_i).

Uniformly as δ→0 one must have F ≫ log(1/δ). It suffices to rule out sequences with F=o(log(1/δ)). Indeed, A(t_0)≥1/t_0 implies δ≥R^{−1/2}. Work at fixed R and fixed finite test list before taking height limits.

The recentering lemma, heavy second moment and E bound in count.md are valid. In the gap estimate use the giant exclusion at radius s+g for a gap of length g adjacent to a selected interval of radius s. Every selected interval is adjacent to at most two gaps. For the heavy estimate use w_h≤S w_j in the common-recipient packing and w_j≥w_f/S in the pair sum, then Cauchy. Thus at each sampled radius S=t_i, except for root mass fraction O(δ) in height limsup, outgoing lighter mass in radius S w_f is ≥Λ S w_f. Equal weights, if present, can be removed with the short-band bound.

Let r_i=ceil(log(4t_{i+1})/log t_i) and run cost d_i=r_i A(t_i). Their sum is ≤3F. Fix γ>0 with 6γ<Λ/4. Use each run with d_i>γ/2 as its own block, split greedily into chunks of cost ≤γ. Greedily group consecutive remaining runs into blocks of total cost ≤γ, keeping runs whole. Each such block is one chunk. There are n=O(1+F) chunks, since all but final chunks within each string cost ≥γ/2, and the number of large runs is O(F). All runs in a multi-chunk block have the same test S. Each chunk uses sender multiplier S given by its first test.

Within a chunk, let P be the product of repeated tests. Omit weight ratios w_f/w_i in [1,P], covering consecutive subbands [u,ut] as u is multiplied by each test t, starting at u=1. At each step t≤S u by the first-test choice and t_prev^{r_prev}≥4t at changes of test. Each subband costs ≤6 A(t) S w_f by heaviest-first recentering, so at least Λ S w_f/2 remains outside the exceptional roots.

Define success backwards over the n chunks, terminal recipients all successful. Require ≥Λ S w_f/4 eligible mass sent to next successful roots. At a nonexceptional failure, its ball contains ≥Λ S w_f/4 next-failure mass. Select disjoint such balls in decreasing weight, charging discarded roots to the first ball intersecting theirs. These cost O(S w_f) per selected ball by packing. Hence u_prev≤Cδ+C u_next in height limsup. There is a successful initial root since C_1^n δ=o(1).

Follow a single successful path up to the last block. Within each block, individual physical sender radii contract by at least 1/min t_i between successive chunks. The product of its chunk gains is ≥4 times the next block's first multiplier, so the first physical radius in the next block is ≤1/(4 min t_i) times the current block's first radius. Thus all endpoints, regardless of branching, are within distance 2R w_head for large R by two geometric sums.

In the last block only, build a tree with common S as in cover.md. Select disjoint closed child intervals of radii 2S w_i in decreasing weight among successful eligible children. Each selection accounts for O(S w_i) mass by packing within 4S w_i. Selected children retain ≥c₀ w_f total weight for a fixed 0<c₀<1. Expanded child intervals lie inside the parent's expanded interval since P≥2, ensuring no endpoint collisions. If the last block has q chunks, its terminal mass is ≥c₀^q w_start, each terminal weight ≤w_start/(4H) by the final run. There are ≥4H c₀^q distinct lighter endpoints, contradicting M₂(2R) since q≤n=o(log R).

## Recovering the dyadic b_ε criterion

For T_j and J as in count.md, include J in the sum (at most triples it by b_ε(S²)≤2b_ε(S)). If finite, group indices into runs [l,m] of the same oldest minimizing test t. Use these tests in order, and target H=T_{J+1}≥R max(1,M₂(2R)). The following test or target is ≤T_{m+1}. Each term in F therefore costs ≤3 b_ε(T_m), with A(t)≤ε and t≥1/ε. This proves the claimed criterion and the quantitative bound ≫log(1/(E(1/ε)+√ε)). Similarly one test minimizing b(R) with H=R max(1,M₂(2R)) gives b(R)(1+log_R max(1,M₂(2R))) ≫ log(1/(E(1/b(R))+√b(R))). The sharper modulus E(R)+√b(R) for the single-radius case follows by using sender radius R throughout as in cover.md.

### Sharper final target

In fact H≥max(1,M₂(2R)) suffices. In the last block prune to disjoint expanded balls only at its first q−1 chunks. At the final chunk retain **all** eligible successful children, which belong to disjoint parent intervals. This gives terminal mass ≥(Λ/4) S c₀^{q−1} w_start and count ≥Λ S c₀^{q−1} H. As δ≥1/√min t_i and n=o(log(1/δ)), S c₀^{q−1}→∞. This proves the contradiction without the factor R. The single-radius version likewise gains a prefactor ≫R with this last-step convention.

### Converse comparison of the two costs

For fixed ε and admissible tests A(t_i)≤ε, H≥max(R,M₂(2R)), the thresholded sum also obeys Φ≪F, even for nonmonotone lists. Charge j with T_j<H to the first crossing t_i≤T_j<t_{i+1}. For fixed i, the sum of log T_j over such j is ≤2 log t_{i+1} by doubling, giving total cost ≤2F. If T_j=H and j>0, its cost is at most twice its predecessor's. In the case H≤R the sole included j=0 may cost more than F if H≪R. Use H≥R as in the original target to avoid this, with equality H=R giving b_ε(R)≤F by choosing t_0 if t_0=R or charging the last crossing t_i<R≤t_{i+1}. Thus for targets H≥max(R,M₂(2R)), the infimum F and thresholded sum are equivalent up to absolute constants, by using H=T_{J+1} for the other direction.

## Audit of assembled §10.4

Theorem 158 and all four tests of Corollary 159 as assembled in scratch/section.md check out, including the divergent-sum test. Formula (377) applies with the chosen ρ for W on the distinct-base extremal lists. The count reversal legitimately uses the larger-centered ball since each discarded root has weight ≤K w_h/S and displacement ≤4K w_h. Pair packing and (393) apply to the bounded heavier range only. Exceptional constants stay uniform in the radii, while each fixed finite family allows its own height threshold. In (394) disjoint intervals prevent double charging of next-failure mass. The full-run product is needed only across blocks. The last unpruned step supplies the factor S even with q=1. The optimization converse counts T_j=H_* separately as required. For the last test each partial prefix meets at most O(1+prefix cost) chunks, charging the full cost of a split run that is still in progress. Thus j=o(log i_j) is uniform, and eventually C^j i_j^{-a}≤2^{-j} with each fixed term tending to zero. This also establishes S c₀^{q−1}→∞ by the stated bound S≫i_n^{2a}.

The same divergent-sum test holds with d_i=E(t_i)+√A(t_i)→0 and partial cost up to i equal to o(log(1/d_i)). In fact then j=o(log(1/d_{i_j})) uniformly with increasing start, so ∑ C^j d_{i_j}=o(1) by the same geometric domination, and S=t_{i_n}≥d_{i_n}^{−2}. This includes the stated polynomial estimate as a special case. No monotonicity on d_i is needed.
