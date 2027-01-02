# Anchored and weighted separation at $\alpha=1$

## Active mathematical research document — through Checkpoint 90

**Purpose.** This is the authoritative living mathematical research document, initialized by a dependency-ordered compaction of Louis Milhiet's working note *Anchored and weighted separation at $\alpha=1$* through Checkpoint 84 (source §§1–86). Checkpoints 85 through 90 are appended in local §§7 through 12 respectively. Continue by appending new checkpoints here. Inherited results are authoritative as working statements and scope records, with source references and selected proof sketches, not complete proofs. Append complete new mathematical arguments in full. The full source note is not included in this pack; historical records are outside the active research environment. Earlier theorem, equation and section numbers are retained as provenance labels; preserve their meaning. The LaTeX source of Paper I.5 is included as [paper1_5_alpha1.tex](paper1_5_alpha1.tex).

**Status.** The unconditional fixed-level bounded-jump conjecture, anchored separation, and the Weighted Separation Conjecture (WSC) remain open. No genuine prime-event counterexample is known. All asymptotic arguments in the source are working mathematics pending independent review unless a narrower external theorem or scoped formal core is explicitly identified. Finite computations are consistency checks, not asymptotic evidence. All theorem and equation numbers below are the **source's** numbers unless marked otherwise.

**Evidence labels.** *Written* means a proof is displayed in the source; *conditional* means the hypothesis is a hypothetical failure configuration, not an established prime family; *member-reported* means a swarm report rather than a coordinator-independent proof; *barrier* means a model or budget calculation limiting a method, not a counterexample to WSC. Except where uniformity is displayed, implied constants may depend on the fixed labels and structural parameters; no uniformity in growing labels is implied. The companion [failed-approach ledger](alpha1-separation-failed-approaches.md) records closed routes and corrections.


### Bottom line (read first)

- **Checkpoint 90.** The unconditional limsup remains open. Section 12.1 repairs the use of (5.1) of Paper I.5. Theorem 174 excludes four sufficiently accurate hits on a short arithmetic progression in $b_i\log p_i$. Corollary 175 gives a uniform count across all base sizes on such progressions. Section 12.3 is conditional on unverified transcendence claims. Proposition 178 constructs genuine primes avoiding low-degree equations at a coarser scale, far outside the actual absolute window. No argument forces alignment or rules out independent lists at the required precision. See §12.5 for the strategic assessment and §12.6 for the open tasks and checks.

- **Checkpoint 89.** At a putative failure the short solutions of one integer congruence must preserve the prime-product sum in (400). The dimension estimate (402) precedes projection. It suffices to find one rectangle in a rational span after projection, as in Corollary 172. Proposition 171 limits repetition of a single relation. Sections 11.2–11.4 treat ratio counts, patterns in dense bands and simultaneous exponent multiples. The unconditional bound remains open. See §11.6 for the first missing step and checks.

- **Checkpoint 88.** Any unbounded jump sequence forces growing families of simultaneous prime power convergents at a common height, with the polynomial exclusions (390) and the four-point sign (399). Section 10.3 states two sufficient arithmetic inputs. Under finite local counts the selected radii in §10.4 can replace a global estimate of short lists. The original prime problem is open. See §10.9 for the first missing step and verification scope.

- **Checkpoint 87.** The first unbounded level satisfies $C=\min(C_{\rm fin},1/\Lambda)$, with the exact strict run test (368) at equality. Under finite local counts the all-radii law (378) holds. To exclude diffuse failure it suffices to exclude the short lists of §8.4 and bound the finite sum (381) on any cofinal sequence. Sections 9.6–9.8 give prime arithmetic and interpolation restrictions. The abstract arrays in §9.9 show why a prescribed ratio cutoff alone is insufficient. Neither required prime exclusion is proved.

- **Checkpoint 86.** Under finite local counts, test any fixed $\delta>0$. Failure forces dense higher lists within weight ratio $R^\delta$ at arbitrarily large fixed radii, or the exponential incoming law and outgoing saturation in cells of every fixed polynomial resolution (§8.4). Sections 8.1–8.3 prove the center transfer and recurrence of local patterns. Section 8.5 treats comparable lists and §8.6 allows missing translates of bounded additive rank. The actual-prime exclusions remain open.

- **Checkpoint 85.** §7.1 gives a two-way recurrence criterion for diffuse failure with prescribed offsets in the sublinear comparable case. §7.2 proves a common-translate estimate in every compact critical band. §7.3 gives arithmetic bounds uniform in support size. See §7.4 for the handoff. The following bullets record the incoming Checkpoint 84 state.

- The unconditional fixed-level bounded-jump conjecture, anchored separation and WSC remain open; no genuine prime counterexample is known.
- The shortest currently identified unconditional route is a prime-specific estimate for independent occupancy: either the two counts in (329), or finite independent local counts plus the summable-tail condition (296) for $D_0$ and exclusion of the light cardinality obstruction (305).
- The newest arithmetic (§4.5) sharpens coefficient and prime-power budgets but stops at coefficient height, actual-prime supply and growing-dimensional occupancy.
- §5.5 lists the exact remaining gaps; §5.7 lists the prioritized targets.

### Conventions and symbol table

**Numbering for new checkpoints.** Append Checkpoint 91 as local §13, then increment local section numbers for subsequent checkpoints. Continue the shared numbered-result sequence (theorems, lemmas, propositions and corollaries) at 179 and numbered equations at (425), incrementing without reuse. Mark new results and equations by their checkpoint heading; use `src §` for historical source sections and ordinary § for local sections. Retain all inherited labels unchanged.

**Reserved global assertions.** Six propositions are written in sans-serif and are never local variables:
$\mathsf F$ = WSC fails / a witness exists;
$\mathsf G$ = a witness satisfying (31);
$\mathsf H$ = a witness with $\operatorname{diam}W\le Rw_*$ for fixed $R$;
$\mathsf P$ = the common-prime sequence conclusion of Theorem 19;
$\mathsf A$ = the one-height estimate (56);
$\mathsf B$ = exclusion of $\mathsf P$.
The dependency arrows are $\mathsf H\Rightarrow\mathsf G\Rightarrow\mathsf F$, $\mathsf F\land\neg\mathsf G\Rightarrow\mathsf P$; under $\mathsf B$, failure is equivalent to $\mathsf G$; the missing implication is $\mathsf A\land\mathsf B\Rightarrow\neg\mathsf G$.

**Disambiguated source overloads used below.**
- A contact block or jump is $\mathcal F$; its span and log-mass are $s_{\mathcal F}=\operatorname{diam}W(\mathcal F)$ and $D_{\mathcal F}=\sum_{e\in\mathcal F}w_e$. (The failure assertion is $\mathsf F$; a saddle rate is $F_{\mathrm s}$.)
- $D_E=\sum_{e\in E}w_e$; the comparable counting function is $D(t)$; the geometric correction is $D(q,b)=1-q^{-b}$, also $D_i=1-1/N_i$ in §4.5; $D_m^{\mathrm{rad}}=m/\operatorname{rad}(m)$.
- $L=\log p$ and $L_i=\log q_i$ are base logarithms; $L(R),L_2,L_{2,0}$ are normalized-mass limsups.
- $H$ is a rational logarithmic height (or a local scale parameter in (316)); $M(R),M_2,M_{2,0}$ are local-count limsups; the remainder $M=|\rho|\log q$ of §4.1 is written $\mu$.
- $P_\perp(R)$ is the antichain limsup. A set of primes is $\mathcal P$; the largest prime divisor of $m$ is $p_{\max}(m)$; in threshold formulas $\varpi=\log X$ (and in Lemma 124/Corollary 127 $\varpi=H+\log X$).
- $\Gamma_i=\log(\ell_i/(1-q_i^{-1}))$ in (306); $\gamma_r$ is the threshold exponent (251)/(259).
- $N_e=p^a$, $N_i=q_i^{ia}$, while $N(T;I)$ in §2.4 is a count.

Letters other than the six sans-serif assertions are local to their subsection. In particular: $A$ is the band parameter in §3.3/§4.2, the anchored sum $A=S(p,a)$ in §4.1, and the matrix $\mathcal A$ in Corollary 127; $B$ is a local cutoff, count or matrix; $F$ is a finite label set or a local function (the saddle rate is $F_{\mathrm s}$); $G$ is the threshold in (312); $H$ is a height or scale; $P$ is a real polynomial in §2.2.

---

## 1. Objects, conjectures, and limit conventions

### 1.1 Prime events and exact weights

All logarithms are natural. For real $x>1$ and integer $n\ge1$,
$$
S(x,n)=\sum_{j=1}^n x^j,\qquad W(x,n)=S(x,n)\log x .
$$
A **prime event** is $e=(p,a)$ with $p$ prime and $a\ge1$ integral. Write
$$
w_e=\log p,\qquad S_e=S(p,a),\qquad W_e=W(p,a),\qquad N_e=p^a .
$$
Call $e$ **fresh** if $a=1$ and **higher** if $a\ge2$. Unless otherwise stated, $a,R$ and all other structural parameters are fixed before any height limit; $p$ or the center height tends to infinity afterward.

The standard one-height window is
$$
\mathcal W_X=\{e:\ |W_e-e^X|\le X^3\},
$$
usually restricted to higher prime events. At a hit, with $\ell=\log q$ and $b$ the exponent,
$$
b\ell=X-\log\ell-C(q,b)+O(X^3e^{-X}),\qquad
C(q,b)=\log(1-q^{-b})-\log(1-q^{-1}), \tag{252}
$$
where $\log2\le\ell\le X/2+O(1)$ and $0\le C(q,b)\le\log2$. Integer spacing gives, at sufficiently large $X$, at most one event for each exponent and at most one for each prime in such a window. Thus all bases and exponents may move with $X$; no common-anchor assumption is implicit.

For a center $e=(p,a)$, $T=W_e=e^X$, and a neighbor $i=(q_i,b_i)$ with $W_i=T+\eta_i$, the exact coordinate used in src §82 is
$$
X=b_i\ell_i+\Gamma_i+\log(1-q_i^{-b_i})-\log(1+\eta_i/T),\qquad
\Gamma_i=\log\frac{\ell_i}{1-q_i^{-1}}. \tag{306}
$$
In the window the last two terms are $O(X^3e^{-X})$, but $\Gamma_i$ cannot be discarded: for light bases $\ell_i=o(w_e)$ there is no general $|\eta_i|=O_R(\ell_i)$. For fixed-radius counting, retain the original $|\eta_i|\le Rw_e$ hypothesis; the looser $X^3$ window is only an eventual comparison, not a replacement for that counting scale. This is a recurring precision obstruction.

Useful exact factorizations are
$$
N=q^b,\qquad D(q,b)=1-\frac1N,\qquad
S(q,b)=\frac{q(N-1)}{q-1},\qquad
W(q,b)=(N-1)\frac{q}{q-1}\log q . \tag{265}
$$
The correction $D(q,b)$ is distinct from the counting function $D(t)$ below.

### 1.2 WSC, anchored separation, and CA jumps

For a finite set $E$ of prime events with distinct bases put
$$
D_E=\sum_{e\in E}w_e,\qquad \operatorname{diam}W(E)=\max_EW_e-\min_EW_e .
$$
**WSC** asserts that $\operatorname{diam}W(E)/D_E\to\infty$ jointly as the number of distinct prime bases and $\min_EW_e$ tend to infinity. A **witness** to failure $\mathsf F$ is a sequence of such sets with $|E|\to\infty$, $\min_EW_e\to\infty$, and $\operatorname{diam}W(E)\le C D_E$ for one fixed finite $C$. Localized witnesses have distinct bases and at most one event per exponent.

**Anchored separation** asks, for fixed $a,R$, for a bound depending only on $a,R$ on the number of prime $q$ and exponents $b$ satisfying
$$
|S(q,b)\log q-S(p,a)\log p|\le R\log p . \tag{1}
$$
It is one part of WSC; no unconditional bound is claimed.

For the colossally abundant (CA) contact problem, let $Q(k)$ mean $\limsup_jJ_j(k,1)=+\infty$ at a fixed positive integer level $k$. The bounded-jump conjecture is the assertion that this limsup is finite for every fixed $k$. The source's Theorem 23 (src §26) proves the transfer
$$
\exists\,k\ge1\ \text{with }Q(k)\quad\Longleftrightarrow\quad F .
$$
More precisely, a late jump at level $k$ gives a consecutive block $\mathcal F$ of distinct prime events with $\operatorname{diam}W(\mathcal F)<k\sum_{e\in\mathcal F}w_e$; conversely, a witness with span at most $CD_E$ gives $Q(k)$ for every integer $k\ge2C+1$, and if $\max_Ew_e=o(D_E)$, every integer $k>C$ suffices. The two directions have different level constants; thinning need not preserve a prescribed level.

For an event define
$$
d_e=w_e,\qquad u_e=\log(1+1/S_e),\qquad t_e=\frac{d_e}{u_e},
$$
and for a finite $I$,
$$
D_I=\sum_{i\in I}d_i,\quad U_I=\sum_{i\in I}u_i,\quad A_I=e^{kU_I},\quad
\ell_I=\frac{kD_I}{A_I-1},\quad r_I=\frac{kD_I}{1-A_I^{-1}} .
$$
These are the exact contact-cut coordinates; $W_e<t_e<W_e+d_e/2$ at late heights. For nonempty $I$ write $f_k(I)=(A_I-1)/D_I$, so that $\ell_I=k/f_k(I)$.

### 1.3 Normalized remainders and local counting functions

For $p>q$ in a window with $T=\min W$ and $X=\log T$, define
$$
\mathcal R(p,q)=X\left\|\frac{S(q,b)}{S(p,a)}\right\|,\qquad
\|z\|=\min_{n\in\mathbb Z}|z-n| .
$$
Condition (31) on a family is $\min_{p>q}\mathcal R(p,q)\to\infty$, with the minimum over all pairs in the extracted family. It controls cardinality, not automatically total logarithmic mass.

For positive rational $r=u/v$ in lowest terms, its logarithmic height is
$$
h(r)=\log\max(|u|,|v|).
$$
For geometric sums write
$$
h_{ij}=\log\frac{\max(S_i,S_j)}{\gcd(S_i,S_j)} ,
$$
the logarithmic height of $S_j/S_i$. Small $h_{ij}$ means a very large common divisor, not a small real ratio.

Fix $R$ before taking height limsups. For a center $e$,
$$
B_R(e)=\{f:\ w_f\le w_e,\ |W_f-W_e|\le Rw_e\},
$$
$$
M(R)=\limsup_{W_e\to\infty}|B_R(e)|,\qquad
L(R)=\limsup_{W_e\to\infty}\sum_{f\in B_R(e)}\frac{w_f}{w_e},
$$
$$
P_\perp(R)=\limsup_{W_e\to\infty}\max_I\sum_{f\in I}\frac{w_f}{w_e},
$$
where $I\subset B_R(e)$ consists of higher events whose exponents form a divisibility antichain; $I$ may omit $e$. The subscript $2$ in $M_2,L_2$ restricts to higher events. Fresh neighbors cost $O(1+R/\log(2+R))$ in fixed-radius count and normalized mass. All limsups are over every center above an increasing height cutoff.

Define the comparable higher count
$$
D(t)=\limsup_{W_e\to\infty}
\#\{f\in B_t(e):a_f\ge2,\ w_e/2<w_f\le w_e\}. \tag{294}
$$
At high fixed radii the corresponding exponents lie between $a_e$ and $(2+o(1))a_e$. For the independent version, put an edge between two higher events in the current window if either orientation of their sum ratio is within $e^{-X/2}$ of a positive rational of height at most $X^{1/4}$ (the constant $C=1$ case). **Independence** means no edge inside the subset. Recompute this graph after every recentering. Let $D_0(t)$ be the maximum independent comparable count, and define $L_{2,0}(R),M_{2,0}(R)$ by maximizing normalized mass and count over independent higher subsets, again taking the height limsup first.

---

## 2. Dependency spine: reductions, not solutions

### 2.1 Failure normalization and the two branches

The following are written reductions in src §§9–14 and src §79; they do not exhibit a prime witness.

* **Ramsey extraction (Lemma 11).** From windows whose cardinalities tend to infinity one can extract subfamilies, still of unbounded cardinality, satisfying (31). No assertion about their total logarithmic weight is implicit.
* **Dominant largest logarithm (Theorem 12).** If arbitrarily large prime-event sets have $\operatorname{diam}W\le C\max\log p$ for fixed $C$, then such sets also exist satisfying (31), possibly with another fixed $C$. This includes fixed-exponent anchored failure, but the new anchors may have growing exponents.
* **Fixed cutoff equivalence (Theorem 13).** For each fixed finite $\beta>0$, WSC fails iff there are sets of distinct prime events with cardinality and minimum weight $T\to\infty$ and a fixed finite $C_\beta$ such that
$$
\operatorname{diam}W\le C_\beta\sum_p\log p,\qquad
\min_{p>q}(\log T)\left\|\frac{S(q,b)}{S(p,a)}\right\|>\beta 
\tag{34}
$$
for **all** pairs. The reverse implication may change the span constant. The constant $C_\beta$ may depend on $\beta$; one cannot diagonalize $\beta\to\infty$ to obtain (31).
* **Level-specific return (Theorem 10).** If one anchor in each window has unboundedly many smaller prime bases with $\mathcal R(p,q)\le \beta$ for fixed $\beta$, then there is a fixed integer $d$, $|d-1|\le \beta$, and unboundedly large sets of distinct primes $q$ with positive exponents $v$ such that
$$
(S(q,v)+d)\log q=L+o(1),\qquad L=\log p\to\infty . \tag{28}
$$
This implies $Q(|2d-1|)$; in particular $\beta<1$ implies $Q(1)$. It is an implication from a premise, not existence of the configuration.

Let $\mathsf G$ denote a witness satisfying (31), $\mathsf H$ a witness with $\operatorname{diam}W\le Rw_*$ for fixed $R$ and $w_*=\max_Ew_e$, and $\mathsf P$ the common-prime sequence in Theorem 19 below. The dependency arrows are
$$
\mathsf H\Longrightarrow\mathsf G\Longrightarrow\mathsf F,\qquad \mathsf F\land\neg\mathsf G\Longrightarrow\mathsf P,
$$
so $\mathsf F\Rightarrow\mathsf G\lor\mathsf P$. If $\mathsf B$ denotes exclusion of $\mathsf P$, then under $\mathsf B$ failure is equivalent to $\mathsf G$. The one-height estimate $\mathsf A$ in (56) below improves a jump rate, but the required implication $\mathsf A\land\mathsf B\Rightarrow\neg\mathsf G$ is **not proved**. A count comparison alone cannot supply it.

### 2.2 Conditional common-anchor structure

**Theorem 19 (src §20; conditional).** Suppose WSC fails but no WSC failure sequence anywhere satisfies (31). Then there exist one sequence of prime anchors $(p,a)$, an infinite $\mathcal M\subset\mathbb N$ containing $1$, and real marks $s_d$ for $d\in\mathcal M$ such that:

1. $a\to\infty$ and $\log p/\log a\to\infty$;
2. for every fixed $d\in\mathcal M$, eventually along that same sequence there is a prime $q_d$ with exponent $da$, $q_1=p$, and
   $$
   \frac{W(q_d,da)-W(p,a)}{\log p}\longrightarrow s_d; \tag{53}
   $$
3. for every finite $R$, only finitely many $d$ have $|s_d|\le R$, yet for every $d\in\mathcal M$,
   $$
   \sum_{\substack{u\ge2\\du\in\mathcal M}}\frac1u=\infty; \tag{54}
   $$
4. for fixed $d\ge2$, define $Z_d,Y_d>1$ by
   $$Z_d^{da}\log Z_d=p^a\log p,\qquad S(Y_d,da)\log Y_d=W(p,a).$$
   Then, pointwise for each fixed $d$ along the same anchor sequence,
   $$
   \lfloor Z_d\rfloor=q_d\ \text{eventually},\qquad da\{Z_d\}\to1,\qquad
   \frac{daS(p,a)}{Y_d}(q_d-Y_d)\to s_d . \tag{55}
   $$

There is no uniform error for growing $d$, and Theorem 19 does not prove that such a sequence exists. Under the same exceptional premise, Theorem 48 (src §46) strengthens the selection: for every finite $F\subset\mathcal M$ containing $1$ and every $\eta>0$,
$$
\sum_{\substack{u\ge2,\ uF\subset\mathcal M\\
\max_{f\in F}|u(s_{uf}-s_u)-s_f|<\eta}}\frac1u=\infty . \tag{140}
$$
This supplies repeated marked grids and, by further selection, incomparable paths; (54) alone does not supply diamonds.

**Reverse returns and eventual divisors (Theorem 86/Corollary 87, src §71; conditional on the same diffuse premise).** The selection can be extended to a rational label set $\mathcal R_0\subset\mathbb Q_{>0}$ containing $1$, with locally finite marks. For every finite $F\subset\mathcal R_0$ containing $1$ and every $\eta>0$, define
$$
\begin{aligned}
U^+&=\{u\ge2:uF\subset\mathcal R_0,\ \max_{f\in F}|u(s_{uf}-s_u)-s_f|<\eta\},\\
U^-&=\{u\ge2:F/u\subset\mathcal R_0,\ \max_{f\in F}|(s_{f/u}-s_{1/u})/u-s_f|<\eta\}.
\end{aligned} \tag{247}
$$
Then $\sum_{u\in U^+}1/u=\infty$ and $\#U^-=\infty$. Simultaneously one can require $V^-=\{u\ge2:1/u\in\mathcal R_0\}$ to satisfy
$$
\sum_{u\in V^-}u^{-\varepsilon}<\infty\qquad(\varepsilon>0), \tag{248}
$$
and to meet each set in any prescribed countable list of finite-reciprocal-sum sets only finitely often. Corollary 87 then gives, for arbitrarily large fixed $k$, $k$ distinct fixed primes whose product divides all sufficiently late anchor exponents. No rate for the least common denominator relative to the anchor height follows.

For Branch B, put $S_i=S(q_i,ia)$, $N_i=q_i^{ia}$, $L=\log p$, $X=\log W(p,a)\sim aL$, and
$$
R_i=\frac{iS_1}{S_i},\qquad V_i=\frac{q_i^i}{p},\qquad
t=\frac1{a\log p},\qquad z=\frac1a . \tag{149}
$$
For $u>1$ and finite $1\in F\subset\mathbb N$ with $uF$ in the label set, the reanchored tuple used in the polynomial tests is
$$
\mathcal T(u,F)=\left(
\frac1{ua\log q_u},\ \frac1{ua},\
\left(\frac{fS_u}{S_{uf}},\ \frac{q_{uf}^{\,f}}{q_u}\right)_{f\in F\setminus\{1\}}
\right). \tag{150}
$$
Theorem 62 (src §53) says that, on one subsequence of any sequence with the growth and common-target conditions of Theorem 19 (without needing its diffuse origin), there is $J\subseteq\mathcal M\setminus\{1\}$ with $|J|\le1$ such that:

* for every finite $I\subseteq\mathcal M\setminus(\{1\}\cup J)$ and every nonzero real polynomial $P$, eventually
  $$\left|P\bigl(z,(R_i,V_i)_{i\in I}\bigr)\right|\ge X^{-N};$$
* for every $d\in\mathcal M$, $d>1$, every finite $F$ containing $1$ with $dF\subseteq\mathcal M\setminus J$, and every nonzero real polynomial $Q$, eventually
  $$|Q(\mathcal T(d,F))|\ge X^{-N'}.$$

The exponents and onset depend on the pattern and polynomial and need not be uniform; all fixed real coefficients are allowed on the same subsequence. After deleting at most one label,
$$
\sum_{\substack{u\ge2\\du\in J}}\frac1u\le\frac12,\qquad
\sum_{\substack{u\ge2\\du\in\mathcal M\setminus J}}\frac1u=\infty . \tag{177}
$$
Thus the complementary reciprocal mass remains divergent. Fixed-polynomial exclusions do not bound it.

### 2.3 Local criteria and their exact hypotheses

**Theorem 100 (src §79.3).** $\mathsf H$ is equivalent to $M(R)=\infty$ for some fixed $R$. If $M(R)<\infty$ at every fixed radius, then
$$
\mathsf F\iff\limsup_{R\to\infty}\frac{L(R)}R>0,\qquad
\mathsf G\iff\limsup_{R\to\infty}\frac{P_\perp(R)}R>0 . \tag{284}
$$
Both limsups may be replaced by liminfs. In the forward directions the relevant quantity is at least $R/C$ at every fixed radius for the original witness constant $C$. A member audit reports the compact reformulation
$$
\mathrm{WSC}\iff\bigl(M(R)<\infty\ \forall R\bigr)\ \text{and}\ L(R)=o(R), \tag{288}
$$
with the analogue for $\neg\mathsf G$ using $P_\perp$; this is a source audit, not an independent external certification.

**Theorem 101 (src §79.3; written) and its higher-only strengthening (src §80.2; member-reported).** Under failure $\mathsf F$ with constant $C$ and finite $M(R)$ at every fixed $R$, for all sufficiently large $R$,
$$
P_\perp(R)\,[1+\log\log(e+M(R)/R)]\gg_C R . \tag{285}
$$
The reported higher-only form replaces $M(R)$ by $M_2(R)$ in (290). Consequently, a cofinal sequence $R_j\to\infty$ with
$$
P_\perp(R_j)\,[1+\log\log(e+M_2(R_j)/R_j)]=o(R_j) \tag{293}
$$
is sufficient for WSC, with infinite local multiplicity handled separately. Abstract prefix trees show that the double-logarithmic loss is order-sharp for arbitrary exponent posets; this is not a prime-weight realization. Lemma 105 (src §81.2) gives the alternative abstract comparison $\Lambda\ll(1+\sigma)\Pi$, where $\sigma$ is the maximum reciprocal mass of generators of cover ratios; it may replace the double-logarithmic factor in (293), but supplies no prime-specific bound.

**Theorem 104 (src §81.1).** Assume $M(R)<\infty$ for each fixed $R$. For each $R>0$,
$$
L_2(R)\le\sum_{j\ge0}2^{-j}D(2^{j+2}R). \tag{295}
$$
Under that finite-local-count assumption, either equivalent condition
$$
\sum_{j\ge0}2^{-j}D(2^j)<\infty
\quad\Longleftrightarrow\quad
\int_1^\infty\frac{D(t)}{t^2}\,dt<\infty \tag{296}
$$
suffices for WSC. Thus $D(t)\ll t^{1-\delta}$, or even $D(t)\ll t/(\log t)^{1+\delta}$ for some fixed $\delta>0$, suffices. Failure forces, for every $\varepsilon>0$,
$$
\limsup_{t\to\infty}\frac{D(t)\log t\,(\log\log t)^{1+\varepsilon}}t=\infty .
$$
This does not force positive upper density, and sublinearity alone is insufficient. The finite-local-count hypothesis cannot be dropped from the recentering proof.

**Corollary 109 (src §81.5).** The unrestricted quantities $D,L_2,M_2$ lie between their independent versions and six times those versions. In particular,
$$
\mathrm{WSC}\iff
\Bigl(M_{2,0}(R)<\infty\ \forall\text{ fixed }R\Bigr)
\quad\text{and}\quad
\liminf_{R\to\infty}\frac{L_{2,0}(R)}R=0 . \tag{304}
$$
Under (296) with $D_0$ in place of $D$, the only remaining obstruction is (305): there exist fixed $R$, centers tending to infinite height, and independent higher subsets $I$ in the balls with
$$
|I|\to\infty,\qquad \max_{f\in I}\frac{w_f}{w_e}\to0 . \tag{305}
$$
One may simultaneously require $\sum_{f\in I}w_f/w_e\to0$, $\min_{f\in I}q_f\to\infty$, and $\min_{f\in I}a_f/a_e\to\infty$. A mass bound tending to zero cannot exclude this cardinality obstruction. Jointly sufficient alternatives are: (i) for each fixed $R$, some $\eta_R>0$ and $B_R<\infty$ bound, in every sufficiently high ball, the number of independent higher neighbors of weight $\le\eta_Rw_e$; and (ii) (296) for $D_0$. No rate in $R$ is required for (i), but a rate is required for (ii).

### 2.4 The separate one-height benchmark

Let $N(T;I)$ count higher prime events with $W(q,a)\in[T,T+X^3]$, $X=\log T$, and exponents in $I$. The outstanding pointwise target (56) is
$$
N(T;[c\sqrt X,C\sqrt X])=o_{c,C}(\sqrt X)
\qquad\text{for every fixed }0<c<C<\infty . \tag{56}
$$
Given the dyadic tail estimate in src §21, this is equivalent to an $o(\sqrt X)$ bound for the full higher window count. It implies $J_j(k,1)=o_k(\sqrt{\log\log b_j})$ for each fixed $k$, but it does **not** imply bounded fixed-level limsup, WSC, or exclusion of sparse $\mathsf G$ witnesses. A bound in one exponent band also does not control arbitrary sequences satisfying (31). A weaker sufficient form (source §79.5): for each fixed $h\ge1$, bound the number of simultaneous hits at $a,a+h$ in the band by $o(A)$ uniformly in $X$; even bounding only the adjacent successful starts for each fixed gap by $o(A)$ suffices.

---

## 3. Indispensable arithmetic and analytic mechanisms

### 3.1 Signed geometric coordinates

On a common-anchor sequence, write $\ell_i=\log q_i$, $t_i=ia\ell_i$, $W_i=S_i\ell_i$, and $C_i=\log S_i-t_i$. For fixed labels $i<j$, put
$$
r_j=\frac{S_j}{S_i},\qquad \lambda_j=\frac ji,\qquad
\alpha_j=\frac{\lambda_j}{r_j}-1,\qquad H=t_i .
$$
The exact signed expansion underlying the height arguments is
$$
E_j:=\log r_j-H\alpha_j
=C_j-C_i+H(1+\alpha_j)(W_j/W_i-1)
=\frac{1+o(1)}{q_j}>0 . \tag{145}
$$
In particular $H\alpha_j\to\log(j/i)$ and $|\lambda_j-r_j|\asymp X^{-1}$. Dropping the geometric terms destroys the nonvanishing and sign arguments.

For $N_i=q_i^{ia}$ and $V=q_j^j/q_i^i$, the shifted-power identity is
$$
C=\frac{N_j-1}{N_i-1}
=\frac{S_j}{S_i}\frac{1-1/q_j}{1-1/q_i},\qquad
\log C-a\log V
=\log(1-1/N_j)-\log(1-1/N_i)
\sim\frac{1-i/j}{N_i}>0 . \tag{195}
$$
At full weight precision, with $\theta=i\ell_i$ and $x_j=(j/i)/r_j-1$,
$$
\log V_j-\theta x_j
=j\Bigl(\ell_j-\frac{\ell_i}{r_j}\Bigr)
=\frac{j(W_j-W_i)}{S_j}=O(L^2e^{-X}). \tag{227}
$$
The exact edge cancellation, in the shifted-ratio notation of src §80 (where $C_i$ is reused for this ratio rather than the logarithmic correction above), is
$$
R_iC_i=G_i,\qquad
C_i=\frac{N_i-1}{N_1-1},\qquad
G_i=i\frac{1-1/q_i}{1-1/p}, \tag{292}
$$
where $R_i=iS_1/S_i$. Thus the product has height $O_i(L)$, not two independent height-$X$ contributions. This identity reduces both arithmetic cost and analytic saving; it is not a new independent small logarithmic form.

For cubes with fixed distinct labels $d_I=d\prod_{i\in I}u_i$, put $x=\log(aW_1)$, let $H(y)+\log H(y)=y$, $H_b=H(x+\log b)$, and let $\Delta_k$ be the alternating sum over the cube, with $m$ the top label. Theorem 58 (src §51) gives
$$
\Delta_k\log N=\Delta_kH-\frac{1+o(1)}{q_m},\qquad
\Delta_k\log S=\Delta_kH+\frac{1+o(1)}{Xq_m}, \tag{163}
$$
and, for fixed $k\ge2$,
$$
\Delta_kH=\frac{(-1)^k(k-1)!}{X^k}
\Bigl(\prod_{i=1}^k\log u_i\Bigr)(1+o(1)). \tag{164}
$$
For nested face products $B_j$, Theorem 59 gives nonvanishing for all nonzero integer coefficient vectors of sup norm at most $cX$, and
$$
\operatorname{rank}\langle B_0,\ldots,B_k\rangle>\frac{k+1}{2}. \tag{167}
$$
This is a lower rank bound, not an upper bound contradicting (54).

### 3.2 Independence, logarithmic forms, and determinant budgets

**Exact correction independence (Lemma 92, src §75).** For distinct primes $q_j$ and arbitrary positive exponents $b_j$, the numbers $D_j=1-q_j^{-b_j}$ are multiplicatively independent; their valuations at the $q_i$ already have full rank. Multiplying valuation row $i$ by $\log q_i$ gives strict column diagonal dominance: the diagonal has size $\log N_j$, while off-diagonal entries in that column sum to at most $\log(N_j-1)<\log N_j$.

**Two-logarithm input (146).** For positive rationals $x,y$ and integers $b,c$ with $\max(|b|,|c|)\le B$, $B\ge1$, if $\Lambda=b\log x+c\log y\ne0$, the source uses Matveev's bound in the form
$$
\log|\Lambda|\ge-C(1+h(x))(1+h(y))\log(2B), \tag{146}
$$
with an absolute $C$. It is effective only when the resulting height/coefficient budget is smaller than the available precision.

**Simultaneous unequal-height input (298).** The source cites Gaudron, *Minorations simultanées de formes linéaires de logarithmes de nombres algébriques*, Theorem 2.1, for $n$ positive rationals $\alpha_i$ with $\mathbb Q$-independent real logarithms $u_i$ and $t$ independent homogeneous rational forms $\Lambda_j$, whose coefficients are $\beta_{ji}$. For $E\ge e$, take
$$
U_i\ge\max(h(\alpha_i),E|u_i|),\qquad
V\ge\max(1,\max h(\beta_{ji})),\qquad
b=1+\left\lfloor\frac{\log(e+1/\log E+\sum_iU_i)}{\log E}\right\rfloor .
$$
Then
$$
-\log\max_j|\Lambda_j|
\le(4n)^{91n^2}b^{1/t}
(V+b\log E+\log\log E)
\prod_{i=1}^n(1+U_i/\log E)^{1/t}. \tag{298}
$$
The constants and the fact that $n,t$ are fixed before the height limit matter. Generic reduced heights of order $X-O(\log X)$ defeat the usual analytic saving of order $\log X$; increasing $n$ without uniform constants is not justified.

**Translation rank and exponential interpolation (Lemmas 69–70, src §59).** Let $\mathcal G=\mathbb C\times\mathbb C^\times$, and let $A\subset\mathcal G$ have positive real second coordinates and both coordinate projections injective. For $I,J\ge2$, $D=IJ$, if $|A|>2D$, the matrix on $AA$ with columns $x^iy^j$, $0\le i<I,0\le j<J$, has rank $D$. For a family of rational points $(x,y)$ with $y>0$ having that rank, and $\theta>0$, $N\ge1$, Lemma 70 then excludes, along a sequence with $g=\log(I/N)\to\infty$ and $\max|\theta x|=O(N)$, the simultaneous conditions
$$
Ih(x)+Jh(y)\le\delta Dg,\qquad
I\log^+(I/\theta)\le\delta Dg,\qquad
|\log y-\theta x|\le e^{-Dg}
$$
at every point, with $\delta=10^{-3}$. Both projection checks and the complementary-minor expansion are essential; approximate dependence of logarithms alone is insufficient.

**Fixed-polynomial differential exclusion (Theorems 54–62, src §§49–53).** Ax's differential theorem and real-analytic curve selection exclude two disjoint translated patterns from both having arbitrarily precise fixed polynomial relations. The polynomials, degrees, coefficients, and label sets are fixed before the limit. The exact variable-power identity (162) and relations of degree or coefficient size growing with the anchor are outside this argument. Theorem 62's one-exceptional-label result is a quantifier improvement, not a bound on the complementary sum (177).

### 3.3 Exact inverse-root precision

Let $y_a(Y)>1$ solve $S(y,a)\log y=Y$. In the compact band $A\le a<2A$, $\lambda A^2\le X\le\Lambda A^2$, let $U_a>1$ solve the pure power equation $U_a^a\log U_a=e^X$, so $U_a=\exp(W_0(ae^X)/a)$ with $W_0$ the principal Lambert function. At a genuine integer hit $p$, put $z=\log p$ and $D=a+1/z$. Proposition 41 (src §39) proves
$$
\boxed{\quad p=\lfloor U_a\rfloor,\qquad
D\{U_a\}=1+\frac{1+(D+z^{-2})/D^2}{2p}
+O_{\lambda,\Lambda}(p^{-2}) .\quad} \tag{118}
$$
Here $\{\cdot\}$ is fractional part. The original log-weight tolerance is only $O(X^3e^{-X})$; the displayed normalized residual retains the first two lower powers of the geometric sum. The unproved one-height question is whether the number of labels satisfying this test, even after dropping primality, is $o(A)$ uniformly in $X$. An affirmative answer for prime floors alone would imply (56).

For the density method put $D_b=b+1/\log U_b$ and define (combining source (122) and (137))
$$
Y_b=U_b-\frac1{b+1/\log U_b},\quad
C_b=\frac{1+D_b^{-1}-(D_b\log U_b)^{-2}}{2D_bU_b},\quad
Z_b=Y_b-C_b .
$$
Every genuine hit satisfies $|Z_b-p|=O(1/(bp^2))$, which is the precision used in src §§42–44. This correction is specific to the exact geometric weight; a smooth perturbation of the weight can invalidate it.

### 3.4 External inputs used by the source

These are inputs to the working arguments, not independently re-proved here:

* Matveev's explicit logarithmic-form bound (146), and Gaudron's simultaneous unequal-height bound (298), [arXiv:1004.3652](https://arxiv.org/pdf/1004.3652v3).
* Ax's differential Schanuel theorem for the fixed-polynomial exclusions, *On Schanuel's conjectures*, Annals of Mathematics 93 (1971).
* Baker–Harman–Pintz short-interval primes for the deliberate shifted-prime models in src §§19 and 36; the required consequence is a prime in $[z-O(z^{0.525}),z]$ for large $z$.
* Kelley–Meka's strong three-progression bound for Theorem 114, [arXiv:2302.05537](https://arxiv.org/pdf/2302.05537v6).
* Maynard's bounded prime gaps for the fresh-clique warning in src §84.2, and Brun–Titchmarsh/PNT/Chebyshev sieve inputs for localization and fresh-mass estimates.
* The updated Paper I.5 for the CA definitions, Theorem 3.3/Remark 3.4, Theorem 4.3, Hypothesis 5.9 and Proposition 5.11. Theorem 23 and Theorems 117–118 reduce the needed contact tests directly from those definitions; they do not decide whether the conjectured bounds hold.

---

## 4. Strong restrictions in the working note (with their scope)

### 4.1 Fixed-anchor and moving-cluster arithmetic

For a fixed anchor put $A=S(p,a)$, $C=S(q,b)$, $L=\log p$, and decompose $C=Au+\rho$ with $|\rho|\le A/2$. Set $\delta=u\log q-L$, $v=b-au$, $\mu=|\rho|\log q$, and $Z=L/\log L$.

| Source | Precise statement | What it does not do |
|---|---|---|
| **Thm 1, src §2, (2)** | For nonself events with $q\ge3$, uniformly as $p\to\infty$, $\displaystyle \mu\ge(1-o(1))\frac Aa\frac{(\log L)^2}{L^2}$. For $a=1$, every fixed $K>0,\theta<1$ eventually excludes $\mu\le Kp^\theta\log p$. | It does not count surviving prime bases. At $q=2$ the fractional-part argument changes; src §4 gives at most one such event and identifies the Fermat-prime shift in the $a=1$ case. |
| **Thm 2, src §3, (7)–(9)** | Fix $n\ge1,K>0$. At one sufficiently large anchor, at most $n$ nonself events with $q\ge3$ satisfy $\mu\le KA Z^{-1-1/n}$. Each has $\rho>0$, $1\le v\le n$, $u=1+q+\cdots+q^v$, and each $v$ contributes at most one $(q,b)$. If $K<1/(an^{1+1/n})$, the bound is $n-1$. Counting all prime bases gives at most $n+1$, and at most $n$ if $a\ge2$ or $R\le1$. | This describes necessary low layers, not their prime realization or the unrestricted high layers. |
| **Thm 3, src §5, (10)** | Fix $a,R,\varepsilon>0$. There is $c(a,\varepsilon)>0$ such that at every sufficiently large anchor, for nonself prime $q$ with $q-1\nmid a$, simultaneously for all positive $n,d$ with $d\le c\sqrt{L/\Lambda}$, $\Lambda=\log(eL)$, $\displaystyle |dC-nA|\log q>Ap^{-\varepsilon}$. For $a=1$ the only exceptional prime base is $2$; in general the excluded list is finite and contributes at most one event per base. | Dirichlet approximation does not put every event in this denominator/accuracy class. |
| **Thms 4–6, src §§6–8, (13)–(19)** | For a **fresh** anchor $a=1$, let $m=\operatorname{ord}_p(q)$, $r=\varphi(m)$, $p_{\max}$ the largest prime divisor of $m$, $F=\Phi_m(q)/q^r$, $G=(1-1/q)F$, $h=\Phi_m(q)/p$. For large $p$ depending only on $R$: $b\ne r$, and $b>r\Rightarrow h\in\{1,p_{\max}\},h<bq^{r-b}$. There is no sequence with $b\ge r$ and $rq^{1-D_m^{\mathrm{rad}}}\to0$, where $D_m^{\mathrm{rad}}=m/\operatorname{rad}(m)$; $b<r$ for prime-power or twice-prime-power $m$. Moreover $b\notin\{r,r+1,r+2\}$ for every integer $q\ge2$, and there is no sequence $b=r+w$, $w\ge1$, $h\le\sqrt q$, $\log q/\sqrt{w+1}\to\infty$. | A fresh anchor cannot be presumed. The sign argument stops at the next layer (the $t=30$ series has a negative coefficient), and these are exclusions, not a multiplicity bound. |
| **Thm 7, src §9, (20)–(22)** | In moving windows $[T,T+(\log T)^3]$ with distinct prime bases and exponents $\ge2$ (one exponent-$1$ anchor allowed), write $p\to q$ for $p>q$ when $\mu\le KA/(aL)$ for fixed $K$. Uniformly for large $q$, $v=b-au\ge1$, $u=1+q+\cdots+q^v$, and $\displaystyle L-u\log q=\frac{1+O_K(1/u)}{au(q-1)}>0$. Hence $\displaystyle W(q,v)=L-\log q-\frac{1+O_K(1/u)}{au(q-1)}$. A fixed anchor has $O_K(\sqrt{\log L})$ such successors using Paper I.5 Thm 4.3. | Unbounded successors give a one-step lower-height WSC failure, but the new family need not satisfy (20), so iteration is unjustified. |
| **Thm 8/Cor 9, src §10** | After discarding primes below a sufficiently large $Q(K)$, uniformly at high $T$: there are no arrows $p\to q,q\to s,p\to s$, and two distinct anchors have at most one common successor. Consequently $m$ retained events have $O(m^{3/2})$ arrows and an arrow-independent subset of size $\gg\sqrt m$. | This reduces Hypothesis 5.9 to subfamilies satisfying $\min_{u\in\mathbb Z}|S(q,b)-uS(p,a)|\log q>KS(p,a)/(a\log p)$ for every ordered pair; it does not prove that hypothesis. |

### 4.2 One-height approximation, relations, and frequency

Let $A=\sqrt X$ and use the compact band $\lambda A^2\le X\le\Lambda A^2$ unless stated otherwise. Write $\theta_{a,h}(X)=y_{a+h}(e^X)/y_a(e^X)$ for exact inverse roots.

* **Early convergents (Thm 29, src §32, (82)–(84)).** For fixed $h,\sigma>0$, let $M(X,L)$ count starts $A\le a<a+h<2A$ for which some rational $u/v$ satisfies $1\le v\le e^L$ and $|\theta_{a,h}-u/v|\le e^{-\sigma A}$. Uniformly in $X$, for $1\le L=o(A)$,
  $$M(X,L)\ll\sqrt{A(L+\log A)}=o(A),$$
  and for each fixed $0<\varepsilon<1$, when $A^\varepsilon\le L=o(A)$,
  $$M(X,L)\ll L\log(2A/L).$$
  No primality is needed. Corollary 30 applies the same bounds to a preceding continued-fraction convergent of a genuine prime ratio, but the preceding denominator can be comparable to the final prime denominator; (56) remains open.
* **Intermediate precision and Euclidean length (Thm 31/Cor 32, src §33, (90)–(92)).** For each fixed $n\ge3$ there are $B_n>2,\eta_n>0$ such that for $(\log A)^2\le L\le\eta_nA$, the number of labels with $v\le e^L$ and $|\theta_{a,h}-u/v|\le e^{-B_nL}$ is
  $$O_n\!\left(A^{2/n}\left(\frac{L}{\log(A/L)}\right)^{1-2/n}\right).$$
  Except for $O_\varepsilon(A^\varepsilon)$ starts, a genuine prime pair needs at least $c_\varepsilon\log A$ Euclidean steps to reach denominator $\exp(A^{\varepsilon/2})$. Long continued fractions alone impose no contradiction.
* **Growing shifts and small preceding denominators (Prop 102, src §79.6).** Fix the band and $\sigma>0$. For $1\le h=o(A)$ and $1\le L=o(A)$, put
  $$b=L+h+\log A,\qquad n=\lceil\log(A/b)\rceil,\qquad
  m=\lceil L+n(h+\log A)\rceil .$$
  The number of labels $A\le a<a+h<2A$ admitting integers $u,v$ with $1\le v\le e^L$ and $|\theta_{a,h}-u/v|\le e^{-\sigma A}$ is $O_{\lambda,\Lambda,\sigma}(mn^2)$, uniformly in these ranges. This is $o(A)$, and for fixed $h$ and $L\le\log^2A$ it is $O(\log^4A)$. The final prime denominators remain outside this test.
* **Moving short relations (Thm 35/Cor 36, src §35, and Thm 42/Cor 43, src §41).** Fix $r\ge2$, shifts $0=h_1<\cdots<h_r$, $\sigma>0$, $0<\varepsilon<1/r$, $1\le L=o(A)$, and $D_0=\lceil L+\log A\rceil$. The number of starts admitting a nonzero integer vector with $\|m\|_\infty\le e^L$ and
  $$\left|\sum_jm_j\frac{y_{a+h_j}}{y_a}\right|\le e^{-\sigma A}$$
  is $O(A(D_0/A)^{1/r-\varepsilon})=o(A)$ at every single height. Theorem 42 extends the same count bound to $V_a=S_a$ or $V_a=\log p_a$, with shifts allowed to depend on $A$ and with the relation
$$\left|\sum_jm_jV_{a+h_j}\right|\le e^{-\sigma A}V_a . \tag{119}$$
For genuine prime hits, an exact relation among three primes with coefficients at most $e^{\sqrt A}$ occurs at only $O_\varepsilon(A^{5/6+\varepsilon})$ starts. Over all pairs in the band, the number with $\max(S_a,S_b)/\gcd(S_a,S_b)\le e^{\sqrt A}$ is $O_\varepsilon(A^{7/4+\varepsilon})$. None of these results forces a positive proportion of pairs into the excluded relation class.
* **Multiple-center frequency (Thm 39/Cor 40, src §38, (112)–(117)).** Fix $0<c<C,\delta>0$. Consider centers $Y\in[T,2T]$, each with at least $\delta A$ distinct labels in $[cA,CA]$ and integer bases satisfying $|W(q,a)-Y|\le X^3$, with no event used at two centers. Then the number of centers is $\ll_{c,C,\delta}X^B$ for some finite $B=B(c,C,\delta)$. Consequently, for fixed $k,\delta$,
  $$\#\{3\le j\le N:J_j(k,1)\ge\delta\sqrt{\log j}\}
  \ll_{k,\delta}(\log N)^{B_{k,\delta}},$$
  and similarly with $\delta\sqrt{\log\log b_j}$. This improves the earlier $\exp(O(X^{1/4}))$ center bound, but allows arbitrarily sparse exceptional indices, has no uniformity as $\delta\downarrow0$, and does not imply (56) or bounded limsup. Theorem 24 (src §27) separately considers centers $Y\in[T,2T]$ and inverse hits: an integer $p\ge2$ and exponent $a\ge2$ count when
$$|p-y_a(Y)|\le\frac{C\log Y\,\log\log Y}{aY}(2Y)^{1/a} \tag{67}$$
for fixed $C$. If $m(T)\to\infty$, $m\le\sqrt X$, each center has at least $m$ hits, and no event is reused, the number of centers is at most
$$\exp\!\left(O_C\!\left(\max\{\sqrt{X/m},X/m^2\}\right)\right). \tag{68}$$
Nonreuse is automatic for centers separated by more than $2X^3$, and the proof also applies directly to $|W(p,a)-Y|\le X^3$. For fixed $k$ and $m(N)\to\infty$ with $m\le\sqrt{\log N}$, the corresponding jump count is $\#\{j\le N:J_j(k,1)\ge m\}\le\exp(O_k(\max\{\sqrt{(\log N)/m},(\log N)/m^2\}))$ (70). These arguments compare different heights and give no one-height contradiction.
* **Fixed fractional density deficits (Thms 45–46 and Prop 47, src §§43–45).** For integer bases $p\ge2$ and hits $|W(p,b)-e^X|\le X^3$, there is $\delta_1>0$ such that the number of hit labels in $[1.35A,2.05A]$ is at most $(1-\delta_1)0.70A$ for all large $X$. Proposition 47 improves the stated interval to $[1.35278A,2.04766A]$, with bound $(1-\delta_2)0.69488A$ for some $\delta_2>0$. For the specific polynomial family
  $$Q(x)=(1-x)^{\lfloor uA\rfloor}(1-2x)^{\lfloor vA\rfloor}(1-5x+5x^2)^{\lfloor wA\rfloor},$$
  the necessary condition $F_{\mathrm s}(1)<0$ in that proof implies $c+u+v+2w>2.04759$ (138), where $c$ is the left-band parameter and $F_{\mathrm s}$ is the saddle rate in (134)–(135). This is a certificate about that polynomial test, not about actual prime events. The interval overhangs the pilot band, and a fixed fractional deficit still permits positive density; obtaining $o(A)$ requires excluding every fixed positive density.
* **Finite-height progression tails (Thm 66/Cor 67, src §§57–58).** Define the finite list
  $$\mathcal H(T,a)=\{m\in\mathbb N:\exists q\in\mathbb Z,q\ge2,\ |W(q,ma)-T|\le X^3\},\quad X=\log T,\ \lambda=X/a . \tag{178}
  $$
  For $\lambda\to\infty$, uniformly for $\sqrt\lambda\le M\le\lambda$ and fixed $0<\varepsilon<1$, Theorem 66 gives
  $$\#(\mathcal H(T,a)\cap[M,2M])
  \ll_\varepsilon\frac\lambda M\left(\frac{M^2}\lambda\right)^\varepsilon,$$
  and $\sum_{m\in\mathcal H,m\ge F\sqrt\lambda}1/m\ll_\varepsilon F^{-2+2\varepsilon}$ for $1\le F\le\sqrt\lambda$. The stronger Corollary 67, with $B=\lambda/M$ and $R=M/B$, gives
  $$\#(\mathcal H\cap[M,2M])\ll B\log(2+R),\qquad
  \sum_{m\in\mathcal H,m\ge F\sqrt\lambda}\frac1m\ll\frac{\log(2+F)}{F^2}. \tag{193}
  $$
  Use (193), which supersedes (186)–(187) in order. For fixed $d$ with $X/(ad)\to\infty$, the successor tail above $F\sqrt{X/(ad)}$ is correspondingly bounded. Every fixed finite part of the limiting $\mathcal M$ eventually lies below the moving cutoff, so these tails do not prove convergence of (54). The printed infinite-$\mathcal M$ tail in src §54 is invalid; src §55's finite list (178) is the correct object.

### 4.3 Near-ratio graphs: strong component bounds, but no isolated-vertex bound

All graphs in this subsection use higher prime events in $|W-e^X|\le X^3$; bases and exponents may move with $X$.

* **General finite-height cutoff (Thm 88/Cor 90, src §72 and src §74).** For fixed integer $r\ge2$, put
  $$\gamma_r=\frac{r(r-1)}{(r+1)(3r-1)},\qquad
  \sigma_r=\frac{2r^2}{(r+1)(3r-1)}. \tag{251}
  $$
  Join two events if either orientation of their geometric-sum ratio is within $e^{-X/2}$ of a positive rational of height at most $CX^{\gamma_r}$, for fixed $C>0$. For all sufficiently large $X$, every connected component has at most $2r$ vertices. At one center, the set $\mathcal U_e$ of integers $u\ge2$ having a successor of exponent $ua$ in this class satisfies
  $$\#\mathcal U_e\le2r-1,\qquad
  \sum_{u\in\mathcal U_e}\frac1u\le\sum_{u=2}^{2r}\frac1u . \tag{262}
  $$
  Taking $r=6$, so $\gamma_6=30/119>1/4$, gives at most $11$ successors and reciprocal sum at most $58301/27720$ at height cutoff $X^{1/4}$ (263). The graph may have arbitrarily many components and isolated vertices.
* **Ordered-base input (Lemma 106, src §81.3, (299)–(300)).** Let $\varpi=\log X$. For fixed $m\ge3$ prime events ordered by $\ell_1>\cdots>\ell_m$, suppose $\ell_m\ge\sqrt X\,\varpi^2$ and, for $j>1$, $y_j$ approximates $S_j/S_1$ within $e^{-2X/5}$ with $h(y_j)\le H=CX^{1/4}$ for fixed $C>0$. Then
  $$\ell_m\ll_{m,C}H^{2+1/(m-2)}\varpi^{-1-1/(m-2)}. \tag{299}$$
  The proof uses the signed error $\epsilon_j=\log y_j-\theta x_j=(1+o(1))e^{-\ell_j}$ (300), valuation-minor independence, and (298).
* **Sharper fixed cutoff (Thm 107, src §81.3, (299)–(303)).** At accuracy $e^{-X/2}$ and height cutoff $CX^{1/4}$, every near-ratio component has at most **six** vertices; using exact ratios of that height, every component has at most **five**. At a single center the bounds are
  $$\begin{array}{c|c|c}
  &\#\text{ successors}&\sum1/u\\ \hline
  \text{near}&\le5&\le29/20\\
  \text{exact}&\le4&\le77/60
  \end{array} \tag{301}
  $$
  on one list with moving labels. The proof orders log bases, uses the signed correction (300), valuation minors, and Gaudron's bound (298). Section 85.7 records a local check of the near-case sign step; independent verification of the full theorem is still listed as open.
* **Growing dimension (Thm 108, src §81.4).** Put $\varpi=\log X$, $Q=\varpi^{2/3}(\log\varpi)^{1/3}$, $k=\lfloor\tfrac15(\varpi/\log\varpi)^{1/3}\rfloor$, and $H=X^{1/3}e^{-3Q}$. In the near-ratio graph with height cutoff $H$ and accuracy $e^{-X/2}$, every component has at most $2k$ vertices for large $X$. The possible reciprocal contribution at one vertex is $O(\log k)$, and retaining one heaviest vertex per component retains only a fraction $1/(2k)$ of the weight. Thus this growing-dimensional bound cannot be converted into a witness with one bounded span constant.
* **Avoidance is compatible with failure (Cor 91, src §74, (264)).** Under the original exceptional diffuse premise, for each fixed $0<\gamma<1/3$ one can choose sets retaining a positive fraction of logarithmic mass and still giving a WSC failure such that, for every ordered pair of distinct surviving events $e,f$ and every integer $1\le n\le\exp(X^\gamma)$,
  $$\left\|n\frac{S_f}{S_e}\right\|>e^{-X/2},\qquad
  \left\|n\frac{\log p_e}{\log p_f}\right\|>\tfrac12e^{-X/2}. \tag{264}
  $$
  Here $X$ is the log of the minimum weight before selection, and the common-anchor selection may be carried out on these sets. Therefore bounding only the well-approximable class cannot rule out the residual failure.

### 4.4 Common-anchor height, rank, and product restrictions

These results concern the conditional sequence of Theorem 19 unless a one-height hypothesis is stated. Fixed label sets are chosen before the limit; $L=\log p$, $X\sim aL$, and $\log X=o(L)$.

* **Pair and triple height bounds (Thm 50, src §47, (142)–(148); Thm 71, src §60, (200)).** For every fixed finite label set $D$, eventually
  $$h_{ij}\gg_D\max\{\log X,\ X/L^2\},$$
  and for every fixed $i<j<k$,
  $$h_{ij}h_{ik}(h_{ij}+h_{ik})\gg_D L . \tag{143}
  $$
  Hence, for some $c_D>0$, pairs with $\max(S_i,S_j)/\gcd(S_i,S_j)\le\exp(c_D\max\{L^{1/3},X/L^2\})$ form a matching; the threshold is at least $X^{1/7}$. Independently, for each fixed $i<j$,
  $$L+h_{ij}\gg_{i,j}\sqrt{X\log X}, \tag{200}
  $$
  with the same bound for $h((N_j-1)/(N_i-1))$. These are lower bounds on reduced heights, not upper bounds forcing a gcd.
* **Moving rational approximations (Thm 72, src §61, (205)–(206)).** Fix $i<j_1<\cdots<j_r$, $r\ge2$. For positive rationals $y_j$, allowed to vary with the anchor, satisfying $|y_j-S_j/S_i|=o(1/(Xq_j))$ (the proof also allows the uniform tolerance $1/(Xq_j\log X)$),
  $$\max_jh(y_j)\gg
  L^{(r-1)/(2r)}(\log L)^{(r+1)/(2r)} . \tag{206}
  $$
  This excludes simultaneous very accurate low-height approximants; it supplies no general upper bound small enough to contradict (54).
* **Full rank under a denominator budget (Thm 75/Cor 76, src §63, (214)–(217)).** With $x_j=(j/i)/y_j-1$, let $Q$ be the lcm of their reduced denominators. If $\log Q\le(1-\delta)\log q_k$ for fixed $0<\delta<1$, there is $\eta>0$ such that every nonzero $m\in\mathbb Z^r$ with $\|m\|_\infty\le e^{\eta L}$ satisfies
  $$\left|\log\prod_jy_j^{m_j}\right|\ge\frac1{2q_k}. \tag{215}
  $$
  If the individual heights are $O(X)$, the $y_j$ therefore have full multiplicative rank $r$. A sufficient condition is $\sum_jh(y_j)\le(1-2\delta)\log q_k$ for fixed $0<\delta<1/2$. Corollary 76's bounded-rank reciprocal bound requires an additional recurring rank-defect hypothesis; it is not deduced from (54).
* **Primitive and shifted generators (Thms 79–80, src §§66–67).** Put $r_j=S_j/S_i$, $V_j=q_j^j/q_i^i$, $C_j=(N_j-1)/(N_i-1)$, and $H=\max_jh(r_j)$. If $H=o(L)$ (or $H\le cL$ for a sufficiently small fixed $c$), then eventually all $2r$ rationals $V_j,C_j$ are multiplicatively independent. The proof uses the exact congruence $\gcd(q_b-1,q_\ell-1)\mid a(\ell n-bm)$ and valuation cancellation; replacing exact sums by approximations without integer error control invalidates it. On any subsequence with $H=o(L)$, Theorem 80 also gives
  $$LH\gg X^{(2r-1)/(2r)}(\log X)^{(2r+1)/(2r)}. \tag{226}
  $$
* **Combined thresholds below $1/3$ (Thm 81/Cor 82, src §68, (231)–(236)).** Let $\varpi=\log X$ and define
  $$F_2=X^{3/16}\varpi^{5/16},\quad
  F_r=X^{\frac{(2r-1)(r-1)}{2r(3r-1)}}\varpi^{\frac{4r^2+r-1}{2r(3r-1)}}\ (r\ge3),\quad
  G_r=X^{\frac{r-1}{3r-1}}\varpi^{\frac{2r}{3r-1}} .$$
  For every fixed $i<j_1<\cdots<j_r$, $r\ge2$,
  $$\max_jh(S_j/S_i)\gg F_r,\qquad
  \max_jh((N_j-1)/(N_i-1))\gg G_r . \tag{232}
  $$
  Consequently, for each fixed $\gamma<1/3$, the eventual exact-height class $h_{d,du}\le X^\gamma$ has at most $r-1$ fixed successors for a suitable fixed $r$, with reciprocal sum at most $\sum_{u=2}^r1/u$; the shifted-power class has the analogous $G_r$ bound. At $\gamma=1/4$, $r=5$ gives at most four and mass at most $77/60$. The endpoint $1/3$ and generic heights comparable to $X$ are not covered.
* **Common-denominator combinations (Thm 83, src §69, (237)–(242)).** Fix distinct labels and $1\le r\le m$, $c>0$. Let $B=(b_{sj})$ be any integer matrix of row rank $r$, allowed to vary with the anchor, and $B_s=\max_j|b_{sj}|\ge1$. If a positive integer $Q$ and integers $k_s$ satisfy
  $$\left|\sum_jb_{sj}\frac{S_i}{S_j}-\frac{k_s}{Q}\right|\le e^{-cX}\qquad(1\le s\le r),$$
  then, with $H=1+\log^+(Q/L)$,
  $$ (LH)^{r+1}\prod_{s=1}^rB_s\gg X^r . \tag{238}
  $$
  The same statement holds with $S_i/S_j$ replaced by $\log q_j/\log q_i$. No small-height assumption is needed, but the estimate does not supply the near-relations (237).
* **Height versus accuracy (Thms 84 and 89, src §§70 and 73).** Fix $r\ge2$ and $0<Z\le X$. Suppose positive rationals $y_j$ satisfy both
  $$|y_j-S_j/S_i|\le e^{-Z},\qquad
  |y_j-S_j/S_i|\le\frac1{Xq_j\log X}, \tag{243}
  $$
  and put $H=\max_jh(y_j)$. Theorem 84 gives
  $$H\gg Z^{r(r-1)/((r+1)(3r-1))}(\log L)^{(r+1)/(3r-1)}. \tag{244}
  $$
  Theorem 89 strengthens this to
  $$H\gg Z^{\gamma_r}(\log L)^{\beta_r},\qquad
  \beta_r=\frac{r+1}{3r-1}+\frac{(r-1)(r+2)}{(3r-1)(r+1)}>\frac{2r}{3r-1}, \tag{259}
  $$
  using an additional independent shifted generator. For fixed $d$, $0<c\le1$, and $\gamma<1/3$, choose $r$ with $\gamma\le\gamma_r$; then at most $r-1$ fixed successors admit, at every sufficiently late anchor, some $y$ with $h(y)\le X^\gamma$ and $|S_{du}/S_d-y|\le e^{-cX}$. At $r=7$ and $\gamma=1/4$, this gives at most six and reciprocal mass at most $223/140$ (Cor 85). Theorem 107 gives the later moving-label component and successor bounds at accuracy $e^{-X/2}$ and cutoff $CX^{1/4}$; its hypotheses are not identical to Corollary 85.
* **Cyclotomic mass outside finitely many primes (Thm 95/Cor 96, src §76).** On a common-anchor sequence chosen with the return and eventual-divisor properties of Theorem 86 (src §71), for fixed finite $F$ and fixed $s$, eventually, simultaneously for $i\in F$ and every set $\mathcal P$ of at most $s$ primes (possibly depending on the anchor),
  $$\log(N_i-1)_{\mathcal P^c}\ge c_sX,\qquad \log(S_i)_{\mathcal P^c}\ge c_sX . \tag{268}
  $$
  Here $n_{\mathcal P^c}$ is the product of the prime powers in $n$ whose primes lie outside $\mathcal P$. More precisely, if a fixed eventual $d\mid a$ has $\tau(d)>s$, where $\tau$ is the divisor count, the constant can be $(c(d,s)-o(1))X$, where $c(d,s)$ is the sum of the $\tau(d)-s$ smallest values $\varphi(t)/d$, $t\mid d$. If all pair heights on a $k$-element fixed list satisfy $h_{ij}\ge(1-\rho)X$ with $0<\rho<c(d,s)/(k-1)$, then the $N_i-1$ and the $S_i$, separately, are multiplicatively independent modulo any $s$ primes. A rank defect requires some row of the pairwise log-gcd matrix to have sum at least $(c(d,s)-o(1))X$. High pair heights and full rank remain compatible with the unresolved case.
* **Moving product identities on fixed patterns (Thm 98/Cor 99, src §78).** For any fixed pattern covered by Lemma 97 (including every three distinct labels, geometric label families, and the specified diamonds), there are $\delta,B>0$ such that for integer vectors $m,n,k$ of sup norm at most $X^\delta$,
  $$\mathcal P=\prod_i(N_i-1)^{m_i}q_i^{n_i}(1-1/q_i)^{k_i},\qquad \lambda_i=iam_i+n_i .$$
  If $\lambda\ne0$ or $k\ne0$, then $|\log\mathcal P|>e^{-X/2}$. If $\lambda=k=0$ and $m\ne0$, then
  $$\log\mathcal P=-e^{-X}\Bigl(\sum_im_i\ell_i+o(X^{-B})\Bigr),\qquad
  e^{-X}X^{-B}\le|\log\mathcal P|\le e^{-X}X^B . \tag{276}
  $$
  Thus no nontrivial exact product relation exists in that coefficient box. The families $\{q_i,q_i-1,S_i\}$ (or $N_i-1$ in place of $S_i$) have no such relation either. The constants depend on the fixed pattern; growing label sets and large rank are untouched.

### 4.5 Latest pair exclusions and prime-power correction arithmetic (Checkpoints 83–84)

These are the newest results in the source. They use actual integer powers and allow reduced heights of geometric-sum ratios to be of order $X$; they still do not settle (305) or (296).

**Common-shift identity and unit exclusions (Thms 112–113, src §85.1–85.2).** For distinct primes $p,q$ in the same window, write $L=\log p$, $M=\log q$, $W_p=S(p,a)L$, $W_q=S(q,b)M$, and for nonnegative shifts $d,e$ put $u=a+d$, $v=b+e$,
$$
C(p,a,d)=up^d(1-1/p),\qquad f(z)=z+\log z .
$$
With
$$
E=\log(W_p/W_q)-\log\frac{1-p^{-a}}{1-q^{-b}},\qquad |E|\ll X^3e^{-X},
$$
the exact identity is
$$
f(uL)-f(vM)=E+\log\frac{C(p,a,d)}{C(q,b,e)}. \tag{307}
$$
If the two $C$ values are equal, then $0<|uL-vM|\le|E|$, by unique factorization and $f'(z)>1$.

* **Theorem 112.** No sufficiently high pair has the four relations
  $$u=Qq^{e-1},\qquad v=wp^{d-1},\qquad p-1=gw,\qquad q-1=gQ \tag{309}
  $$
  with positive integers $d,e,w,Q$ and common $g>0$. In the residual range $d,e\ge2$, equality $C(p,a,d)=C(q,b,e)$ alone suffices. This closes the positive-unit branch **as displayed in src §84.2**; that earlier residual must not be listed as still open. The conclusion concerns an individual pair, which would already be a low-height edge, not a set avoiding all edges.
* **Theorem 113.** In the same window, for all sufficiently large $X$, there are no integers $d,e\ge0$ with
  $$p^d(p^a-1)=q^e(q^b-1). \tag{310}
  $$
  After cancelling $\gcd(p^a-1,q^b-1)$, the two remaining cofactors cannot both be supported on the two base primes. No sublinear or small-shift assumption is needed. The proof combines rational isolation, exact $C$-equality, congruences at $q$, and (146).

**Common factorization budget (Thm 120/Cor 121, src §86.1).** Fix $n$ distinct prime bases $q_i$ and positive exponents $b_i$ in the window. Put $L_i=\log q_i$, $N_i=q_i^{b_i}$, and $D_i=1-1/N_i$; then $\log N_i=X+O(\log X)$ and $0<-\log D_i\ll Xe^{-X}$. “Span” means the rational linear span of integer prime-valuation vectors, so taking a power before membership is allowed. For fixed $s$, if positive rationals $g_1,\ldots,g_s$ of heights $H_j\le CX$, allowed to depend on the events, have all $D_i$ in their span, then uniformly
$$
\prod_{j=1}^s(1+H_j)\gg_{n,s,C}\frac{X^n}{(\log X)^{n+1}}. \tag{330}
$$
The proof uses all $n$ independent small forms simultaneously, not merely one form. If the $N_i-1$ lie in the span of the $n$ base primes, $r$ additional rationals of heights at most $CX$, and one rational of height $H_i\le CX$ for each $i$, then
$$
\prod_i(1+H_i)\gg_{n,r,C}
\frac{\prod_i b_i}{X^r(\log X)^{n+1}}. \tag{331}
$$
Consequently, if $\max L_i\le C_0X^\alpha$ for fixed $0<\alpha<1$, the rank of the $N_i-1$ modulo all base primes is at least $\lceil(1-\alpha)n\rceil$ eventually; for the $S_i$, including the $q_i-1$ as generators gives $\lceil(1-2\alpha)n\rceil$ when positive. In a band $L_i\ll X^\alpha$, if fixed $r,\beta\ge0$ satisfy $\alpha+\beta<1$ and all events use the same $r$ additional generators, their own bases, and individual residuals of heights $O(X^\beta)$, then there are at most $\lfloor r/(1-\alpha-\beta)\rfloor$ such events eventually. Unrelated external prime factors are not bounded by this argument.

**Coupling two powers at each prime (Thm 122/Cor 123, src §86.2).** Let $h_i\ge1$ be integral, $Q_i=q_i^{h_i}$, $D_i'=1-1/(Q_iN_i)$, and $U=\max_i\log Q_i\le X$. For $h_i=1$, $D_i'/D_i=(S_i+1)/S_i$, the actual CA increment. For fixed $n$, suppose $\min Q_i\ge X^{C_n}$ with $C_n=10(n+1)^2$. If $2n-d$ is the multiplicative rank of the $2n$ rationals $D_i,D_i'$ and $d>0$, then
$$
X^d\ll_n(U+\log X)^d\log X\prod_i(1+L_i). \tag{332}
$$
For fixed $0<\alpha<1$ and $U=O(X^\alpha)$, eventually
$$
d\le\min\left(n-1,\left\lfloor\frac{n\alpha}{1-\alpha}\right\rfloor\right). \tag{333}
$$
The adjacent choice $h_i=1$ works when $\min_iL_i/\log X\to\infty$; for smaller bases one may take $h_i=\lceil C_n\log X/L_i\rceil$, giving $U\le\max L_i+C_n\log X$ if the required upper bound is respected. If $r$ is the rank of $N_i-1,Q_iN_i-1$ modulo all $q_i$, then
$$
r\ge\lceil2n-d-n\alpha\rceil . \tag{336}
$$
For $h_i=1$, the analogous statement for $S_i,S_i+1$ modulo base primes and their predecessors has $2n\alpha$ in place of $n\alpha$. If $L_i=X^{o(1)}$ and $\min_iL_i/\log X\to\infty$, then for each fixed $n$ all $2n$ numbers $S_i,S_i+1$ are multiplicatively independent modulo the base primes and their predecessors. This gives no upper bound on unrelated external factors.

**Three-exponent divisibility obstruction (Lemma 124/Thm 125, src §86.3–86.4).** Order three hits of distinct exponents by $L_1>L_2>L_3$; distinctness of higher exponents is automatic in the window. Suppose positive rationals $r_i$, $i=2,3$, have height at most $H$ and
$$
|L_i/L_1-r_i|\le e^{-E},\qquad \varpi=H+\log X .
$$
Lemma 124 rules out any sequence with
$$
\frac{\min(E,L_3)}{(1+H)^2\varpi}\longrightarrow\infty . \tag{337}
$$
Theorem 125 removes the size restriction on the smallest base and proves the uniform bound
$$
E\ll(1+H)^5(H+\log X)^4 . \tag{341}
$$
Thus polynomial-height approximants ($H=O(\log X)$) are impossible with error $\exp(-\omega((\log X)^9))$ in arbitrary bands, or $\exp(-\omega((\log X)^3))$ when $L_3$ also dominates $(\log X)^3$; here $\omega(f)/f\to\infty$. These precisions are much weaker than $e^{-X/2}$. Changing ratios of logarithms to ratios of sums costs $O(X^4e^{-X})$ in the appropriate orientation. Neither Dirichlet approximation nor (313) supplies the required approximations.

The indispensable integer step is (340). If $r_2=z^{-i}$, $r_3=z^{-(i+h)}$ with $z=u/v>1$ reduced and $i,h\ge1$, the elimination gives positive integers
$$
D=b_2v^i-b_1u^i,\qquad D'=b_3v^h-b_2u^h,
$$
satisfying
$$
iv^iD'=hu^hD,\qquad\text{hence}\qquad v^i\mid hD . \tag{340}
$$
The resulting lower bound contradicts the smallness of the linear forms. Testing only the first ratio loses the crucial factor $v^i$; no multiplicative grid, density of labels, or equal exponent steps is assumed.

**Forced approximations and rank (Thm 126, src §86.5).** In Theorem 122, if $n\ge3$ and the exponents are distinct, then
$$
d\le n-2 . \tag{344}
$$
This holds for the stated arbitrary shifts. At the critical scale $L_i\asymp\sqrt X$ with natural adjacent powers, the rank of the $2n$ corrections is therefore at least $n+2$, and the rank of $N_i-1,q_iN_i-1$ modulo the base primes is at least $\lceil n/2+2\rceil$. The argument truncates coefficient scales, preserves rank, and applies Theorem 125 to any three coordinates. It rules out rank $n+1$ for the two-power list, not rank $2n$; full rank remains compatible with unbounded cardinality. For the $2n$ geometric sums $S_i,S_i+1$, src §86.5 records the corresponding rank lower bound obtained by this method as two. The same nullspace argument restricts a one-dimensional projection on any three distinct-exponent coordinates.

**A quantitative test without exact dependence (Cor 127, src §86.6).** Fix $n\ge3$ hits of distinct exponents. Let $\mathcal A$ be any $(n-1)\times n$ integer matrix of rank $n-1$ with entries of modulus at most $e^H$, where
$$
(1+H)^5(H+\log X)^4=o(X).
$$
Write $J=1+H$ and $\varpi=H+\log X$. For each $i$ independently choose $z_i=1/S_i$ or $z_i=\log(1+1/S_i)$. Then
$$
\boxed{\quad\|\mathcal A z\|_\infty\ge
\exp\bigl(-X-O_n(J^5\varpi^4)\bigr).\quad} \tag{345}
$$
If $\min_iL_i/(J^2\varpi)\to\infty$, the error in the exponent improves to $O_n(J^2\varpi)$. For example, with $n=3$ and $H=C\log X$, two independent polynomial-size combinations of the actual CA log increments cannot both be smaller than $\exp(-X-C'(\log X)^9)$ for sufficiently large $C'$ depending on $C$; when the log bases exceed every fixed power of $\log X$, power $3$ replaces $9$. A single relation may be much smaller. No small pairwise reduced heights of the raw sums are required.

## 5. Precise sufficient conditions and the remaining proof burden

### 5.1 A sufficient test at one center (Corollary 119, src §85.7)

Use all higher events and allow any prime center. Here $x_i=(W_i-W_e)/w_e$, and $K=K(t)$ is the parameter in (312) below. Let $Z(t)$ count the triples (313) below, and let $Z_{\rm close}(t)$ count triples with the same residues and color and $\operatorname{diam}\{x_i\}\le1/K$, for which either:

* all three log weights are comparable to the anchor as in (294) and differ by at most $w_e/K^2$; or
* all three are at most $w_e/K^2$.

Take the height limsup first, at each fixed $t$. Then the following two inputs suffice for WSC, with arbitrary fixed choices of the permitted moduli and coloring rules, chosen before the triple count is tested:
$$
\begin{split}
&Z_{\rm close}(t)<\infty\quad\text{for all sufficiently large dyadic }t,\\
&Z(t)\le t^2\exp(-\sqrt{\log t})\quad\text{for all sufficiently large dyadic }t .
\end{split} \tag{329}
$$
In the second line it suffices instead to exclude one shape as in Theorem 115. When counting in independent subsets in both lines, the result follows using the six-vertex comparison of Corollary 109. The first input bounds $D(1)$ and then every fixed comparable count; the second gives (296). For the fresh term the fixed-primorial argument of (327) gives normalized mass $O(\varepsilon R)+O_\varepsilon(1)$ after the height limsup; send $R\to\infty$ first and $\varepsilon\downarrow0$ last. This is a sufficient condition, not a proved upper bound for actual primes.

### 5.2 Comparable-scale triples and missing shapes (Thms 114–115, src §§85.3–85.4)

For higher events with $w_e/2<w_i\le w_e$, put $x_i=(W_i-W_e)/w_e$. For large $t$, set
$$
s=\log t,\qquad K=\lfloor\exp(s^{1/25})\rfloor,\qquad
G=t\exp(-s^{2/3}), \tag{312}
$$
and fix any integer modulus $1\le m=m(t)\le K$. A triple of distinct events in increasing $x$ order is counted in (313) if
$$
\begin{gathered}
(q_i,b_i,S_i)\equiv(q_j,b_j,S_j)\pmod m\quad\text{for all }i,j,\\
|w_i-w_j|\le w_e/K^2\quad\text{for all }i,j,\\
|x_1-2x_2+x_3|\le2/K,\qquad
\min(x_2-x_1,x_3-x_2)\ge G .
\end{gathered}
$$
One may further require a common color under any coloring with at most $K$ colors, allowed to vary with $t$ and the center; the modulus and coloring are chosen before testing for the triples. Write $D_*=D$ for the unrestricted comparable count and $D_*=D_0$ for the independent one. Let $Z_*(t)$ be the height limsup of the triple count in the corresponding unrestricted or independent setting.

**Theorem 114.** Suppose $D(1)<\infty$. For all sufficiently large $t$,
$$
D_*(t)\ge t/K\quad\Longrightarrow\quad
Z_*(t)\ge t^2\exp[-O((\log t)^{12/25})]. \tag{314}
$$
The triples may all be taken within one common residue, color, and log-weight class at arbitrarily high witnessing centers. Consequently, any bound $Z_*(t)=O(t^{2-\delta})$ with fixed $\delta>0$ implies (296) for $D_*$; even $Z_*(t)\le t^2\exp(-\sqrt{\log t})$ eventually suffices. An augmented count including close triples dispenses with the separate $D(1)<\infty$ hypothesis in the unrestricted case; the independent case uses Corollary 109.

The arithmetic content is exact. If $r=S_i\bmod m$, $c_i=(S_i-r)/m$, and $\Delta^2z=z_1-2z_2+z_3$, then
$$
\left|\log\frac{q_1^{c_1}q_3^{c_3}}{q_2^{2c_2}}\right|
=|\Delta^2(c_iw_i)|
\le\frac{2w_e}{mK}+\frac{2w_e}{K^2}
\le\frac{4w_e}{mK}. \tag{315}
$$
Both adjacent differences of $c_iw_i$ are at least $(G-1)w_e/m$, and the form is nonzero for distinct high primes. But the largest displayed integer coefficient still has logarithmic height $X-O(\log X+\log m)$ before common cancellation. A two- or three-logarithm lower bound at that height gives no contradiction. The lower bound concerns triples within **one** ball at a time; it does not relate $t$ to $X$ or count exceptional centers across a height interval.

**Theorem 115.** Assume $D(1)<\infty$. Fix a finite pattern $0=z_1<\cdots<z_h=1$, a small tolerance $\eta>0$, any fixed finite coloring (allowed to vary by window), and any fixed $A>0$. Consider independent comparable sets or unrestricted ones. Suppose there are no arbitrarily large fixed radii $t$ with arbitrarily high witnessing windows containing same-color distinct events satisfying
$$
|x_{i_j}-(y+Hz_j)|\le\eta H,\qquad H\ge A,\qquad
\max_jw_{i_j}-\min_jw_{i_j}\le\eta w_e , \tag{316}
$$
with $y,H$ free. Then $D_*(t)\ll t^{1-\delta}$ for some $\delta>0$, with constants independent of the height. The proof is a finite subdivision argument with $\delta=1-\log_B(B-1)$ for a sufficiently large fixed $B$. Thus failure of (296) under the one-radius condition forces every finite shape, to arbitrary fixed accuracy, on arbitrarily large normalized scales and with arbitrarily close relative base logarithms. Excluding even one gap ratio, such as a neighborhood of the midpoint for triples, would suffice. Theorem 114 instead tolerates many almost exact progressions and counts them at much finer absolute normalized accuracy.

### 5.3 What light failure forces (Proposition 116, src §85.5)

If (305) occurs, there is a fixed real $\lambda$ and a sequence of sets of $n$ satellites in the **original fixed-radius balls** such that
$$
\max_i|x_i-\lambda|=o(1),\qquad
\sum_iw_i=o(w_e),\qquad \min_iq_i\to\infty . \tag{317}
$$
One may prescribe moduli $m_n$ and finite numbers of colors $N_n$ in advance; at stage $n$ all satellites can have one color and common residues of $(q_i,b_i,S_i)$ modulo $m_n$. Independence is retained; an unrestricted version uses no graph.

After passing to a subsequence and ordering by decreasing $w_i$, one of the following holds uniformly on the selected lists:

1. all $w_i/w_1\to1$ and, provided $D(1)<\infty$, every distinct pair has $|W_i-W_j|/\max(w_i,w_j)\to\infty$;
2. all successive $w_{i+1}/w_i\to0$, and there is one $\xi\in[-\infty,+\infty]$ with $(W_j-W_i)/w_i\to\xi$ uniformly for $i<j$. For finite $\xi$,
   $$\max_{i<n}\left|\frac{W_n-W_i}{w_i}-\xi\right|\to0 . \tag{318}
   $$

For a common residue $r$, writing $c_i=(S_i-r)/m_n$ gives
$$
\max_i|m_nc_iw_i-W_e-\lambda w_e|=o(w_e). \tag{319}
$$
A moving offset $\lambda_n\in[-R,R]$ and any prescribed positive error $\epsilon_n\downarrow0$ can be used instead. The light target therefore cannot be reduced to the comparable test by treating a moving $w_e/w_1$ as fixed.

There is also a level-specific consequence: every fixed integer $k$ with
$$
|2\lambda-1|<k \tag{320}
$$
has unbounded jumps along these windows. Equality is undecided. In particular, any accumulation with $0<\lambda<1$ already forces level one, without a fresh-core or exterior-contact hypothesis.

### 5.4 Exact finite CA reduction, and what it does not bound (Thms 117–118, src §85.6)

Sort a finite event list by increasing $W_i$; distinct events have distinct $W_i$. With $A_I=e^{kU_I}$ and $f_k(I)=(A_I-1)/D_I$ as in §1.2:

* **Prefix test (Theorem 117).** For every finite list $E$ and positive integer $k$,
  $$\max_{\emptyset\ne I\subseteq E}f_k(I)
  =\max_{1\le j\le|E|}f_k(E_j), \tag{321}
  $$
  where $E_j$ is the first $j$ events in $W$ order. Every maximizing subset is a prefix. Hence the $2^n-2$ strict tests $f_k(I)<f_k(E)$ for nonempty proper $I$ are equivalent to the $n-1$ tests
  $$r_{E_j}>\ell_{E\setminus E_j}\qquad(1\le j<n). \tag{322}
  $$
  This does not assert that $W$ and $t$ have the same order.
* **Local reconstruction (Theorem 118).** Fix $k$. For every sufficiently late event of weight $Y$, form
  $$\mathcal L_Y=\{i:|W_i-Y|\le(\log Y)^2\}. \tag{324}
  $$
  In $W$ order, take the upper concave hull of the prefix points $(D_I,A_I)$, including $(0,1)$. The hull segment whose block contains the event of weight $Y$ gives exactly the full global jump containing it. At every sufficiently late gap in the $W$ order, a boundary is present iff
  $$\max_I r_I\le\min_J\ell_J, \tag{325}
  $$
  where $I$ runs over nonempty suffixes ending at the left event within its own window and $J$ over nonempty prefixes starting at the right event within its own window. There is no equality in the late test. A nonconsecutive selection of distinct bases sufficiently far out satisfying (322) must be contained in one jump.

The proof uses the late-face estimate $s_{\mathcal F},D_{\mathcal F}\ll_kX\log X$ (327), where $X=\log\min_{\mathcal F}W$, so the whole jump lies in (324) for each member. It reduces the number of subset tests from exponential to linear and avoids certifying infinitely many exterior inequalities. It does **not** bound the number of prime events on one hull segment.

Along jumps of cardinality $J\to\infty$ at one fixed level, higher exponents occur once, and all but $o(J)$ events simultaneously satisfy
$$
q_i>J,\qquad \frac{J}{\log J}\le b_i\le\frac{X+O(1)}{\log J}. \tag{328}
$$
If the fresh count diverges, the fresh count is $o(J)$; on a bounded-fresh-count subsequence the same count conclusion is automatic. This is a cardinality statement only. In particular, one fresh anchor with light higher satellites can have $D_{\rm high}=o(D_{\rm fresh})$ and bounded span over total mass; src §85.7 explicitly leaves that prime configuration unresolved.

### 5.5 The exact gap left by Checkpoint 84

The newest arithmetic does not yet convert the combinatorial sufficient conditions into prime estimates:

1. **Coefficient-height mismatch.** In (315), the coefficients after division by $m$ have logarithmic size $X-O_t(\log X)$ before common cancellation. Corollary 127 requires $(1+H)^5(H+\log X)^4=o(X)$, or a separately justified sharper range. A progression in the marks supplies one combination of the $S_iL_i$; it does not supply two small-coefficient combinations of the $L_i$ or the $1/S_i$. Even several progressions do not give that conversion by row subtraction.
2. **No proved supply rate.** At fixed radius, the number of available points has no proven lower growth rate in $X$. Replacing a coefficient of height order $X$ by one of height order $\log X$ needs a new arithmetic argument.
3. **Fixed dimension before height.** Theorems 120–127 apply with each $n$ fixed before the height limit. None permits substituting a growing list into a fixed-dimensional estimate. Full multiplicative rank is compatible with unbounded independent cardinality and unrelated external prime factors.
4. **Light versus comparable scales.** Near coincidences at an anchor can come from events widely separated on their own scales. The first line of (329) has no growth-rate requirement in the radius, but the required close-triple count is unproved.
5. **Component bounds are not occupancy bounds.** Theorems 88, 107 and 108 bound components in special near-ratio graphs. Corollary 91 shows that a full exceptional failure can avoid those edges. Removing finitely many successors from the divergent sum (54) leaves it divergent, and a height-dependent class cannot simply be subtracted from the limiting list.
6. **Member-reported signposts are not inputs proved here.** Section 83 reports a zero–infinity scale law: finiteness at one positive radius implies finiteness at every positive radius and a linear bound, while infinity at one radius propagates to every radius. Linear-density regularity holds with constant $4$ (constant $24$ for the independent count, conditionally). Positive $\limsup D_0(t)/t\Rightarrow$ WSC failure, hence WSC $\Rightarrow D_0(t)=o(t)$. It also reports a singleton-layer criterion (SC) and conditional diagonal/truncation reductions. Its CA endpoint identity for $p<q$, $\delta=q-p$, $A_k(z)=(1+1/z)^k-1$ is
  $$\log\frac{s_q}{s_p}=k\log(1+1/p)+\log\frac{A_k(q)}{A_k(p)}+\log\frac{\log p}{\log q},$$
  with corrected terms $\delta^2/(2p^2\log p)$ and $\delta^2/(2p^2(\log p)^2)$; local slopes do not give global supporting lines. Section 84 reports level-one $r=2$ exclusion in its stated normal form, the $k=2$ offsets $(0,2,\ldots,2r-2)$ leaving only $r=1$ or the twin $(0,2)$ equality case, and the whole-face budget $\mathcal M+\log V\le(1-\varepsilon)X$, $\mathcal M=\max(U\log p_1,V\log p_q)$. The actual-prime diagonal schedule, SC, twin and $k\ge3$ supply, mixed/higher support, moving $T_0,Q_j$ control, even crossings, and a global contact-group-gap bound remain open.

### 5.6 Fresh-scale correction and the necessity of higher-mass occupancy

For a fresh center $(p,1)$, fixed $b\ge2$, and a distinct-prime hit with $B=S(q,b)$, $L=\log p$, $M=\log q\le L$, and $|pL-BM|\le RL$, put $H=B/q^b$, let $T$ be the common weight and $X=\log T$ (so $M\sim X/b$ and $L\sim X$). The corrected expansion in src §84.6 is
$$
L+\log L=bM+\log H+\log M+O_R(p^{-1}),
$$
and therefore
$$
\boxed{bM=L+\log b+o(1)},\qquad
\boxed{\frac{K}{p/X}\longrightarrow-b\log b},\quad K=B-bp .
$$
Thus $K=O_{R,b}(p/X)=O_{R,b}(p/L)$ and $|K|<p$ eventually. The older displays $bM=L+O(\log L)$ and $K=O_{R,b}(p\log L)$ are weaker, and the earlier B26 quarantine was wrong. Since $\log|K|=X-2\log X+O(1)$ is still full height, this recovers only the already closed fresh divisible alternative; it gives no occupancy or WSC consequence.

A separate working proof shows that distinct fresh prime events with $|E|\to\infty$ and $\min_EW_e\to\infty$ have $\operatorname{diam}W(E)/D_E\to\infty$, using Brun–Titchmarsh/PNT and $f(x)=x\log x$. The mixed selections covered by src §84.6 with $D_{\rm high}=o(D_{\rm fresh})$ inherit divergence. Hence large fresh-dominated finite hull blocks cannot scale into a fixed-$C$ WSC witness; genuine higher-mass occupancy is necessary for a counterexample. This argument needs the fresh-count divergence hypothesis: src §85.7 preserves the unresolved case of a single fresh anchor with higher satellites.

### 5.7 Prioritized unconditional targets inherited from Checkpoint 84

*This is the incoming CP84 list, retained for provenance. For the current burden after CP86–CP87, see the bottom line above and §§8.7 and 9.10.*

1. **Independent occupancy:** prove (329), or (304), or (296) for $D_0$ plus exclusion of (305); seek cofinal $M_{2,0}(R_m)=o(R_m)$, the fixed-$R$ Light count, or actual-prime occupancy/edge supersaturation for large unbounded-ratio independent selections.
2. **Comparable frequency:** bound $Z(t)$ or $Z_{\rm close}(t)$ within one ball as in (329), or exclude one fixed shape as in Theorem 115. Frequency across centers is not a substitute.
3. **One-height rounding:** prove (56), or the fixed-gap/adjacent-start $o(A)$ formulation in src §79.5, using (118). This alone does not close WSC because sparse $\mathsf G$ witnesses remain possible.
4. **Complementary reciprocal mass:** after Theorem 62, force a divergent share of (177) into an excluded class or bound the remaining sum, using simultaneous integrality of $S_i,N_i=q_i^{ia}$, prime valuations and variable powers.
5. **Fixed-level CA occupancy:** bound one contact block or prove a fixed-$k$ global gap bound for $J=N+\eta$ with global transformed maximization. Level-one $r=1$, twin $(0,2)$ equality, $k\ge3$ patterns, mixed/higher support and actual prime supply remain open. Named primorial/factorial/lcm exclusions are not general bounds.
6. **Counterexample direction:** use actual primes and genuine higher-mass occupancy. Fresh-dominated divergence rules out the easy fresh-only construction; real-base, algebraic-integer-sum, perturbed-weight, finite-census and abstract-poset models are not counterexamples.

For CA bookkeeping, $J=N+\eta=\nu_{\rm ord}+2\eta$ with $\nu_{\rm ord}=N-\eta$, so bounded $J$ is equivalent to bounded $\nu_{\rm ord}+\eta$. Intermediate states are not event parameters.

---

## 6. Source-location index (provenance only)

**Local continuation.** Checkpoint 90 is in §12, results 173–178, equations (414)–(424). Checkpoint 89 is in §11, results 165–172, equations (400)–(413). Checkpoint 88 is in §10, results 155–164, equations (389)–(399). Checkpoint 87 is in §9, results 143–154, equations (367)–(388). Checkpoint 86 is in §8, results 135–142, equations (353)–(366). Checkpoint 85 is in §7, results 128–134, equations (346)–(352). The table and bottom line below record the incoming Checkpoint 84 state. For the current proof burden see §12.6.

The full source note is not included in this pack; the following are provenance labels for the statements above, not links or proof text.

| Logical topic | Source location |
|---|---|
| Basic event notation, fixed-anchor remainders, moving reductions, WSC transfer | src §§1–14; Theorems 1–14; equations (1)–(41); CA transfer Theorem 23 in src §26 |
| Real-base and perturbed-weight barriers | Proposition 16 in src §17; Proposition 18 in src §19; Proposition 37 in src §36; src §54; src §79.4; Proposition 103 in src §79.10 |
| One-height determinants, continued fractions, short relations, frequency and density bounds | src §§21–45; Theorems 20–47; equations (56)–(139); exact displacement Proposition 41/(118) in src §39 |
| Finite progression lists and common-anchor arithmetic | src §§46–78; Theorems 48–99; equations (140)–(282); finite-list correction Proposition 64/(178) in src §55 and Corollary 67/(193) in src §58 |
| Local counting criteria and near-ratio graphs | src §§79–81; Theorems 100–109; equations (283)–(305); independent reduction Corollary 109 in src §81.5 |
| Arithmetic descent and swarm synthesis | src §82 (Lemmas 110–111, coordinate (306)); src §§83–84 (working member reports and corrections) |
| Latest unit, triple, contact and prime-power results | src §85, Theorems 112–119 and equations (307)–(329); src §86, Theorems 120–127 and equations (330)–(345) |
| Failed methods and superseded claims | Companion ledger; src §§24–25, 54–55, 80, 83.6, 84.2, 84.6, 85.1–85.2 and 85.7 |

**Incoming Checkpoint 84 bottom line (historical).** The shortest route identified at that checkpoint was a prime-specific estimate for independent occupancy: either the two counts in (329), or finite independent local counts plus the comparable summable-tail condition and exclusion of the light cardinality obstruction (305). The latest divisibility and simultaneous-logarithm results sharpen the arithmetic tools but stop precisely at coefficient height, actual-prime supply, and growing-dimensional occupancy. No unconditional proof or genuine prime counterexample is claimed here.

---

## 7. Checkpoint 85 — Two-way recurrence and common translates

**Goal ledger — NOT YET.** No proof of WSC, bounded jumps or anchored separation, and no prime counterexample. Theorems 128 and 130 are the main advances. The first gives a test at a single root with independently prescribed positive or negative offsets. The second rules out a class of dense critical-band hits in every compact band. The two results have different quantifiers.

### 7.1 Incoming counts and outgoing mass at prescribed offsets

**Theorem 128 (written, coordinator-checked, conditional structure and converse).** Suppose $M(R)<\infty$ at every fixed radius. If $\mathsf F$ holds, there are higher-only witnesses $E_n$ of span at most $C D_n$, $D_n=D_{E_n}$, with $w_{\max}/D_n\to0$. Use any prescribed sequence $R_j\to\infty$. The following properties can be imposed on one sequence of roots in those lists.

Take the interval $J_1=[-1,1]$, reusable for multiple tests. **If $D(t)=o(t)$, one may instead prescribe any countable list of bounded open intervals $J_s$ of positive length**, including intervals strictly to either side of zero. For each fixed interval and each fixed finite coloring, the roots have both many heavier neighbors and substantial lighter mass of the same color. More precisely, for a test at $R=R_j$ draw the arrows
$$
 e\longrightarrow f\quad\text{if}\quad
 H^{-1}\le w_f/w_e\le 1,\qquad
 (W_f-W_e)/(R w_e)\in J_s . \tag{346}
$$
Here $H$ is finite, chosen before height for each test and scale. In the $D=o(t)$ case also require $w_f/w_e\le 1/B_j$ for some $B_j\to\infty$. For an incoming arrow use the sender's normalization throughout.

List the interval and coloring tests by $k$, allowing any finite number $h_k$ of colors fixed before height, with assignments varying by list. Colors may include the success bits of earlier stages. At stage $j$ test an initial segment $k\le b(j)\le j$ with $b(j)\to\infty$ sufficiently slowly. There are constants $c_k>0$ and a set of indices of upper natural density at least $3/4$ such that at every fixed index in this set, eventually on the root sequence, every active test satisfies
$$
 \sum_{e\to f\ \mathrm{matched}} w_f\ge c_k R_j w_e,\qquad
 \#\{g\to e\ \mathrm{matched}\}\ge c_k R_j . \tag{347}
$$
Here $e$ is the root and matched means the same color as $e$. If the radii are free, take $b(j)=j$ and prescribe $B_j\to\infty$ in advance in the separated version. Conversely, even the first inequality for one fixed bounded interval and fixed $c_k>0$ at unbounded radii, with arbitrarily high realizations at each radius, implies $\mathsf F$.

**Proof.** Finite $M$ forces $w_{\max}/D_n\to0$ by centering at the heaviest event on any contrary subsequence. Fresh mass is negligible by §5.6 if the fresh count diverges, and by diffuseness on bounded-count subsequences. Delete it and enlarge $C\ge1$. In the converse, the outgoing list plus its center has at least $c_k R_j$ events and span at most $2(1+\sup_{J_s}|x|)R_jw_e$. Take a height diagonal.

For the forward assertion write $J_s$ with midpoint $m$ and half-length $p>0$. Put $U=1+|m|+p$. At fixed $R$, the total weight below $w_e/H$ in $B_{UR}(e)$ is at most $(M(UR)+1)w_e/H$ eventually. Choose $H$ so this costs at most $c_k Rw_e/2$. For the separated version, at any fixed $B$ the mass with $w_e/B<w_f\le w_e$ in that ball divided by $w_e$ is eventually at most
$$
 \sum_{i=0}^{\lceil\log_2 B\rceil}2^{-i}\bigl(D(2^{i+2}UR)+1\bigr)=o_{B,U}(R).
$$
Indeed, recenter each dyadic weight class at its heaviest member. For each finite set of tests take $B$ large enough that $U/B<p/2$ for all of them, then take $R$ large enough for the cost to be at most $c_k R/2$ in each. This gives the asserted slow diagonal for prescribed radii. All omissions together cost at most $c_k R w_e$.

Here is the packing step that allows intervals away from zero. Within one color let $A$ be any subset and $F\subseteq A$ consist of vertices with outgoing mass into $A$ at most $dRw_e$. Give each $e\in F$ an auxiliary interval
$$
 I_e=W_e+Rw_e[m-p/2,m+p/2].
$$
Select the heaviest remaining vertex and delete it and all remaining vertices whose auxiliary intervals intersect its own. For a deleted $f$ with $v=w_f/w_e\le1/B$, intersection implies
$$
 \left|\frac{W_f-W_e}{Rw_e}-m\right|\le p/2+(|m|+p/2)v<p .
$$
Thus the deletion is charged to an arrow or to the omission budget. In the unrestricted centered case intersection directly implies $|W_f-W_e|\le Rw_e$, including equal weights. Selected intervals are disjoint, of length $pRw_e$, in a span at most $CD_n+2URw_{\max}$. Consequently
$$
 \frac{D_F}{D_n}\le (d+c_k)(C+o(1))/p . \tag{348}
$$
The outgoing bad set in that color costs at most $2c_k(C+o(1))/p$. For the incoming bad set $A$, the sum over its members of outgoing mass into $A$ equals the sum of each recipient weight times its incoming count from $A$, hence is at most $c_k R D_A$. At least half the mass of $A$ has outgoing mass into $A$ at most $2c_k R w_e$. Apply (348) to this half. Both bad sets together cost at most $8c_k(C+o(1))/p$. Choose $c_k$ with $\sum_k 8Ch_k c_k/p_k<1/8$, where $p_k$ is the corresponding half-length.

Choose a root with probabilities $w_e/D_n$. Each fixed stage succeeds with limiting lower probability at least $7/8$. Pass to a subsequence on which all finite success-string probabilities converge. Realize these consistent probabilities by recursively splitting $[0,1)$ into half-open intervals of the prescribed lengths. The mean of every initial bit average is at least $7/8$, so the set with average at least $3/4$ has measure at least $1/2$. Some point lies in infinitely many such sets. Its prefixes all have positive probability and are realized by a diagonal of actual roots. This proves (347). Including earlier success bits in later colors allows finite iteration from larger to suitably earlier successful stages. No disjointness of branches is implied. Replacing $c_k$ by $c_k\epsilon_j$ with $\epsilon_j>0$, $\sum_j\epsilon_j\le1$, and adjusting cutoffs gives success at every fixed stage by a union bound, with that loss. $\square$

**Consequence for the remaining proof burden.** After finite $M$ and $D(t)=o(t)$, it suffices to exclude simultaneous (347) for even one choice of finitely many nonempty intervals and a cofinal sequence of radii, for every positive lower constant. For example take $(-2,-1)$ and $(1,2)$. This replaces a summable decay estimate by sublinearity and a separate test on both sides at widely different weights. Neither sublinearity nor this exclusion has been proved. If $\limsup D(t)/t>0$, the comparable lists alone give a witness by the weight lower bound $w_e/2$. Under $D=o(t)$ every moving band $[u_n,2u_n]$ has negligible witness mass. Split it into two classes of ratio strictly less than two and use the centered greedy packing with at most $D(R)+1$ members per deletion, then send $R$ to infinity. A slow diagonal removes any countable family of specified bands, each eventually, before rerunning the proof. In particular (56) cannot by itself control this alternative.

**Proposition 129 (written, coordinator-checked, conditional).** Under $\mathsf F\land\neg\mathsf G$ put $P_R=1+P_\perp(R)=o(R)$ by (284) and $\mathsf H\Rightarrow\mathsf G$. There is also a divisible version of (347), with thresholds $d_k=c_k R/P_R$ in place of $c_kR$, without the angular prescription. Take $R$ large so $d_k\ge1$ for each active test. Use arrows from heavier to lighter, loops allowed, requiring the sender's exponent to divide the recipient's and both to belong to some $B_R(g)$ in the family with both weights at least $w_g/H$. Thus the distance is at most $2RH$ times the smaller weight. Choose $H$ so the omitted bottom tail in each centered ball costs at most $c_k Rw_g$.

**Proof.** In a fixed truncated ball each higher exponent occurs once, and weight order reverses exponent order by monotonicity and the factor of at least two for increasing an exponent. For a subset $A$ of one color let $F\subseteq A$ have outgoing mass into $A$ at most $d w_e$ per vertex, $d\ge1$. In the truncated $F$-ball about $e\in F$ sample each vertex with probability $1/(2d)$ independently, then discard the lighter endpoint of each sampled nonloop arrow. Every divisible pair was tested. Expected surviving mass is at least $(1/(2d)-d/(4d^2))$ times the ball mass. The survivors form an antichain of mass at most $P_Rw_e$ eventually. Thus a centered greedy deletion costs at most $(4dP_R+c_k R)w_e$. Packing gives $D_F/D_n\le(4dP_R/R+c_k)(C+o(1))$. Use $d=d_k$ for outgoing and $2d_k$ for the half-mass incoming argument. Taking $\sum_k 70 C h_k c_k<1/8$ permits the same success-string proof. At fixed $R,H$ the weight ratios equal inverse exponent ratios up to $o(1)$ uniformly, so the outgoing assertion gives reciprocal mass at least $d_k-o(1)$ including the loop. The scale inflation $2RH$ is essential to this proof. $\square$

**Barrier to a uniform positive lower limit (written, coordinator-checked).** In an abstract array of marked weighted points (x,w) on the line, all w>0, test counts only in each designated finite array, with marks x replacing W. There are arrays of mass ≥1/2 and span ≤1, with maximum weight tending to zero, bounded M(R) for every fixed R and D(t)=o(t), with the following property. For an increasing sequence m_j of odd integers tending to infinity there are finite A_j→∞ such that for every n≥j and every point e of array n, there is some m_j/4≤t≤A_j such that
$$\sum_{f:\ |x_f-x_e|\le t w_e,\ w_f\le3w_e} w_f\le (4/m_j)t w_e.$$
In particular, no sequence of roots in this model has positive outgoing liminf. Even radii restricted to dyadic numbers suffice with a factor 2 loss, by rounding down. The proof uses no arithmetic, so this is not a prime counterexample.

Start with one point of weight 1 at the midpoint of the unit interval. At step j, take m=m_j≥9 so large that ∑_j 4/m_j<1/2. Use K finite with 2m (1−1/m)^K ≤ 1/m. Partition [0,1] into m equal cells, stop at the middle one and subdivide each other cell into m equal parts, again stopping the respective middle part. Continue to depth K. The unstopped cells then have total length (1−1/m)^K and are called residual. Insert empty length md on both sides of each residual cell of length d, keeping cell order and lengths. Total interval length is at most 1+1/m.

Assign tiers 1,...,K by stopping depth, with residual tier K+1. In each cell of tier ℓ and length d place many disjoint copies of the previous array in intervals of length s_ℓ, scaling both positions and weights by s_ℓ. Leave at least j s_ℓ empty space at either end of the cell and cover at least (1−1/m)d of the cell by the copy intervals. This is possible by taking s_ℓ≤d/[m(2j+2)] and fitting as many copies as allowed. Choose s_{K+1} first and proceed backwards, each s_ℓ so small that every weight in tier ℓ is less than one fourth the least weight of any later tier (finite and positive). Rescale the whole extended interval and all weights by the reciprocal of its length. This gives array j. The total mass multiplies by at least (1−1/m)/(1+1/m)≥1−2/m and at most one, so stays in [1/2,1]. Maximal weight decays to zero.

Before the final rescaling, for every point in a stopped cell of length d, the interval of radius md/4 stays in its parent cell of length md, allowing any extensions by empty gaps. Indeed even a point at the edge of the middle cell lies at distance at least (m−1)d/2 from the parent boundary. Every other occupied cell in this interval belongs to a later tier and has weights >4w_e. For a residual cell the radius stays within the cell and adjacent empty space. In either case eligible mass is ≤d, and t=md/(4w_e) lies in [m/4,A_j] for finite A_j by finiteness of the construction and w_e≤d. All such tests persist in every copy at later steps since the radii remained inside the array. This proves the claimed adaptive sparsity.

For fixed R use j>R. In every copy of array j the R w_e-neighborhood of a point in tier ℓ lies inside its cell, thanks to the j s_ℓ guard and w_e≤s_ℓ before normalization. It meets at most 2R+3 copy intervals of length s_ℓ. Thus its total count is bounded by (2R+3) times the size of array j−1 in all arrays n≥j. This proves finite M, even without the weight restriction.

To see D(t)=o(t), fix j and take any set of points of weights between u/2 and u in an interval of length 2tu in array n≥j. At each point use the test radius r=t_e w_e≤A_j u just obtained. Select balls in decreasing radius, deleting all remaining centers inside each selected ball. Half-balls are disjoint, contained within an interval of length (2t+A_j)u. All deleted points count toward the test because their weights are at most twice the selected weight. Hence total mass ≤(4/m_j)(2t+A_j)u and count ≤(8/m_j)(2t+A_j). Send t→∞ first, then j→∞.


### 7.2 Common translates of critical-band hits

**Theorem 130 (written, coordinator-checked, independent second reading).** Let $A=\sqrt X$, $0<c<C$, let $r$ be sufficiently large but fixed, and let $h$ range over $r$ distinct integers, varying with $X$ and bounded in modulus by $\epsilon_r A$. The bound also holds for growing $r$ in the range justified below. One may take $\epsilon_r=\exp(-1000r)$. The number of integers $a\in[cA,CA]$ for which **every** $a+h$ has an integer base $q_{a+h}\ge2$ with $|W(q_{a+h},a+h)-e^X|\le X^3$ is
$$
O_{c,C}(A/\log r) . \tag{349}
$$
uniformly in these shifts, at large $X$ depending only on $c,C,r$. In fact $e^{(1-\eta)X}$ for any fixed $\eta>0$ is allowed in place of $X^3$. First fix $r$ before height, then use the uniform argument at the end. No primality is needed.

#### Analytic expansion

Set $t=\log(a/A)$, $I=[\log c,\log C]$, $L(t)=e^{-t}$, $l=1/C$, $u=1/c$. Work in $|t|\le R=100\pi r$. Put $a=Ae^t$, $b=a+h$, $\tau=t+\log(1+(h/A)e^{-t})$ (log near 1). Define $v$ by
$$
v+\log(1+v/X)=\tau-\log A,\qquad s_b=(X+v)/b,\quad V=\exp s_b,\quad U=\exp s_a
$$
(the subscript $a$ means $h=0$). Contraction in $|v|\le 2(\log A+R+2)$ yields an analytic solution for large $A$. Thus $V^b s_b=e^X$ with the designated logarithm, $s_a=A L(t)+O_r(\log A/A)$, and
$$
|s_b-s_a|\le 2\epsilon_r e^{2R} A+O_r(\log A/A)\le \sigma_r A,\qquad \sigma_r=e^{-300r}.
$$
For $|z|\le1/8$ define $w$ by
$$
w+\log(1+w/(b s_b))-\log(1-z e^{-w/b})+\log(1-s_b e^{-X-w})=0.
$$
This is again analytic, by uniform contraction in $|w|\le1$ (the other terms total $<1/2$ and their derivatives are $o_r(1)$ as $A$ grows). For real $t\in I$, evaluation at $z=1/V$ gives the exact inverse $V e^{w/b}$ of weight $e^X$, by $S(y,b)=(y^b-1)/(1-1/y)$. A hit differs by $O(e^{-\eta X/2})$, since the logarithmic derivative of the weight with respect to $\log y$ is at least one, and the inverse is $e^{O(A)}$. For each fixed $K$ we obtain on a hit
$$
q_{a+h}=\sum_{j=0}^K U^{1-j}F_{jh}(t)+O_{K,r}(e^{-K A(L(t)-\sigma_r)}),\qquad
F_{jh}=(V/U)^{1-j}[z^j]e^{w/b}. \tag{350}
$$
Cauchy's estimate on $|z|=1/8$ proves the error. For $j=0$ use just $F_{0h}=V/U$ as $w(0)=O_r(e^{-X/2})$. The amplitudes are analytic on $|t|\le R$ and bounded by $O_K(1)e^{(K+1)\sigma_r A}$.

#### An integer relation

Choose $K_0 l>4$ with $K_0$ an integer, $H>10(K_0+1)(u+6)^2$, $B>3000H$, $K>K_0$ an integer with $(K+1)l>B+6$, and finally $r$ sufficiently large. Introduce
$$
D=\left\lceil\frac{HA}{r\log r}\right\rceil,\quad
P_h(a)=\sum_{k<D} c_{hk}\binom ak,\qquad
Q_j(t)=\sum_h P_h(Ae^t)F_{jh}(t).
$$
Coefficients are initially integers in $[0,\lfloor e^A\rfloor]$. Since $|\binom ak|\le(e(Ae^R+k)/k)^k$ for $k>0$, all $P_h$ and $Q_j$ for $0\le j\le K$ are bounded by $e^{2A}$ on $|t|\le R$. More precisely, for coefficient maximum at most one the bound is $\exp(101\pi H A/\log r)$, by the same estimate, for large $r$ then large $A$.

Map the vectors to the first $m=\lceil4(u+5)A/\log r\rceil$ Taylor coefficients at zero of every $Q_j$, $0\le j\le K_0$. These real coefficients lie within $\pm e^{2A}$. Dividing them into intervals of length $e^{-(u+3)A}$ gives at most $\exp((u+6)A m(K_0+1))$ boxes, fewer than the number of vectors by choice of $H$. Take a nonzero difference in one box. On $I$ the contribution of the first $m$ terms of each resulting $Q_j$ is at most $e^{-(u+2)A}$ for large $r$, and the Taylor tail has the same bound by $2e^{2A}(\max(1,\sup_I |t|)/\sqrt r)^m$. On every common start the integer $\sum_h P_h(a)q_{a+h}$ now has modulus $<1$ by the expansion to $K_0$, and so vanishes. Divide the polynomials by the maximum absolute binomial coefficient in this vector, preserving identities and giving normalized maximum one. By the preceding sharper bound, with $\gamma=101\pi H/\log r$, on every common start the expansion to $K$ now gives
$$
\sum_{j=0}^K U^{-j} Q_j(t)
=O_{K,r}(\exp((-(K+1)L(t)+K\sigma_r+\gamma)A)).
$$

#### Monodromy lower bound

Claim $\sup_I|Q_0|>e^{-BA}$. Otherwise interpolate from $n_0=\lceil1000H A/\log r\rceil$ equally spaced points in $I$, using contour $|t|=R$. For $t\in I$ and $0\le m<r$, evaluation at $t+2\pi i m$ has Lagrange norm at most $(O_I(r))^{n_0}$ (factorial separation), and Cauchy remainder $\le 2e^{\gamma A}10^{-n_0}$. Thus $|Q_0(t+2\pi i m)|\le e^{-A/\log r}$ for large $r$ then $A$.

These rotations preserve $a$. The matrix $F_{0h}(t+2\pi i m)/F_{0h}(t)$ has inverse norm $O_r(A^{r(r-1)})$ uniformly, including moving shifts. To see it, extend the ratios to $z=m/A$, $y=h/A$ in fixed small complex disks. Keep $b=A(e^t+y)$ unchanged and add $2\pi i A z$ to the right side defining $v$ at $y$, and likewise at zero. This defines an analytic kernel: both shifted equations have contraction solutions in $|v|=O(A)$, and changing the right side changes $v$ by $2\pi i A z+O(1/A)$. Hence the kernel converges locally uniformly to
$$
\exp\{2\pi i z((e^t+y)^{-1}-e^{-t})\}.
$$
Divide its evaluation determinant by the Vandermonde products of the nodes in $z$ and in $y$. This is precisely the determinant of iterated initial-segment divided differences by triangular row and column transformations. These differences are continuous even at repeated nodes by Cauchy's integral formula (divide the kernel by the corresponding products of linear factors before integration). Uniformly the $z$ nodes tend to zero, while $y$ nodes can tend to distinct or coincident points of $[-\epsilon_r,\epsilon_r]$. At zero $z$ nodes the row functions in the limit are $(2\pi i)^m((e^t+y)^{-1}-e^{-t})^m/m!$. Their determinant divided by the $y$ Vandermonde is
$$
\prod_{m=0}^{r-1}\frac{(2\pi i)^m}{m!}
\prod_{i<j}\frac{-1}{(e^t+y_i)(e^t+y_j)},
$$
uniformly separated from zero for fixed $r$. The original Vandermondes are each at least $A^{-r(r-1)/2}$ in modulus by distinctness. This proves the claimed inverse bound.

As $|F_{0h}(t)|\ge e^{-\sigma_r A}$, it follows that every $|P_h|\le e^{-A/(2\log r)}$ on $[cA,CA]$. Interpolation at $D$ evenly spaced points there bounds all values at $0,1,\ldots,D-1$ by this times $e^{O_{c,C}(D)}$ by factorial separation. Finite differences cost at most another $2^D$ for each binomial coefficient, contradicting maximum one. This proves the claim. It is important that $K$ used below may be much larger than $H$, while the pigeonhole step used only $K_0$.

#### Counting the remaining samples

Taylor-truncate each normalized $Q_j$ on $I$ at degree $n=\lceil4(B+8)A/\log r\rceil$ to real polynomials $T_j$, with error $\le e^{-(B+5)A}$ by Cauchy at $\sqrt r$. Consequently $\sup_I|T_0|>e^{-BA}/2$, and on common starts
$$
\left|\sum_{j=0}^K U^{-j} T_j(t)\right|\le e^{-(B+4)A}.
$$
At most $O(n)$ samples have $|T_0(t)|\le e^{-(B+1)A}$. Indeed $n+1$ of them, spaced at least $1/(CA)$ apart, allow Lagrange interpolation to all $I$ of norm $\le(O_{c,C}(A/n))^n<e^{A/2}$ for sufficiently large $r$, a contradiction. At any remaining common start the largest term has modulus at least $e^{-(B+1)A}$. Thus two nonzero terms are comparable within $2K$, and for some $i\ne j$,
$$
\big|\log|T_i(t)/T_j(t)|-(i-j)A e^{-t}\big|\le \log(2K)+1.
$$
Each such pair accounts for $O_{c,C,K}(n)$ samples. Here are all details. For a nonzero real polynomial $T$ of degree $d\le n$, the set $|T'/T|\ge\lambda=l A/4$ plus its real zeros is a union of $O(n+1)$ intervals and points (use $T'^2-\lambda^2 T^2$), of total length at most $4\pi d/\lambda$. For the length bound reflect all roots to the closed lower half-plane, retaining multiplicities, and set $F(z)=\sum_{k=1}^d 1/(z-z_k)$. Then $\Re F(x)=T'(x)/T(x)$ on the real axis away from zeros, and $\Im F\le0$ above it. The function $G=F/(1+iF/\lambda)$ is analytic on the closed upper half-plane with all real poles removable. Since $G(z)=d/z+O(z^{-2})$, integrating on an upper semicircle gives $\int_{\mathbb R}-\Im G(x)\,dx=\pi d$. Here $-\Im G\ge0$, and it is at least $|F|^2/(\lambda(1+|F|/\lambda)^2)\ge\lambda/4$ where $|F|\ge\lambda$. This proves the length bound.

The exceptional intervals for $T_i,T_j$ contain $O(n)$ samples by spacing. On their complement the derivative of the expression inside the absolute value has constant sign and magnitude at least $lA/2$ on each component, so only $O_{c,C,K}(1)$ samples occur per component. Summing proves the claimed $O_{c,C}(A/\log r)$ count.

#### Uniform growth addendum

One may in fact allow all $r_0(c,C)\le r\le (\log A)^{1/3}$, with a threshold in $A$ independent of $r$. On $|t|\le100\pi r$, $e^{100\pi r}=A^{o(1)}$ uniformly, so $|b|=A^{1+o(1)}$, the contractions have the same bounds, $|s_a-A L(t)|\ll e^{100\pi r}(\log A+r)/A$, and the claimed $\sigma_r A$ margin still holds. The Taylor coefficient errors, binomial growth, rounding of degrees and contour estimates are uniform by the displayed inequalities ($D\to\infty$ uniformly). The remaining issue is the coalescing-node estimate with $r$ growing. On a fixed bidisk about $(0,0)$ sufficiently small depending only on the band, the kernel differs from its limit by $O_{c,C}(A^{-2})$, by the displayed $O(1/A)$ correction to $v$ divided by $b$ and its analogue at zero. Evaluate divided differences by Cauchy on the boundary of this bidisk, chosen so all nodes are within half the radii. For every entry the change from replacing the kernel by its limit is $O(e^{O_{c,C}(r)}A^{-2})$. The further change replacing all $z$ nodes by zero is $O(e^{O_{c,C}(r)}r^2/A)$ by telescoping the products of reciprocal linear factors. All entries themselves are bounded by $e^{O_{c,C}(r)}$. By the permutation formula the change in determinant is $\le e^{O_{c,C}(r^2)}A^{-1}$. The explicit limiting determinant has modulus $\ge e^{-O_{c,C}(r^2\log(2r))}=A^{-o(1)}$ in this range. Consequently the original matrix has inverse norm at most $\exp(O_{c,C}(r^2\log A))$, which is $\exp(o(A/\log r))$. This suffices without any substitution into an unquantified fixed-dimensional bound.

**Corollary 131 (written, coordinator-checked).** Any $\lfloor(\log A)^{1/3}\rfloor$ distinct shifts of size at most $A^{1-\nu}$ for fixed $\nu>0$ have $O_{c,C}(A/\log\log A)$ common starts, uniformly in the choice of shifts. For every fixed $r$ large enough, restrict starts to those keeping the shifts in the band (losing at most $r$ endpoints). The union bound with shifts $0,1,\ldots,r-1$ gives a fixed relative deficit of hits in **every** compact band: all but $O(A/\log r)$ starts are missing at least one of the $r$ labels, and each miss covers at most $r$ starts. Running this on any fixed arithmetic progression with shifts $0,d,\ldots,(r-1)d$ and $r$ chosen after $d$ gives a strict deficit there as well.

**Barrier to deducing (56) from (349) alone.** For the combinatorial barrier one can avoid invoking a concentration theorem. With independent Bernoulli labels of mean $\rho$, for fixed shifts of size $r$ any two indicators of common success are independent unless their starts differ by a difference of shifts. Hence their dependency graph has maximum degree $\le r^2$ and is greedily colorable with $r^2+1$ colors; indicators within a color class are independent. If the total count exceeds its expectation by $\delta A$, some class exceeds by $\delta A/(r^2+1)$. For centered Bernoulli $Z$, $\mathbb E e^{sZ}\le\exp(2s^2)$ for $0<s<1$ by Taylor's theorem. Multiplication and Markov's inequality at small fixed $s$ depending on $\delta,c,C,r$ give $e^{-\Omega_{\delta,c,C,r}(A)}$, beating the $O(A^r)$ choices. The estimate persists at $r\le(\log A)^{1/3}$ with tolerance $1/\log\log A$, by the same calculation with $s\asymp ((r^2+1)\log\log A)^{-1}$ and union over the allowed $r$. Thus positive-density random labels satisfy the entire translate estimate with high probability. No statement about actual primes is inferred from this.

### 7.3 Arithmetic on lists of unrestricted size

All estimates on one list of distinct prime events in the window, of arbitrary cardinality depending on X, with $L_i=\log q_i$, $W_i=S_i L_i$ and $N_i=q_i^{b_i}$. We have $\log N_i=X+O(\log X)$ and $1/N_i\ll X e^{-X}$ uniformly. The elementary observation used repeatedly is that for a nonunit positive rational $Y$,
$$
|\log Y|\ge e^{-h(Y)}
$$
by $|\log u-\log v|\ge |u-v|/\max(u,v)$ on its reduced numerator and denominator.

**Proposition 132 (short products, written and coordinator-checked).**

Let $g\ge1$ divide all $b_i$ on the support in question, $d_i=b_i/g$. For any nontrivial exact relation
$$
\prod_i(N_i-1)^{m_i}(q_i^g)^{n_i}=1,
$$
the projected vector $t_i=d_i m_i+n_i$ is nonzero and $K=\sum|m_i|>0$. Indeed $K=0$ is impossible by unique factorization. If $t=0$, then $\prod D_i^{m_i}=1$, $D_i=1-1/N_i$, impossible by the square valuation matrix on the $q_i$ after multiplying rows by $L_i$: each diagonal has modulus $\log N_i$, strictly larger than the total off-diagonal mass $\le\log(N_i-1)$ in its column. Consequently
$$
e^{-h(\prod q_i^{t_i})}\le\left|\log\prod q_i^{t_i}\right|=g^{-1}\left|\sum m_i\log D_i\right|\ll KXe^{-X}/g.
$$
The height on the left is exactly the larger of the positive and negative projected log masses. If $n=0$, then $K\ge (2-O(\log X/X))g$ for a nontrivial relation: assume $K\le2g$, and the displayed inequality forces one side's mass $\ge X-O(\log X)$. The other differs by $O(Xe^{-X})$. Their sum is bounded by $K(X+O(\log X))/g$.

Independently no common exponent divisor is needed for either actual increments $z_i=\log(1+1/S_i)$ or $z_i=1/S_i$, chosen separately. Put $Y=\prod q_i^{m_i}$ for any nonzero vector, $K=\sum|m_i|$. Then uniformly
$$
e^X\sum m_i z_i=\log Y+O(K X^4e^{-X}). \tag{351}
$$
This follows by $e^X/S_i=L_i(1+O(X^3e^{-X}))$ and the elementary log series. In particular at $h(Y)\le X-\log K-5\log X$ the absolute value of the sum is at least $e^{-X-h(Y)}/2$. Every exact relation needs $\sum |m_i|L_i\ge 2X-O(\log X)$: otherwise assume this mass $\le2X$, so $K\le2X/\log2$, apply rational isolation as above and note that positive and negative masses differ by $O(K X^4e^{-X})$. These estimates apply to one row, any support size. They are much weaker in exponent than (345) when its multiple rows and size conditions apply.

**Proposition 133 (multiplicative Sidon spacing, written and coordinator-checked).**

Take distinct exponents on the list. When $\min q_i\ge X^3$, any two different unordered pairs allowing repeats satisfy
$$
\left|\log\frac{S_i S_j}{S_k S_l}\right|\gg \frac{(\log X)^2}{X^4}. \tag{352}
$$
If $b_i b_j\ne b_k b_l$ the lower bound is $\gg (\log X)^2/X^2$. Both inequalities continue to hold for $1/S_i$ or $\log(1+1/S_i)$ as the individual factors (these two may be mixed), and with threshold $\min q_i\ge X^4$ the same holds for $N_i,N_i-1$ (these can be mixed among themselves).

Indeed set $x_i=\log b_i$, $B=\max b_i\le (1+o(1))X/(3\log X)$, and let $H(y)+\log H(y)=y$. Writing $T_i=\log N_i$ and $C_i=\log S_i-T_i=O(q_i^{-1})$ gives
$$
T_i=H(X+x_i-C_i+O(X^3e^{-X})).
$$
Uniformly for $0\le x\le\log X$ with bounded perturbation, $H'(X+x)=1-O(X^{-1})$ and $H''(X+x)=H/(1+H)^3=(1+o(1))/X^2$. Therefore $\log S_i=H(X+x_i)+O(1/(X q_i)+X^3e^{-X})$ and each factor's log, with sign reversed for the reciprocal or increment family, differs from $H(X+x_i)$ by $O(X^{-4})$ in its stated range. If the exponent products differ, the linear Taylor term about $X$ in the difference of the two sums dominates, of modulus $\ge (1-o(1))/B^2$. The quadratic remainders for a pair are nonnegative and total $\le(1+o(1))(\log X)^2/X^2$, less than half that lower bound. If products agree, both pairs have the same midpoint $c$ of the two $x$ values. Their nonnegative half-spreads $s>s'$ have difference at least $1/B$ by spacing of the larger coordinates. The function $F(s)=H(X+c+s)+H(X+c-s)$ has $F'(0)=0$ and $F''\ge (2-o(1))/X^2$ between zero and $s$. Thus the separation is at least $(1-o(1))(s^2-s'^2)/X^2\ge(1-o(1))/(B^2 X^2)$ before negligible $O(X^{-4})$ errors. This proves both estimates.


**Proposition 134 (written, coordinator-checked relative to the inherited logarithm bounds).** Suppose $g$ divides every supported exponent. No nonzero integer vector gives
$$
 \prod_i(N_i-1)^{m_i}(q_i N_i-1)^{n_i} q_i^{k_i}=1,
 \qquad K=\sum_i(|m_i|+|n_i|+|k_i|),
$$
along a sequence with $K=o(g/\sqrt{X\log X})$. If $g\le X^{1-\delta}$ for fixed $0<\delta<1$, the larger range $K=o(g\sqrt{\log X/X})$ works.

**Proof.** Put $t_i=m_i+n_i$, $d_i=b_i/g$, $\beta=\prod q_i^{-(n_i+k_i)}$, $Z=\prod q_i^{d_i t_i}$. Taking out the leading powers gives $|\log\beta-g\log Z|\ll KXe^{-X}$, with both heights $O(KX/g)=o(X)$. If $t\ne0$ this form is nonzero by unique factorization since $2K<g$ eventually. In the first range (146) would give $X\ll(1+KX/g)^2\log X=o(X)$. In the second range, if the logs are dependent, both rationals are integer powers of the rational generated by the primitive valuation vector of $Z$. Its height is at most $h(Z)$, so a nonzero form has modulus at least $\exp(-o(X))$, impossible. Otherwise $g\log Z=X\sum t_i+O(K\log X)$ and $K\log X=o(X)$ force $\sum t_i=0$. Both log moduli are $O(K\log X)$. Apply (298) to these two independent rational logarithms and the one form, with $E=X^{\delta/2}$, both $U_i=C KX/g$ for a sufficiently large constant, and $V=O(\log X)$. These cover the heights and $E$ times the log moduli since $X/g\ge X^\delta$. The parameter $b$ of (298) is bounded in terms of $\delta$. Thus $X\ll_\delta (KX/g)^2/\log X=o(X)$. Only two logs were used regardless of list size.

Hence $t=0$ and rational isolation forces $\beta=1$, giving $k_i=-n_i$. The remaining relation uses $(q_iN_i-1)/(q_i(N_i-1))=1+1/S_i$ with coefficients $n_i$. Their total absolute log mass is $O(KX/g)=o(X)$, impossible by Proposition 132 unless all vanish. $\square$

### 7.4 Verification and handoff

**Run.** One direct Codex round with three parallel contributors and one coordinator, same inherited model and reasoning settings. The initial allocation was about 12 minutes per direction with an additional review allowance. No per-member call cap or credit meter was visible. The user requested checkpoint delivery during synthesis. This was not an Open Math OS swarm. Local records are outside the four-file handoff.

**Review log.** The mass contributor supplied centered recurrence, the divisible refinement and the lower-limit barrier. The coordinator checked the packing and weighted reversal, and extended packing to translated intervals in (346). The translated extension has had one reading. The rounding contributor supplied the analytic proof. The arithmetic contributor independently checked it, including coalescing nodes and growing dimension. The coordinator checked the inverse equation, both truncations, determinant normalization and logarithmic derivative estimate. The arithmetic contributor supplied the product and spacing arguments. The coordinator checked the isolation bounds, convexity and the budgets in (146) and (298) as stated in §3.2. The external originals and historical transfer were not re-audited. No numerical experiment, Lean build or external peer review is claimed. No inherited mathematical section required correction. The preliminary fixed-shift proof is superseded by Theorem 130.

**Burden and next allocation.**

1. For WSC the former comparable route needed (296) and exclusion of (305). The new alternative needs finite local counts, sublinearity and exclusion of the joint returns (347). First test the two opposite intervals in §7.1 with the same root. In parallel, (305) still needs an actual prime bound. No mass-only estimate excludes a single anchor with negligible satellite mass.
2. For (56) a fixed fractional deficit was previously available in selected bands. Now every compact band has a deficit, and an unbounded number of common small translates has zero relative frequency by truncation to arbitrarily large fixed $r$. The missing step is controlling rows where different shifts fail at different starts. Eliminating $p$ missing entries by minors of size $\exp(O(A))$ per entry can cost $\exp(O(pA))$, beyond the current integer-isolation margin. Reopen this approach with a uniform elimination bound or a prime-specific restriction on the missing patterns.
3. Propositions 132–134 permit moving supports without passing a fixed-dimensional estimate to a growing list. They do not force a short product relation or control tall coefficients. A next arithmetic test is to force such a relation on the divisible returns in Proposition 129, tracking $g$ against $X$. Do not assume a rate from eventual divisibility. Further work should prioritize these supply questions over sharpening the spacing constant.

**Files and hashes.** The incoming primary file was backed up at `.scratch/alpha1-separation-CP84.md`. SHA-256 values below are for provenance. Only the four top-level handoff files belong in the ZIP. The outgoing primary digest is recorded separately to avoid self-reference.

| File | SHA-256 |
|---|---|
| `.scratch/alpha1-separation-CP84.md` | `f008825c53ec162ce8954b3884e630366952f1d1199d0a0e6351dafc27323a77` |
| `open-math-research-protocol.md` | `c28d46e4f76448ec02474b9a73dede4c1cb74682fe603285986485436908d611` |
| `paper1_5_alpha1.tex` | `e04fbf7f42b2d525933d24b890f57642d1e36d25302cb3f4ed59771114dff6b4` |
| `.scratch/mass/proof.md` | `96b4c7b03a72ba70f366267731835950c02c3a3fb688a8c1a88b4f95859e4c08` |
| `.scratch/mass/divisors.md` | `731d459cd7e304dd17ca7e3a5f914506bad6a09ad5f376ef144c3bd25b5a53a3` |
| `.scratch/mass/barrier.md` | `54b3b9b862de7bc9f79e9d46d17c1f7940b14c78a7d0b18a7b00fa00ceda051e` |
| `.scratch/rounding/R2.md` | `94915eca03f476526944d64dd2b4feba7d523630afd067c2caa538120b35c784` |
| `.scratch/arithmetic/A-C.md` | `0f2fe4765341f3c8e825083d382dc630e5e6e06287534e17605da9bf32e7c158` |
| `.scratch/arithmetic/member.md` | `5fb62e10d2d1a93afc8905c01fbf478b719f1038d07729ab76de2824ff1987f6` |

---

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


**Corollary 136 (written, coordinator-checked, duality and individual cells).** For prescribed $|c_f|\le1$ and tags $u_f\ge w_f$ define
$$
 \mu_e(B)=\frac{1}{Rw_e}\sum_{f:\,u_f\le w_e,\ z_{ef}\in B}w_fc_f .
$$
For any one of the vanishing bounds above, $\mathbb E_e\sup_{g_e}|\int g_e\,d\mu_e|=o(1)$ over that profile class. Choose near maximizers and phases independently at the senders, transpose the sum, and apply Cauchy–Schwarz to $B_f$. Thus outgoing frequencies can be optimized at each sender, whereas the incoming frequency assignment precedes the root choice. For example $\alpha=1$ allows $\log^+\beta=o(1/\Delta_R)$.

Partition $[-TR,TR]$ into whole cells $C_{ej}=a_e+\ell[j,j+1)$, with arbitrary translations per sender and discarded end fragments. Put $\mu_{ej}(I)=\mu_e(a_e+\ell(j+I))$, $\mu_{ej}=\mu_e(C_{ej})$. For $\ell=o(R)$, $\ell\ge1$, or also for $\ell<1$ if $Q_R(B/\ell)=o(1)$ for every fixed $B\ge2$,
$$
 \mathbb E_e\left[\sum_j\sup_{I\subset[0,1)}
 |\mu_{ej}(I)-|I|\mu_{ej}|+\sum_j|\mu_{e,j+1}-\mu_{ej}|\right]=o(1). \tag{355}
$$
Here $I$ ranges over intervals and both cells of each adjacent pair must be present. With $\ell=1,a_e=0$ the cell index is exactly $\lfloor W_f/\log p_e\rfloor-S_e$.

Indeed test on each cell by an arbitrary unit phase times the centered interval indicator in cell coordinates. For the second sum test by a sum of arbitrary phases times differences of adjacent indicators. These functions have integrals $O(\ell)$ over every interval by centering or telescoping. Convolution with the uniform probability on $[-\tau\ell,\tau\ell]$ gives admissible profiles on support enlarged to $T+1$ (still within the slack in $C_T$) and Lipschitz constant $O(1/(\tau\ell))$. Discard recipients with $w_f>w_e/B$ if $\ell\ge1$, or $w_f>\ell w_e/B$ otherwise, at mean cost $o_B(1)$ by $Q_R$. The remaining mass affected by smoothing is $O_T(\tau+1/B)$ by packing on $O_T(1+R/\ell)$ strips of width $2\tau\ell w_e$. Pass to the limits before $B\to\infty$ and $\tau\downarrow0$. This proves (355).

**Nonlinear version.** For fixed degree $d$ one may replace the phase in (354) by $P_e(z/R)$ with the largest absolute nonconstant coefficient between $V$ and $V'$, $V\to\infty$, for an $o(1)$ conclusion in incoming $L^1$ and outgoing dual mean, provided $Q_R(K)=o(1)$ at every fixed multiple $K\ge2$ of $\max(1,V'/R,V'/V)$. Normalize by the coefficient maximum and smoothly cut out derivative modulus $\le\tau$, retaining modulus $\ge2\tau$. Removed sets have $O_d(1)$ components and length $o_{\tau\downarrow0}(1)$ uniformly on $[-T,T]$ by compactness, since a limiting normalized derivative has only finitely many zeros. Their outgoing cost is $o_\tau(1)+O_d(1/R)$ by packing, also bounding the incoming $L^1$ loss by reversal. On retained supports take $\alpha=\tau V/R$, $\beta=C_{T,d}V'/R$. On separated pairs the difference derivative in $x$ has modulus at least $\alpha/(2w_h)$ and is monotone on a bounded number of pieces. On each, the reciprocal has variation $O(w_h/\alpha)$, giving the same integration by parts bound, also for the individual kernel averages. The envelope constants can depend on fixed $\tau$. Send $\tau\downarrow0$ last. Thus nontrivial fixed Fourier modes of $(z,z^2/R,\ldots,z^d/R^{d-1})$ vanish under the usual hypotheses, and those of $(z,\ldots,z^d)$ vanish with the additional $Q_R$ condition at multiples of $R^{d-1}$.

### 8.2 Incoming rank and the extremal density

Fix a nonnegative Lipschitz probability density $g$ on $[-1,1]$ vanishing at the endpoints. Here $G_e(x)=g((x-x_e)/(Rw_e))/R$. Order the list by decreasing weight, with $i<j$ meaning earlier. Define
$$
 F_R=\sum_eG_e,\quad H_e=\sum_{i<e}G_i,\quad
 h_e=H_e(x_e),\qquad d_e=\frac1{w_e}\sum_{f>e}w_fG_e(x_f). \tag{356}
$$
Only in §§8.2–8.4, $d_e$ denotes outgoing density and $h_e$ incoming rank, distinct from the contact coordinates. In angular assertions the kernel $g$ is replaced by another fixed test $k$ at the same normalization. The incoming count uses the sender's scale throughout. By (353) and duality, in root $L^1$ each new total equals the corresponding $h_e$ or $d_e$ times $\int k$, up to $o(1)$. This holds with any fixed assignment of bounded endpoint marks on the opposite end and, on incoming sums, uniformly over weight prefixes. In these versions compare to the $g$ sum with the very same marks and truncation. First use $k-(\int k)g$ for Lipschitz $k$. Intervals follow by upper and lower smooth approximations with arbitrarily small integral difference, using absolute marks, $\mathbb E h=\mathbb E d=O(1)$ by packing, and then a finite mesh for uniformity on bounded intervals. Diagonal terms cost $O(1/R)$.

**Lemma 137 (written, coordinator-checked).** Suppose $\mathsf F$ holds. By Theorem 128 there are higher-only witnesses with $w_{\max}=o(m)$. Let $\lambda$ be the supremum of limiting mass/span among higher-only witnesses. It is finite and positive by packing. A diagonal realizes it. Call any such realizing sequence extremal. For every fixed interval $J$,
$$
 \sup_e\frac{1}{Rw_e}\sum_{w_f\le w_e,\ z_{ef}/R\in J}w_f
 \le\lambda |J|+o(1),\qquad d_e\le\lambda+o(1). \tag{357}
$$
Indeed, a fixed excess along increasing radii at arbitrarily high lists gives sublists of diverging size and higher limiting density. Upper step sums give the second assertion. More generally, mass in an interval of length $s$ for lists with $w_{\max}\le s/B$ is at most $(\lambda+o(1))s$ as height then $B$ tend to infinity, by the same diagonal argument.

For bounded $T$ and $|x-x_e|\le TRw_e$,
$$
 |H_e(x)-h_e|\ll_T (1+D(C_T R))/R=o(1)
$$
by Lipschitz variation and a geometric sum over heavier bands. At any $x$ the successive intervals $[H_e(x),H_e(x)+G_e(x)]$ tile $[0,F_R(x)]$ up to endpoints. On each positive-length piece $t=h_e+o(1)$ uniformly. The area measure $dx\,dt/m$ on this region projects onto the root law by the tile label. On extremal lists the horizontal support has length at most $m/\lambda+o(m)$ for each fixed $R$. Hence
$$
 \mathbb P(h\in I)\le |I|/\lambda+o(1),\qquad
 \mathbb E[1_{h\in I}d]=\int_I\mathbb P(h>t)\,dt+o(1) \tag{358}
$$
for bounded intervals $I\subset[0,\infty)$. For the identity transpose the outgoing sum to $f$ and use the tiling up to $h_f$ at $x_f$. Endpoint errors cost at most twice the uniform vertical displacement per endpoint. In fact for the angular interval $J$ the normalized incoming count at $f$ of earlier $e$ with $h_e\in I$ is
$$
 |J|\,|I\cap[0,h_f]|+o_{L^1}(1)
$$
by (353). A weight interval of senders further restricts $[0,h_f]$ to the corresponding contiguous subinterval of the tiling. This proves the prefix assertion with the correct endpoints.

Uniform integrability needed below follows already from $\int F_R^2=2\sum w_e h_e+o(m)=O(m)$ by the area comparison and packing. In fact $\mathbb E h^2=O(1)$ by transposing the expansion of $h_f^2$ into pairs $i\le j<f$: recipients for each pair cost $O(Rw_j)$ mass and for $i$ fixed the $j$ in range cost $O(Rw_i)$ mass. The same proof bounds the second moment of any fixed bounded angular count divided by $R$.

A useful tradeoff follows. For $0\le a<b<\lambda$ and $0<\eta<\lambda-b$,
$$
 \mathbb P(a<h<b,\ d\ge\lambda-b-\eta)
 \ \ge\ (b-a)\eta/\lambda^2-o(1). \tag{359}
$$
Indeed the integral in (358) is at least $(b-a)(1-b/\lambda)-o(1)$. Subtract $(\lambda-b-\eta)\mathbb P(a<h<b)$ and use (357). No identity $h+d=\lambda$ is asserted. $\square$


### 8.3 Transmission of arbitrary earlier local patterns

A fixed local test at $e$ is any bounded real function of the rooted list
$$
 \{i:\ K_0^{-1}\le w_i/w_e\le K_0,\quad |x_i-x_e|\le r_0w_e\},
$$
including exact prime and exponent data, for fixed finite $K_0,r_0$. Labels that are fixed functions of the events may be used. Local tests with several fixed nested steps are included by increasing the two constants. An independence test must recompute its graph at its own center. A list-dependent external coloring cannot silently be treated as intrinsic.

**Theorem 138 (written, coordinator-checked, conditional on failure).** For any prescribed countable family of such tests there is one extremal sequence on which their root means converge, say to $p_A$ for test $A$. For every fixed Lipschitz angular kernel $k$ of compact support the two quantities
$$
 \begin{split}
 &\mathbb E_f\sup_{u\ge w_f}\left|
 \frac1R\sum_{w_e\ge u}(A(e)-p_A)k(z_{ef}/R)\right|,\\
 &\mathbb E_e\sup_{0<v\le w_e}\left|
 \frac1{Rw_e}\sum_{w_f\le v}w_f(A(f)-p_A)k(z_{ef}/R)\right|
 \end{split} \tag{360}
$$
tend to zero for every test in the family. Bounded angular intervals are allowed as in §8.2. In particular the *same* pattern law occurs on both sides. For incoming prefixes the corresponding unmarked angular totals are equidistributed. For outgoing prefixes (360) compares to each prefix's own angular total.

**Proof, selection.** Normalize all tests to modulus at most one. Form the compact set of vectors of limiting test means on extremal sequences, using diagonal subsequences for closedness. Take its closed convex hull in the countable product of compact intervals. Maximize coordinates successively on the previous maximizing face. Nested compactness gives a single vector $p$ which is extreme. It belongs to the original set: for the first coordinate its maximizing face is the closed convex hull of original maximizers, since a fixed deficit has vanishing weight in any convex combinations approaching the maximum, and near maximizers approach the compact maximizing subset. Repeat for finitely many coordinates, then use compactness. Fix a realizing sequence.

Here and below an iterated $o(1)$ for a bounded quantity is uniform over all sufficiently high indices at each sufficiently large fixed radius. Call $b_e\in[0,1]$ slow if for every fixed $K_0,r_0$,
$$
 \mathbb E_e\sum_{i\text{ in the fixed rooted list}} |b_e-b_i|=o(1).
$$
Then
$$
 \mathbb E[b(A-p_A)]=o(1). \tag{361}
$$
To prove it, cut by a uniform threshold on $[0,1]$ into two colors according as $b_e$ exceeds the threshold or not. For a fixed auxiliary $r$ form the union of intervals $[x_e-rw_e,x_e+rw_e]$ in each color. Expected length of overlap is at most
$$
 2r\sum_{\substack{w_i\le w_e\\ |x_i-x_e|\le2rw_e}} w_i|b_i-b_e|=o_r(m)
$$
where here the error vanishes at fixed $r$ as height and then $R$ tend to infinity. Indeed bounded ratios use slowness and ratios $>K_0$ cost $O_r((M(2r)+1)m/K_0)$ before $K_0\to\infty$.

Split each union into connected components of lengths $s$. Total expected length is at most $m/\lambda+o_r(m)$ by the span and overlap bounds. Each component list has $w_{\max}\le s/(2r)$, hence mass $\le(\lambda+o(1))s$ by (357) as $r\to\infty$ last. Since masses add to $m$, lists with density bounded below $\lambda$ by any fixed amount carry vanishing expected mass. All remaining component lists with density tending to $\lambda$ approach the original compact set of test vectors: cardinality diverges, span is at most $s$, and any excess density over span contradicts maximality. For each fixed local test, restrict to $r>r_0$. A root sees the same list for this test unless its neighborhood crosses a color, which costs vanishing expected root mass by slowness.

Thus if (361) fails, pass to a diagonal with $r$ tending to infinity slowly, enforcing the fixed tests and estimates in order. Take the expected mass-weighted vectors of components in each color, normalized by that color's expected mass. Any limit for a color of positive limiting fraction belongs to the closed convex hull just constructed, by the preceding concentration (equivalently, test finite linear combinations of coordinates). Their mixture is $p$. Extremality forces each such limit to be $p$. Colors of vanishing fraction contribute zero. Averaging the threshold proves (361). By clipping and scaling, (361) also applies to slow real or complex quantities bounded in root $L^2$, since the clipped tails cost $O(1/B)$ in $L^1$ at level $B$.

**Proof, reversal.** The number of neighbors and reverse neighbors in a fixed bounded-ratio packet is bounded by a constant depending on $K_0,r_0$, by finite $M$ and recentering at the heaviest. Replacing a root by any of these neighbors therefore costs only a bounded factor in root-averaged errors. We need two small-band estimates.

1. At any recipient a fixed-factor band of senders above its weight costs $O_{K_0}(\Delta_R)$ in normalized count on a fixed angular range, by the dyadic bound.
2. At any sender a fixed-factor band of recipients below its weight costs $o(1)$ in normalized mass **uniformly in band location**. Discard $w_f<w_e/H_R$ with $H_R$ so large at fixed $R$ that $(M(TR)+1)/(R H_R)=o(1)$. For the finitely many remaining dyadic bands $(2^{-j-1},2^{-j}]w_e$ recenter to obtain a bound $2^{-j}(1+D(C_T 2^j R))/R$ each. Its supremum tends to zero by sublinearity. Only boundedly many bands meet a given fixed-factor interval.

Dualize the second absolute supremum of (360) by choosing thresholds $v_e\le w_e$ and signs $\sigma_e$ at each sender. Its transpose multiplying $A(f)-p_A$ is
$$
 b_f=R^{-1}\sum_{e:\,v_e\ge w_f}\sigma_e k(z_{ef}/R).
$$
This has bounded second moment by Lemma 137. Moving $f$ within a fixed packet changes common terms by $o(1)$ by Lipschitz variation summed over heavier bands. Eligibility can change only when $v_e$ is within a factor $K_0$ of $w_f$. Charge each changed term at the endpoint where eligible, enlarging the fixed angular support if necessary. After reversal its mean cost is $o(1)$ by estimate 2 and bounded packet degrees. Thus $b$ is slow.

For the first supremum the transpose with tags $u_f\ge w_f$ is
$$
 b_e=(Rw_e)^{-1}\sum_{f:\,u_f\le w_e}w_f\sigma_f k(z_{ef}/R).
$$
It is bounded by packing. Moving the sender within a fixed packet changes eligibility at mean cost $o(1)$ by estimate 1 after reversal. With the original eligible set kept, a center shift costs $O_{r_0,K_0}(1/R)$ by packing. A weight change by a factor $a\in[1/K_0,K_0]$ replaces $k(t)$ by $a^{-1}k(t/a)$. The difference has mean zero. Apply the dual of (353) with tags $u_f$ and marks $\sigma_f$, uniformly in the chosen dilations since the profile bounds are common. Hence this $b$ too is slow. Applying (361) twice proves (360). Supremum over bounded angular intervals follows by a finite mesh, controlling the omitted strips by the full absolute counts and §8.2. $\square$

**Scope of the selection.** At any fixed bounded ratio and radius the extremal list agrees with the full higher-prime neighborhood at all but $o(m)$ root weight. For clarity put $T=\min W$, $s=\operatorname{diam} W\le Cm$ and localize directly. In $[T,T+s]$ there are $O(\log(T+s))$ possible exponents, and at most $1+(T+s)^{1/2}O(1)$ bases per higher exponent, giving $s=O(\sqrt{T+s}\log^2(T+s))$. Thus $s=o(T)$. Each exponent contributes $O(1+s/\sqrt T)$ bases since successive weights differ by at least $T/q\gg\sqrt T$ there. Absorb the resulting $O(s\log^2 T/\sqrt T)$ in $s\le Cm$ to obtain $s=O(\log^2 T)$, sufficient here. The enlarged window by $O_{K_0,r_0}(w_{\max})$ still has distinct bases. Adding missing neighbors costs $o(m)$ mass by maximality, and bounded reverse degrees give the assertion. This does not justify adding unrestricted heavier senders. For fixed $R$ one may truncate to ratio $H$ before taking high lists: either direction loses $O_T((M(TR)+1)/(RH))$ in mean by packing the bottom tail by count and reversing. Thus all fixed bounded continuous functions of finitely many such totals can be included by countably many local approximations.


### 8.4 The short-ratio alternative and an exponential law

**Theorem 139 (written, coordinator-checked, conditional).** In the diffuse setting of §8.1 suppose $\mathsf F$ holds. Then either

1. for some $c>0$ at arbitrarily large fixed $R$ there are arbitrarily high higher centers with lighter higher neighbors of total mass at least $cRw_e$ in $|z_{ef}|\le R$ and $w_e/R\le w_f\le w_e$, or
2. the first configuration is absent and on **every** extremal sequence
$$
 \mathbb P(h>t)\longrightarrow \exp(-t/\lambda)\quad(t\ge0),\qquad
 \mathbb E|d-\lambda|\longrightarrow0. \tag{362}
$$
In the second case, for every fixed $T$, partition $[-TR,TR]$ into whole cells $C_j$ of length $1/R$ in $z$ coordinates, with arbitrary translations per sender. With $u_f=w_f,c_f=1$ in Corollary 136,
$$
 \mathbb E_e\sum_j|\mu_e(C_j)-\lambda/R^2|=o(1). \tag{363}
$$
In fact **every fixed power** $R^{-a}$, $a>0$, works as cell length, with $\lambda/R^{1+a}$ on the right inside the absolute value. Thus almost every sender has mass in almost every one of order $R^{1+a}$ consecutive cells, in the sense of a vanishing fraction of exceptions in root probability. The full unscaled polynomial phase conclusion of §8.1 holds in every fixed degree. Either the first configuration or even a positive outgoing lower bound over one fixed angular interval in the second gives $\mathsf F$ by a height diagonal. The first configuration has between $cR$ and $O(R^2)$ neighbors by packing. It need not be comparable in the sense of (294).

**Proof.** In the absence of 1, $Q_R(BR)\to0$ for every fixed $B\ge2$ and every fixed support constant. Otherwise one sender suffices, increasing the tested radius to $\max(B,C_T)R$ and adjusting $c$.

There is a useful amplification. At any fixed support size, apply the maximal band estimate for $A_f^1$ in the proof of (354) with $K=R$ and a sufficiently enlarged support constant. The maximal normalized incoming count in any band $[v,Rv]$ above $w_f$ tends to zero in root $L^2$. Split $[w_f,R^a w_f]$ into at most $\lceil a\rceil$ such bands and reverse the sum. This proves $Q_R(R^a)=o(1)$ for **every** fixed $a>0$, even though only the first power was tested. It gives the polynomial phase assertion immediately.

Fix an arbitrary subsequential root limit of $h$ in the stated limit order, with survival function $S(t)$. Tightness and a bounded density $\rho(t)\le1/\lambda$ follow from Lemma 137. Equivalently one can take diagonals with the fixed estimates below for each integer auxiliary radius and each required fixed ratio, since their height thresholds come after $R$. By (358) and (357),
$$
 S(t)\le\lambda\rho(t)\quad\text{a.e.}
$$

To reverse this inequality consider the ordinary line length of $\{F_R>t+2\epsilon\}$ for fixed $\epsilon>0$. At an auxiliary fixed radius $r$ color the intervals $[x_f-rw_f,x_f+rw_f]$ by $h_f\ge t$ or $h_f<t$. The union in the first color has length $m(S(t)/\lambda+o(1))$ and the uncovered part of the list span has length $o(m)$, where $r\to\infty$ **last**. Indeed the colors are slow for fixed packets: $h$ varies by $o(1)$ there by the estimate for $H$ and the bounded number of intervening dyadic bands, and threshold ties cost $o(1)$ by (358). The overlap of the two unions is negligible by the same bounded-ratio and $M(2r)$ argument as in (361). Each union needs length at least its mass divided by $\lambda+o(1)$ by the component bound. Their combined length is at most the extremal span plus negligible errors, proving the assertions without any extreme vector selection.

On a low-color interval containing $x$ the contribution to $F_R(x)$ from senders heavier than $f$ is $h_f+o(1)$ by the variation estimate. For fixed $B\ge2$ the contribution from $w_f/(BR)\le w_e\le w_f$ has square bounded pointwise by
$$
 \sum_{1/(BR)\le w_i/w_j\le BR} G_i(x)G_j(x).
$$
Its integral is $O(mQ_R(BR))$ by overlap and the pair bound from §8.1. This estimate holds even if the covering $f$ varies with $x$. Finally any contributing $e$ below $w_f/(BR)$ has $|x_e-x_f|\le(r+1)w_f$. The union of their supports over all $f$ has length at most $2(M(r+1)+1)m/B$ by the count bound. Send $B\to\infty$ after the radius limit at fixed $r$, then $r\to\infty$. The support outside the list span costs $o(m)$. Consequently
$$
 \limsup |\{F_R>t+2\epsilon\}|/m\le S(t)/\lambda .
$$
By the area comparison in Lemma 137, for $0<a<b$ the limiting integral of $|\{F_R>y\}|/m$ over $[a,b]$ is $\int_a^b\rho(y)\,dy$. Bound it by $(b-a)S(a-2\epsilon)/\lambda$ for $0<2\epsilon<a$. Continuity and differentiation give $\rho\le S/\lambda$ a.e. Hence $S'=-S/\lambda$, $S(0)=1$. All subsequential limits agree. Bounded second moments give $\mathbb E d=\mathbb E h\to\lambda$, and (357) gives the $L^1$ conclusion.

For (363) discard recipients of ratio $w_e/w_f<BR$ at mean cost $o(1)$. Each remaining cell has mass at most $(\lambda+o(1))/R^2$ by the interval bound after (357), since its physical length is $w_e/R$ and its largest retained weight at most $w_e/(BR)$. Here $B\to\infty$ last. End fragments obey the same upper bound by enlargement. By angular convergence and (362) the total over $[-TR,TR]$ tends in root $L^1$ to $2T\lambda$. The sum of positive excesses tends to zero by the cell bounds, hence so does the sum of deficits. For the finer meshes repeat with threshold $BR^a$, using the amplification at power $a+1$. $\square$

**Corollary 140 (written, coordinator-checked, recurrence and proof burden).** Take any prescribed radii tending to infinity. In the general diffuse case, from any positive-probability fixed local restriction in Theorem 138 one can continue at every sufficiently large radius to an incoming value in a prescribed open subinterval of $(0,\lambda)$ about $t$ and outgoing value at least $\lambda-t-\epsilon$, for any $\epsilon>0$. In case 2 of Theorem 139 one may prescribe **any** $t>0$, with outgoing value within $\epsilon$ of $\lambda$. In both cases each of finitely many prescribed earlier tests can simultaneously be required to have its limiting proportions (360) to any fixed positive accuracy, together with the angular and cell conclusions (353), (355), and in case 2 also (363). The assertion for (353) uses a fixed finite collection of sender assignments, with errors tending to zero in the specified limit. Thus a single sequence of roots can realize a prescribed succession of such tests at every member of a sufficiently thinned subsequence. There is no claim of success at all original radii.

Indeed use a bounded Lipschitz cutoff in $(h,d)$ supported on the desired open ranges and equal to one on a slightly smaller range of positive lower probability, by (359) or (362). Both coordinates are slow by the proof of (360) with constant marks and ordinary thresholds. Apply (361) to the earlier restriction to obtain a positive lower bound for the joint probability. All stipulated mean errors can be made smaller than any fixed fraction of this probability. This proves extension, including any finite set of earlier positive-probability restrictions tested separately. For iteration use a countable family closed in advance under finite rooted tests with rational bounds at the designated radii. Include only intrinsic assignments in conditions to be reused. Use bounded Lipschitz success scores supported strictly inside the desired tolerances. Include local approximations to these scores and their finite products in the selection, with all integral ratio cutoffs. Rational parameters and uniform approximation suffice. At each fixed earlier stage the full-list scores have converging means and inherit (361) by root $L^1$ approximation as the ratio cutoff tends to infinity, by the tail estimate after (361). For (355) and supremum errors this uses the triangle inequality, since removing mass changes the error by at most a constant times that mass. Thus a product of earlier full-list scores of positive limiting mean has positive limiting mean also after multiplication by a suitable next score at a sufficiently late radius. At that step one can also multiply by a score for a sufficiently large finite ratio cutoff, losing arbitrarily little mean by the same estimate, choosing nested tolerances with slack. This avoids conditioning a fixed tail error on arbitrarily rare future successes. The finite packets can be required to agree with the actual higher-prime neighborhoods by the completion observation. A height diagonal realizes every fixed stage eventually, without adding unrestricted heavier events from outside the lists. The errors need not be uniform in a growing list of tests.

In particular one can seek a contradiction by excluding **one split of the density with one earlier pattern of positive frequency** in the respective alternatives. The same probabilities apply to congruences of $(q,b,S)$ and to nested finite neighborhoods, with frequencies given by the selected law. No particular congruence is assumed to have positive frequency. The earlier criterion (347) did not require these proportions, the individual-cell law or continuation from arbitrary positive-probability restrictions.


**Sharpening the short test.** Given *any* fixed $\delta>0$ the two alternatives of Theorem 139 exhaust failure under finite $M$ alone if in 1 we replace $R$ as weight ratio by $R^\delta$, allowing a new positive constant. Indeed for $\delta<1$ split the original range $[1/R,1]$ into $\lceil1/\delta\rceil$ bands of multiplicative width at most $R^\delta$. One carries a fixed fraction of the mass. Recenter at its heaviest $g$ and round $2Rw_e/w_g$ up to a dyadic $t\le4R^2$. The new mass is $\gg_\delta ct w_g$ within radius $t$, and all ratios are at most $t^\delta$. There are finitely many possible dyadics at each fixed $R$, so one recurs arbitrarily high. The converse implication needed here is simply that absence of the shortened test implies absence of 1. For $\delta\ge1$ this is immediate. Positive $\limsup D(t)/t$ itself gives the shortened test by comparability, so its absence supplies $D(t)=o(t)$. A short list now has cardinality between $c_\delta t$ and $O(t^{1+\delta})$. No uniform lower constant as $\delta\downarrow0$ is claimed.

**Barrier to interchanging the prefix quantifiers (written, coordinator-checked).** The following abstract example explains the qualification in (360). Start with a unit mass at $1/2$. At step $j$ on $[0,1]$ use alternating equal slots of types A and B of length $s$, with $1/s$ even. In each slot insert disjoint scaled copies of the previous array, scaling both weights and lengths, covering at least $(1-2^{-j-3})s$ by copy intervals with guards at both ends of at least $j$ copy lengths. In A use common scale $\alpha_j s$, possible by taking $\alpha_j$ sufficiently small. Choose $R_j\to\infty$ with $R_j\alpha_j\min w_{\rm prev}\ge100j$, then choose $s$ so $R_j\alpha_j s\le1/(100j)$. In each B slot use a common scale sufficiently small that all its weights are less than one fourth the least A weight and, successively from left to right, less than one fourth the minimum in the preceding B slot. These choices permit the required guards and coverage by fitting as many copies as possible.

Mass stays between $1/2$ and $1$ by the product of coverage fractions. For fixed $R$ take $j>R$. In every later copy of array $j$ a point's $Rw_e$ neighborhood stays in its own slot and meets at most $2R+3$ copies of array $j-1$, giving finite local counts. In array $j$ the total weight in any $[u/2,u]$ is at most $2^{-j}$ by induction, since only the A slots or one B slot contribute, with total copy lengths at most $1/2$. In later arrays cover points of this band in length $2tu$ by their disjoint copies of array $j$. Each contributing copy has length $\le u/\min w_j$, so the count is $\le 2^{1-j}(2t+2/\min w_j)$. Send $t\to\infty$ then $j\to\infty$ to obtain sublinear comparable counts.

For an A point away from the array endpoints by $R_jw_e$, each side reaches at least $100j$ slot lengths. Choose a sender-specific recipient cutoff below the A weights separating the B slots to left and right. Among recipients below this cutoff the left mass is zero and right mass at least $R_j w_e/8$ for large $j$. Endpoint exceptions cost $O(1/j)$ mass since the outer strips meet only slots of that total length. Such A points retain uniformly positive mass in every later array by coverage. Thus unrestricted angular cancellation for these outgoing prefixes fails. This concerns real marked arrays only.

### 8.5 A simultaneous comparable test

**Proposition 141 (written, coordinator-checked).** Suppose $M$ is finite and $\limsup D(t)/t>0$. Use lists with all higher weights in $(u/2,u]$ for some reference $u$ per list. For any countable collection of bounded local tests as in §8.3 (now also allowing the reference $u$), there are such lists, roots $e$, a density $\lambda_c>0$ and means $p_A$ so that for any fixed bounded interval $J$ of positive length,
$$
 \frac1{tu}\sum_{x_i-x_e\in tuJ} w_i A(i)
     =\lambda_c |J| p_A+o(1),\qquad A=1\ \text{included}. \tag{364}
$$
This holds **simultaneously for all sufficiently large $t$ up to a cutoff tending to infinity**. Precisely, for each fixed test, interval and tolerance there is a fixed lower endpoint beyond which the error is within tolerance up to the moving cutoff on all sufficiently late lists. Conversely (364) for $1$ alone implies failure. Unlike the diffuse statement there is no thinning of the radii within the growing range.

**Proof.** The premise gives positive limiting mass/span on comparable lists of diverging size by diagonal extraction. Let $\lambda_c$ be the maximal limiting density on that class. Repeat the compact extreme-vector selection of §8.3 with $\lambda_c$, keeping $u$ on sublists. On an extremal sequence of span $s$, $s/u\to\infty$ and all intervals of length $L\ge Bu$ have mass at most $(\lambda_c+o(1))L$ as height and then $B$ tend to infinity. This follows by sublist extraction as for (357).

Take the moving cutoff $\sqrt{s/u}$. For one fixed test, $J$ and tolerance, the mass fraction of roots failing at some $t$ between $B$ and this cutoff tends to zero as height then $B$ tend to infinity. Otherwise choose a diagonal with $B\to\infty$. Discard roots within $O_J(\sqrt{su})$ of the ends at negligible cost by packing. From each bad root choose a failing interval. Greedily select disjoint such intervals in decreasing length. Their total length is $\gg s$, since each discarded root lies within $O_J(1)$ selected lengths of its selecting interval and packing bounds the mass there. Partition the span into selected intervals and gaps. Endpoint conventions cost $O(u)$ per piece. Gaps shorter than $\sqrt B u$ cost $o(s)$ in total length and mass by packing and the $O_J(s/(Bu))$ bound on the number of pieces. In the remaining pieces the uniform density upper bound and total extremality force density $\lambda_c+o(1)$ outside pieces of negligible total length, by summing deficits. Fixed local tests change only within $O_A(u)$ of the cuts, also negligible. Thus the original extreme vector is the limiting mass-weighted mixture of asymptotically extremal piece vectors. On a positive fraction of the mass the chosen test mean differs from $p_A$ by a fixed amount with the same sign, by the selected failures and density convergence (for $A=1$ the density convergence alone contradicts failure). Separating this fraction from the rest contradicts extremality exactly as in (361). This proves the claimed maximal estimate.

Use summable exceptional fractions for countably many tests, rational intervals and tolerances and a slow diagonal to obtain one root sequence. Arbitrary intervals follow by approximation using packing. Taking $t$ tending to infinity on this sequence proves the converse. $\square$


### 8.6 Varying missing translates at one height

**Theorem 142 (written, coordinator-checked relative to the analytic estimates of §7.2).** Use $A=\sqrt X$, $0<c<C$ and the exact inverses $y_b=y_b(e^X)$ from §3.3. Fix $k\ge0$ integral and $H>0$. There exist $L>0$ and $r_0$ depending only on these parameters and the band such that for $r_0\le r\le(\log A)^{1/3}$, any $r$ distinct integral shifts $|h|\le e^{-1000r}A$ have only $O_{c,C,k,H}(A/\log r)$ integral starts $a\in[cA,CA]$ satisfying
$$
 \left\|y_{a+h}-\sum_{j=1}^k m_{hj}\theta_j\right\|\le e^{-LA}
 \quad\text{for all }h,\qquad
 m_{hj}\in\mathbb Z,\quad |m_{hj}|\le e^{HA}. \tag{365}
$$
The real generators and the matrix may change completely at every start. Thus arbitrary holes in up to $k$ positions are allowed by using unit vectors, and many more holes are allowed if their fractional parts have the displayed low-rank description. At genuine hits take the zero row, by the inverse error estimate of §7.2. No primality is needed.

**Proof.** We first extract a two-sided estimate from §7.2. Given any fixed $T\ge1$ there is $B(T)>T$ and a family of integer-valued polynomials $P_h$ bounded in modulus by $e^{2A}$ on the real band such that
$$
 e^{-B(T)A}<\left|\sum_h P_h(a)y_{a+h}\right|\le e^{-TA} \tag{366}
$$
outside $O_{c,C,T}(A/\log r)$ starts. The threshold on $r$ may depend on $T$.

Here are the changes and budgets. In the notation of §7.2, (350) holds for the exact inverse at every real start, omitting the hit error. Use $l=1/C,u=1/c$. Choose $K_0l>T+5$, $H_0>20(K_0+1)(u+T+7)^2$, $B_0>3000H_0$, $K>K_0$ with $(K+1)l>B_0+7$, taking the expansion orders integral. Put
$$
 D=\left\lceil H_0 A/(r\log r)\right\rceil,\qquad
 m_0=\left\lceil4(u+T+5)A/\log r\right\rceil.
$$
Use the binomial polynomials of §7.2 with $D$ coefficients each in $[0,\lfloor e^A\rfloor]$. On $|t|\le100\pi r$ their bounds and those of the corresponding $Q_j$ are $e^{2A}$ since the unit-coefficient bound is $e^{\gamma A}$, $\gamma=101\pi H_0/\log r<1$ for large $r$. Box the first $m_0$ Taylor coefficients of $Q_0,\ldots,Q_{K_0}$ at side $e^{-(u+T+3)A}$. The number of boxes is at most $\exp((u+T+6)A m_0(K_0+1))$, smaller than the number of choices, at least $\exp(A rD)$. A nonzero difference yields $P_h$ with the stated bound. On $I$ the first $m_0$ terms for each difference together are bounded by $e^{-(u+T+2)A}$ for large $r$, and the tail satisfies the same bound by $2e^{2A}(\max(1,\sup_I|t|)/\sqrt r)^{m_0}$. Insert (350) through $K_0$. Since $\log U=Ae^{-t}+o(1)$ and the remainder is $O_{K_0}(r\exp((2-K_0(l-\sigma_r))A))$, this proves the upper bound everywhere.

For the other direction set $B(T)=B_0+6$. Divide coefficients by their positive maximum modulus $M\ge1$. On samples violating the strict lower bound, (350) through $K$ gives for the normalized functions
$$
 \left|\sum_{j=0}^K U^{-j}Q_j\right|\le e^{-(B_0+5)A}.
$$
Indeed the extra term is at most $e^{-B(T)A}/(MU)$ and the remainder is $O_K(r\exp((-(K+1)l+K\sigma_r+\gamma)A))$. The monodromy lower bound $\sup_I|Q_0|>e^{-B_0A}$ of §7.2 uses only coefficient normalization, the same $D$ and $B_0>3000H_0$. It uses no hit information. Its Taylor truncations at degree $\lceil4(B_0+8)A/\log r\rceil$ therefore satisfy $\sup_I|T_0|>e^{-B_0A}/2$ and $|\sum U^{-j}T_j|\le e^{-(B_0+4)A}$ on the exceptional samples. These are precisely the two inequalities used in §7.2, “Counting the remaining samples”. That argument gives the stated exception count. The uniform growth addendum applies because all increased constants precede $r$.

Choose $k+1$ tests (366) with $J=k(H+4)$, $T_1>J+4$, $T_{i+1}>B(T_i)+J+4$. Set $L=B(T_{k+1})+J+7$, and take the largest required $r_0$. At a start surviving all tests, (365) writes their respective sums as
$$
 \lambda_i=n_i+\sum_j c_{ij}\theta_j+O(r e^{(2-L)A}),\qquad
 n_i,c_{ij}\in\mathbb Z,\quad |c_{ij}|\le e^{(H+3)A}.
$$
The $(k+1)\times k$ matrix has a nonzero integral left null vector $z$ with sup norm at most $e^{JA}$. Use signed maximal minors on independent columns and one more row than the rank, including a nonzero maximal minor, or a unit vector for rank zero. Then $\sum z_i\lambda_i$ tends to zero and differs from an integer by $O_k(r e^{(J+2-L)A})$. This integer must be zero. But the first nonzero summand has modulus at least $e^{-B(T_i)A}$ and all later summands together, as well as the error, are exponentially smaller. This contradiction proves the theorem by union over the fixed tests. $\square$

**Consequence for (56).** If a compact band has $\ge\delta A$ hits, take $r=\lfloor(\log A)^{1/3}\rfloor$ and shifts $0,\ldots,r-1$. Starts staying inside the band give at least $\delta A r-O(r^2)$ incidences. Thus $\gg_{c,C,\delta}A$ starts have at least $\delta r/(2(C-c+1))$ hits. For every fixed $k,H$, all but $o(A)$ starts escape (365). Consequently there must be dense rows whose missing coordinates simultaneously escape every fixed such description, using a slow diagonal over integer $k,H$ and their corresponding $L$. A bounded-rank cover at this precision on a positive proportion of dense rows would suffice to prove (56). Positive density by itself supplies no such cover.

### 8.7 Verification and handoff

**Run and review.** Direct Codex continuation, one coordinator and three parallel contributors using inherited model and reasoning settings. Initial target 12–15 minutes per direction, no visible call balance. The contributors returned earlier and two performed a further review. No Open Math OS swarm. The interrupted report ended before the center transfer. No other interrupted calculations were available. The branch watcher was tested by push, file read-back and a second independent save before substantial work, with serialized periodic pushes and remote head checks thereafter.

The offsets contributor checked the center transfer, developed rank tiling, the cutoff barrier and the exponential law, and reviewed §§8.2–8.5. The arithmetic contributor supplied the oscillatory, polynomial and cell estimates and independently checked the rounding contributor's §8.6 against §7.2. The coordinator checked the decisive estimates, developed extreme selection, transmission, amplification to all powers and the comparable argument, and incorporated the review correction on full-list products in Corollary 140. All proofs are working mathematics. No historical archive, external peer review, numerical asymptotic inference or Lean verification was used. Paper I.5 is unchanged. Earlier mathematical sections were checked byte for byte except for the allowed continuation index.

**First remaining tasks.** Control (305) separately, since negligible satellite mass is invisible to the new laws. With finite local counts, try excluding the short lists of §8.4 for one arbitrarily small fixed positive exponent, then disprove saturation on even one fixed polynomial cell mesh on an extremal sequence. The short test includes comparable density, for which (364) offers a separate obstruction. Neither the distributional argument nor the rank estimate supplies actual prime scarcity. For (56) the missing step is the cover in (365) on a positive fraction of dense rows. These are open directions. No submitted argument establishes the acceptance criterion.

**Preserved unproved divisibility direction.** A preliminary note for §8.4 considers exponents in $[a,aR^\delta]$ at radius $R$, with fixed $0<\delta\ll1$ chosen before the height limit. For a fixed exponent it counts at most $R^\delta$ multiples in this range and at most $R^\delta$ comparable divisors from below. The proposed alternative is large antichains in short subwindows when comparable edges do not concentrate spatially, or many forced close patterns with fixed divisibility at positive frequency when they concentrate repeatedly. Neither alternative is proved. Its target is to remove the exceptional $\mathsf F\land\neg\mathsf G$ branch, not merely to sharpen (285). This direction was proposed during Checkpoint 87 to address Checkpoint 86, §8.4. The original note is preserved in commit `357f81bbb922bc1af22efeca500942f5d3e955a0`.

**Files and SHA-256.** The recovery snapshot at commit `e24d2df4f98d014c897660a5eebb292b9ed807c2` was verified before consolidation. Paths below are relative to the repository root. The outgoing document digest is recorded with the ZIP to avoid self-reference.

| File | SHA-256 |
|---|---|
| `.scratch/alpha1-separation-CP85.md` | `5e413b1f3e8346796c2a96a323cb82987671083f8f174f06e790ff5efcc7f101` |
| `research/open-math-research-protocol.md` | `7e4cd2c2caa68d3bc94cfb34b953cef91ba082beb6a3591a13daf9e53cdac88e` |
| `research/alpha1-separation-failed-approaches.md` | `c08d157a9ec2594ed3522f3771115fdf2720b64ac8d70b3c1f1481f6b194b1f9` |
| `research/paper1_5_alpha1.tex` | `e04fbf7f42b2d525933d24b890f57642d1e36d25302cb3f4ed59771114dff6b4` |
| `research/ongoing_checkpoint/CP86-progress.md` | `2bea3446ebd82d634dbd274e6f38ce532aa0bc23b670ecd846f5ba4b0db72309` |
| `research/ongoing_checkpoint/recovery/scratch/section.md` | `18340bc1ed0c81275efc9d279fce2bcf2d72cc35d94765fe6f99cfbb713bdd8a` |
| `research/ongoing_checkpoint/recovery/scratch/transport.md` | `5ede1d6b20018a9c803c42bb9b456151e16ab9bc4d4e4e34577b8e61be7ae598` |
| `research/ongoing_checkpoint/recovery/member-reports/arithmetic.md` | `027cd79f2a5532abe41499cb02b4e985fc256350b6923edd9586ee69e1afcd0b` |
| `research/ongoing_checkpoint/recovery/member-reports/mathreview.md` | `df988fc94553ebdac7c133bad8e2210ac601315a019925a411810522dc1c424c` |
| `research/ongoing_checkpoint/recovery/member-reports/offsetreview.md` | `b989203d82b64acb81b79c33f50081c34a0f1772953c64a232c7a71a9c68eb26` |
| `research/ongoing_checkpoint/recovery/member-reports/offsets.md` | `a6dd64058ccf13d70b2a0daf13c5f26f191a15c2b3cf7026df01c4dbfe9e863b` |
| `research/ongoing_checkpoint/recovery/member-reports/rounding.md` | `a7f7bc884e6a15582bc0888bae88460ad6cee1e93fe50ef80b977ff923d97bf8` |

---

## 9. Checkpoint 87 — The first unbounded level and arithmetic of higher hits

**Status.** Written working mathematics, coordinator-checked. The level criterion and arithmetic estimates are independent of finite local counts. Sections 9.4–9.5 explicitly assume them. We give an exact event criterion for every level, including ties, and split the first unbounded level into a bounded-size reference problem and a diffuse density problem. We then prove spacing, rank and incidence restrictions on actual hits. Neither prime problem is resolved. The goal remains **NOT YET**.

### 9.1 A common function for all levels

Use $t_i,w_i,u_i,D_I,U_I,\ell_I,r_I$ from §1.2. Include **all** events. Keep multiplicities when sorting by $t$. For $y>0$ off the atoms put
$$
 P(y)=\sup_{s>0,\ s\ne y}
 \frac{\sum_{\min(s,y)<t_i<\max(s,y)}u_i |t_i-s|}
      {s\log(s/y)-s+y},\qquad P(t_i)=+\infty . \tag{367}
$$
Call the suprema for $s<y$ and $s>y$ the left and right pressures. In an open gap between successive distinct atoms let $p_j$ be the minimum of $P$. Between consecutive equal entries put $p_j=\infty$. For $m\ge2$ write
$$
 K_{n,m}=\max_{n\le j<n+m-1}1/p_j . \tag{368}
$$
Use the extended nonnegative reals with $1/0=\infty$, $1/\infty=0$.

**Theorem 143 (written, coordinator-checked).** At each fixed integer $k\ge1$ the sufficiently late components of $\{P>1/k\}$ are precisely the open intervals $(\ell_E,r_E)$ of the successive jumps. Their atoms, with multiplicity, give the events of $E$. In each open gap the two pressures cross exactly once at the minimum of $P$. Hence $Q(k)$ holds iff for every fixed $m\ge2$ there are arbitrarily large $n$ with $K_{n,m}<k$. This statement uses a strict inequality even when an outer limit equals $k$.

**Proof.** For real $k>0$ form
$$
 G_k(x)=k\sum_i u_i(x-t_i)_+-x\log x+x
       =\max_{n\ge1} k\big(x\log\rho(n)-\log n\big)-x\log x+x,
 \quad \rho(n)=\sigma(n)/n .
$$
For each prime the successive increments of $\log\rho$ are the decreasing $u_i$ and those of $\log n$ are $w_i$. This proves the identity and local finiteness. Interchange suprema and maximize in $x$ for each $n$ to get
$$
 \sup_{x>0}(G_k(x)-\beta x)
   =\max_{n\ge1}\big(e^{-\beta}\rho(n)^k-k\log n\big).
 \tag{369}
$$
The bound $\rho(n)\ll(\log\log n)^{10}$ used in the proof of the first theorem of Paper I.5 gives attainment since $\rho(n)^k=o(\log n)$ for fixed $k$. Each maximizer on one side corresponds to one on the other with $x=e^{-\beta}\rho(n)^k$. Such $n$ must optimize the classical CA problem at $x$. An upward derivative jump at an atom forbids an upper supporting line there. Away from the atoms the prefix $n_x$ is unique. Its $\log n_x$ is $O((1+x)^2)$ by counting prime powers with $W\le x$. Thus $\log\rho(n_x)=o(\log x)$ at infinity by the same growth bound.

An upper support at $y$ has slope $\beta=k\log\rho(n_y)-\log y$, tending to $-\infty$ at late support points. In the $(\log n,\rho(n)^k)$ plane the support slope is $k e^\beta$. The finite initial part omitted by the paper's tail convention loses as this slope tends to zero, since there is a fixed later state of larger $\rho$ (the divisor sums of factorials are unbounded after normalization). Conversely slopes at late contacts tend to zero by comparison to one fixed earlier state and sublinear growth. Hence the same correspondences apply on the tail.

Direct subtraction gives $G_k(s)-G_k(y)-(s-y)G_k'(y)$ equal to $k$ times the numerator of (367) less its denominator. Thus a point is supported exactly when $P(y)\le1/k$. For each maximizing state the range of its support slopes is an interval, giving an interval of supported $x$ in its prefix gap. As $\beta$ decreases the maximizing points move to the right by the two optimality inequalities. On compact slope ranges only finitely many $n$ compete by the growth bound. Adjacent supported states meet at a common slope, giving consecutive endpoints $a<b$ of an unsupported interval. Conversely every such interval arises in this way, since the optimizing points go to infinity as $\beta\to-\infty$. Include intermediate maximizing states if slopes tie. Taking the ratio of the two maximizing abscissae and using equal values in (369) gives
$$
 b/a=e^{kU_E},\qquad b-a=kD_E,\qquad (a,b)=(\ell_E,r_E).
$$
Here $E$ consists of all atoms between the prefixes. Equivalently $k\sum_{i\in E}u_i\delta_{t_i}-dt/t$ on $(a,b)$ has zero mass and first moment.

Inside a gap $(t_j,t_{j+1})$ the left maximum may be taken over $[0,t_j]$ with the continuous limit at zero. The right maximum over $[t_{j+1},\infty)$ is attained since its numerator is at most $s\log\rho(n_s)=o(s\log s)$, locally uniformly in $y$, with either prefix convention at an atom. Both maxima are positive and continuous. At a fixed maximizing $s$ the numerator stays constant as $y$ varies in this gap. The denominator increases strictly on the left test and decreases strictly on the right test. Using the attained maxima gives strict decrease of the left pressure and strict increase of the right pressure. At its own end each diverges, by testing a distance comparable with the distance to the nearest atom on the other side of that atom. The opposite pressure stays bounded there. This proves the crossing statement. A gap merges precisely when its minimum exceeds $1/k$, proving the run criterion. $\square$

For real $k>0$ write $Q_*(k)$ for unbounded late component counts in (367). These components nest in those for any fixed larger integer. In particular late components have distinct prime bases and $D_E\ll_k X\log X$, $X=\log\min_E W$, by §5.4. The endpoint and run identities just proved apply to $Q_*(k)$ as well. At a supported point $z$ one has
$$
 r_I\le z\quad(t_i\le z,\ i\in I),\qquad
 \ell_I\ge z\quad(t_i\ge z,\ i\in I) \tag{370}
$$
for every nonempty finite sublist on the indicated side. Indeed removing the positive terms indexed by $I$ from the prefix affine function gives a lower bound for the hinge sum everywhere, as does adding any subset of the right terms with their signs. Comparing each affine choice after adding the entropy term $-x\log x+x$ to the support at $z$ gives respectively $kD_I+ze^{-kU_I}\le z$ and $-kD_I+ze^{kU_I}\le z$ by optimizing in $x$. This argument permits arbitrary subsets. In particular $[\ell_I,r_I]\subseteq[\ell_E,r_E]$ for all nonempty $I\subseteq E$.

### 9.2 A sharp one-sided threshold

A test consists of a reference list $I\ne\emptyset$, a target $y$ and a disjoint list $F$ of further events, all on distinct prime bases. Take sequences with minimum height and $y$ tending to infinity. Require
$$
 \begin{gathered}
 t_i\le y\ (\forall i\in I)\quad\text{or}\quad t_i\ge y\ (\forall i\in I),
 \qquad \max_I |t_i-y|=O(D_I),\\
 |F|\to\infty,\quad D_F=o(D_I),\quad \max_F|t_f-y|=o(D_I).
 \end{gathered} \tag{371}
$$
Call $F$ the satellites. Define $C$ as the infimum of limits of
$$
 \kappa(I,y)=\frac{2}{D_I^2}\sum_{i\in I}w_i|t_i-y| . \tag{372}
$$
Write $C_{\rm fin}$ for the same infimum with $|I|$ bounded along each sequence. Let $\Lambda$ be the supremum of limiting $D_E/\operatorname{diam} W(E)$ on high distinct-base lists with $\max_E w_i=o(D_E)$, called diffuse lists here. Empty infima and suprema are $\infty$ and $0$ respectively. One can use $t$ in this last definition because the two spans differ by $o(D_E)$.

**Theorem 144 (written, coordinator-checked).** The following formulas hold without any local occupancy hypothesis.
$$
 \begin{split}
 C<k &\ \Longrightarrow\ Q_*(k)\ \Longrightarrow\ C\le k\qquad (k>0),\\
 C&=\lim_{m\to\infty}\liminf_{n\to\infty}K_{n,m}
    =\min(C_{\rm fin},1/\Lambda).
 \end{split} \tag{373}
$$
Thus the unconditional bounded-jump assertion at every fixed integer is equivalent to $C_{\rm fin}=\infty$ and $\Lambda=0$. In the second test higher events alone suffice. At the possible boundary $k=C$ use (368) with strict inequalities for the finite runs.

**Local expansion.** In (371), $D_I=o(y)$. Indeed let $T=\max_I t_i$. The higher bases are $O(\sqrt T)$ and their total log weight is $O(\sqrt T\log T)$ by distinctness. Boundedly many fresh events cost $O(\log T)$. On a subsequence of diverging fresh count their total log weight is $o(\operatorname{diam}W_{\rm fresh})=o(T)$ by §5.6. This proves $D_I=o(T)$, whence $y\sim T$. The same fresh estimate proves the higher-only assertion for diffuse lists of positive limiting density, since a bounded fresh count costs $o(D_E)$ and a diverging one costs $o(\operatorname{diam} W(E))$.

For any nonempty sublist $B$ of a list of mass $D=o(y)$ lying within $O(D)$ of $y$ in $t$, put $\bar t_B=\sum_B w_it_i/D_B$. Uniformly,
$$
 \ell_B=\bar t_B-kD_B/2+O_k(D^2/y),\qquad
 r_B=\bar t_B+kD_B/2+O_k(D^2/y). \tag{374}
$$
The implied constant also depends on the window constant. Expand $1/t_i$ at $y$ to obtain $D_B/U_B=\bar t_B+O(D^2/y)$, then expand $kU_B/(e^{kU_B}-1)$. The same estimate applies on late components by localization.

**Strict sufficiency.** Take a test of limiting score $<k$ on the left. If a supported $z$ lies within $o(D_I)$ of $y$, partition at $z$ into $L$ on the left and $R$ on the right. Every $t_i$ of $R$ is within $o(D_I)$ of $z$. By (370) and (374), $D_R=o(D_I)$, including the empty case. On $L$ the same formulas give
$$
 \sum_L w_i(z-t_i)\ge kD_L^2/2-o(D_I^2).
$$
This contradicts (372). For a right test interchange $L,R$ and reverse distances. The entire interval spanned by $y$ and the satellites therefore lies in a single unsupported component eventually, proving $Q_*(k)$.

**Necessity and equality.** Take late components $E$ with counts tending to infinity. Write $D=D_E$, $x_i=(t_i-\ell_E)/D$, $v_i=w_i/D$. After extraction the probabilities $\sum v_i\delta_{x_i}$ converge weakly on $[0,k]$ to $\mu$ of mean $k/2$ by (374). Let $Y$ consist of all $y\in[0,k]$ for which along a further subsequence there are unboundedly many points tending to $y$ in shrinking neighborhoods. This is a nonempty closed set by compactness and diagonalization. At each such point arbitrarily many satellites can be retained with total $v$-mass tending to zero by choosing a slowly growing number of the lightest half.

Suppose $C\ge k$. No $y\in Y$ has positive $\mu$-mass. Otherwise in shrinking neighborhoods with mass bounded below, after removing negligible satellites, one side of $y$ carries a fixed positive mass on a subsequence. It gives score tending to zero at physical target $\ell_E+yD$, a contradiction. Write $a=\mu([0,y])$. If $a>0$, use as reference list the part on the left with the chosen satellites removed. Subset containment at the lower endpoint and (374) give the first inequality below. The definition of $C$ gives the second.
$$
 \int_{[0,y]} x\,d\mu\ge ka^2/2,\qquad
 \int_{[0,y]}(y-x)\,d\mu\ge ka^2/2 .
$$
Thus $y\ge ka$, also true for $a=0$. Reflection at the right endpoint gives $k-y\ge k(1-a)$. Both must be equalities, and so must the individual bounds. In particular
$$
 \mu([0,y])=y/k,\qquad
 \int_{[0,y]} x\,d\mu=y^2/(2k)\qquad(y\in Y). \tag{375}
$$
At least one side has positive mass and realizes score $k$, proving $C=k$ under the stated supposition. This proves necessity. The limit in (373) exists by monotonicity in $m$. Every real level strictly above it has unbounded runs, and every positive level strictly below it lacks them by Theorem 143. Comparison with the two implications proves the first equality, including zero and infinity.

**Splitting the infimum.** Clearly $C\le C_{\rm fin}$. For a diffuse sequence with bounded limiting span divided by mass, normalize by $D_E$ and subtract the minimum $t$ before scaling. Take the weak limit and trim to a slowly shrinking enlargement of the smallest interval containing its support, losing $o(D_E)$ mass. Each endpoint supplies arbitrarily many events at normalized distance $o(1)$ by diffuseness. Remove a slow selection of these of total mass $o(D_E)$ for use as satellites. The two scores at the enlarged endpoints sum to twice the enlarged physical length divided by the remaining mass. Thus $C\le1/\Lambda$.

For the converse fix $0<c<\min(C_{\rm fin},1/\Lambda)$. Take any test (371), in nonnegative distance coordinates $|t_i-y|/D_I$, with weights $w_i/D_I$. Pass to a weak limit on a compact interval and retain limits of all ranked weights and positions in descending weight order. Write the limit as
$$
 \sum_j v_j\delta_{x_j}+\sigma
$$
over the positive limiting ranks. The remainder is the weak limit of the tails after deleting a slowly increasing number of leading ranks, with largest remaining weight tending to zero. This follows by diagonalizing the finite deletions against a countable dense set of continuous tests, padding by zero weights if necessary. For each open interval of length $s$ with positive $\sigma$-mass, its tail sublists have limiting lower mass at least that amount by weak convergence and form diffuse lists. Hence $\sigma\le\Lambda\,dx$.

Put $Z=\{0\}\cup\operatorname{supp}\sigma$. Each point of $Z$ supplies negligible satellites, from (371) at zero and by slow extraction from tail neighborhoods elsewhere. A positive rank cannot lie at such a point by the singleton test. Group the positive ranks by the complementary intervals $(a,b)$ of $Z$ in the half-line. For a finite subset in one gap, of limiting mass $v>0$ and weighted center $\bar x$, the finite tests at $a$ and at $b$ if finite give
$$
 \bar x-a\ge cv/2,\qquad b-\bar x\ge cv/2\quad(b<\infty).
$$
These are genuine one-sided tests since finitely many limiting positions are strictly inside the gap and their total limiting mass is positive. Pass to all ranks in that gap by exhaustion. Replace them by density $1/c$ on the centered interval of length $cv$ about their barycenter. This preserves first moment and mass, stays in the closed gap, and creates no overlap of positive length. Together with $\sigma$ we obtain a probability of density at most $1/c$ on the half-line. Its mean is at least $c/2$, by integrating the survival bound $(1-x/c)_+$. Thus the original limiting score is at least $c$. Varying $c$ proves (373). $\square$

### 9.3 What can survive at the critical level

**Corollary 145 (conditional, written, coordinator-checked).** Suppose $Q_*(k)$ and $C\ge k$. In every limiting profile in the proof of Theorem 144, a gap $(a,b)$ of $\{0,k\}\cup Y$ has mass $(b-a)/k$ at barycenter $(a+b)/2$, counting any atoms at $0,k$ in the adjacent gap if the respective endpoint is outside $Y$. If $C_{\rm fin}>k$ then $\mu=dx/k$. If $\Lambda<1/k$ all mass is on positive limiting ranks and $C_{\rm fin}=k$.

**Proof.** The gap identities follow by differencing (375), using the full and empty lists at the external ends. Decompose $\mu$ by ranked weights as in Theorem 144. The remainder $\sigma$ is supported on $Y$ and satisfies $\sigma\le\Lambda\,dx$. Each gap has at least one endpoint in $Y$. Test finite exhaustions of its positive ranks against this endpoint using negligible satellites. The limiting scores approach $k$ by the gap identities. Hence no gap is possible if $C_{\rm fin}>k$. In the other direction the distribution function of $\mu$ agrees with $y/k$ on $Y$ and has no jumps there. Consequently $\mu|_Y=dx|_Y/k$, by subtracting gap masses up to each $y\in Y$. As no positive rank can lie there, $\Lambda<1/k$ forces $\sigma=0$. Now use (373). $\square$

**Fresh dominance.** Suppose in addition that $k$ is integral and higher events contribute $o(D_E)$. The number of fresh primes is bounded by the divergence in §5.6. Pass to fixed $m\ge1$ of them. Write them as $p+d_i$, where $0=d_1<\cdots<d_m$, and set $L=\log p$. Localization gives $D_E\sim mL$. By the mean value theorem the offsets are bounded and can be fixed. They omit a residue modulo every prime, since the tuple recurs arbitrarily high. With $\bar d$ their mean, (374) and $t_{p+d_i}=(p+d_i+1/2)\log(p+d_i)+o(1)$ give limiting fresh positions $k/2+(d_i-\bar d)/m$. Singleton containment keeps each at least $k/(2m)$ from the ends, so $d_m\le k(m-1)$. Equation (375) forces every $y\in Y$ to equal $kj/m$, with $j$ fresh positions to its left. Consequently the vanishing-weight higher satellites $f$ converging to such a point have
$$
 \frac{W_f-pL}{L}\longrightarrow
 \bar d+\frac12-\frac{km}{2}+kj
 =\bar d-\frac{km-1}{2}+kj . \tag{376}
$$
Indeed $\ell_E=pL+(\bar d+1/2-km/2)L+o(L)$ and $D_E\sim mL$, so the target at $y=kj/m$ is $pL+(\bar d+1/2-km/2+kj)L+o(L)$. If $u=p+\delta+o(1)$ and $u\log u=W_f$, then $W_f-pL=\delta L+o(L)$, giving the displayed offset. Also $t_f-W_f=o(L)$ for these vanishing-weight satellites. Outside any fixed neighborhood of the finite set of offsets only boundedly many survive by compactness. At $k=1$, the distinct even offsets and $d_m\le m-1$ force $m=1$, and the endpoint calculation gives offsets $0$ and $1$. At $k=2$, the offsets are $0,2,\ldots,2m-2$; admissibility modulo three forces $m\le2$, with $m=2$ exactly the twin case $(0,2)$, and the limiting satellite offsets lie in $\mathbb Z+1/2$.

More generally if $\Lambda<1/k$ and $D_E/X\to c\in(0,\infty)$, each positive rank has a fixed exponent $b_i$ after extraction and mass $1/(cb_i)$ by (252) and the fresh log estimate. Thus $c(z-y)=k\sum_{y<x_i<z}1/b_i$ for $y<z$ in $Y$. With finitely many positive ranks, the inverse fresh roots of satellites at these two positions differ by a multiple of $k/\operatorname{lcm}_i b_i$ up to $o(1)$, by the mean value theorem. The sum still converges for infinitely many positive ranks, where the common denominator argument is unavailable.

**Successive deletions.** For $\Lambda<\rho<1/k$ there is $B_\rho<\infty$ with
$$
 D_I\le \rho s+B_\rho\max_I w_i \tag{377}
$$
on every sufficiently high distinct-base list in a $t$-interval of length $s$. Otherwise along failures with $B_\rho\to\infty$ the lists are diffuse with limiting density at least $\rho$. The same holds for $W$ and any finite $\rho>\Lambda$.

Remove any $m$ events of a late component, leaving mass $U>0$ with maximum weight $v$. Apply (367) to the removed events alone, using the finite hinge sum. The proof of Theorem 143 with the finite independent subset choices in place of $n$ gives blocks of total interval length $k(D_E-U)$, at most $m$ of them. They lie in the original component since deleting terms only decreases pressure. Count by $N$ the remaining singleton intervals whose interiors meet these open blocks. All other remaining atoms lie in at most $m+1$ gaps of total length $kU$. Apply (377) on each to obtain
$$
 (1-k\rho)U\le (N+B_\rho(m+1))v .
$$
Thus after deleting any fixed number of heaviest events, either overlap counts are unbounded or a positive fraction of the residual mass stays on the next rank. Under a uniform bound $N\le C_0 m$ at every deletion, the remaining mass fraction after $m$ deletions is $O((1+m)^{-\delta})$, $\delta=(1-k\rho)/(B_\rho+C_0+1)$, by multiplying the successive factors $1-\delta/(1+j)$ from $j=0$. No such uniform overlap bound is assumed in (373).

### 9.4 All intermediate radii around one root

**Theorem 146 (conditional, written, coordinator-checked).** Assume $M(R)<\infty$ for each fixed $R$ and $\mathsf F$. Then $C_{\rm fin}=\infty$ since the heaviest reference in a bounded list would see all satellites in a fixed ball, and $0<\Lambda<\infty$ by (373) and packing. Choose a higher-only extremal sequence of mass $m$ and span $m/\Lambda+o(m)$ with the extreme vector $p$ of any countable family of bounded local tests $A$ as in §8.3, including $1$. Write $x=W$ or $t$. No hypothesis on $D(t)/t$ is needed. Fix $T<\infty$ and a deterministic cutoff $b_m=o(m)$. For every fixed such test, in probability for a root $e$ drawn with weight $w_e/m$,
$$
 \sup_{\substack{R w_e\le s\le b_m\\ J\text{ interval in }[-T,T]}}
 \left|\frac1s\sum_{x_i-x_e\in sJ}w_i A(i)
       -\Lambda p_A |J|\right|=o(1). \tag{378}
$$
Take height first, then $R\to\infty$. Empty suprema here are zero. One may take $b_m/\max w_i\to\infty$. For $A=1$ this holds on every extremal sequence and includes the version with **all actual prime events** inside the tested intervals.

**Proof.** The compact selection at the start of §8.3 uses only extremality and bounded tests. For fixed $T,\eta>0$ the probability of some $s\ge Rw_e$ with a point $h$ satisfying $w_h\ge\eta s$, $|x_h-x_e|\le Ts$ is at most
$$
 \frac{M(T/\eta+2)+1}{\eta R}
$$
at large fixed $R$ and sufficiently late height. Indeed $w_e\le w_h/(\eta R)$ and each $h$ sees at most the indicated count by recentering, including the $t$ to $W$ correction. Sum the charge over $h$. This estimate has **no upper cutoff** in $s$.

Suppose along a height diagonal with $R\to\infty$ a fixed discrepancy persists on positive root mass. Discard roots within $(T+2)b_m$ of the ends at cost $o(m)$ by packing. Use a slow diagonal in the last probability bound to keep positive bad mass with $w_h=o(s)$ uniformly for $|x_h-x_e|\le(T+4)s$ and every $s\ge Rw_e$. For each retained root choose one failing $s,J$. Select disjoint closed intervals of radii $(T+1)s$ about them greedily in decreasing scale. The sum of selected scales is $\gg m$. Indeed every discarded root lies within twice a selected radius, has weight at most the selected scale, and all such roots there cost $O_T(s)$ by packing.

Partition the span at the selected endpoints and the two test endpoints in each selected interval. The sum of the maximal weights of the pieces inside the selected intervals is $o(m)$ by the uniform smallness just obtained. For each complementary gap of length $g$ use an adjacent selected root of scale $s$ at the enlarged scale $s+g$. Its bound gives maximum $o(s+g)$, still summable to $o(m)$ since each selected interval serves at most two gaps. Atoms on cuts can be assigned either way at total cost $o(m)$ by the same bounds and packing. Applying (377) for every fixed $\rho>\Lambda$ gives
$$
 \sum_B \big|D_B-\Lambda |B|\big|=o(m)
$$
over pieces $B$, first bounding positive excess, then using total mass and length. Here $|B|$ denotes interval length. This proves (378) for $1$.

Restrict each test to the containing piece. Only roots within a fixed multiple of its maximum weight from an endpoint can change, by the fixed ratio and radius of the test. Packing bounds the total affected mass by $o(m)$. Outside pieces of negligible total mass, maximal weight divided by mass tends to zero and mass per unit length tends to $\Lambda$. Their actual span densities also tend to $\Lambda$ by maximality, including the conversion between $t$ and $W$. Their vectors therefore approach the compact set of extremal limit vectors by subsequence extraction. The selected failures have total absolute discrepancy $\gg m$ even after replacing $\Lambda |B|$ by $D_B$ and restricting the tests. Collecting discrepancies of one sign gives a positive mass fraction with mean bounded away from $p_A$. This contradicts extremality of $p$ in the closed convex hull, by taking the means on this fraction and its complement.

Finally complete the extremal list by all prime events in its span. Any added event of weight at least $\eta m$ would see the entire list in a fixed ball, impossible by finite $M$. Hence the enlarged maximum is $o(m)$. Distinct bases follow from the factor of at least two between successive $W$ at a base and $m=o(\min W)$ as in §9.2. The added mass is $o(m)$ by maximality of $\Lambda$. The unmarked proof applies to this completed list and end strips are negligible. $\square$

For example take $x=t$, $|y-t_e|\le Ts$ and triangle radius $s$ as in (378). Both single ratios of (367) at endpoints $y\pm s$ are $\Lambda+o(1)$ uniformly in root probability, allowing either convention at atoms for these finite ratios. Integrate the interval estimates to get numerator $(\Lambda+o(1))s^2/(2y)$ using $u_i=w_i/t_i$, and expand the denominator. This concerns individual triangles. By taking summable exceptional fractions for countably many tests and tolerances and using a slow diagonal, one root sequence realizes (378) for each required accuracy from a fixed sufficiently large lower radius up to the moving cutoff. All weights are included. Restricting the weights relative to the root could alter this conclusion.

### 9.5 Rank increments and a finite sum test for the diffuse alternative

Retain finite $M$ and failure, and suppose the short lists of Theorem 139, alternative 1, are absent. Return to $x=W$, the order $f<e$ by decreasing weight, and $G,h,d,\Delta_R,Q_R$ of §§8.1–8.2, with $\lambda=\Lambda$. The hypotheses give $D(t)=o(t)$, (362), (363) and $Q_R(R^b)=o(1)$ for every fixed $b>0$. Use the selected extremal sequence of Theorem 146 for local tests, or any extremal sequence for $A=1$.

**Theorem 147 (conditional, written, coordinator-checked).** Let $a>0,T>0$ be fixed. For each sender $f$ take a mesh of whole cells $B$ of length $R^{-a}$ in $[-TR,TR]$ in $z_{fe}$ coordinates as in (363). With $I$ any fixed real interval, $Z$ exponential of mean $\Lambda$, one has
$$
 \mathbb E_f\sum_B\left|
 \frac1{Rw_f}\sum_{\substack{e>f,\ z_{fe}\in B\\ h_e-h_f\in I}}
 w_e A(e)-\frac{\Lambda p_A\Pr(Z\in I)}{R^{1+a}}
 \right|=o(1). \tag{379}
$$
This specifies the conditional increment in incoming rank at the same radius, including the earlier local pattern law.

**Proof.** First take $I=\mathbb R$. Discard recipients with $w_e\ge w_f/R^{a+2}$ at vanishing average cost by the $Q_R$ estimate. Any set of vanishing root probability costs $o(1)$ as recipients by reversing against the incoming count divided by $R$, bounded in root $L^2$ by §§8.1–8.2 (majorize the indicator by a fixed smooth nonnegative envelope). Thus at the same cost discard those failing (378) or its maximum-weight estimate from lower radius $R$ onward, with errors tending slowly to zero. Use $b_m\gg\max w_i$ with ratio tending to infinity. In each remaining occupied cell apply these estimates at a retained $e$ and scale $s=w_f/R^a$. All points in the cell weigh $o(s)$ and therefore follow $f$. Their marked mass is $\Lambda p_A s+o(s)$ uniformly. Cells with no retained point have negligible total expected normalized mass and negligible relative length by the discarded mass bound and (363). This proves the assertion without the increment condition.

Allow arbitrary real coefficients $|c_{fB}|\le1$. Define
$$
 K_f(x)=R^{-1}\sum_B c_{fB}1_B((x-x_f)/w_f),\quad
 (Tb)_e=\sum_{j<e}G_j(x_e)b_j,\quad U_e=\sum_{f<e}K_f(x_e).
$$
Here $T$ in operator notation is distinct from the fixed angular bound. For fixed $s>0$ put $v_e=\sum_{f<e}K_f(x_e)e^{-s(h_e-h_f)}$. On the support of each summand $h_e\ge h_f-O_T(\Delta_R)$ by the variation bound of §8.2 for $H_f$. Thus $v$ is bounded in root $L^2$. We claim
$$
 v+sTv=U+o_{L^1}(1). \tag{380}
$$
In $Tv$ replace $K_f(x_j)$ by $K_f(x_e)$ for $f<j<e$ with $G_j(x_e)>0$. The exponential in $v_j$ is bounded on either support by the same variation estimate at $x_j$ with enlarged angular bound. Since $\sum_{e>j}w_eG_j(x_e)=O(w_j)$, the mean error costs at most a constant times $\sum_{f<j} w_j/(Rm)$ over pairs where change is possible. Ratios $w_j/w_f\ge R^{-a-2}$ cost $o(1)$ by $Q_R$. For the rest $x_j$ must be within $w_f/R^{a+1}$ of a cell boundary. Each of $O_T(R^{1+a})$ strips has mass $O(w_f/R^{a+1})$ under the weight cutoff by packing. This costs $O_T(1/R)$ after normalization.

Now interchange sums. For each relevant $f<e$,
$$
 \sum_{f<j<e}G_j(x_e)e^{-s(h_j-h_f)}
 =\int_{h_f}^{h_e}e^{-s(t-h_f)}\,dt+O_{s,T}(\Delta_R+1/R).
$$
Indeed the intervals $[H_j(x_e),H_j(x_e)+G_j(x_e)]$ tile from $H_f(x_e)+G_f(x_e)$ to $h_e$. The left endpoint of the tiled range is $h_f+O_T(\Delta_R+1/R)$ and each positive tile is within $O(\Delta_R+1/R)$ of $h_j$. The relative integrand error is of this order with constant depending on $s$, and the integral stays bounded. Summing with $|K_f|$ proves (380).

Reversal gives $\mathbb E[Tv]=\mathbb E[d v]=\Lambda\mathbb E[v]+o(1)$ by (362) and bounded $d$. Also $\mathbb E[A Tv]=p_A\Lambda\mathbb E[v]+o(1)$ by (360), since the outgoing marked averages are bounded and converge in $L^1$, hence in $L^2$. Put $B_0=\mathbb E_f R^{-1-a}\sum_B c_{fB}$. The unrestricted cell result gives $\mathbb E U=\Lambda B_0+o(1)$ and $\mathbb E[A U]=p_A\Lambda B_0+o(1)$. Take means in (380) first without and then with $A$ to obtain
$$
 \mathbb E[A v]=\frac{p_A\Lambda B_0}{1+s\Lambda}+o(1).
$$
Choosing signs separately for every cell proves the summed absolute error estimate for Laplace tests. Polynomials in $e^{-(h_e-h_f)}$ approximate continuous tests of this variable on $[0,2]$, which covers all relevant pairs eventually. Squeeze interval indicators by continuous functions, controlling the error for signed marks by the unmarked estimate and the continuity of the limiting distribution. This proves (379). $\square$

In particular one can prescribe any fixed finite sequence of strictly increasing positive ranks up to open tolerances, fixed angular intervals of positive length for successive edges, and earlier local tests of positive probability at the successive vertices. Use a sufficiently narrow initial interval and positive increment intervals. By (362) and (361) the initial rank and test occur together with positive probability, using Lipschitz cutoffs and the slowness of $h$. Induct backwards over the remaining vertices using (379). Vanishing exceptional sets of recipients cost $o(1)$ by the same reversal. One can impose each weight ratio $w_e/w_f<R^{-b}$ for any fixed $b$ by $Q_R$. This also realizes finite trees by choosing disjoint angular intervals for siblings and taking $b$ large enough that descendants cannot identify across separated branches.

**Theorem 148 (conditional, written, coordinator-checked).** There is an additional obstruction entirely in terms of local counts. For dyadic $t\ge2$ let
$$
 A(t)=\limsup_{\substack{W_f\to\infty\\ f\ {\rm higher}}}
 \frac1{tw_f}\sum_{\substack{i\ {\rm higher},\ |W_i-W_f|\le tw_f\\
 w_f/t\le w_i\le w_f}}w_i .
$$
Include $f$ itself. For real $R\ge2$ set $T_j=R^{2^j}$, $\alpha_j(R)=\max_{T_j\le t\le4T_{j+1},\ t\ {\rm dyadic}} A(t)$. In the present alternative,
$$
 \boxed{\displaystyle
 \sum_{j:\ T_j\le M_2(2R)}\alpha_j(R)\ \longrightarrow\ \infty .} \tag{381}
$$
Thus under finite $M$, $A(t)\to0$ and boundedness of this **finite** sum along any cofinal sequence suffice for WSC. In particular with $\epsilon(R)=\sup_{t\ge R,\ t\ {\rm dyadic}} A(t)$ failure in this alternative requires $\epsilon(R)\log_2\log_R M_2(2R)\to\infty$.

**Proof.** Dyadic vanishing excludes the short alternative by rounding radii up, so $\sup_j\alpha_j\to0$. Fix $\gamma=\Lambda/64$. At a stage of radius $S=T_l$, group lighter higher recipients in $|x_i-x_f|\le S w_f$ by $T_j\le S w_f/w_i<T_{j+1}$, $j\ge l$. Recenter each group at its heaviest $h$ and round $2S w_f/w_h$ up to a dyadic $t\le4S w_f/w_h$. All ratios inside the group are bounded by $T_j\le t$ and $t\in[T_j,4T_{j+1}]$. Thus group mass is eventually at most $8\alpha_j S w_f$ for each fixed $R,l,j$, using the finite choice of $t$ and $A(t)\ge1/t$.

Let $j_*$ be the first index with $\sum_{j=l}^{j_*}\alpha_j\ge\gamma$. It exists for sufficiently large $R$ at every stage used below. Indeed at each fixed $S$ there are eventually at most $M(S)+1$ points. One can truncate the ratios at a finite bound depending on $S$ at cost at most $\gamma S w_f$. If no such index exists the remaining finitely many groups cost less than $8\gamma S w_f$, contradicting the convergence of normalized outgoing mass to $2\Lambda$ in root $L^1$ as height and then $S$ tend to infinity by (362) and §8.2.

Pass to radius $S'=T_{j_*-1}$. This increases the index for large $R$ and consumes indices $l,\ldots,j_*-2$ carrying sum at least $\gamma-2\epsilon(R)$. Groups $j<j_*$ cost less than $8\gamma S w_f$. Every remaining recipient satisfies $S'w_i\le S w_f/4$ since $T_{j_*}=(S')^2$. Starting at $S_0=R$ iterate to $S_n$ for any **fixed** $n$. These radii depend only on $R$ and the limiting count functions, before any height limit.

At the last stage all but vanishing root mass have outgoing mass at least $\Lambda S_n w_f$. At each preceding stage require one remaining recipient good for the next stage. Reversal against the normalized incoming count of bounded second moment makes the bad recipients cost $o(1)$ in normalized outgoing mass on average. Backwards induction gives success outside vanishing root mass at every stage. By geometric contraction all terminal neighbors lie within $2R w_{\rm initial}$ of the initial sender and all weights decrease. Hence $M_2(2R)\ge\Lambda S_n$ for every sufficiently large $R$. In particular the sum in (381) contains all consumed indices, since the last consumed scale is at most $\sqrt{S_n}$. Its lower limit is at least $n\gamma$ for every fixed $n$, proving the claim. $\square$

There is no uniform error in the depth. For instance the kernel $(1+s\Lambda)G_f(x_e)e^{-s(h_e-h_f)}/\Lambda$ on $f<e$ has outgoing weighted sum $1+o_{L^1}(1)$ for fixed $s$ by (379) and approximation of $g$. Its incoming sum is at most $(1+1/(s\Lambda))\exp(O(s(\Delta_R+1/R)))$ by the same tiling. This controls one reversal. It gives no summability of the outgoing deficiencies when both depth and $s$ grow.

### 9.6 Spacing of the actual geometric sums

**Theorem 149 (unconditional, written, coordinator-checked).** In the $X^3$ window of §1.1 take higher events, even with arbitrary integer bases $\ge2$. For any two different unordered pairs of hits, allowing repeated elements, one has
$$
 |S_i+S_j-S_r-S_s|\gg e^X/X^3 . \tag{382}
$$
With unequal exponent totals the bound is $\gg e^X/X$, even for two sums of up to three terms each. Consequently on $n$ hits the number of ordered additive quadruples with difference smaller than a sufficiently small absolute multiple of $e^X/X^3$ is exactly $n(2n-1)$.

**Proof.** Write $L=\log q$, $z=1/L$, $M_0=1/\log2$. Then
$$
 S/e^X=z+O(X^3e^{-X}),\qquad
 b=Xz+f(z)+O(X^3e^{-X}),\qquad
 f(z)=z\log\big(z(1-e^{-1/z})\big),\quad f(0)=0 . \tag{383}
$$
This follows by taking logs in (265), since $q^{-b}=O(Xe^{-X})$. Direct differentiation gives
$$
 f''(z)=L\left[1-\left(\frac{L}{2\sinh(L/2)}\right)^2\right]>0.
$$
It is bounded below by a positive constant on $(0,M_0+1]$ and $|f'|=O(\log X)$ on $[1/(2X),M_0+1]$.

At fixed sum $s$ of three $z$'s in $[0,M_0]$, convexity bounds the spread of their summed $f$ values by
$$
 j f(M_0)+f(s-jM_0)-3 f(s/3),\qquad j=\lfloor s/M_0\rfloor.
$$
The minimum is the equal triple and the maximum fills endpoints first. On each subinterval the derivative changes sign only from negative to positive, by comparing $s-jM_0$ with $s/3$. Thus the maximum occurs at an integer multiple of $M_0$. The two internal values are $\log_2(12/7)$ and $2\log_2((3/4)/(1-2^{-3/2}))$, both below one. Pad shorter sums with zeros. Compactness keeps a fixed margin below one for sufficiently close $z$ totals. If those totals differ by at most a sufficiently small constant divided by $X$, (383) therefore forces identical integral exponent totals.

For equal exponent totals invert $Xz+f(z)$ on $[1/(2X),M_0+1]$. Its derivative is $X+O(\log X)$ and all hit exponents are interior to its range at large $X$. The inverse $\psi$ has $\psi''\le-c/X^3$ for an absolute $c>0$. Every higher exponent occurs at most once. Indeed the last term of the forward difference at the smaller base is at least $b q^{b-1}\log q\gg e^{X/2}$ by (265). Thus distinct pairs with the same exponent sum have different half-spreads about the same midpoint. Their squared half-spreads differ by at least one, since the exponents are integers of fixed sum. Integrating $\psi'(u+t)-\psi'(u-t)\le-2ct/X^3$ from the smaller to the larger half-spread proves (382) after the exponentially small errors. Only the two permutations survive for unequal entries and one for equal entries. $\square$

The triple bound uses the exact spread. The rough chord estimate $0.21$ for $\max_z(zf(M_0)/M_0-f(z))$ is incorrect, since its value at $1/3$ already exceeds $1/4$. For four summands the endpoint spread at total $M_0$ is $\log_2(32/15)>1$. No four-term exponent inference is made.

### 9.7 Simultaneous reciprocal logarithms on an integer span

**Theorem 150 (unconditional, written, coordinator-checked, classical Bézout input).** Fix $d\ge1$. Let $q_i$ be distinct primes, $L_i=\log q_i$, $v_i\in\mathbb Z^d$, $B\in\mathbb R^d$, with $|L_i v_i\cdot B-1|\le e^{-E}$, $E\ge2$. Order the rows $i=0,\ldots,n-1$ by nondecreasing $H_i=\max(1,L_i\|v_i\|_\infty)$. There are constants depending only on $d$ such that for any positive integer sides $M_i$,
$$
 \sum_{i\ge1:\ M_i\ge2}M_i H_i\le c_d E^{1/d}
 \quad\Longrightarrow\quad
 \prod_{i\ge1}M_i\le C_d E^{d-1}. \tag{384}
$$
The number of rows can vary. In particular
$$
 \prod_{i\ge1}\max(1,c_d E^{1/d}/(2nH_i))\le C_d E^{d-1} \tag{385}
$$
by rounding sides up. The vector $B$ has no height restriction.

**Proof.** No row is zero. Omit sides one. For $d=1$, comparing $i$ to $0$ gives
$$
 0<|\log(q_i^{v_i}/q_0^{v_0})|\le 4H_0e^{-E}.
$$
Rational isolation bounds the left side below by $e^{-2H_i}$, since the larger numerator or denominator is at most $e^{2H_i}$. Thus for small $c_1$ and large $E$ there is no active side. Bounded $E$ in every dimension costs only a bounded product by the side budget.

Proceed by induction. Suppose the conclusion fails by an unbounded factor along $E\to\infty$ at the small fixed budget chosen below. Put
$$
 x_i=L_i v_i-L_0v_0,\qquad
 \mathcal A=\{\exp(\sum_{i\ge1}m_i x_i): 0\le m_i<M_i,\ m_i\in\mathbb Z\}.
$$
Exponentials and products on this torus are coordinatewise. Unique factorization makes the grid injective. For any irreducible closed subvariety $Z$ of the complex torus of dimension $h<d$, we claim that at most $O_d(E^{h-1})$ grid elements yield any one translate of $Z$ if $h\ge1$, and at most one if $h=0$.

Indeed ratios of elements in the fiber generate a group stabilizing $Z$. Its Zariski closure has dimension at most $h$ by translating a point of $Z$. The integer characters trivial on the group have rank at least $d-h$. To see this, distinct restricted characters are linearly independent as functions, by translating a shortest relation and subtracting a scalar multiple to cancel one term. Thus the coordinate ring of the closure is the group algebra of the integer character lattice modulo the trivial characters. This quotient is free since the group consists of positive real tuples, so the ring is Laurent polynomial in as many variables as the quotient rank. This proves the rank assertion.

Let $V$ be the common annihilator in $\mathbb R^d$ of those trivial characters, of dimension $h'\le h$. Unique factorization at $q_i$ shows $m_i$ is fixed on the fiber whenever $v_i\notin V$. If $v_0\notin V$ the sum of all $m_i$ is fixed too. For $h'=0$ there is no variation. Otherwise project $V$ injectively onto $h'$ coordinate axes, absorbing the inverse linear map into the linear functional $B$. Heights can only decrease. If $v_0\in V$, apply induction to the rows in $V$ including row zero. If the least projected height occurs at another row, give its side to row zero, whose projected height is at most the original height of that row. This keeps the product unchanged and the budget no larger than the original. If $v_0\notin V$, omit the side at the least projected height among the rows in $V$, since its coordinate is determined by the sum. Apply induction with that row as anchor. Empty sets cost one. The budget suffices because $E^{1/d}=o(E^{1/h'})$. This proves the fiber bound uniformly.

Choose small fixed $a>0$, $N=\lfloor a E^{(d-1)/d}\rfloor$. The monomials of individual degrees $<N$ on the $d$-fold product set $\mathcal A^d$ have full column rank $D=N^d$. Otherwise let a nonzero polynomial $P$ of those degrees vanish there and set
$$
 V_j=\bigcap_{u\in\mathcal A^j}u^{-1}\{P=0\},\qquad 0\le j\le d,\qquad \mathcal A^0=\{1\}.
$$
These are nonempty nested proper closed sets since the grid contains the identity. Two consecutive dimensions agree at some $h<d$. All grid translates of a top component of $V_{j+1}$ are then top components of $V_j$. There are at most $(dN)^{d-h}$ such components. For the external input here use Hartshorne, *Algebraic Geometry* (1977), Chapter I, Theorem 7.7, the projective one-hypersurface degree formula. For an irreducible positive-dimensional projective variety over $\mathbb C$ of degree $b$ cut by a degree $u$ hypersurface not containing it, the components have codimension one and their degrees with positive intersection multiplicities sum to $bu$. Homogenize the equations and start from $\mathbb P^d$. At each cut retain contained components, discard excluded points and split the others. The sum of $\deg Z\,(dN)^{\dim Z}$ cannot increase. Restricting to the torus gives the stated cap. For $h=0$ the grid size exceeds $(dN)^d$ by the assumed violation of (384). For $h\ge1$ the fiber bound gives more than any fixed multiple of $E^{d-h}$ translates eventually, again impossible.

Extract a nonsingular $D$-square evaluation matrix. Its rows are $\exp(j\cdot z)$, $0\le j_l<N$, $z=\sum m_i x_i$ with $0\le m_i\le dM_i$. Absolute log sizes and the log of a common denominator for each row are at most
$$
 C'_d N\sum M_i H_i\le C'_d a c_d E .
$$
Indeed bound each prime exponent uniformly over columns by $d^2NM_i\|v_i\|_\infty$, and use $H_0\le H_i$ for the common prime with coefficient $\sum m_i$. Hence the determinant has modulus at least $\exp(-C'_d a c_d ED)$.

Put $s=\lfloor b_d N^{d/(d-1)}\rfloor$, with $b_d$ small so $\binom{s+d-1}{d-1}\le D/2$. Choose $a$ small enough for $20s<E$, then $c_d$ small enough that the log bounds above are at most $10^{-8}s$. Project $z$ to $B^\perp$ by changing one coordinate corresponding to the largest $|B_l|$. The change is $\le4d^2 H_0 e^{-E}\sum M_i$ since $\|B\|_\infty\ge1/(2dH_0)$. Thus each change in the exponent is $e^{-E+O_d(\log E)}$. Taylor truncate the projected exponential at degree $s$. The approximating matrix has rank at most $D/2$ by polynomial dependence on $d-1$ coordinates. The projection error and Taylor remainder together are at most $e^{-10s}$ by the log bounds and $(s+1)!\ge((s+1)/e)^{s+1}$. Each approximate entry is bounded by $e^{s/10}$. By column multilinearity at least $D/2$ error columns are needed in every nonzero term. Thus the determinant is at most $2^D D!e^{-4sD}$, contradicting the lower bound. $\square$

**Corollary 151 (unconditional, written, coordinator-checked).** In one window suppose higher prime hits satisfy $|S_i-v_i\cdot B|\le e^{(1-\delta)X}$ for fixed $0<\delta<1$. Then (384) applies with $E=\delta X/2$ and $B$ rescaled by $e^{-X}$ by (383). In particular the number with $H_i\le X^{1/d-\eta}$ is $O_{d,\delta,\eta}(1)$ for fixed $\eta>0$. The number with $H_i\le c_{d,\delta} X^{1/d}/\log X$ is $O_{d,\delta}(\log X)$ for sufficiently small $c_{d,\delta}$. For the first assertion apply (385) to a fixed number of rows with $(n-1)\eta>d-1$. For the second select $\lceil A\log X\rceil$ rows, $A>(d-1)/\log 2+1$, and use sides two. The same rank test for $L_i|b_i-v_i\cdot B|=O(\log X)$ uses $B/X$ and $E=(\log X)/2$ by (252).

For arbitrary real $\alpha,\beta$, only $O_{\epsilon,\delta}(1)$ higher prime hits can satisfy
$$
 |S_i-\alpha-m_i\beta|\le e^{(1-\delta)X},\qquad
 m_i\in[0,X^{1/4-\epsilon}]\cap\mathbb Z,\quad 0<\epsilon<1/4 . \tag{386}
$$
Indeed $L_i\le X^{1/4}$ is covered by rank two with $v_i=(1,m_i)$. For the rest the $m_i$ are distinct by (382), adding a common summand. For three in increasing order take
$$
 c=(m_3-m_2,-(m_3-m_1),m_2-m_1).
$$
Then $|c\cdot z|=O(Xe^{-\delta X})$ and $|c\cdot f(z)|\ll X^{-\epsilon}\log X=o(1)$ by (383). Integrality gives $c\cdot b=0$. Now $b_2$ is the strict weighted mean of $b_1,b_3$, so the curvature of $\psi$ in Theorem 149 forces
$$
 |c\cdot z|\gg X^{-3}\frac{c_1c_3}{-c_2}(b_1-b_3)^2\gg X^{-3},
$$
a contradiction. With side $c_\delta X^{1/4}/\log X$ the bound becomes $O_\delta(\log X)$ by the second rank estimate and taking $c_\delta$ small enough for $|c\cdot f(z)|<1/2$.

For two integer steps, let $m_i\in\{0,\ldots,N\}^2$ and replace $m_i\beta$ by $m_i\cdot\beta$ with $\beta\in\mathbb R^2$. If $N\le X^{1/9-\epsilon}$, the count is $O_{\epsilon,\delta}(1+N^{2/3})$. At $L_i\le X^{2/9}$ use rank three. Among the rest every affine determinant relation on at most four indices with coefficients $O(N^2)$ carries over to the $b_i$ by (383), as $N^2\log X/X^{2/9}=o(1)$. A collinear triple would contradict curvature as above using one nonconstant coordinate. Given three noncollinear rows, take the signed minors of the rows $(1,m_i)$ with each further row. This shows $b_i$ is affine in $m_i$. The points $(b_i,e^{-X}(\alpha+m_i\cdot\beta))$ therefore are affine images of the $m_i$. By strict inverse curvature and integer spacing all triples retain their strict concave orientation when ordered by exponent, even after the exponentially small errors. Thus the affine map has full rank for three or more points and the $m_i$ are convex vertices. Their polygon has perimeter at most $4N$ by summing horizontal and vertical variations. Its oriented edge vectors are distinct, at most $(2T+1)^2$ of length $\le T$ and at most $4N/T$ longer. Take $T=N^{1/3}$ when $N\ge1$.

### 9.8 Two further restrictions on occupancy

**Proposition 152 (unconditional, written, coordinator-checked).** Consider finitely many centers $e^{X_w}$ with $Y\le X_w\le Y+H$, $Y\to\infty$, and chosen higher prime hits in their respective windows. No prime event may be used twice. Let $N\ge1$ count distinct primes and $L=\sum_w(r_w-1)_+$ where $r_w$ counts incidences at center $w$. Put $h=\lfloor Y/(2\max(1,H))\rfloor$. For $h\ge2$,
$$
 L\le N(1+N^{1/h})/2 . \tag{387}
$$
In particular $H=o(\sqrt Y)$ implies $L\le(1+o(1))N$ uniformly, even if $N$ is large.

**Proof.** On a simple alternating cycle of $j$ centers $w_i$ and primes $q_i$ between $w_i,w_{i+1}$ take exponent differences $d_i=b_{q_i,w_{i+1}}-b_{q_i,w_i}\ne0$. By (306) the prime-dependent correction cancels, giving
$$
 0<\left|\log\prod q_i^{d_i}\right|\ll jY^3e^{-Y}.
$$
The positive and negative variations of the cyclic center logs are equal, the smaller step count at most $\lfloor j/2\rfloor$. Hence the log height is at most $\lfloor j/2\rfloor H+O(jY^3 e^{-Y})$. Rational isolation gives $\lfloor j/2\rfloor H\ge Y-O(\log(jY)+jY^3e^{-Y})$. In particular $j>2h$. All cycle primes have log at most $H+O(Y^3e^{-Y})$, so $\min(N,e^{H+1})\le2h$ even forces a forest and $L\le N-1$.

Replace each nonempty center by a star spanning its primes. The resulting graph has $N$ vertices and $L$ edges and girth $>2h$, since the incidence graph on any at most $2h$ centers and their neighbors is a forest, and star replacement contracts one edge per center. For $L>N$ prune degrees at most one. The remaining graph with $N',L'$ has minimum degree two and average degree $d\ge2L/N$. Start with a uniform directed edge and take $h-1$ uniform nonbacktracking steps. Directed-edge uniformity is stationary. For path probabilities $p$ the mean of $\log(1/p)$ is at least $\log(2L')+(h-1)\log(d-1)$ by Jensen for $x\log(x-1)$ on $x\ge2$. Each ordered endpoint pair admits at most one path by girth, giving mean at most $2\log N'$ by Jensen. Hence $(d-1)^h\le N'\le N$, proving (387). The other case is immediate. Now restrict the incidence family to the $N_{\rm rep}$ primes used at least twice. Then $N_{\rm rep}\le e^{H+1}$ by the same exponent difference estimate. Adding degree-one incidences back costs at most one each, giving $L\le N+N_{\rm rep}(N_{\rm rep}^{1/h}-1)/2$ if $N_{\rm rep}>0$. This proves the uniform assertion. A single large center is compatible with every bound here. $\square$

**Lemma 153 (unconditional auxiliary construction, written, coordinator-checked).** Use §7.2, $A=\sqrt X$, fixed $0<c<C$, $0<\delta<1$, $\eta>0$, $T\ge1$ and sufficiently large fixed $r$. Use the $r$ shifts allowed there and $Y(a)=(y_{a+h})_h$ of exact real inverse bases. At any designated integer starts $a\in[cA,CA]$ suppose arbitrary sets $H_a$ of at least $\delta r$ coordinates have integer approximations $q_{ah}$ with error $\le e^{-\eta X/2}$. Set
$$
 K=\lceil4\log r/\delta\rceil,\quad M=\binom rK,\quad D=\lceil A/\sqrt r\rceil,\quad \beta=r^{-1/4}.
$$
There are at least $(1-O_{\delta,c,C,T}(r^{-1/4}))MD$ linearly independent integer coefficient arrays of the form
$$
 F_a(Z)=\sum_{|I|=K}P_I(a)\prod_{i\in I} Z_i,\qquad
 P_I(a)=\sum_{j<D}c_{Ij}\binom aj,
$$
with $|P_I(a)|\le e^{2\beta A}$ and $|\partial_J F_a(Y(a))|\le e^{-TA}$ on the whole real band for $|J|<K$, differentiating once in each variable in $J$. At every designated start each such form becomes **identically zero in the remaining variables** when $Z_h=q_{ah}$ on $H_a$. In particular for $J$ disjoint from $H_a$ the corresponding derivative at $Y(a)$ has modulus $\le e^{-\eta X/3}$ there. No rank condition on the missing values is used.

**Proof.** Start with coefficients in $[0,\lfloor e^{\beta A}\rfloor]$. On $|t|\le R=r^{1/8}$ the binomial estimate of §7.2 gives $|P_I(Ae^t)|\le e^{2\beta A}$ also for differences, since $D(R+O(\log r))=o(\beta A)$ as $r$ grows after the height limit. Record the exact integers $P_I(a)$ at designated starts where $I$ consists only of holes, meaning indices outside $H_a$. The log cost is $O_{c,C}(\beta A^2 M r^{-4})$ because the fraction of these $I$ is at most $(1-\delta)^K$.

For $|J|=K-s$, $1\le s\le K$, expand products of $s$ inverse bases in the derivative by (350) through total index $L_s=\lceil(s(u+1)+T+10)/l\rceil$, with $l=1/C,u=1/c$. This gives $\sum_{j\le L_s}U^{s-j}Q_{J,j}(t)$. The error on the real band is $\le e^{-(T+4)A}$ since omitted products lose at least $L_s+1$ powers of $U$, with extra log cost at most $2\beta A+O_{c,C,T}(K^2\sigma_r A)+O_r(1)$. On the disk the amplitudes $Q_{J,j}$ are bounded by $e^{3\beta A}$ by the same product estimates. Here $K,L_s$ are fixed before height and $K^2\sigma_r=o(\beta)$.

Box their first $\lceil4(s(u+1)+T+8)A/\log R\rceil$ real Taylor coefficients at side $e^{-(s(u+1)+T+5)A}$. For differences, the low terms on the real interval cost at most this side times $\exp(O_{c,C}((s(u+1)+T+8)A/\log R))$. The tail costs at most $2e^{3\beta A}(\sup_I|t|/R)^{\lceil4(s(u+1)+T+8)A/\log R\rceil}$, with $I=[\log c,\log C]$. Both suffice after multiplying by $U^{s-j}$. The log cost is
$$
 \ll_{c,C,T}\frac{A^2}{\log r}\sum_{s=1}^K(s+1)^3\binom r{K-s}
 \ll_{\delta,c,C,T} MA^2/r,
$$
since the binomial ratio to $M$ is at most $(2K/r)^s$. Total log cost is $O(r^{-1/4})$ times $\beta AMD$. Some fiber has at least $\exp((1-O(r^{-1/4}))\beta AMD)$ arrays. Project its affine span injectively onto pivot coordinates, each having at most $\lfloor e^{\beta A}\rfloor+1$ choices. Differences in that fiber give the claimed independent arrays.

At a designated start replace $Y$ by $Y'$ equal to the integers on hits, at derivative cost $e^{-\eta X/2+O_r(A)}$. In every hole choose either the floor of its coordinate or that floor plus one, independently. In the exact expansion about $Y'$ the degree $K$ terms vanish by the first recording and all lower terms are exponentially small. The value is an integer of modulus less than one, hence zero. Two choices per hole force identical vanishing by multi-affinity. Evaluate the derivative identities at $Y'$ and transfer back. $\square$

**Rank check and limitation.** Let $u_I$ count designated starts where $I$ contains at most $j$ hits. If $u_I\le D$ for all $I$, the equations of degree at least $K-j$ in the free variables are independent after omitting identically empty rows. Indeed interpolate each $P_I$ freely at those $u_I$ starts. At a given start its evaluation belongs to just the row indexed by $I\setminus H_a$, with nonzero coefficient the product of the hit integers. Thus all rows have disjoint supports. For larger $u_I$ the loss in this rank lower bound is at most $\sum_I(u_I-D)_+$ by the same evaluation map.

For example take independent Bernoulli labels with probability $\rho\ge\delta$ on the shifted band, omitting sparse starts. For $j=\lfloor\delta K/8\rfloor$ the probability of at most $j$ hits in a fixed $I$ before omission is at most $e^j(1-\rho(1-e^{-1}))^K\le r^{-2}$ by Markov's inequality. Over starts the variance of the count is $O_r(A)$ by overlap of shifts. Chebyshev and a fixed finite union give $u_I\le D$ simultaneously with probability tending to one. The deeper rows are at most $O_{c,C}(AM(2K/r)^{j+1})$ by binomial comparison. This model checks only the ranks of the mask constraints. The analytic smallness and the exact identities still need a joint nonvanishing argument to prove (56).

### 9.9 Why an a priori weight-ratio range cannot settle the geometry

**Proposition 154 (barrier, written, coordinator-checked).** Fix *any* nondecreasing function $G:[1,\infty)\to[1,\infty)$ finite at every finite argument. There are finite arrays of points $x_i$ with positive weights $w_i$ of total mass bounded below, bounded span and maximum weight tending to zero, with bounded counts at every fixed radius even including heavier neighbors. Yet uniformly in the arrays and centers,
$$
 \frac1{Rw_f}
 \sum_{\substack{|x_i-x_f|\le Rw_f\\ w_f/G(R)\le w_i\le w_f}}w_i
 \ \longrightarrow\ 0 \qquad(R\to\infty). \tag{388}
$$
The arrays depend on the prescribed function. The count inside a fixed radius is allowed to depend on that radius.

**Proof.** Put $U(L)=2L+\log_2 G(2^{2L+2})+4$, $L\ge0$. Use binary subdivisions of the unit interval before inserting blank spaces. Stage zero is a single midpoint of weight one and has depth bound $B_0=0$. At stage $j\ge1$ choose $K_j$ finite with $(1-2^{-j})^{K_j}\le2^{-j-2}$. Choose increasing integral trial depths $n_i=n_{j,i}$ with
$$
 n_1\ge8(B_{j-1}+j+1),\qquad n_{i+1}>8n_i+2U(4n_i),
 \qquad B_j=B_{j-1}+n_{K_j}.
$$
At depth $n_i$ stop if the last $j$ bits are all zero, using the first successful trial only. Drop the paths with no success. In each stopped dyadic cell run the stage $j-1$ construction afresh, scaling lengths and weights by the cell length. A final leaf at depth $\tau$ has its midpoint marked and weight $2^{-\tau}$. Under uniform length the trials use disjoint independent bits. Thus total mass is at least $\prod_{j\ge1}(1-2^{-j-2})>0$ and the largest weight $v_j$ is at most $2^{-n_{j,1}}$ for $j\ge1$.

Expand the line without contracting any distances. In addition to the insertions internal to scaled copies, at both ends of each first-success cell of raw length $d$ insert blank strips of length $j v_{j-1} d$ each. The total expanded length is at most $1+\sum_{j\ge1}2jv_{j-1}<\infty$ by induction. For fixed $R$, choose $j>R$. In every later array each point's $Rw_f$ neighborhood stays within its own stage $j-1$ copy and its guards, by construction. The finitely many earlier arrays cost a finite bound as well.

Consider a prescribed binary prefix of length $d$ in the raw construction. Conditional on it, the probability of reaching a complete leaf with $\tau-d\in[L,U(L)]$ tends to zero uniformly as $L\to\infty$. A path already dropped or completed by depth $d$ contributes zero. Otherwise the current stage $j$ and number $d'$ of bits consumed in that stage are known. Any contribution has $B_j\ge L$, so $j\to\infty$ uniformly. If the next successful trial has remaining distance $p=n_{j,i}-d'\ge L/2$, there is at most one candidate with $p\le U(L)$ by the spacing rule, since $d'\le n_{j,i}$ and $L\le2n_{j,i}$. Its conditional probability is at most $2^{-\min(j,L/2)}$ from the unexposed bits. If $0<p<L/2$ then $B_{j-1}\ge L/2$ is necessary. Thus $n_{j,1}\ge4L$, leaving at most one trial this close. On its success the fresh stage $j-1$ must contribute depth in $[L/2,U(L)]$. Its stopping depth $n$ must be at least $4L/9$ since the remaining depth is at most $n/8$. There is at most one such $n\le U(L)$ by spacing, with probability at most $2^{-(j-1)}$. This proves the prefix assertion.

Put $s=Rw_f$. For $s\le1$ cover the raw preimage of the tested interval by at most four dyadic cells of common length $2^{-d}\in[s,2s)$, possible because all insertions expand distances. Eligible weights lie between $s/(RG(R))$ and $s/R$. Thus $\tau-d$ lies in $[L,U(L)]$ for $L=\log_2 R$. For large $R$ every contributing leaf is contained in its covering cell. The prefix assertion bounds its total with the others by $o(s)$. For $s>1$ the same conclusion follows from total mass at most one when $s\to\infty$. On a subsequence $1<s\le C$ use the whole unit interval and $L=\log_2(R/C)$, since $R\le 2^{2L+2}$ eventually for each fixed $C$. This proves (388). $\square$

The construction permits arbitrary rescaling of each whole array and translation to high positions. It does not impose $w_i=\log q_i$ and $x_i=S(q_i,b_i)\log q_i$. It demonstrates why the dependence on the actual count function in (381) matters. No fixed choice of $G$ made before specifying the arrays gives a purely geometric exclusion.

### 9.10 Verification, proof burden and handoff

**Status and next calculation.** NOT YET. The target is finite $\limsup_j J_j(k,1)$ for every fixed positive integer $k$, or a genuine prime-event counterexample. There is now an exact first-level calculation for a hypothetical failure, without a finite-count assumption or level rounding. To prove boundedness one must still show that the prime data have $C_{\rm fin}=\infty$ and $\Lambda=0$. A direct route is to bound $M(R)$ for every fixed $R$, then show $A(t)\to0$ and bound (381) along any cofinal sequence. The last condition only uses the scales up to the **actual** local count. In seeking a contradiction, concentrate first on (305) and on getting a relation between the number of hits in one ball and its short-range masses. Theorem 146 permits choosing a single root at all intermediate radii using the full census. Theorem 147 permits choosing rank increments cell by cell in the second alternative of Theorem 139. Neither supplies arithmetic control of (381).

**Other routes.** The next arithmetic question is whether any positive fraction of a putative large selection must have an approximation of the type in (384) with enough small sides to contradict the product bound. No such input is known. The cycle restriction works when primes are reused across centers, whereas a single center has no cycle. For (56) the missing step is a lower bound for at least one of the specializations in Lemma 153 using more than the pattern of missing indices. A resolution of (56) alone would still leave sparse configurations. The analytic germ calculation has no independent gradient or multiplicity estimate at the available height. More precisely, the fixed-label germ construction and the moving-base Taylor pigeonhole yield relations only under their stated box and growth hypotheses; nonvanishing despite point-dependent relations is unproved. The moving-base jet/eliminant approach also lacks multiplicity control below its $D^n$ elimination cost. These notes are preliminary and have no numerical evidence. The preliminary Checkpoint 87 divisibility note addresses §8.4 and is summarized in §8.7. The exact germ and divisibility notes, and the two finite-check scripts, are preserved in commit `357f81bbb922bc1af22efeca500942f5d3e955a0` under their former `research/checkpoints/CP87/` paths; that folder is removed from the live tree after this consolidation. The abstract examples and the finite checks do not meet the acceptance criterion.

**Method and checks.** Direct Codex continuation, with a coordinator and three initial contributors on the contact profile, simultaneous prime logarithms and inverse incidences. Inherited model and reasoning settings throughout. The initial target was about 12–16 minutes per direction. The interruption left remote records from all three. No unsaved reasoning was assumed recoverable. Two additional readers checked the contact and arithmetic arguments after resumption, then investigated nested scales and changing masks and read the resulting proofs again. Approximate allocations were 3–4 minutes for initial checks, up to 6 minutes for new directions and up to 2 minutes for the last readings. No remaining call or credit count was visible. This was outside Open Math OS.

The coordinator derived the common pressure, one-sided calibration, inverse curvature and the finite-sum refinement and constructed the arrays of §9.9. The contact work supplied the finite/diffuse split and deletion consequences. The contact reader simplified the support and complementary-gap arguments, proved the all-scale estimate, conditional increments and the iterated count obstruction, then checked Theorem 148 and Proposition 154. The arithmetic work supplied the torus determinant and the separate incidence calculation. The arithmetic reader corrected the chord estimate, established the moving-side and progression extensions, developed the multi-affine construction and checked §§9.6–9.8 including the direct induction. The coordinator checked the decisive arguments. The negligible satellite condition in (371) is explicit, and the proof extracts such lists in the necessity direction. The Bézout input was used in the precise form stated in §9.7 without a fresh inspection of the printed reference. No external peer review or Lean verification.

At 65 decimal digits `pressure.py` compared a prefix upper hull with optimized triangular excess at endpoints and interior samples and checked both component moments. It used the first 60 events in $t$ order from primes below 200 and exponents through 11. At $k=1,2,3,5,11$ the block counts were $51,45,29,2,1$ respectively and all 802 comparisons passed. At 80 digits `curvature.py` checked 256 second derivatives, the endpoint spreads, seven exact log expansions with correction and the sign of consecutive inverse second differences at $X=50,100,200$. Both use mpmath and are finite numerical consistency checks without certified rounding.

**Post-consolidation correction.** Independent reading corrected the one-unit offset in (376), now displayed in §9.3. The correction follows directly from the displayed $\ell_E$ and $D_E\sim mL$; endpoint sanity checks at $p=1009$ and $p=1000003$ were consistent at the expected $o(1)$ scale. The $k=2$ half-integrality and twin restrictions are unchanged, and no subsequent mathematical step depends on (376).

**Files.** The numbered watcher was verified before substantial research, rechecked on recovery and stopped after the final verified save. Checkpoint 86 remains at `ae60f9d96709065c55089d8bc049d2216bbb73a0`. At the first CP87 consolidation, Sections 1–8 were byte-identical except for the continuation line in §6; in this primary document, the present cleanup subsequently changed only the labelled historical wording in §§5.7–6, the note on the CP86 problem in §8.7, and the CP87 correction and provenance in §9. Paper I.5 remains unchanged. The table gives SHA-256 values **before consolidation**, including the incoming ledger and protocol. Paths starting with `CP87/` are relative to `research/ongoing_checkpoint/recovery/` at the verified pre-consolidation commit `450ff33fb6f528621840ccd6dd1b67b591fb4a80`. The backup is local. Other paths are relative to the repository root. The first consolidated CP87 handoff is commit `357f81bbb922bc1af22efeca500942f5d3e955a0`; its former `research/checkpoints/CP87/` record, scripts and unfinished notes remain retrievable at that commit. The current canonical state is identified by the branch HEAD rather than by a live CP87 folder.

| File | SHA-256 |
|---|---|
| `.scratch/alpha1-separation-CP86.md` | `86f51273274fbdc6fd9dc71cf71b1774aeb145b6a7a43444d58b13b9f5d84c4c` |
| `research/alpha1-separation-failed-approaches.md` | `c08d157a9ec2594ed3522f3771115fdf2720b64ac8d70b3c1f1481f6b194b1f9` |
| `research/open-math-research-protocol.md` | `7e4cd2c2caa68d3bc94cfb34b953cef91ba082beb6a3591a13daf9e53cdac88e` |
| `research/paper1_5_alpha1.tex` | `e04fbf7f42b2d525933d24b890f57642d1e36d25302cb3f4ed59771114dff6b4` |
| `research/ongoing_checkpoint/recovery/scripts/sync.sh` | `0118226e8bb2c1a2e09005a2a269a2a2b2849f351c60912951e468766fc7e080` |
| `CP87/current-state.md` | `38f10944d72e3d01f72b81c31dcb950d6dcc43c27a0ca62cc2cd0b1183876e15` |
| `CP87/member-reports/checkpressure.md` | `de14a0eda0910dca8127ce123edb9654bac6f28fe52a7df86b91b9e9bf8bcf26` |
| `CP87/member-reports/contact.md` | `7ba24d55502a181cbe2232248a6d3b766cc1a281c9d9e5a08488e007eaac3001` |
| `CP87/member-reports/exact.md` | `eb7fbf28462e8e04e252b03a64e2c2612f54fec3796f597889d6adb1556f0a2a` |
| `CP87/member-reports/inverse.md` | `fbb2855c3284f7478559174486abc41bf07586ba8cb8a63c0fb36f4dd46b2c99` |
| `CP87/member-reports/nested.md` | `e76f007753ae369ee00b79de1d500c795c81d1334dbb05fd6dc37444a7651fbf` |
| `CP87/member-reports/powers.md` | `4cd79cd5af1ab0284bcd006f35ac64223d1b11aa354c50d5b169f5e66ae66235` |
| `CP87/member-reports/review.md` | `1e80a5e82a2b0c886fd4e006381ee27c46f492328e272cf076a1b493be0d2b60` |
| `CP87/scratch/additive.md` | `d6db5502057c8990e421f162947cf4b5056652006095493c98a3396ee6f53c93` |
| `CP87/scratch/divisibility.md` | `c1c5f3792345948ce6da171f9eb8d4bd7dc961852e809ef8aa7d3636122f6b57` |
| `CP87/scratch/germs.md` | `cb3929c2920ac6e1daf5222a21946b673157f12f05bb91889ed2ffdca0ca7471` |
| `CP87/scratch/increments.md` | `c35f5bac9a6b8857e111a34dfbf708613e78c2230cdd2b0ce9ebbe49ae5c87dc` |
| `CP87/scratch/pressure.md` | `c451a9a496120794ac3a9c54f2bcd79d0101dfb7d4182ac80313a555a5e99c9e` |
| `CP87/scratch/section.md` | `0feb0a8aae630d90c4e28a9da870b48a35a2e801cc83eb3d071fca0b8f111b3d` |
| `CP87/scripts/curvature.py` | `9d084e4ea22763fb1df4941f875cd14e744a605c02c029323c67f5f9332920a2` |
| `CP87/scripts/pressure.py` | `fcb53c5cd397a56c2052da668a228642714f5aab4625cc73cf85cf6fda8230ea` |

## 10. Checkpoint 88 — Prime power convergents and selected radii

### 10.1 What an unbounded jump would imply

**Proposition 155 (conditional, written, coordinator-checked).** Assume $\mathsf F$. Fix **any** integer $d\ge3$. At arbitrarily large $X$ there are lists of $N\to\infty$ higher hits in $\mathcal W_X$, all on different primes $p_i$, with $\min p_i,\min b_i\to\infty$ and a common $r\in\{0,\ldots,d-1\}$ such that $b_i+1=d a_i+r$. Put
$$
 L_i=\log p_i,\quad V_i=\frac{p_i^{b_i+1}}{p_i-1},\quad
 P_i=p_i^{a_i},\quad H=e^{X/d},\quad
 g_r(p)=\left(\frac{p^r\log p}{p-1}\right)^{1/d}.
$$
Uniformly, $p_i=H^{o(1)},\ P_i=H^{1+o(1)}$. **Every** ordered pair $i\ne j$ satisfies
$$
 \left|\frac{g_r(p_i)}{g_r(p_j)}-\frac{P_j}{P_i}\right|
 \le H^{-d+o(1)}. \tag{389}
$$
The reduced fraction is a regular continued fraction convergent of the indicated irrational, with next partial quotient at least $H^{d-2-o(1)}$.

**Proof.** Use the equivalence in §1.2 and the localization and extraction (328) of §5.4. In an unbounded jump all but a vanishing fraction can be taken higher with both labels tending to infinity. Keep a largest residue class and take a subsequence to fix $r$. This thinning need only preserve the common window. By (252), $\max L_i=o(X)$. The exact identity
$$
 V_i L_i=W_i+\frac{p_i L_i}{p_i-1}
$$
gives $P_i g_r(p_i)=H(1+O_d(X^3e^{-X}))$. Each $g_r(p_i)$ and its reciprocal are $H^{o(1)}$, which proves (389). The $d$th power of the target is a positive rational times $L_i/L_j$, irrational by unique factorization.

For completeness a reduced positive fraction $u/v$ with $v>1$ has two finite continued fraction expansions by splitting the final digit $c\ge2$ into $c-1,1$. The preceding fractions $u'/v'$ lie on opposite sides, with $|uv'-u'v|=1$ and $0<v'<v$, by the two-term recurrence. Appending a real tail $z>1$ gives $(uz+u')/(vz+v')$, sweeping the open segment to the mediant on each side. Each segment has length $1/(v(v+v'))>1/(2v^2)$. Thus (389) places the irrational on one of them with $v=P_i$. The distance exceeds $1/((\lfloor z\rfloor+2)v^2)$, proving the digit bound. $\square$

A sufficient input would bound the size of such complete sets for **one** $d$ and all residues. For example, with $d=3$ it would suffice to find in every growing set as above one pair for which the fraction is absent from the convergents or the next digit is at most $P_i^{0.99}$. All primes, targets and denominators may move together. The identity paying for the large exponent in (389) also changes the target when $d$ changes.

### 10.2 Uniform escape from polynomial exceptions

**Theorem 156 (written, coordinator-checked).** On any such lists in the window with the indicated escaping minima, put $Y_i=e^{-X}V_i$ and $Z_i=P_i/H$. Use rows $(p_i,b_i,Y_i)$ or $(p_i,b_i,Z_i)$. For the first choice no residue restriction is needed. Fix $n,D\ge1$ and $\kappa>0$. Let $F$ be any real polynomial in $n$ rows of individual degrees $\le D$, of maximum absolute coefficient one. Even if chosen after seeing the whole list, it satisfies
$$
 \#\{(i_1,\ldots,i_n): |F(\text{rows }i_1,\ldots,i_n)|\le e^{-\kappa X}\}
 \ll_{n,D,d} N^{n-1}. \tag{390}
$$
For $Y$ the constant can be $n((D+1)^2(2D+1)-1)$.

**Proof.** First take one $Y$ row. At $t=L_i$,
$$
 Y_i=t^{-1}(1+O(X^3e^{-X})),\qquad
 b_i=\frac{X+g(t)}t+O(X^3e^{-X}),\qquad
 g(t)=-\log t+\log(1-e^{-t}).
$$
Hence $p^u b^sY^v$ is, to $e^{-X+o(X)}$, a combination of the $m=(D+1)^2(2D+1)$ functions below, ordered lexicographically.
$$
 e^{ut}t^{-k}g(t)^j,\qquad
 0\le u,j\le D,\qquad 0\le k\le 2D.
$$
For fixed $u,k=s+v$ the combinations use distinct powers $(X+g)^s$. Translation back by $X$ recovers their coefficients with norm loss at most polynomial in $X$.

Every initial Wronskian is eventually nonzero and both its modulus and reciprocal are $e^{o(X)}$ throughout $[\min L_i,\max L_i]$. First replace $g$ by $-\log t$. The resulting analytic functions are independent by taking largest $u$, then smallest $k$, then largest $j$ in any dependence as $t\to\infty$. An independent analytic family has nonidentically zero Wronskian. Indeed constant column operations on its Taylor series at an interior point give distinct leading orders, with leading determinant a nonzero Vandermonde in those orders. After factoring out the column exponentials, each Wronskian is a nonzero polynomial in $1/t,\log t$, eventually bounded above and below in modulus by fixed powers of $t$. Restoring $g$ costs $e^{-t}$ times a polynomial bound there, including the fixed derivatives needed. This proves the assertion.

On any $m$ distinct increasing nodes from the list the evaluation determinant has modulus at least $e^{-o(X)}$. Divide the columns by the first function $f_1$, difference consecutive rows from bottom to top and expand on the constant column. The remaining determinant is the integral over consecutive node intervals of the evaluation determinant of $(f_j/f_1)'$, $j\ge2$. The new initial Wronskians of size $h$ are $W(f_1,\ldots,f_{h+1})/f_1^{h+1}$ by the product rule. Induction therefore gives a fixed sign on increasing nodes, so we may restrict each integral to the middle third. Initial spacings are at least $e^{-\max L_i}$ by integer spacing of primes. At each of the fixed number of steps these lower bounds lose at most a constant factor. The integrals and extracted pivots thus give the claimed bound. Cofactors are $e^{o(X)}$. Inversion and coefficient recovery preclude exponentially small values at all $m$ nodes.

For $n$ rows take a coefficient in the last row variables which as a polynomial of the preceding rows has norm one. By induction at most $(n-1)(m-1)N^{n-2}$ preceding tuples give it modulus $\le e^{-\kappa X/2}$. Else normalize the specialized last-row polynomial and apply the one-row assertion with $\kappa/2$. This gives the stated constant.

For $Z$ take the product of $F(p,b,\zeta Z)$ over the $d^n$ independent choices of $d$th roots of unity, one per coordinate. This nonzero real polynomial is invariant in each variable and hence polynomial in the $Z_i^d$. Substitute
$$
 Z_i^d=(p_i-1)Y_i/p_i^r
$$
and multiply by $\prod_i p_i^{rD d^{n-1}}$. The resulting polynomial is nonzero by invertibility over the rational function field in the $p,b$ variables. Its degrees are bounded and its norm is bounded below uniformly by continuity on the compact unit sphere of coefficients. The clearing factor and the other evaluations have size at most $e^{o(X)}$. Apply the first half with $\kappa/2$. $\square$

**Growing degrees without the exponent coordinate.** For rows $(p,Y)$ use $m=(D+1)^2$, for $(p,Z)$ use $m=(1+2dD)(D+1)$. Write $B=\max L_i+\log(2X)$. If $nmB=o(X)$ then (390) holds with bound $n(m-1)N^{n-1}$, even for growing $n,D,d$ with a common residue. For exact vanishing one can omit $n$ from the budget.

First take $Y$ with respective degrees $U,D$, $m=(U+1)(D+1)$. On any $m$ rows multiply evaluations by $L_i^D$. The model columns are $e^{ut}t^v$, $0\le u\le U$, $0\le v\le D$ up to reordering, with $t=L_i$. For a linear combination $f$ of the model columns,
$$
 \max_{|s|\le1}|f(s)|\le e^{O(mB)}\max_{i\le m}|f(L_i)|.
$$
Divide the model determinant by the Vandermonde $\Delta(t)$ on its nodes. The quotient is positive at positive nodes and its modulus cannot increase upon replacing one positive node by a complex number of no larger modulus. To see this, first use columns $e^{z_jt}$ with distinct increasing nonnegative $z_j$. Expand by Taylor truncation and Cauchy–Binet. The terms of the quotient are
$$
 \frac{\det(z_i^{k_j})}{\prod_j k_j!}\, S_k(t),\qquad
 S_k(t)=\frac{\det(t_i^{k_j})}{\Delta(t)},\qquad
 0\le k_1<\cdots<k_m.
$$
These are polynomials with nonnegative coefficients. Indeed $S_k(t',s)$ is the sum over $k_j\le h_j<k_{j+1}$, $1\le j<m$, of $s^{\sum k-\sum h-(m-1)} S_h(t')$. Multiply through by the Vandermonde and sum the geometric series column by column to obtain the identity, or subtract $s^{k_{j+1}-k_j}$ times column $j$ from column $j+1$ in descending order. This proves positivity by induction. Pass to the full exponential series. Divide by the within-group parameter Vandermondes and coalesce groups of $D+1$ parameters at $0,\ldots,U$. Taylor expansion gives the model columns divided by $v!$. The term $k_j=j-1$ alone retains a positive lower bound for each fixed matrix size. Thus the quotient property passes to the model. In replacing row $i$ by evaluation at $s$, the cost in the Vandermonde is at most
$$
 \prod_{j\ne i}\frac{1+L_j}{|L_i-L_j|}\le e^{O(mB)}.
$$
Here $\min L_i\ge1$ eventually. Row interpolation proves the bound.

Cauchy's estimate now bounds derivatives of orders $<m$ at zero with the same loss, since $\log m=O(B)$. The polynomial in the differentiation operator recovering the coefficient of $e^{ut}t^v$ at zero is
$$
 T(z)=\frac{(z-u)^v}{v!}\,Q_u(z)
 \sum_{j=0}^{D-v}\frac{(1/Q_u)^{(j)}(u)}{j!}(z-u)^j,\qquad
 Q_u(z)=\prod_{\substack{0\le w\le U\\w\ne u}}
 \left(\frac{z-w}{u-w}\right)^{D+1}.
$$
Indeed $T(\partial_t)(e^{wt}t^j)|_{t=0}=T^{(j)}(w)$. The coefficient sum in absolute value is $\le e^{O(m\log(2m))}$ by the product and $|1/Q_u|\le2^m$ on the half-unit circle about $u$. Actual model entry errors are $e^{-X+O((U+D)B)}$ by the formula for $Y$, and row scaling costs $e^{O(DB)}$. Consequently some actual value of any norm-one polynomial on the $m$ rows has modulus at least $e^{-O(mB)}$.

For $Z$ take the root product in **one row**. After clearing, the $p$ degree is at most $dD+rD+D\le2dD$ and the $Y$ degree at most $D$. Its norm is at least $e^{-O(dD\log(2D))}$. Choose $p\in[2,3]$ where some coefficient of $f(Z)=F(p,Z)$ is at least $e^{-O(D\log(2D))}$ in modulus, by interpolation on $D+1$ equally spaced points. Choose $z\in[1,2]$ separated from every root modulus by at least $1/(4(D+1))$ by length. Then for any root $\rho$ and twist $\zeta$,
$|\zeta z-\rho|\ge(1+|\rho|)/(20(D+1))$ by the reverse triangle inequality, splitting at $|\rho|=4$. The leading coefficient in modulus times $\prod_\rho(1+|\rho|)$ dominates every coefficient. Each twist value is therefore at least $e^{-O(D\log(2D))}$ in modulus. Evaluate the cleared product at this $p$ and $Y=z^d p^r/(p-1)\le6^d$ to get the claimed norm bound. On hit rows the clearing monomial and other twists together cost at most $e^{O(dDB)}$. This proves the one-row assertion for $Z$ as well.

Finally the tuple induction loses at most a factor $e^{O(mB)}$ per specialization. Start with a norm-one coefficient polynomial and retain the guaranteed lower bound at each step outside at most $m-1$ bad choices per prefix. The total loss still fits $e^{o(X)}$. Exact zeros need only preservation of a nonzero coefficient at each step.

### 10.3 Two sufficient arithmetic statements

**Corollary 157 (reductions written and coordinator-checked, inputs open).** Either of the following conclusions would imply WSC, hence $\limsup_j J_j(k,1)<\infty$ at every fixed positive integer $k$.

1. For some fixed $d\ge3$, $0<\lambda<d-2$, $n\ge2$, $D\ge1$ and $\kappa>0$, consider growing lists of distinct primes with common $r$, $b_i=d a_i+r-1$, $\min p_i,\min a_i\to\infty$, $p_i=H^{o(1)}$, $P_i=p_i^{a_i}=H^{1+o(1)}$ as $H\to\infty$. Suppose every pair satisfies (389) with upper bound $H^{-d+\lambda}$. Require that on a subsequence a positive fraction of the ordered distinct $n$-tuples lie within $|F|\le H^{-\kappa}$ for one of $o(N)$ norm-one polynomials of individual degrees $\le D$ in the rows $(p_i,b_i,P_i/H)$. A common collection for the whole list is essential. Its coefficients may vary with the list.
2. Fix some $n\ge2$, $0<\varepsilon<n-1$ and $\eta>0$. For a primitive positive integer vector $U$ let $K=\max U_i$. For distinct primes $p_i\le K^\eta$ and positive integral labels $c_i$ with $p_i^{c_i+1}\mid U_i$ and $U_i/p_i^{c_i+1}\le K^\eta$, put
$$
 \mathcal P=U_1\prod_{i=2}^n|U_i\log p_i-U_1\log p_1|
 \prod_{i=1}^n p_i^{-v_{p_i}(U_i)}. \tag{391}
$$
   Require that the tuples with $\mathcal P\le K^{-\varepsilon}$ and $\log K\in[X/2,2X]$ lie on a bounded number of proper bounded-degree polynomial hypersurfaces in $(p_i,c_i,U_i)_{i\le n}$ homogeneous in the $U$ variables. The bounds are independent of $X$ and the primes. Coefficients may vary per slab.

**Proof.** The first input contradicts (390) summed over the collection, since $\log H=X/d$. For the second, given any ordered $n$-tuple of distinct rows from Proposition 155 take
$$
 D_*=\operatorname{lcm}_{i\le n}(p_i-1),\qquad U_i=D_* V_i,\qquad c_i=b_i.
$$
Here $D_*=e^{o(X)}$. A prime divisor of $D_*$ is absent from the $U_i$ whose $p_i-1$ realizes its maximal valuation. A prime outside $D_*$ cannot divide all $U_i$. Thus the vector is primitive. Each primary part contains $p_i^{b_i+1}=e^{X+o(X)}$, with possible extra factors from $D_*$. The log differences in (391) are $O(D_* X^3)$, so $K=e^{X+o(X)}$ and $\mathcal P\le K^{-(n-1)+o(1)}$. Homogeneity cancels the tuple-dependent common factor $D_*e^X$, reducing to (390) on the $Y$ rows. $\square$

If one allows $\gcd(U_i:i\le n)\le K^\eta$, homogeneity can be dropped. Thin so slowly that $\sum_{i\le N} L_i=o(X)$ and clear once across the list. Every subtuple gcd divides the common multiplier $D_*$ by distinctness of the primes. The change to $Y$ is now common to all tuples and preserves properness.

The gap in both statements is a **uniform** arithmetic estimate. A rational approximation to $L_i/L_j$ before root extraction has numerator and denominator of size $e^{X+o(X)}$ and error only $e^{-X+o(X)}$. Ordinary irrationality gives no suitable lower bound. After extraction one needs control at the moving targets in (389), or in (391) at moving places with logarithmic real coefficients. No algebraic-target approximation theorem is being applied here.

**A joint range at prescribed jump size.** In a jump of size $J\to\infty$ at fixed level take $3\le d=o(\sqrt J)$ and $D\ge1$ with
$$
 d^2D^2=o(J),\qquad dD^2\log J=o(J).
$$
By (328) the retained hits before taking residues have $\max L_i\ll X\log J/J$ and $J\ll X$ by exponent uniqueness. Thus $B\ll X\log J/J$ as $X/\log X$ is eventually increasing. The largest common residue retains $N\gg J/d$ rows. We have $dB=o(X)$, so $\log g_r(p_i)=O(B)=o(\log H)$ uniformly and (389) and the large digit bound still hold with this varying $d$. For fixed $n$, $m=(1+2dD)(D+1)=o(N)$ and $nmB=o(X)$. Even a collection of $o(J/(d^2D^2))$ polynomials of individual degrees $\le D$ in the $(p,Z)$ rows cannot account for positive density at tolerance $e^{-\kappa X}$. The exponent in this last tolerance is measured against $X$, which is $d\log H$.

### 10.4 Counting with selected radii

**Theorem 158 (conditional, written, coordinator-checked).** Assume $M(S)<\infty$ at every fixed radius and $\mathsf F$. Use $A(t)$ with center included as in §9.5. Let $B_j\ge1$ be any valid constant in (377) for $W$ with $\rho=\Lambda+1/j$, and write
$$
 K_j=2+jB_j,\quad
 E(S)=\inf_{j\ge1,\ K_j\le S/4}
 \left(\frac1j+\frac{K_j(1+M(10K_j))}{S}\right).
$$
This is decreasing in the weak sense and tends to zero by fixing $j$ first. Choose $R\ge2$ and **any finite nonempty list** of dyadic tests $t_0,\ldots,t_{k-1}\ge2$ with $t_0\le R$. Set $t_k=H_*\ge\max(1,M_2(2R))$ as a target only. Define
$$
 \delta=E(\min_{i<k}t_i)+\sqrt{\max_{i<k} A(t_i)},\qquad
 F_*=\sum_{i<k} A(t_i)\left(1+\frac{\log t_{i+1}}{\log t_i}\right).
$$
Uniformly as $\delta\to0$,
$$
 \boxed{F_*\gg\log(1/\delta).} \tag{392}
$$
In particular, given finite local counts, bounded cost on any cofinal sequence with $\max A(t_i)\to0$ proves WSC. This needs no estimate for $E$ since $A(t)\ge1/t$. All lists of radii, including their lengths, are chosen before the height limit.

**Proof.** Throughout use the higher extremal lists of §9.4 with coordinates $x_i=W_i$, mass $m$, span $m/\Lambda+o(m)$ and maximal weight $o(m)$. Sample a root with probability $w_f/m$. A subset in length $s$ with weights at most $v$ costs $O(s+v)$ in mass by (377). For fixed $S$ the height upper limit of the probability of mass below $(3\Lambda/2) S w_f$ in the closed interval of radius $S w_f$ is $O(E(S))$. Here is the quantitative argument. For $K=K_j\le S/4$ discard roots having for some $s\ge S w_f$ an $h$ within $4s$ with $w_h\ge s/K$. Each $h$ sees at most $M(4K)+1$ such roots of weight at most $K w_h/S$. Discard roots within $S\max w_i$ of either end at cost $o(m)$. Among remaining deficient intervals select disjoint ones in decreasing order of radius. Their triples cover the deficient roots, each charged weight at most the selected radius, so the deficient mass is $O(\sum s)$ over selected radii. A complementary gap of length $g$ next to a selected interval of radius $s$ has maximum weight $\le(s+g)/K$ by the exclusion at radius $s+g$. Charge it to one such neighbor. Apply (377) on each gap to bound its mass by $(\Lambda+1/j)g+(s+g)/j$. Each selected interval serves at most two gaps. Comparing with the total extremal mass gives $(\Lambda/2)\sum s\ll m/j+o(m)$. This includes the trivial case of no deficient intervals. Take the infimum after the height limit.

For any $u\ge1$ and dyadic $2\le t\le S u$, a useful recentering bound is
$$
 \sum_{\substack{|x_i-x_f|\le S w_f\\ u\le w_f/w_i\le ut}} w_i
 \le 6 A(t) S w_f. \tag{393}
$$
Choose a heaviest remaining member $h$, charge everyone remaining within $t w_h$ to it and delete them. The charge is at most $2A(t)t w_h$ eventually by the definition at the new center, since all weight ratios in the group are at most $t$. The intervals of radii $t w_h/2$ selected this way have disjoint interiors and lie in length at most $3S w_f$. With physical radius $2S w_f$ the same argument gives constant 10.

For a dyadic test $S$, the probability of a neighbor heavier than $S w_f$ inside $S w_f$ is $O((M(1)+1)/S)$ by reversing the count. The mean mass of neighbors $w_f<w_h\le S w_f$ there divided by $S w_f$ is the root mean of
$$
 B(h)=\frac1S\#\{f:w_h/S\le w_f<w_h,\ |x_f-x_h|\le S w_f\}.
$$
Expand $\mathbb E B^2$ and order pairs $f,j$ with $w_j\le w_f$. Common $h$ cost $O(S w_j)$ by packing. Necessarily $w_j\ge w_f/S$ and $|x_j-x_f|\le2S w_f$. Thus
$$
 \mathbb E B^2\ll\frac1{Sm}\sum_f
 \sum_{\substack{w_f/S\le w_j\le w_f\\|x_j-x_f|\le2S w_f}}w_j
 \ll A(S)
$$
by (393). Cauchy and Markov give, outside root mass fraction $O(E(S)+\sqrt{A(S)})$ in height upper limit, at least $\Lambda S w_f$ mass with $w_i\le w_f$ in this interval. All constants are uniform for the fixed failure sequence.

Suppose contrary to (392) that $F_*=o(\log(1/\delta))$. Replace $t_i$ by a run of $r_i=\lceil\log(4t_{i+1})/\log t_i\rceil$ copies, each of cost $A(t_i)$. Total cost is at most $3F_*$. Fix $\gamma>0$ with $6\gamma<\Lambda/2$. Each run costing more than $\gamma/2$ forms a block by itself, split greedily into consecutive chunks costing at most $\gamma$. In each remaining string of runs, group whole consecutive runs greedily up to cost $\gamma$ per block, one chunk per block. The number of chunks is $n=O(1+F_*)$ since individual costs are $o(1)$ and only the last chunk of each split run or remaining string can cost less than $\gamma/2$.

In each chunk use physical radius $S w_f$ where $S$ is the first test of the chunk. Let $P$ be the product of its repeated tests. Remove weight ratios $w_f/w_i$ in $[1,P]$ in successive bands $[u,ut]$, starting with $u=1$ and replacing $u$ by $ut$ after each test. Always $t\le S u$, since at a change of test the previous full run has product at least $4t$. For a split run the test is constant. By (393) the loss is at most $6\gamma S w_f$. Thus outside the exceptional fraction just bounded, eligible children within the radius and with ratio $>P$ have mass at least $(\Lambda/2)S w_f$.

Define success backwards from all terminal vertices. A sender at chunk $j$ succeeds if at least $(\Lambda/4)S_j w_f$ eligible mass succeeds at the next step. At a nonexceptional failure its ball contains at least this much next-failure mass. Select disjoint such balls in decreasing radius. The failed roots charged to a selected ball lie within twice its radius with weights at most the selected weight, so they cost $O(S_j w_f)$ by packing. Disjointness gives the recurrence for the height upper limits of failure probabilities
$$
 u_j\le C(E(S_j)+\sqrt{A(S_j)})+C u_{j+1},\qquad u_{n+1}=0. \tag{394}
$$
In particular $u_1\le C_1^n\delta=o(1)$, so there is a successful initial root.

Follow one successful path until the last block. Within any block the multiplier is constant across chunks, so physical radii contract by at least the factor $T=\min_{i<k}t_i$. Over a whole block the weight decreases by at least four times the next first multiplier, so the first physical radius of the next block is at most $1/(4T)$ of the current first radius. Two geometric sums put every terminal point within $2R w_{\rm initial}$ for large $T$.

Branch only in the last block of $q$ chunks, with common multiplier $S$. At each of its first $q-1$ steps select disjoint closed intervals of radii $2S w_i$ among successful eligible children, heaviest first. The mass charged to one selection is $O(S w_i)$ by packing within $4S w_i$, so selected children have total weight at least $c_0 w_f$ for some fixed $0<c_0<1$. The expanded intervals nest inside the corresponding expanded parent interval since $P\ge2$. At the last step keep **all** successful eligible children. Distinct parents have disjoint intervals, hence distinct children. Total terminal mass is at least $(\Lambda/4)S c_0^{q-1} w_{\rm start}$ with start at this last block. Each endpoint has weight at most $w_{\rm start}/(4H_*)$ by the final full run. Thus there are at least $\Lambda S c_0^{q-1}H_*$ distinct lighter higher neighbors of the initial root. As $\delta\ge1/\sqrt T$ and $q\le n=o(\log(1/\delta))$, the multiplier of $H_*$ tends to infinity. This contradicts $M_2(2R)$ at sufficiently late height and proves (392). $\square$

**Corollary 159 (written, coordinator-checked).** Assume finite $M$ at fixed radii. Any of the following suffices for WSC.

* Along cofinal dyadic $R$, $A(R)\to0$ and $A(R)\log_R\max(1,M_2(2R))=O(1)$.
* For $T_j=R^{2^j}$ put
$$
 b_\epsilon(S)=\min_{\substack{2\le t\le S,\ t\ {\rm dyadic}\\ A(t)\le\epsilon}}
 A(t)\frac{\log S}{\log t},\qquad \min\varnothing=+\infty .
$$
  Along cofinal $R$ with $\epsilon\to0$, $\sum_{j:\,T_j\le\max(R,M_2(2R))} b_\epsilon(T_j)=O(1)$.
* There are dyadic $t_i\to\infty$ with $\sum_{i\ge1}A(t_i)(1+\log t_{i+1}/\log t_i)<\infty$.
* Under hypothetical failure, suppose for some $a>0$ and dyadic $t_i\to\infty$ one can ensure
$$
 E(t_i)+\sqrt{A(t_i)}\ll i^{-a},\qquad
 \sum_{i\le l} A(t_i)(1+\log t_{i+1}/\log t_i)=o(\log l).
$$
  This last test allows a divergent sum. It uses the density modulus, without a prescribed growth bound for $M_2(2R)$.

**Proof.** The first uses one test. For the second let $J$ be the last included index, and choose the smallest minimizing test at each index. Compress consecutive equal choices to one test. If its last index is $m$, the next choice is at most $T_{m+1}$, using target $H_*=T_{J+1}$ at the end. Its contribution to $F_*$ is at most $3b_\epsilon(T_m)$. Conversely for any path with $A(t_i)\le\epsilon$ ending at $H_*\ge\max(R,M_2(2R))$, charge each $T_j<H_*$ in the sum to its first crossing $t_i\le T_j<t_{i+1}$. Their log sum per crossing is at most $2\log t_{i+1}$. Equality $T_j=H_*$ costs at most twice its predecessor by $b_\epsilon(S^2)\le2 b_\epsilon(S)$, or for $H_*=R$ use the first test reaching $R$ from below, with $t_0=R$ handled directly. Thus these costs agree within absolute factors after optimization with that target constraint.

For the third take any sufficiently late starting index and a finite prefix of the remaining tests reaching beyond the finite count at twice the starting radius. Apply (392) as the starting index increases. For the last assertion use (394) on such prefixes. If $i_j$ is the index of the first test of chunk $j$, the grouping gives
$$
 j\ll 1+\sum_{i\le i_j}r_i A(t_i)=o(\log i_j)
$$
uniformly as the starting index tends to infinity. This includes a partially consumed large run, charged at its full cost. Hence $\sum_{j=1}^n C^j i_j^{-a}=o(1)$ by geometric domination, giving success. Also $q\le n=o(\log i_n)$ and $S=t_{i_n}\gg i_n^{2a}$ from $A(S)\ge1/S$. The final count contradiction still applies. $\square$

**Extension.** In the last test put $\delta_i=E(t_i)+\sqrt{A(t_i)}$. It suffices that $\delta_i\to0$ and the partial sum through $i$ be $o(\log(1/\delta_i))$. Indeed $j=o(\log(1/\delta_{i_j}))$ gives $\sum C^j\delta_{i_j}=o(1)$ and $S\ge\delta_{i_n}^{-2}$ gives the terminal contradiction in exactly the same way.

### 10.5 Two integer progressions at one height

**Proposition 160 (written, coordinator-checked).** Let $X\to\infty$, $B=X/A$ sufficiently large, $A\ge1$. Consider higher integer hits $q,b\ge2$ in $|W-e^X|\le e^{(1-\delta)X}$, $\delta>0$ fixed, retaining one sample per exponent. Suppose $b\in[A,2A]$ is confined to one residue modulo $g$ and $q$ to one residue modulo $h$, for arbitrary positive integers $g,h$. Put
$$
 M_*=\log(2+A/(gB)),\qquad V=\max(1,\max\log(q/h)).
$$
For positive integers $m,n$ and $d=mn\ge2$, take a sufficiently small absolute $c>0$ and sufficiently large $t_0$. If
$$
 m/B\le c,\quad M_*\le cnt,\quad V\le cmt,\quad t\ge t_0,\quad
 d(t+\log(2A))=o(X), \tag{395}
$$
then any group with $\log q$ spread at most $m e^{-t}$ has $O(d)$ hits.

**Proof.** Write $u=\log q/B$, $x=b/A$. At samples, $u\in[1/3,2]$ eventually and
$$
 x=\psi(u)+O(e^{-\delta X}/X),\qquad
 \psi(u)=\frac{X-\log(Bu)+\log(1-e^{-Bu}+Bu e^{-X})}{Xu}
$$
by inversion. On a fixed complex neighborhood $\psi$ is close to $1/u$ with its first derivative for large $X$, uniformly for the indicated $B\le X$. On small disks it is bi-Lipschitz with absolute constants by bounding derivative variation, and samples are separated by $\gg1/A$ in $u$ since their exponents differ.

Fix one sample $u_0$ and $q_0=e^{Bu_0}$. Take the columns $\xi^i Q^j$ for $0\le i<m$, $0\le j<n$, with
$$
 \xi=(B/m)(x-\psi(u_0)),\qquad Q=(q-r)/h,\quad 0\le r<h
$$
where $r$ is the base residue. If any $d$-row determinant is nonzero its modulus is at least
$$
 \prod_{i<m}[i!(gB/(Am))^i]^n\ge e^{-O(dm M_*)}.
$$
Indeed use the integral columns $\binom{(b-b_0)/g}{i}Q^j$ with exponent residue $b_0$ and triangular change of basis. The last bound uses $\sum_{1\le i<m}i\log(m/i)=O(m^2)$.

On $|u-u_0|\le100m/B$ the corresponding analytic columns using $x=\psi(u)$ have modulus at most $\exp(O(m+n(V+m)))$ since $|\xi|=O(1)$ and $|Q|\le1+e^{V+100m}$. Divide by such a bound large enough to control the input derivatives up to polynomial factors. Taylor-expand in the disk coordinate to order $d-1$. The row remainder is $O((e^{-t}/100)^d)$ entrywise, including the sample input errors by (395). In the determinant, terms with repeated Taylor orders vanish. With $l$ remainder rows the total order is at least $dl+(d-l)(d-l-1)/2\ge d(d-1)/2$. The log upper bound is therefore
$$
 O(d\log(2d)+d(m+n(V+m)))-td(d-1)/2 .
$$
This contradicts the preceding lower bound by (395), choosing $c$ small then $t_0$ large.

Thus a nonzero polynomial of individual degrees $<m,<n$ vanishes on the sample pairs. Substitute $Q=(q_0/h)\eta-r/h$ **before** normalizing to coefficient norm one, and call the result $P(\xi,\eta)$. Put
$$
 F(u)=P((B/m)(\psi(u)-\psi(u_0)),e^{B(u-u_0)}).
$$
It is bounded by $e^{O(d)}$ on the same disk and by $e^{-\delta X/2}$ at every sample by (395). Its supremum on the disk of radius $10m/B$ is at least $e^{-O(m)}$. Indeed use $u=u_0+\mathrm i(\theta+2\pi l)/B$, $0\le l<m$, $0\le\theta\le2\pi$. The first coordinates have bounded modulus and separation $\gg |l-l'|/m$ while $\eta=e^{\mathrm i\theta}$. Interpolation in the first coordinate costs $e^{O(m)}$ by the factorial denominators $l!(m-1-l)!$ after scaling. Fourier coefficients in $\theta$ then recover every coefficient.

If there were $s=\lceil Kd\rceil$ samples, interpolate $F$ there with remainder on the outer circle. Each lies within $m/B$ of $u_0$. On the smaller disk the interpolation sum is bounded by $s(CA)^{s-1}e^{-\delta X/2}$ by node separation. The Cauchy remainder is bounded by $2e^{O(d)}(11/99)^s$ from the product of the $s$ distance ratios on the contour. For large fixed $K$ these contradict the lower bound. $\square$

**Consequences for $\mathcal W_X$.** One sample per higher exponent is automatic by integer spacing. In any progression $q=q_0+h j$ with $q_0,h$ positive integers and $0\le j\le X^C$, $C$ fixed, the number of higher integer hits is
$$
 \begin{aligned}
 &O_C(\log^2 X) &&\text{in the whole progression},\\
 &O_{C,K}((\log X/\log\log X)^2) &&\text{in any interval of ratio }K>1,\\
 &O_{C,\epsilon}(1) &&\text{in ratio }1+X^{-\epsilon}.
 \end{aligned}\tag{396}
$$
Here $\epsilon>0$ is fixed. If $q_0/h>X^{C+2}$ the log spread is at most $X^{-2}$, so at most one label occurs by the $O(X)$ derivative of the inverse exponent in $\log q\ge\log2$. Else $V\ll_C\log X$.

For $\log q\le C'\log X$ split $b$ dyadically, so $B\ll C'\log X$. Bounded $B$ gives boundedly many integer bases, each supporting at most one hit. For larger $B$ take $m=\lfloor cB/2\rfloor$, $n\asymp\log X$ and a sufficiently large fixed $t$ to meet (395) using $V\le 2B$. A bounded number of intervals of length $m e^{-t}$ covers the log range of that band. Sum $O(B\log X)$ geometrically. For larger bases omit $j=0$ at cost one. The log spread is $\le(C+3)\log X$, hence only boundedly many exponent bands occur by (252). Fix $t\ge t_0$ and take $m,n$ large constant multiples of $\log X$ so $m e^{-t}$ covers that spread. Choose $C'$ sufficiently large afterwards to ensure $m/B\le c$.

For fixed multiplicative width only boundedly many dyadic exponent bands occur. When $B$ exceeds a sufficiently large multiple of $\log X/\log\log X$, take $t=(\log\log X)/2$ and $m,n$ sufficiently large constant multiples of $\log X/\log\log X$. Below that cutoff and for large $B$ take $t=(\log B)/2$, $m\asymp B/\log B$, $n\asymp\log X/\log B$ with large constants. These choices meet (395) using $V\le2B$ in the second range. The allowed log spread eventually covers the width, and $B\log X/\log^2 B$ is within the stated bound. Finally take $t=(\epsilon/2)\log X$ and large fixed $m,n$ for the shrinking width, handling bounded $B$ separately. All uses have $d(t+\log(2A))=o(X)$.

Without a base progression constraint, a subinterval of $[A,2A]$ of length $Ae^{-t}$ for sufficiently large $t$ has
$$
 O\big((1+B/t)(1+M_*/t)\big)
$$
samples. For $t>\log A$ this follows by integrality. Otherwise use (395) with $t/2$ and $m=1+\lceil C_0 B/t\rceil$, $n=1+\lceil C_0 M_*/t\rceil$, $C_0$ sufficiently large. The log spread is $O(Be^{-t})$ by the inverse derivative bound, $V\le2B$, and the small-order requirement follows from $A\to\infty$ and $\log^2(2A)/A\to0$. Bounded $A$ or $B$ is immediate.

### 10.6 Small integer relations and repeated real relations

**Proposition 161 (written, coordinator-checked).** Take a higher hit $(q_0,b_0)$ in $\mathcal W_X$ with $L=\log q_0\to\infty$ and $N=X/L^2\to\infty$. Use higher integer hits with $|\Delta_i|=|b_i-b_0|\le T$, $T\ge1$. There is an absolute $c>0$ such that for integers $1\le r\le\min(L,\log N)/100$ and integer coefficients $c_i$ of total absolute value $H$,
$$
 HT^{r+1}\le cN,\qquad
 \left|\sum_i c_i q_i\right|\le \frac{c q_0}{r!N^r}
 \quad\Longrightarrow\quad
 \sum_i c_i\Delta_i^j=0\quad(0\le j\le r). \tag{397}
$$

**Proof.** Assume $H\ge1$. Put $v=\log(q/q_0)$ and $z=(b_0-b)/N$. The analytic inverse exponent at $L+v$ is
$$
 b(v)=\frac{X-\log(L+v)+\log(1-e^{-L-v}+(L+v)e^{-X})}{L+v}.
$$
On $|v|\le L/8$, using $b_0=b(0)+O(e^{-X/2})$, the map $(b_0-b(v))/N$ is
$$
 \frac{v}{1+v/L}+O(|v|\log L/X+e^{-X/2})
$$
since the derivative of the correction to $X/(L+v)$ is $O(\log L/L^2)$. For $|z|\le L/16$ the unperturbed equation has one simple root $v_0=z/(1-z/L)$ and modulus of its left side minus $z$ on the contour at least $L/9-L/16$. The argument principle under straight-line perturbation gives one simple root $v(z)$, analytic there. Inverting the fractional linear part gives $v-v_0=O(|z|\log L/X+e^{-X/2})$ by absorption. The real samples are on this branch up to $O(e^{-X/2})$ since $T/N\to0$, the inverse exponent is decreasing for positive solutions by monotonicity of $W$, and the sample errors are $O(X^3e^{-X})$. Thus $q_i/q_0=F(-\Delta_i/N)+O(e^{-X/2})$ for $F=e^{v(z)}$.

Set $G=e^{v_0}$, $a_j=[z^j]G\ge1/j!$ by positivity. For $1\le j\le r$, Cauchy's estimate at radius $j$ gives
$$
 j!\,|[z^j](F-G)|
 \ll \sqrt j\, e^{2j^2/L}(j\log L/X+e^{-X/2})=o(1)
$$
uniformly by Stirling and $j\le\min(L,\log N)/100$. The same contour bounds the tail beyond degree $j$ by $o(1)|z|^{j+1}/j!$ for $|z|\le T/N$, by the geometric series. At $j=0$ use radius one. From $(1-z/L)^2G'=G$ we have
$$
 (j+1)a_{j+1}=(1+2j/L)a_j-(j-1)a_{j-1}/L^2\qquad(j\ge1),
$$
so $a_{j+1}\le2a_j$ for all $j$ and the tail of $G$ is $O(a_j|z|^{j+1})$. Induct through the moments. After lower moments vanish, divide by $q_0 a_j/N^j$. The next integer moment times $1+o(1)$ has modulus $O(c+HT^{j+1}/N)+o(1)$. The sample errors are harmless since $\log(r!N^r)=O(\log^2 N)=o(X)$. Take $c$ small. $\square$

For fixed $h$ and $T\le c_h N^{1/(h+1)}$ distinct $h$-multisets of the hits have base sums separated by $\gg_h q_0/N^h$. Equality of the first $h$ power sums determines the exponent multiset by Newton's identities. More generally $d+1$ hits cannot have $|q_i-v_i\cdot\theta|\le c_d q_0/(MN)^d$ for integer $v_i$ of dimension $d$ and maximum norm $\le M$, $M\ge1$, when $M^dT^{d+1}\le c_d N$. Use a minimal dependent subset and signed minors of independent columns to get a nonzero relation of total mass $O_d(M^d)$, then (397) and Vandermonde.

If $2T+1\le c_0\log N/\log\log N$ and there is a second hit, then $L\ge\log(N/T)-O(1)$ by integer spacing and the bounded derivative of $F$ near zero. For small fixed $c_0$ one may take $r=\lfloor2T\rfloor$ and $H\le\sqrt N$. Thus no nonzero exact relation of that mass occurs, by Vandermonde on at most $r+1$ labels. For fixed $r$ and $T=N^{o(1)}$, the presence of $r+1$ hits forces $q_0\ge N^{r-o(1)}$. Indeed for $M=\lfloor cN/((r+1)T^{r+1})\rfloor$ all sums with those $r+1$ coefficients in $[0,M]\cap\mathbb Z$ differ, so $(M+1)^{r+1}\le1+2(r+1)Mq_0$.

**Proposition 162 (written, coordinator-checked).** Put $A=\sqrt X$ and use the inverse roots $U,y$ of §3.3. On $cA\le a\le CA$ with fixed $0<c<C$, take distinct increasing integral shifts $|h_i|\le H$ and real coefficients $\lambda_i$ fixed across starts, of maximum modulus one. Let $s$ count sign changes after deleting zero coefficients and $r=s+1$. If
$$
 r^2\log A+rH=o(A),
$$
then at most $s$ integral starts can satisfy
$$
 \left|\sum_i\lambda_i\,\frac{y_{a+h_i}}{y_a}\right|\le e^{-\sigma A} \tag{398}
$$
for fixed $\sigma>0$. The same holds for $U$ or for integer-hit ratios on common starts. Only the number of sign changes enters the bound.

**Proof.** We first prove positivity and an $e^{-o(A)}$ lower bound on every ordered $r$-row, $r$-shift minor. Write $t=a/A,\ \eta=h/A$ and $f(t,\eta)=U_{A(t+\eta)}/U_{At}$. Uniformly on a fixed complex neighborhood of the compact real band,
$$
 \log U_{A(t+\eta)}=A/(t+\eta)+O(\log A/A).
$$
Indeed writing this log as $(X+v)/(A(t+\eta))$ gives $v+\log(1+v/X)=\log(t+\eta)-\log A$, solvable by contraction on $|v|\le 2\log A$ there. Thus $f$ and its reciprocal cost $e^{O(H)}$ at real shifts.

Freeze real $t$ and change the shift coordinate to $w=t^{-2}-(t+\eta)^{-2}$. Its inverse chart contains $|w|\le4\rho$ for a uniform small $\rho>0$. At fixed $\eta$ write
$$
 f(t+u/A,\eta)/f(t,\eta)=e^{uw}D(u,w).
$$
On $|u|\le2r/\rho$, $|w|\le3\rho$ we have $|D-1|\ll_\rho r^2/A$ by Taylor expansion of the leading term and a Cauchy bound $O_\rho(r\log A/A^2)$ for the residual variation. Use the norm $\|\sum a_l w^l\|_\rho=\sum |a_l|\rho^l$. The coefficient of $u^k$ in $D-1$ has norm $\ll_\rho(r^2/A)(\rho/(2r))^k$. Convolution with $e^{uw}$, using $j!/(j-k)!\le r^k$, shows
$$
 \left\|A^{-j}\frac{\partial_t^j f}{f}-w^j\right\|_\rho
 \ll_\rho(r^2/A)\rho^j\qquad(0\le j<r).
$$

Take initial divided differences in the ordered $w_i$ of the normalized derivative matrix, column $k$ using its first $k+1$ nodes, indexing from zero. Multiply column $k$ by $\rho^k$ and row $j$ by $\rho^{-j}$. For normalized monomial $(w/\rho)^l$ the scaled column value is zero for $k>l$, one for $k=l$, and otherwise bounded by $\binom lk\epsilon^{l-k}$ with $\epsilon=\max |w_i|/\rho=O(H/A)$. This follows by divided differencing the geometric series $(1-wz)^{-1}$, giving $z^k/\prod_{i\le k+1}(1-w_i z)$ with nodes indexed from one. The off-diagonal row sum is $o(1)$ even for $l\ge r$, by summing $(e(r+1)\epsilon)^p$ for $p=l-k\ge1$. Thus the scaled matrix is identity plus $o(1)$ in maximum row sum norm. Every leading determinant is positive by deformation to the identity and between $e^{-O(r)}$ and $e^{O(r)}$ by eigenvalue bounds.

Let $W_j$ be the leading Wronskian of $j$ columns, $V_j=\prod_{a<b\le j}(h_b-h_a)$, $W_0=V_0=1$. Undoing the scalings gives
$$
 W_j=\left(\prod_{i\le j}f_i\right)V_j e^{O(r)}
       \prod_{a<b\le j}\frac{w_b-w_a}{\eta_b-\eta_a}.
$$
Each slope has log modulus $O(1)$ and is positive. Repeat the row integration of Theorem 156. The first pivot is $f_1$, and after $j\ge1$ eliminations it is $W_{j+1}W_{j-1}/W_j^2$, by iterating the Wronskian identity there. In each pivot only $O(r)$ slope factors remain and the function ratio costs $e^{O(|h_{j+1}-h_j|)}$. The constant $V$ ratios telescope with multiplicities $r-j$ to $V_r\ge1$ even though pivot arguments vary. Thus all pivot products are bounded below by $e^{-O(rH+r^2)}$. Integrating successive Vandermondes gives the start Vandermonde divided by $\prod_{j<r}j!$, by the same row operation on monomials. Start spacing is at least $1/A$. This proves the claimed positive lower bound. Cofactors cost $r!e^{O(rH)}=e^{o(A)}$. The ratio perturbations passing to $y$ or integer hits are $e^{-\Omega(A)}$ by §3.3 and the pure root equation, preserving both estimates by multilinearity.

On $r$ putative starts take a maximal coefficient. Choose the last shift of every sign run strictly to its left and the first shift of every run strictly to its right, omitting its own run. Append the column of relation values to these $s$ ordered pivot columns. Expansion in that column bounds the determinant by $r e^{-\sigma A+o(A)}$. By linearity the pivot terms vanish and all remaining nonzero terms have the same sign. Exactly one pivot is crossed per intervening sign change from the maximal coefficient, and every ordered minor is positive. The maximal term alone costs at least $e^{-o(A)}$, impossible. $\square$

In particular any $r$-shift grid under this size budget has nonsingular base matrix on $r$ distinct common hit starts. Positive density $\delta$ in a compact band forces such grids of order $r=\lfloor c_\delta\log A\rfloor$ for sufficiently small $c_\delta>0$. Average over $M=\lceil4r/\delta\rceil+1$ consecutive candidate shifts on interior starts. There are on average at least $\delta M/2$ hits, hence a positive proportion of starts have $r$ hits. One subset occurs $\gg_\delta A/2^M\gg r$ times. This forces rank on common starts, while (398) leaves coefficients varying from start to start unresolved.

### 10.7 A metric test of the missing uniformity

**Proposition 163 (barrier and model result, written, coordinator-checked).** Keep the prime labels and weights $w=\log q$ and set $W_\theta(q,b)=W(q,b)e^{\theta/\log q}$. WSC for these deformed positions holds outside a set of real parameters of Hausdorff dimension zero. Yet a dense countable intersection of open sets admits arbitrarily accurate high **pairs** with both bases and exponents diverging.

**Proof.** Fix $|\theta|\le K$, $0<\delta\le1$, $B>1/\delta$, and consider distinct pairs with $b,c\ge B$ and
$$
 X=\log W_\theta(p,b),\qquad
 |\log W_\theta(p,b)-\log W_\theta(q,c)|\le X^3 e^{-\delta X}.
$$
For $n=\lfloor X\rfloor$ there are $\le e^{2n/B+O_K(\log n)}$ candidates since the exponents are $O_K(n)$ and bases $O_K(e^{n/B})$. At $z=1/\log p$ inversion gives
$$
 b=Xz+z\log(z(1-e^{-1/z}))-\theta z^2+O_K(ne^{-n}).
$$
Use the same expression for the second member with its own log height. The nonlinear part has derivative $O_K(\log n)$ on $[1/(2n),1/\log2]$. Thus if $b\ne c$ the two reciprocal logs differ by at least $1/(2n)$ eventually. For equal exponents the derivative of $\log W_\theta(q,b)$ in $L=\log q$ is
$$
 \frac b{1-q^{-b}}-\frac1{q-1}+\frac1L-\frac{\theta}{L^2}.
$$
It is at least $b/2$ at sufficiently high $q^b$, uniformly on intervals between candidate bases for large $n$. Integer spacing gives log separation $\gg_K e^{-n/B}$, too large. For unequal exponents the log difference is affine in $\theta$ with slope the reciprocal-log difference. Each possible pair therefore costs a parameter interval of length $O_K(n^4 e^{-\delta n})$. The sum of the $s$th powers of these lengths for $n\ge n_0$ tends to zero as $n_0\to\infty$ when $s>2/(B\delta)$.

Now suppose the deformed WSC fails with span $l\le C D$, where $D$ is total weight, and take $T=\max W_\theta$, $X=\log T$. If fresh count diverges, its mass is $o(l)$ by §5.6 since the deformed fresh derivative $e^{\theta/L}(L+1-\theta/L)$ is asymptotic to the original. Otherwise along a bounded-count subsequence it is $O_K(X)$. Thus $D\ll X+D_{\rm high}$. Higher bases are $O_K(\sqrt T)$, all exponents $O_K(X)$, giving $D\ll_K\sqrt T X^2$ even before excluding repeated bases. Hence $l=o(T)$. For a fixed higher exponent successive positions near $T$ are spaced by $\gg_K\sqrt T$ by the derivative estimate. This gives $O_{K,C}(X^2)$ hits per exponent, so $D\ll_{K,C} X^4$. Repeating the spacing bound gives at most one hit per higher exponent, hence $D\ll_{K,C} X^2$. Higher count must diverge since bounded higher count would give $D=O(X)$ while each of the diverging fresh events near $T$ costs $\sim X$. Select two higher events with exponents tending to infinity. They pass the pair test for $\delta=1$ and every fixed $B$ eventually. Sending $B\to\infty$ and taking the countable union over integral $K$ proves the dimension claim.

Conversely, for any integer $N>0$ the condition that some $p,q,b,c>N$, $p\ne q$, give $X>N$ and log difference $<e^{-NX}$ in absolute value is open and dense. In any open interval fix an interior $\theta$ and two distinct primes above $N$. The difference has the form $b\log p-c\log q$ plus a fixed shift and a term tending to zero with $b,c$. The first two terms together can approach zero with arbitrarily large positive $b,c$ since $\log p/\log q$ is irrational. Indeed pigeonholing multiples modulo one gives arbitrarily small nonzero rotation steps in one orientation or the other, whose finite repetitions from any late start form arbitrarily fine nets. The fixed nonzero slope then gives exact equality nearby. Nested closed intervals inside these open dense sets prove density of the intersection. This concerns pairs only and does not decide the original parameter $\theta=0$. $\square$

### 10.8 A four-point test with an explicit sign

**Proposition 164 (written, coordinator-checked).** Fix $d$ as in §10.1 and a positive integer $D$ as in §10.2. On any $(D+1)^2$ of the rows $(p_i,Z_i)$ let $Q$ be the largest of **these** primes. Some evaluation of any norm-one polynomial of individual degrees $\le D$ has modulus at least $Q^{-C_{d,D}}$. In particular for $d=3$ take any four rows in increasing prime order. With $\Delta(p)=\prod_{i<j}(p_j-p_i)$ on these four rows, eventually
$$
 \det[\,1,\ p_i,\ Z_i,\ p_i Z_i\,]_{i=1}^4
 \ \le\ -c Q^{-5}\Delta(p),\qquad
 \max_{i\le4}|\alpha+\beta p_i+\gamma Z_i+\delta p_i Z_i|>Q^{-8} \tag{399}
$$
for an absolute $c>0$ and all coefficient vectors of maximum modulus one. The determinant sign is unchanged on replacing $Z_i$ by the **integers** $P_i$.

**Proof.** The model for $Z_i$ is $z(p_i)$, where $z(x)=((x-1)x^{-r}/\log x)^{1/d}$. Its relative error is $O_d(X^3 e^{-X})$. In $t=\log x$ the monomial columns of this model are
$$
 e^{(u+(1-r)v/d)t}t^{-v/d}(1-e^{-t})^{v/d},\qquad 0\le u,v\le D.
$$
After removing the final factor the columns are analytically independent by ordering the exponential rates then the powers of $t$. The pairs of rates and powers are distinct. Factoring these leading functions from the Wronskian columns leaves a nonzero polynomial in $1/t$ for each initial Wronskian, by analytic independence as in Theorem 156. Restoring the last factor incurs only $O_{d,D}(e^{-t})$ in the factored determinant. Thus all initial Wronskians and reciprocals are bounded by powers of $Q$ on this interval. The row integrations of Theorem 156 with spacings $\ge1/Q$ give inverse norm at most a power of $Q$. Since $\log Q=o(X)$ the sample errors are smaller than any such inverse power. This proves the first assertion.

For the explicit constants take derivatives in $x$ for columns $1,x,z,xz$. Their leading Wronskians are $1,1,z''$ and $3(z'')^2-2z'z'''$. Write $a=(1-r)/3$. If $a\ne0$, for $1\le j\le3$ we have $x^j z^{(j)}/z\sim a(a-1)\cdots(a-j+1)$. For $a=0$ these ratios are asymptotic to $(-1)^j(j-1)!/(3\log x)$, by differentiation of $(1-1/x)^{1/3}(\log x)^{-1/3}$. Thus the fourth Wronskian divided by $(z'')^2$ tends to $(a+1)/(a-1)<0$ in all three cases, and $z''$ has fixed sign and modulus $\gg Q^{-5/2}$ throughout the interval. After two differences and integrations, the remaining two-node determinant at $u<v$ has columns $z''$ and $xz''+2z'$. It equals
$$
 z''(u)z''(v)\int_u^v\left(3-\frac{2z'z'''}{(z'')^2}\right)\,dx .
$$
The integral is at most $-c(v-u)$. Integrating the Vandermondes as in Proposition 162 therefore gives the stated negative bound for the model. Integer spacing gives $\Delta(p)\ge1$, so perturbation preserves it with a smaller absolute constant. The columns have sizes $O(1),O(Q),O(Q^{1/3}),O(Q^{4/3})$, hence cofactors are $O(Q^{8/3})$. Inversion gives a lower bound $\gg Q^{-23/3}>Q^{-8}$ eventually. Finally integer rescaling multiplies the determinant by $H^2$. $\square$

**Scope.** This makes one possible arithmetic goal quite concrete. In a hypothetical failure every quartet of the retained cubic convergents passes the same strict sign test. A proof using their integral prime powers that forces even one nonnegative determinant, or one fit at the tolerance in (399), in any sufficiently large such family would suffice. These are sufficient targets only. The sign itself is forced already by real approximation to the displayed curve. A sign argument using just the shape of the curve cannot prove existence of the contrary quartet.

### 10.9 Proof burden, checks and handoff

**Status.** NOT YET. The target is finite $\limsup_j J_j(k,1)$ for every fixed positive integer $k$ or a genuine prime-event counterexample. By §1.2 and (373), the exact missing assertion is $C_{\rm fin}=\infty$ and $\Lambda=0$. One must exclude both arbitrarily many very light neighbors at a fixed radius and a diffuse family of positive mass density. The latter can survive finite counts at every fixed radius. Before this round the test (381) used a global short-list exclusion and maxima across expanding bands. Theorem 158 and Corollary 159 allow selected tests with gaps, and quantify the dependence on the density error. The required estimates of local counts and masses for prime events are still absent.

**First arithmetic target.** A single argument at one height could address both cases. In a retained family from a jump, each ratio $p_j^{a_j}/p_i^{a_i}$ must approximate the corresponding quotient of cubic roots in (389) with exponent $3-o(1)$. The same $p_i^{a_i}$ is used on every edge through $i$. Try to exploit that shared integrality to bound the number of simultaneous approximants, allowing exceptional equations as in Corollary 157. In particular test whether an auxiliary determinant using divisibility by the actual prime powers forces a relation on some four rows at (399), where only inverse polynomial accuracy in the four primes is needed. A relation with coefficients chosen separately at each row gives no contradiction. The window used in this reduction is an enlargement. Excluding all such families is sufficient and may be stronger than WSC.

**Other active directions.** On the counting side, first address (305). With finite $M$, it suffices for example to find arbitrarily large dyadic $R$ with $A(R)$ small and $\log\max(1,M_2(2R))=O(\log R/A(R))$ along a sequence where $A(R)\to0$. Alternatively use (394) when successive radii have much better errors. A local estimate must account for the actual small weights in the original ball. In the compact band test the common-start constraints of Lemma 153 against the signed minors in Proposition 162. The present sign-change argument requires coefficients fixed across starts. Equations (395)–(397) need a supply of structured labels or small relations, which a sparse jump need not visibly provide. Proposition 163 leaves the specific parameter zero undecided. Reopen metric arguments with a pointwise estimate at that parameter. No separate computation or formalization is pending for a claimed solution.

**Method and corrections.** Direct Codex round with inherited model and reasoning settings. Three parallel research directions covered logarithms and moving exceptional equations, weighted counts and inverse incidences, initially targeting roughly 6–8 minutes per direction. Three independent readers examined these arguments after recovery, initially targeting about three minutes each. The logarithm and count readers checked the assembled arguments again and a further reader checked Proposition 164. The coordinator developed the prime-power convergent test, lifting to the roots, the propagation by disjoint failed intervals, the four-point calculation and the synthesis. The count review simplified branching to the last block and retained all children at the last step. The logarithm review supplied the sharper interpolation bound. The incidence review supplied the sign-change extension. The four-point review verified the two-node integral. The coordinator checked the decisive arguments. Reviews are internal, with no external peer review or Lean build. No call balance or credit meter was visible. Workspace interruptions were recovered from verified saves, without relying on unrecorded work.

In (391) an auxiliary label $c_i$ records divisibility. It need not equal $v_{p_i}(U_i)-1$ because another $p_j-1$ can contribute to the clearing factor. No irrationality exponent for moving logarithms was assumed. The proof of (395) normalizes after the change of base coordinate and retains one sample per exponent at broader tolerance. All three conclusions of (396) retain the progression-length assumption. The correction to (376) stands. The original paper is unchanged.

**Checks.** With SymPy, scripts/identities.py checked 2,916 cardinal derivative values for $1\le U,D\le4$, 363 alternant branching evaluations in sizes 2 through 5, 75 root elimination degree checks for $3\le d\le7$, and 72 coefficient recurrence identities for (397). It also checked the four-column Wronskian identity and the three limiting ratios $-2,-1,-1/2$ of §10.8. These are symbolic consistency checks. The asymptotic arguments and the existence of the requisite prime configurations cannot be certified by the finite tests.

**Persistence and files.** The incoming primary was backed up locally before consolidation. Sections 1–9 are byte-identical to it except for the continuation line in §6. The header, bottom line and numbering guide have been updated. The ledger records the new limitations. The protocol and Paper I.5 are unchanged by this append. The numbered sync helper was tested by push and read-back before research, restarted on recovery, and stopped after verifying the final save. The separate CP88 records, including preliminary calculations, discarded variants and all seven contributor and reader reports, are preserved at [this verified commit](https://github.com/LouisMlt/ca-contact-jumps/tree/2ce961657531205a3079575718ae704ec0a73de4/research/ongoing_checkpoint/recovery/CP88). Their working directory is retired from the live tree. Paths beginning with `CP88/` in the table are relative to `research/ongoing_checkpoint/recovery/` at `2ce961657531205a3079575718ae704ec0a73de4`. SHA-256 values refer to that pre-consolidation state. The outgoing hashes accompany the four-file ZIP.

| File | SHA-256 |
|---|---|
| `.scratch/alpha1-separation-CP87.md` | `7a84cb1a68806a8c66e74b2d41aec2e05f9b25ec610bafe23cbcb990aded3e8d` |
| `research/alpha1-separation.md` | `7a84cb1a68806a8c66e74b2d41aec2e05f9b25ec610bafe23cbcb990aded3e8d` |
| `research/alpha1-separation-failed-approaches.md` | `662fc4a90b25101a224c06b52c437f20e12c13d88f9bbdea346fd72db62bd369` |
| `research/open-math-research-protocol.md` | `8eafcb70e2bde25f13a5a87f714ceef4f55736eb98a2cfbb0675b2d54b6befda` |
| `research/paper1_5_alpha1.tex` | `e04fbf7f42b2d525933d24b890f57642d1e36d25302cb3f4ed59771114dff6b4` |
| `research/ongoing_checkpoint/recovery/scripts/sync.sh` | `0118226e8bb2c1a2e09005a2a269a2a2b2849f351c60912951e468766fc7e080` |
| `CP88/current-state.md` | `4fed85708fdb95c947baa466e0f7f868905dd853077421065dfc5d1e36a35edd` |
| `CP88/member-reports/count.md` | `b94e5c150d0376d1c4a86d7e7b93802408803701177099060a04fc906322d4f6` |
| `CP88/member-reports/incidence.md` | `376d2e48dccacfa0433463c30cdf0afdd052cb1ca5f5accbad2a0d8eba1e7609` |
| `CP88/member-reports/logs.md` | `e258b4765b1099d728fafe7887f5af4432decc0e9b63265f89ec919ce35d359e` |
| `CP88/member-reports/readcount.md` | `a61def33a85efa8bc24d3dc96055e8158642bc6de6a6c280059f700b469a966f` |
| `CP88/member-reports/readinc.md` | `2c6ad1515abd0b5002c187f08d689fc81447b115ceeeb4bc766b675b7562c728` |
| `CP88/member-reports/readlog.md` | `71092a739045aae98cab650e7f05597d84f42c9db8a0501753302c47181a5e50` |
| `CP88/member-reports/sign.md` | `68b5b57585781b89a974d04a64249cee151c13ef8c8168449b1bec6869794b1b` |
| `CP88/scratch/cover.md` | `3134f4ee2974f122fbc54e8f7095408a2cf9a25d3ecd84ce9508b5cbea6b458a` |
| `CP88/scratch/section.md` | `29c88727ae712e02dc2b294953d11eb8f958a9743989d620054c46e64f55b701` |
| `CP88/scratch/target.md` | `311d815d7dd18a083e0beecb7a0031a68537322aead429aace2fbdac12d55317` |
| `CP88/scripts/identities.py` | `2ee3039b0259892b052f87563ac99d9c3c2f53c6bfd7ee5224f1d235de80e1de` |

## 11. Checkpoint 89 — Congruences, ratio counts and translated patterns

### 11.1 What a single height must encode

Paper I.5 bounds the size and frequency of jumps. A putative exceptional sequence can still grow arbitrarily slowly. Sections 1–5 give an exact transfer to WSC and the independent counting criterion (304). The extractions of §§7–9 control returns and extremal mass. In particular (305) allows unbounded cardinality at negligible total relative weight. Section 10 gives a simultaneous approximation problem with both numerator and denominator restricted, and rules out certain exceptional equations. There is no supply theorem for those equations.

Here is a different necessary condition involving only integer arithmetic once a scale is specified. We replace each log by a rational argument of the **same** polynomial. Its values carry both an ordinary integer approximation and a separate congruence at 3. We can combine the columns before testing integrality. The resulting condition concerns a single residue map on a large box of integers.

**Theorem 165 (written, coordinator-checked).** Let $N$ be a large integer. Consider distinct primes $p_i>3$ and exponents $b_i\ge2$ with
$$
 p_i\le 2^{N/1000},\qquad 2^{N/2}\le p_i^{b_i}\le2^{2N}.
$$
Write $n$ for the number of primes and put
$$
 h_i=\frac{p_i-1}{p_i^{b_i+1}},\quad s=\lfloor N/10\rfloor,\quad
 m=\lfloor s/2\rfloor,\quad d=\lfloor s/20\rfloor,\quad
 a=\lfloor N/10\rfloor,\quad B=2^{\lfloor s/10\rfloor}.
$$
Use the columns indexed by $i<j$ and $0\le k\le d$. For an integer $\tau$ set
$$
 P_s(x)=\sum_{\nu=0}^s\binom{x}{\nu},\qquad
 A_{ijk}(\tau)=P_s(m+k+\tau(h_i+h_j)),\qquad
 D=s!\left(\prod_i p_i^{b_i+1}\right)^s.
$$
Assume these events are in $\mathcal W_X$ with $2^N\le T=e^X<2^{N+1}$. For **every** multiple $\tau$ of $3^a$ with $|\tau-T/\log 2|\le2^{N/3}$ and every integer vector $\sum|c_{ijk}|\le B$,
$$
 \sum c_{ijk}\,D A_{ijk}(\tau)\equiv0\pmod D
 \quad\Longrightarrow\quad
 \boxed{\sum c_{ijk}2^k(p_i p_j-1)=0.} \tag{400}
$$
In fact the antecedent forces both identities
$$
 \sum c_{ijk} A_{ijk}(\tau)=
 2^m\sum c_{ijk}2^k p_i p_j
 =2^m\sum c_{ijk}2^k. \tag{401}
$$

**Proof.** By construction $DA_{ijk}$ is integral. Write $L_i=\log p_i$. The identity $L_i/h_i=W_i+p_i L_i/(p_i-1)$ gives
$$
 T h_i=L_i+O(N^4 2^{-N}),\qquad
 \tau h_i=\log_2 p_i+O(N^4 2^{-2N/3}).
$$
All binomial arguments $x$ are between $s/3$ and $2s/3$. In this interval
$$
 |2^x-P_s(x)|\le|\tbinom{x}{s+1}|\le2^{-s/2}
$$
eventually. Indeed the binomial series at one has an alternating decreasing tail after order $s$, with the bound obtained first at radius below one and then by passage to the limit. With $l=\lfloor x\rfloor$ the first omitted term is at most $(l+1)!(s-l)!/(s+1)!$ by bounding each factor. Stirling gives the stated estimate since the binary entropy at $1/3$ exceeds $1/2$. Consequently $A_{ijk}$ differs from $2^{m+k}p_i p_j$ by $\le2^{-s/3}$ for large $N$. The left side in (401) is integral by the antecedent, and its difference from the middle is less than one.

For rational $z$ with denominator prime to 3, $\binom{z}{j}$ has denominator prime to 3 as well. Approximate $z$ modulo $3^b$ by nonnegative integers for $b>v_3(j!)$ and clear $j!$ to see this. For $z=\tau(h_i+h_j)$ and $1\le j\le s$ use $\binom zj=(z/j)\binom{z-1}{j-1}$. Vandermonde's formula gives
$$
 A_{ijk}(\tau)\equiv P_s(m+k)=2^{m+k}
 \pmod {3^{a-\lfloor\log_3 s\rfloor}}.
$$
Cancel $2^m$ using the first equality of (401). The integer on the right of (400) has modulus at most $B2^d(1+2^{N/500})<3^{a-\lfloor\log_3 s\rfloor}$. This proves both conclusions. $\square$

**Size of the test.** At any fixed sufficiently large $n$, put $M=\binom n2(d+1)$. The short vectors satisfying the congruence span dimension at least
$$
 M-\frac{\log D}{\log(1+\lfloor B/M\rfloor)}
 \ \ge\ (1-O(1/n))M \tag{402}
$$
for $N$ sufficiently large depending on $n$. Indeed some residue fiber in the integer cube of side $\lfloor B/M\rfloor$ starting at zero has at least $(1+\lfloor B/M\rfloor)^M/D$ points. Project its affine span injectively onto independent coordinates. Differences satisfy the required size bound and congruence. Use $\log D=O(nsN)$ and $\log(1+\lfloor B/M\rfloor)\gg s$. The span assertion needs no hits. A high-dimensional span can still lie inside the hyperplane in (400).

**Corollary 166 (sufficient arithmetic input, open).** It suffices to find one fixed sufficiently large $n$ such that, for every sufficiently large $N$ and every list satisfying the first two size bounds of Theorem 165, every string of $\lfloor2^{N/7}\rfloor$ consecutive multiples of $3^a$ in $[2^N,2^{N+2}]$ contains one $\tau$ and one short vector witnessing failure of (400).

Indeed (328) in an unbounded jump supplies any fixed number of primes and exponents with both minima diverging, $\max\log p_i=o(X)$ and $b_i\log p_i=X+O(\log X)$. Use $N=\lfloor X/\log2\rfloor$. The interval about $T/\log 2$ is interior to the stated range and contains the requisite string since $1/3-(\log_2 3)/10>1/7$. Excluding it settles both alternatives to WSC. This input is stronger than needed since the size conditions forget the location of the original window.

**Allowing unrelated tests in one congruence.** There is no need to use the same $\tau$ on two columns. Index the columns also by all the multiples in any one string inside $|\tau-T/\log 2|\le 2^{N/3}$, keeping $D$ unchanged. Equations (400) and (401) still hold for the combined congruence, by the very same termwise estimates. We may restrict further to **two subsets**, using their difference as $c$, and take any $M'\le B$ columns. In that case the short relations with entries $0,\pm1$ already span dimension at least $M'-\log_2 D$, by projection of a largest binary fiber. In particular with fixed $n$ and $M'=N^3$ this is $M'-O_n(N^2)$. It would suffice to find just two subset sums equal modulo $D$ with different sums of the labels $2^k(p_i p_j-1)$. The proof does not establish that the label sums vary in a fiber. For instance many different columns can carry the same label. The dimension argument alone allows every difference to preserve each label total.

**A separate divisibility check on the method.** In the central range of binomial arguments, the outside equality between the first and last sums of (401) already follows from the congruence at 3 and size, without hits. Indeed the difference, if integral, is divisible by $3^{a-\lfloor\log_3 s\rfloor}$ and is bounded by $2B(2^{2s/3}+1)$. Thus it is the comparison with the **middle**, prime-dependent sum that has to fail somewhere. Merely producing nonzero short relations is insufficient.

### 11.2 A ratio estimate across widely separated bases

**Theorem 167 (written, coordinator-checked).** Fix $0<\epsilon<1/8,\ \delta>0$. Use higher prime hits in one $\mathcal W_X$. Fix **any** $R>0$ and $1\le K\le X^{\epsilon/100}$. For a pair of hits $(p,u),(q,v)$ with $p<q$ write $L=\log p,\ M=\log q$. Allow each pair its own rational $\rho=d/e$, $1\le d,e\le K$ integral. Among pairs with
$$
 |M/L-R\rho|\le e^{-\delta X}, \tag{403}
$$
there are $O_\epsilon(1)$ satisfying at least one of
$$
 LM\le X^{1-\epsilon},\qquad M/L\ge X^{1/2+\epsilon},
 \qquad LM\ge X^{1+\epsilon}. \tag{404}
$$
The last region contributes at most one. For $K=1$ the same bounded count holds over the **entire** window. Replacing $M/L$ by $S(p,u)/S(q,v)$ has the same conclusion by (252) and the original window, decreasing $\delta$ if necessary.

**Interpolation fact.** Put $B=\lceil X^{\epsilon/16}\rceil$, $n=\lceil40/\epsilon\rceil$. Use $n$ pairs of positive rationals $(a_i,b_i)$ of respective logarithmic heights bounded by $H_1,H_2\ge1$. Suppose that for $X^c\ll E\ll X$ with some fixed $c>0$,
$$
 B^2H_1H_2=o(E),\qquad
 \log b_i=\alpha\log a_i+O(e^{-c' E})
$$
with fixed $c'>0$ and polynomially bounded $\alpha$. Set $N_j=\lfloor\sqrt{E H_{3-j}/H_j}\rfloor$. On the products $\Gamma$ with each generator exponent in $[0,B)\cap\mathbb Z$, some nonzero character $x^j y^k$ with $|j|\le N_1,\ |k|\le N_2$ must agree at two different exponent vectors.

To prove this assume injectivity for every such character. The $D=N_1N_2\sim E$ monomials $x^j y^k$, $0\le j<N_1,\ 0\le k<N_2$, have full rank on the pairwise products $\Gamma\Gamma$. Otherwise a nonzero polynomial $F$ of these degrees vanishes there. Strip off monomial factors. Its translates $F(g\cdot)$, $g\in\Gamma$, vanish on $\Gamma$ and include $F$. They share an irreducible factor. Indeed otherwise take a linear combination $G$ coprime to $F$ by avoiding finitely many proper linear conditions. In generic linear coordinates the first coordinate separates $\Gamma$ and both $y$-degrees equal the total degrees. The determinant over $\mathbb C(x)$ of $(A,C)\mapsto AF+CG$ in $y$-degrees $<\deg_y G,<\deg_y F$ into degrees below their sum is nonzero by coprimality. It is polynomial in $x$ of degree $\le2(N_1+N_2)^2$. At any common zero the specialized image is annihilated by evaluation at its second coordinate. This contradicts $|\Gamma|=B^n\ge X^{5/2}$. But a shared factor $P$ gives that many distinct translates $P(g^{-1}\cdot)$ dividing $F$ in the original coordinates. Proportional translates would contradict injectivity for the character given by the difference of two support vectors of $P$. There are at least two such vectors since the axes have been stripped. This proves full rank.

Select a nonsingular $D$-row minor. Each row has a common denominator of log size at most $2nB(H_1N_1+H_2N_2)=o(E)$, also bounding log moduli. Replacing second logarithms by their projections changes entries by $\le e^{-c'E/2}$ eventually. The projected entries are exponentials of a row variable times a column variable, with exponents $o(E)$. Taylor truncation to orders $<\lfloor c''E\rfloor$ with $c''=\min(1/4,c'/8)$ has rank $\le D/2$ and error $\le e^{-2c''E}$ eventually by the factorial bound. In the determinant expansion at least $D/2$ columns must be errors. The factor $2^D D!$ costs $e^{o(ED)}$. This contradicts the lower bound $e^{-o(ED)}$ from clearing denominators and proves the fact.

**Proof of Theorem 167.** Throughout a nonempty family $R,1/R$ cost at most powers of $X$. All first primes are distinct on their side, and likewise the second primes. Indeed repetition gives two distinct neighboring primes $l<l'$ with $\log l'/\log l$ within $e^{-\delta X/2}$ of $c_*=A_*/B_*$ for integers $\le K^2$. If $\log l\le100 K^2\log X$, then $B_*\log l'-A_*\log l$ is the nonzero log of a rational of height $O(K^4\log X)$, impossible by rational isolation. Otherwise, with exponents $b,b'$, (306) gives
$$
 (b-b'c_*)\log l=\log c_*+\log(1-1/l)-\log(1-1/l')+o(X^{-10}).
$$
A nonzero left coefficient has modulus at least $1/K^2$, impossible. Then $c_*=1$ by spacing and $b=b'$, again impossible.

For $LM\le X^{1-\epsilon}$ use the direct generators $(p_i^{d_i},q_i^{e_i})$, slope $R$ and $E=X$. Their height bounds have product $\ll K^3 X^{1-\epsilon}$ since $L_i^2\le2K X^{1-\epsilon}/R$ and $M_i^2\le2KR X^{1-\epsilon}$. Thus $n$ pairs would force a character collision. If the second character exponent is nonzero take the largest $q_i$ on the support of the difference. It appears exactly once and exceeds all first primes there. Otherwise use the distinct first primes. Both contradict the collision.

For $M/L\ge X^{1/2+\epsilon}$ separate $L\in[P,PX^{\epsilon/8}]$ with $P=(\log2)X^{j\epsilon/8}$, $j\ge0$. There are $O(1/\epsilon)$ bands. In one band suppose $n+1$ pairs, indexed from zero. Put
$$
 E=P X^{1/2+\epsilon},\quad V=P X^{\epsilon/8}+\log X,\quad U=X/R+V,\quad
 h=\operatorname{nint}(R),\quad \alpha=R-h .
$$
Here $E\le M_i\ll X$ and $R\gg X^{1/2+\epsilon}/K$. Subtract the original height equations (306), retaining the small-base correction, to obtain
$$
 x_i=\rho_i v_i L_i,\qquad
 y_i=(u_i+1-h\rho_i v_i)L_i-\log(\rho_i(p_i-1)),\qquad
 y_i=\alpha x_i+\log R+O(e^{-cE}). \tag{405}
$$
Indeed $(u_i+1-R\rho_i v_i)L_i=\log(R\rho_i(p_i-1))+O(e^{-cE})$ since $1/q_i\le e^{-E}$. Use generators with log coordinates $(X_i,Y_i)=e_i e_0(x_i-x_0,y_i-y_0)$ for $1\le i\le n$. They are logarithms of positive rationals. For any integral character $(j,k)$ its log height is
$$
 \ll K^2(U|j+k\alpha|+V|k|).
$$
To see this group each prime's power first, using $x_i\ll X/R$ and $(u_i+1-h\rho_i v_i)L_i=\alpha x_i+O(V)$. The rational factors $\rho_i(p_i-1)$ cost $O(V)$ before multiplication by $|k|e_i e_0$.

Take a shortest nonzero vector in the plane lattice $(U(j+k\alpha),Vk)$, complete it to a basis by primitivity, and subtract multiples of the first vector from the second to make its projection at most half the first length. The sine of their angle is at least $\sqrt3/2$, so the product of lengths is $O(UV)$. Use the two corresponding integral characters as new coordinates with height bounds $H_i$ a sufficiently large constant times $K^2$ times the lengths. The coefficients are polynomially bounded. Put the larger absolute $j+k\alpha$ first to give transformed slope of modulus $\le1$ and error $O(e^{-cE/2})$. We have
$$
 U\ll X^{1/2-7\epsilon/8},\qquad
 B^2H_1H_2\ll B^2 K^4 UV=o(E)
$$
using $P\ll X^{1/2-\epsilon}$. The interpolation fact forces a collision.

Pull the colliding nonzero character back to $(j,k)$. Then $K^2V|k|\ll N_1H_1+N_2H_2=o(E/B)$. With integers $|l_i|<B$, not all zero, the collision gives
$$
 (j+k\alpha)\sum_{i=1}^n l_i X_i=O(e^{-c_1 E}).
$$
The sum is a nonzero rational logarithm by distinctness of the first primes. Its height is $O(nBK^2 U)=o(E)$. Thus $k\ne0$ and $R$ differs by $O(e^{-c_2 E})$ from the positive rational $c_*=h-j/k$. Substitute back in the uncentered equation before (405) and multiply by $|k| e_i$. This gives a rational logarithm of height $O(|k|K V)=o(E)$ since $c_*$ has polynomially bounded numerator and denominator and the grouped prime exponent times $L_i$ before clearing is $O(V)$. Rational isolation gives
$$
 c_*\rho_i=\frac{p_i^{t_i}}{p_i-1},\qquad
 t_i=u_i+1-c_*\rho_i v_i\in\mathbb Z_{>0}.
$$
Indeed rationality of the power forces an integral exponent, and $c_*/K\gg K^2$. Comparing two such identities gives $p_i^{t_i}(p_j-1)e_i d_j=p_j^{t_j}(p_i-1)d_i e_j$. Hence $p_i^{t_i}\mid d_i e_j\le K^2$, impossible.

For $LM\ge X^{1+\epsilon}$ we have $L,M\gg X^\epsilon$ and $uv\ll X^{1-\epsilon}$. Two such pairs satisfy $u_i v_j,u_j v_i\ll K X^{1-\epsilon}$ by $u_i/v_i\sim R\rho_i$. Since $u_i L_i,v_i M_i=X+O(\log X)$, comparing (403) gives
$$
 u_i v_j \rho_j/(u_j v_i \rho_i)=1+O(\log X/X).
$$
Its denominator is $\ll K^3 X^{1-\epsilon}$, so it equals one. Here (306) gives $\log(v_i M_i)=\log X+(\log v_i-\log X)/X+O(\log^2 X/X^2)$ and likewise for $u_i L_i$. Comparing $M_i/L_i=(u_i/v_i)(v_i M_i)/(u_i L_i)$ again yields $|\log(u_i v_j/(u_j v_i))|\ll\log^2 X/X$. Rational spacing forces equality of the cross products and then $\rho_i=\rho_j$. Proposition 133 excludes the unscaled repetition, since all four bases exceed $X^3$ and the log ratios of the geometric sums differ by exponentially little. Finally for $K=1$ all pairs outside (404) have $L>X^{1/4-\epsilon}$ by multiplying and dividing the bounds. Proposition 133 permits at most one more. $\square$

**Residual test.** On the remaining strip the $\rho_i$ are distinct by the same proposition. Set $A_i=u_i e_i$, $B_i=v_i d_i$. The expansion just used gives
$$
 A_i/B_i=R\left(1+\log(R\rho_i)/X+O(\log^2 X/X^2)\right).
$$
Consequently the integers
$$
 D_{ij}=A_i B_j-A_j B_i=\frac{R B_i B_j}X
 \log(\rho_i/\rho_j)\left(1+O(K^2\log^2 X/X)\right) \tag{406}
$$
are nonzero for distinct indices, with $|D_{ij}|\ll K^2 X^\epsilon\log X$ by $R B_i^2\asymp A_iB_i\ll K^2X^{1+\epsilon}$ and rational spacing of the labels. Every cross ratio of four $\log\rho_i$ therefore has the same relative approximation by the corresponding quotient of determinant products. The theorem does not force any proposed WSC list to have many pairs in a common table.

### 11.3 Every pattern of hits and separated misses

**Theorem 168 (conditional on positive density, written, coordinator-checked).** Set $A=\sqrt X$, fix $0<c<C,\ \delta>0,\ 0<\gamma<1$. Suppose $B$ is a set of $\ge\delta A$ exponents in $[cA,CA]$ with higher integer hits in $\mathcal W_X$. One may take any such subset of the prime hits. For sufficiently small fixed $\epsilon>0$ take any $r\to\infty$ distinct integral shifts $|h|\le\epsilon A$. Let $u$ range over the integers of $[cA/2,2CA]$. Write $y_b$ for the exact inverse in §3.3 and $\|x\|$ for distance to the nearest integer.

The following holds for $z_{uh}=y_{u+h}$. More generally fix $k\ge0,H>0$ and use
$$
 z_{uh}=y_{u+h}-m_{uh}\cdot\theta_u,\qquad
 \theta_u\in\mathbb R^k,\quad m_{uh}\in\mathbb Z^k,\quad
 |m_{uh}|_\infty\le e^{HA},
$$
where $m_{uh}=0$ at the selected hits $u+h\in B$. There are constants $L>0,\kappa>0$ such that even after deleting any $\le\kappa Ar$ cells one can choose $l\gg\log r$ distinct rows for which **every binary word of length $l$ occurs on $\gg r^{1-\gamma}$ distinct columns**. Only undeleted entries are used. A one must be a selected hit and a zero must satisfy $\|z_{uh}\|>e^{-LA}$. Constants may depend on the fixed parameters. For $k=0$ these zeros exclude even integer hits in any fixed wider window $|W-e^X|\le e^{(1-\eta)X}$, $\eta>0$, eventually.

**Proof.** Choose $L$ from Theorem 142 on the enlarged band and then a fixed $R$ so large that any $R$ columns have fewer than $\delta A/4$ common entries with $\|z_{uh}\|\le e^{-LA}$, using (365). Choose $\epsilon$ sufficiently small for this assertion and for all columns to contain the translated $B$. The inverse error estimate of §7.2 makes every selected hit a member of the broad support and proves the wider-window statement.

Mark hits by one, cells outside the broad support by zero, and all other entries and all deletions by stars. First discard columns losing more than $\delta A/(16R)$ cells. A positive fraction remain for small enough $\kappa$. For a retained column there are fewer than $R$ retained columns with fewer than $\delta A/(4R)$ of its ones opposed by zeros. Otherwise the surviving ones of the first column, after removing all those oppositions and the deleted cells of the $R$ others, give more than $\delta A/4$ sites common to the $R$ broad supports. Greedy selection therefore keeps $N\gg r$ columns with pairwise definite oppositions on at least a fraction $\zeta>0$ of the rows.

Sample $m=\lfloor\gamma\log_3 N\rfloor$ rows independently and uniformly with replacement. Some sample has $\le N^2e^{-c_\zeta m}$ pairs with fewer than $\zeta m/2$ oppositions, by applying Markov to the exponential of minus the opposition count. Discard sampled ternary words occurring fewer than $N/(2\cdot3^m)$ times, losing at most half the columns. On the remaining columns join pairs with fewer than $\zeta m/2$ oppositions. While at least $N/4$ remain, remove a minimum-degree vertex and its neighbors and keep that vertex. Each removal costs $O(1+N e^{-c_\zeta m})$. Thus at least $e^{c'_\zeta m}$ mutually separated words survive, each with the required multiplicity before greedy removal.

For any $k'\ge2$ of these words, some coordinate has at least $\alpha k'$ of each definite bit with $\alpha=\zeta/8$. Indeed the sum over coordinates of the products of the two populations is at least $\binom{k'}2\zeta m/2$. Split at such a coordinate by the two definite values, discarding stars. Count the subsets of positions on which all definite binary patterns occur. Every subset counted by either child works in the parent and those common to both children also work with the splitting position adjoined. Thus the parent count is at least the sum of child counts. The separation persists within either child, measuring distance against the original $m$. Starting with the empty subset for one word gives a lower bound $(k')^{\log 2/\log(1/\alpha)}$ by induction. Hence exponentially many subsets are counted. The inequality $\sum_{i\le j}\binom mi\le(em/j)^j$ for $1\le j\le m$ gives one of size $\gg m$. It cannot contain a repeated sampled row. Each resulting word inherits $\gg N^{1-\gamma}$ original columns from a witnessing ternary word. $\square$

**Corollary 169 (written, coordinator-checked).** Under these hypotheses, if a real matrix $P$ of rank $d$ satisfies $|P_{uh}|\le K$, $K\ge1$, and $\|z_{uh}-P_{uh}\|\le e^{-2LA}$ off at most $\kappa Ar$ cells, then
$$
 d\log(2K)\gg\log r. \tag{407}
$$
In particular an approximation with product $o(\log A)$ at $r\asymp A$ would exclude such density. For $k=0$ the centered fractional parts of the inverse roots, the entries $1-\cos(2\pi y_{u+h})$, and the entries $e^{2\pi\mathrm i y_{u+h}}-1$ each have an $l$-row square submatrix of smallest singular value at least $e^{-3LA}$ on the undeleted entries, for $l\gg\log r$.

**Proof.** Delete the exceptions. On each chosen column the distances of the $l$ selected entries of $P$ to integers lie strictly below $e^{-3LA/2}$ at ones and above at zeros, since hit errors are $e^{-X+O(A+\log X)}$. Cut their column space by the hyperplanes $v_j=b\pm e^{-3LA/2}$ for integral $|b|\le K+1$. Every word requires a different open region. In dimension $1\le d\le l$ there are at most $\sum_{i\le d}\binom{O(lK)}{i}\le(C' lK/d)^d$ regions by adding one hyperplane and counting the regions it cuts on that hyperplane. This implies $l/d\ll\log(2K)$. Dimension zero is impossible, and $d>l$ is immediate. For the other assertion choose the $l$ words with exactly one zero in different positions. The diagonal magnitudes are $\gg e^{-2LA}$ while off-diagonal entries are $e^{-X+O(A+\log X)}$, giving the claim by the operator norm bound on the off-diagonal matrix. $\square$

The row generators may vary arbitrarily with the row, and the real factors in (407) need no integrality. The entry-size charge is essential to the region count. This is a route to the benchmark (56), which by §2.4 alone would still allow sparse unbounded jumps.

### 11.4 Polynomial tests on simultaneous exponent multiples

**Theorem 170 (written, coordinator-checked).** Fix a finite set $F$ of positive integers containing $1$ and a degree $D\ge1$. There are constants $B,C,M$ depending only on these data. At one sufficiently large $X$ fix any positive integer $a$. A row is a positive integer $u$ for which **all** exponents $auf$, $f\in F$, have integer bases $q_{uf}\ge X^B$ in $\mathcal W_X$. Put
$$
 Z_{u,f}=\frac{S(q_{uf},auf)}{auf e^X},\qquad V_{u,f}=\frac{q_{uf}^{\,f}}{q_u}\quad(f\ne1).
$$
For any polynomial of individual degrees $\le D$ and maximum absolute coefficient one in
$$
 \left(u,\log u,(Z_{u,f})_{f\in F},(V_{u,f})_{f\ne1}\right), \tag{408}
$$
at most $M$ rows have absolute value $\le X^{-C}$. The same holds for the tuple (150) alone, changing the constants. The coefficients can be selected after seeing all the rows and must be common to the tested rows. When $F=\{1\}$ the base cutoff can be omitted. For general $F$, dropping the cutoff costs at most $O_{F,D}(\log^2 X)$ further rows by (396) with step one. Discard $u=1$ first if $a=1$, at cost one, so only higher exponents are needed. This convention applies also to the single-label assertion.

**Proof.** Write $H(t)+\log H(t)=t$ for the positive solution. With $y=\log u$, $Y=X+\log a$ and $z_f=H(Y+y+\log f)$ use the model
$$
 e^y,\quad y,\quad 1/z_f,\quad
 \exp\big((z_f-z_1)/(ae^y)\big)\quad(f\ne1). \tag{409}
$$
On the real interval $0\le y\le\log(2X)$, $z_f\asymp X$ and $z_f-z_g\to\log(f/g)$ uniformly, since $a\le2X$ if rows exist. By (252), $auf\log q_{uf}=z_f+O(X^{-B}+X^3 e^{-X})$. The error in any monomial is $O(X^{-B+O_{F,D}(1)})$ using also $S\log q=e^X+O(X^3)$. We choose $B$ last.

Here are two elementary tools for uniformity.

1. In a fixed chain of real analytic functions, each derivative a rational expression of bounded degrees in the variable and the chain up to that function with nonvanishing denominators, every nonidentically zero polynomial expression of bounded degree has boundedly many distinct real zeros on the interval. Constants depend only on chain length and degree bounds. Induct on chain length, then degree in the last function. The base case is a univariate polynomial. Suppress identically zero coefficient functions. For positive last degree remove the boundedly many zeros of the leading coefficient $L$. Differentiate $P$ along the chain, clear a nonvanishing denominator $Q$, divide as a polynomial in the last variable and clear powers of $L$, obtaining
$$
 L^k Q P'=A_0 P+R_0
$$
with strictly smaller last degree for the remainder and bounded degrees elsewhere by long division. If the remainder vanishes identically, uniqueness for a homogeneous linear equation excludes zeros on each remaining interval. Otherwise remove its boundedly many zeros by induction. At every remaining zero of $P$ its slope is nonzero and of fixed sign in that interval, permitting at most one. Count partition points separately. This proves the assertion and applies to rational expressions after clearing denominators.

2. Suppose a family of Wronskians recentered at an arbitrary point has all its derivatives there rational in finitely many complex parameters, with denominators nonzero when a polynomial $Q_0$ is nonzero. Suppose for **every** such parameter the corresponding analytic germ is nonidentically zero. Then some derivative through fixed order has modulus $\ge X^{-C_0}$ whenever all parameters, the denominators of these finitely many derivatives and $1/Q_0$ are polynomially bounded in $X$. Indeed the numerators of the derivatives together with $1-tQ_0$ in one extra variable have no common complex zero. They generate the unit ideal. For completeness, a proper ideal would give a maximal quotient field finitely generated as a complex algebra. Select a transcendence basis from the generators. After inverting one nonzero polynomial in it the remaining generators become integral by clearing leading coefficients. If an integral extension is a field, so is the underlying ring by a monic equation for the inverse of each nonzero element. A polynomial ring in positive dimension with one polynomial inverted is not a field, as some linear factor in the first variable is not inverted. The basis must therefore be empty and the quotient field is $\mathbb C$, giving the forbidden zero. Now the identity for one uses only finitely many numerators. Substitute $t=1/Q_0$ and bound its coefficients to get the derivative assertion.

**Independence for the recentered model.** At $y_0$ put $x=y-y_0$, $s=e^x$, $K=1/(ae^{y_0})$, $w_f=z_f(y_0)$. Normalize the exponential ratios to one at zero. The recentered coordinates are
$$
 e^x,\quad x,\quad 1/z_f,\quad
 \frac{\exp(K(z_f-z_1)/s)}{\exp(K(w_f-w_1))}\quad(f\ne1),
 \qquad z_f e^{z_f}=c_f s,\quad c_f=w_f e^{w_f}.
$$
We prove algebraic independence for arbitrary distinct complex $w_f\notin\{0,-1\}$ and $K\ne0$, even when some $c_f$ coincide. The derivative rule $dz_f/ds=z_f/(s(1+z_f))$ permits continuation on finite piecewise smooth paths avoiding zero and the finitely many critical values $-1/(e c_f)$. If $s=1$ is a critical value on another sheet, first move to an ordinary point arbitrarily near it in the common disk of the given regular germs. A sheet cannot escape to infinity in finite length since the derivative is bounded there along such a path, and ordinary inversion works elsewhere.

At a sufficiently small ordinary $s_*$, the solutions for each distinct $c$ consist of one principal solution near zero and an infinite cycle. Every other solution has $\Re z<-2$ by $|z|e^{\Re z}=|cs_*|$ and inversion at zero. On the closed half-plane $\Re z\le-2$ fix a logarithm. For each integer $k$ the map
$$
 z\longmapsto\log(cs_*)+2\pi\mathrm i k-\log z
$$
takes the half-plane into itself and contracts by at most $1/2$. This gives exactly one such solution for each $k$. A positive rotation at zero increments $k$ and fixes the principal solution. A loop transported to $-1/(ec)$ interchanges the principal solution with one other solution by the simple critical point at $-1$. Approach with $cs$ on the negative real ray from near zero, with tiny detours about the other critical values, removable for the chosen sheet. All other sheets are regular around this critical value and retracing restores them, including those for other $c$. The loop has zero winding about zero. Conjugate it by arbitrary rotations about zero to obtain every principal-to-$k$ transposition for this $c$ alone, preserving $\log s$. These generate every finite permutation of its sheets. Equal $c$ with distinct initial values occupy distinct sheets. Thus one chosen coordinate can be moved through infinitely many unoccupied sheets while all other $z_g$ and $x$ stay fixed.

Take $s_*$ on the ray with $K/s_*$ positive real irrational. For $f\ne1$, varying $z_f$ alone separates all terms in its Laurent powers and powers of the corresponding normalized exponential. Indeed the modulus of $z_f^j\exp(k K z_f/s_*)$ is a fixed positive multiple of $|z_f|^{j-kK/s_*}$, with distinct growth powers. The largest nonzero term cannot cancel as $|z_f|\to\infty$. Hence all coefficient functions in the other arguments vanish at the base point. The same holds on a dense subset of a small segment of the ray, with branches continued consistently, so the coefficients vanish identically. Inductively remove these pairs, then $z_1$ alone. The remaining $x,e^x$ are independent by growth along the positive real line. This proves the claim.

**Uniform evaluation.** Use the monomials of individual degrees $\le D$, ordering the powers of $y$ increasingly within each group of other exponents. Each initial Wronskian is nonidentically zero by analytic independence as in Theorem 156. Recentring acts triangularly, scaling the Wronskian by a nonzero constant at the chosen center of size and reciprocal $X^{O_{F,D}(1)}$. At $x=0$ the recentered Wronskian derivatives are rational functions of $w_f,K$ by $z_f'=z_f/(1+z_f)$ in $x$ and the product rule, since normalized exponential coordinates start at one. Use tool 2 with
$$
 Q_0=K\prod_f w_f(1+w_f)\prod_{f<g}(w_f-w_g).
$$
The parameters and $1/Q_0$ have polynomial bounds since $1/(4X^2)\le K\le1$. Denominators involve only powers of $w_f,1+w_f$ and constants. Thus at every point some derivative of each initial Wronskian through fixed order $J$ is $\ge X^{-C_0}$ in modulus. All derivatives through $J+1$ are $\le X^{C_0}$ after increasing $C_0$.

Every subinterval of length $h=X^{-2C_0-4}$ has supremum of each Wronskian at least $X^{-C_1}$ for fixed large $C_1$. Expand to order $J$ from the left in the scaled coordinate on $[0,1]$. Some coefficient is at least $h^J X^{-C_0}/J!$, with remainder $O(h^{J+1}X^{C_0})$. Fixed-degree interpolation proves the assertion. Thus the region where a Wronskian has absolute value $\le X^{-C_1-1}$ has components shorter than $h$. There are boundedly many by tool 1 applied at both boundary values to the chain $y,e^y,z_f,\exp((z_f-z_1)/(ae^y))$, placing all $z_f$ first. No boundary identity is possible by the supremum bound.

Delete these components for all initial Wronskians. Only boundedly many rows are lost since $\log u$ has spacing at least $1/(2X+1)$. On each remaining interval all initial Wronskians have constant sign and inverse-polynomial lower bounds. On any square of rows of size the number of monomials, the row integrations in Theorem 156, restricted to middle thirds, give determinant modulus at least $X^{-C_2}$ and cofactors at most $X^{C_2}$ for fixed $C_2$. Inversion gives the required bound on some row even after the stated perturbation for large $B$. Each good interval thus costs fewer than this many exceptional rows.

For (150), the first coordinate equals $Z_{u,1}$ to exponential accuracy, the second is $1/(au)$, and each sum ratio is exactly $Z_{u,1}/Z_{u,f}$. Clear denominators by $u^D\prod_{f\ne1} Z_{u,f}^D$. The powers of $u$ and the $Z_{u,f}$ for $f\ne1$ identify the original exponents of the second coordinate and the ratios. Thus terms do not merge and some coefficient has modulus at least $a^{-D}$. Use the enlarged degree bound first, then choose $B,C$ accordingly.

**Small bases for $F=\{1\}$.** In the remaining range $\log 2\le t=\log q\le B\log X$, put $\beta(t)=X+\log(1-e^{-t})-\log t$. The actual coordinates differ by $e^{-X+O(\log X)}$ from
$$
 u(t)=\frac{\beta(t)}{at},\qquad \log u(t),\qquad Z(t)=\frac1{\beta(t)}
$$
by (252). Recenter at $t_0$ with $x=t-t_0$, $w=e^{-t_0}$, $l=1/t_0$, $z=1/\beta(t_0)$. Normalize the two positive coordinates by their initial values and translate the log. This gives
$$
 U=(1+zH)/(1+lx),\qquad \log U,\qquad V=1/(1+zH),\qquad
 H=\log(1-we^{-x})-\log(1-w)-\log(1+lx).
$$
They are algebraically independent for every complex $wlz(1-w)\ne0$. Indeed a loop about one simple zero of $1-we^{-x}$ distinct from $-1/l$ increments $H$ by $2\pi\mathrm i$. Use a path and its reverse with local detours to avoid isolated zeros of $1+zH$ on each sheet. At any ordinary base point near zero, after $n$ such turns $1+zH$ has modulus $\asymp n$. The real part of $\log U$ is $\log n+O(1)$ and its modulus $O(\log n)$, since after finitely many turns the path can be fixed, the log increment from $1+zH$ is $O(1/n)$ per turn, and the denominator has zero winding. In a polynomial identity compare first the largest power of $1+zH$, then the largest power of $\log U$. This forces each coefficient to vanish identically as a function of the base point. For fixed power $i-j$ of $1+zH$ and fixed log power, the factors $(1+lx)^{-i}$ distinguish all monomials $U^i V^j$. This proves independence.

Apply the same two tools. The recentered derivatives are rational in $w,l,z$ with denominators powers of $1-w$. We have $w\ge X^{-B}$, $l\ge1/(B\log X)$ and $z\asymp1/X$. The chain $t,e^{-t},\beta(t),\log u(t)$ has the requisite rational derivatives. The triangular rescalings and their inverses cost powers of $X$. Choose the small length $h$ also below $X^{-B}/2$, the latter a lower bound for integer log spacing. The same sublevel argument and integrations now complete the proof. $\square$

**Consequence for (140).** For fixed $F$ and a fixed positive mark tolerance, enumerate the forward returns as $u_i$ in increasing order. Under the exceptional hypothesis of Theorem 19 one may retain the first $N(X)\to\infty$ sufficiently slowly that every required hit occurs and exceeds the fixed power cutoff, since $\log q_j/\log X\to\infty$ for each fixed label $j$. For any family of $b_X$ polynomials of the indicated degree chosen at this height, the reciprocal mass they can remove at tolerance $X^{-C}$ is at most
$$
 1+\log\max(1,M b_X). \tag{410}
$$
This follows by summing the largest reciprocals of $M b_X$ distinct positive integers. If $\log(1+b_X)=o(\sum_{i\le N(X)}1/u_i)$, almost all the divergent mass survives. No exceptional label is removed in advance. This does not yield a growth rate for the number of returns or an upper bound on the complementary mass.

### 11.5 How often can one relation recur?

**Proposition 171 (written, coordinator-checked).** Take a fixed $n\ge2$ in Theorem 165 along hits with $\min p_i\to\infty$ and $\max\log p_i=o(N)$. Fix any one string as in Corollary 166 inside $|\tau-T/\log 2|\le2^{N/3}$. For a short vector as in Theorem 165 write
$$
 C_{ij}=\sum_k c_{ijk},\qquad E_{ij}=\sum_k 2^k c_{ijk},\qquad
 q=\#\{i<j:E_{ij}\ne0\}. \tag{411}
$$
Extend both arrays and $c$ symmetrically with diagonal zero. There is a subset of relative size $1-o(1)$ in the string, independent of the vector, with these properties for large $N$.

1. If the congruence in (400) holds at one member of the subset, $\sum_j C_{ij}=0$ at every vertex $i$.
2. If the **same vector** works at $n$ distinct members, $\sum_j E_{ij}=0$ at every vertex.
3. If $q>0$ the vector works at most $q-1$ times in the **whole string**.

Thus a vector with $E\ne0$ working at $n$ members of the subset needs $q\ge n+1$. The conditions apply to repetitions of the original coefficient vector. Distinct lifts with the same $E$ can give different polynomials.

**Proof.** Put $Q_i=p_i^{b_i+1},\ Q=\prod_i Q_i,\ L_s=\operatorname{lcm}(1,\ldots,s)$. Keep the members coprime to $Q$ and satisfying
$$
 \sum_{\substack{\ell\le s,\ \ell\ {\rm prime}\\\ell\ne3}}
 v_\ell(\tau)\log_2\ell\le\sqrt N .
$$
Indeed, for each prime $\ell\ne3$ the fraction divisible by $\ell^j$ is at most $\ell^{-j}$ plus the reciprocal string length, since the step is a unit. The coprimality loss tends to zero as $n$ is fixed. For the other restriction the average left side is $O(\log^2 N)$ by summing to $j\le N+2$, using $\sum_{l=2}^s(\log l)/(l-1)=O(\log^2 s)$.

For part 1, multiply the integral sum by $s! Q_i^s$ and reduce at $p_i$ modulo $Q_i$, in rationals with denominator prime to $p_i$. Only the leading power in $s!P_s$ at incident edges survives. This gives
$$
 \big(\tau(p_i-1)\big)^s\sum_j C_{ij}\equiv0\pmod{Q_i}.
$$
The multiplier is a unit and $B<Q_i$. This part uses no approximation to a hit.

For part 2 form
$$
 F(z)=\sum_{i<j,k} c_{ijk}\left[P_s(m+k+z(h_i+h_j))-2^{m+k}\right].
$$
By (401) the $n$ members are roots, as is zero. Since $s!Q^s F$ is an integer polynomial, division by the corresponding monic linear factors gives
$$
 \prod_{\nu=1}^n\tau_\nu\ \mid\ s! Q^s F'(0).
$$
We now use the smaller denominator of this particular derivative. By Vandermonde's formula
$$
 P'_s(l)=\sum_{\nu=1}^s\frac{(-1)^{\nu-1}}\nu P_{s-\nu}(l)
 \quad(0\le l\le s,\ l\text{ integral}),
$$
so $L_sP'_s(l)$ is integral and $|P'_s(l)|\le 2^l(1+\log s)$. Also $L_s\le 2^{2s+O(\log s)}$ by iteration of $L_s\mid L_{\lceil s/2\rceil}\binom{s}{\lfloor s/2\rfloor}$, since every prime power in $(\lceil s/2\rceil,s]$ contributes its prime to the binomial coefficient.

The integer $U=L_s Q F'(0)$, if nonzero, has log base two of its absolute value at least
$$
 nN-n\sqrt N-v_3(s!)\log_2 3\ \ge\ nN-n\sqrt N-(s/2)\log_2 3 .
$$
Indeed retain just 3 and primes above $s$ in the product divisibility, using coprimality to $Q$. On the other hand $Q_i=2^{N+o(N)}$ and $h_i=2^{-N+o(N)}$ by the hit bounds. Thus $|U|\le 2^{(n-1+0.4)N}$ for large $N$ by the derivative estimate and the bounds on $B,L_s,m+d$. This forces $U=0$. Reducing this identity modulo $Q_i$ and cancelling $(p_i-1)Q/Q_i$ gives
$$
 L_s\sum_{j\ne i,k} c_{ijk}P'_s(m+k)\equiv0\pmod{Q_i}.
$$
Again the absolute value is $\le2^{0.4N}$, so the sum vanishes exactly.

For each fixed $j$ and $s/3\le x\le2s/3$ we have
$$
 |P_s^{(j)}(x)-(\log2)^j 2^x|\le 2^{-s/2}
$$
eventually. Indeed the first omitted binomial on $|z-x|\le1/4$ is at most the factorial bound of §11.1 times $s^{O(1)}$, by increasing each positive integer factor of the bound by $1/4$. The ratios of successive absolute terms past that order are $\le 1-s/(4(\nu+1))$ from index $\nu$ to $\nu+1$, using $|\nu-z|\le\nu-x+1/4$. Their products are summable with bounded sum by comparison to $((s+2)/(\nu+1))^{s/4}$. The binomial series thus converges uniformly there and equals $2^z$ by the radial limit. Estimating the Taylor coefficients on the circle proves the assertion by the entropy slack. Replacing $P'_s(m+k)$ in the vanishing sum now gives $(\log2)2^m\sum_j E_{ij}$ of modulus $\le B2^{-s/2}$. Integrality proves part 2.

For part 3 set $w_{ij}=T(h_i+h_j)$. By §11.1 these are within $O(N^4 2^{-N})$ of the logarithms of distinct prime products. They are positive, $o(N)$ and mutually separated by at least $2^{-o(N)}$ by integer spacing. Suppose $q>0$ and there are $q$ roots from the string. The polynomial $2^{-m}F(tT/\log 2)$ has all those roots in $|t-1|\le2^{-2N/3}$. Its derivatives of orders $0,\ldots,q-1$ each vanish somewhere in that interval by Rolle. There, through order $q$, the polynomial and
$$
 G(t)=\sum_{i<j} E_{ij}\big(\exp(w_{ij}t)-1\big)
$$
differ in each derivative by $\le 2^{-m}B2^{-s/2} N^{O_n(1)}$ by the preceding estimate. Derivatives of $G$ through order $q$ are $\le B2^d 2^{o(N)}$. Hence $|G^{(j)}(1)|\le 2^{-cN}$ for $0\le j<q$ and an absolute $c>0$.

Restrict to the $q$ active pairs. Divide each column of this derivative system by $w e^w$ with its own frequency $w$. The entries are
$$
 g(w)=\int_0^1 e^{-uw}\,du,\quad 1,\quad w,\quad\ldots,\quad w^{q-2}
$$
with just $g$ if $q=1$. The determinant in modulus is the Vandermonde product times the absolute leading coefficient of the degree $\le q-1$ interpolant to $g$ on the frequencies. This coefficient is at least $e^{-\max w}/q!$ in modulus by applying Rolle $q-1$ times to the interpolation error and integrating $u^{q-1}e^{-uw}$. Thus the original matrix has inverse entries $\le2^{o(N)}$ by cofactors. All active $E_{ij}$ would have modulus less than one, a contradiction. $\square$

**A smaller search target.** The following version dispenses with identifying individual prime sums in a collision. Keep only strings passing the integer filter
$$
 \lfloor\log_2 p_i\rfloor-1\le \tau h_i\le\lfloor\log_2 p_i\rfloor+2
 \quad\text{for all }i,\tau. \tag{412}
$$
This uses only bit lengths and rational operations. Take columns indexed by $(i,j,k,\sigma,\tau)$ with $\sigma,\tau$ independently in the string and entries $D P_s(m+k+\sigma h_i+\tau h_j)$. Use the same cap $B$ and congruence modulo $D$. Project every such short relation to $E$ by summing $2^k c$ on each pair over the other indices. Let $V$ be the rational linear span of the projections. There is **no size cap on the rational linear combinations taken after projection**.

**Corollary 172 (sufficient arithmetic input, open).** It suffices that for some fixed $n\ge4$, for all sufficiently large $N$, each list and string in Corollary 166 passing (412) has in $V$ at least one vector
$$
 e_{ij}-e_{il}-e_{hj}+e_{hl} \tag{413}
$$
on distinct indices, where $e_{ij}$ denotes an unordered pair coordinate. One can restrict to sequences with $\min p_i\to\infty$ and $\max\log p_i=o(N)$.

**Proof.** The string supplied by the jump passes (412). Both estimates in Theorem 165 work term by term with the two scales independent. The resulting projections, and therefore their entire span, are killed by the linear functional with coefficients $p_i p_j-1$. Its value on (413) is $(p_i-p_h)(p_j-p_l)\ne0$. $\square$

**Why the span matters (barrier, written).** One cannot simply demand (413) as a single short projection. For instance, suppose that (412) holds, choose one string member $\tau_0$ and write $y_i=2^{\tau_0 h_i}$. Then $|(\sigma-\tau_0)h_i|\ll N2^{-2N/3}$ throughout the string by its length, step and (412), since $1/7+(\log_2 3)/10<1/3$. The outside equality after (402) applies without hits and the central approximation gives for every short projection
$$
 \left|\sum_{i<j} E_{ij}(y_i y_j-1)\right|\le 2^{-s/2}
$$
eventually, by dividing by $2^m$ and using $y_i\le4p_i$. If the $y_i$ are separated by at least $1/2$, the left side for (413) is at least $1/4$. The same obstruction applies to any nonzero integer multiple. Linear combinations of unbounded height avoid this direct size argument. In fact to synthesize (413) in this way requires sum of absolute coefficients at least $2^{s/2}/4$. The projected span is the outstanding issue. Many short congruences, even those guaranteed in (402), might contribute only zero or mutually dependent projections.

### 11.6 Proof burden, checks and handoff

**Status.** NOT YET. The target remains $\limsup_j J_j(k,1)<\infty$ for every fixed positive integer $k$ or a genuine prime-event counterexample. By §1.2 and (373) the two requirements are $C_{\rm fin}=\infty$ and $\Lambda=0$. Arbitrarily many light events in one bounded radius and diffuse positive mass with finite local counts both still require exclusion. The one-height routes deliberately give sufficient conditions in a larger window.

**What changed.** In §10 the arithmetic route needed a bound on simultaneous approximations to moving logarithmic targets by ratios of prime powers, or a supply of common exceptional equations. Sections 11.1 and 11.5 give another route through an integer congruence with an explicit size cap. For a fixed number of primes it is enough for the projected rational span to contain just one rectangle as in (413) somewhere in each filtered instance. The arithmetic input in Corollary 172 uses just prime powers, integers, rationals and bit lengths. It imposes no density or return-rate hypothesis on the jump. It could be stronger than necessary. Neither it nor the violation in Corollary 166 has been proved.

**First missing step and next allocation.** Study the image under (411) of the short integer vectors in the congruence kernel. For example fix a bipartition and use its cross pairs. To force a rectangle it would suffice to show that some rectangle is orthogonal to every element of the annihilator of that image. A first concrete test is whether one can even produce a nonzero projection in the mixed-scale kernel uniformly in the filtered strings, then whether its span grows on adjoining independent scales. In this test (402) counts dimensions **before** projection. The identical-vector restriction in Proposition 171 and the size obstruction following (413) explain why repeated use of one vector cannot replace control of the image. Keep the two scales separate at each pair. A proof only for fixed pair labels repeated many times needs a supply lemma. Allocate the first independent check to the projected image, including a search for filtered instances with extra exact annihilators. A structural counterexample to the sufficient test would narrow it without deciding WSC.

**Other directions.** Theorem 167 removes unscaled ratio repetitions up to bounded multiplicity and localizes the remaining scaled problem to a specific strip. Seek either a supply of repeated ratios or an obstruction to the small determinants in (406). A dense critical band would now force every prescribed pattern in Theorem 168. To contradict this by (407) requires a bounded real approximation with $d\log(2K)=o(\log r)$ at the stated precision, even allowing the specified row generators. A density argument alone leaves (305). Theorem 170 allows height-dependent equations on the returns but (410) needs a supply of such equations covering enough reciprocal mass. The short-list and selected-radius alternatives of §10.9 remain available.

**Method and corrections.** Direct Codex work with inherited model and reasoning settings. The coordinator reviewed the active dependency summary through Checkpoint 88 and Paper I.5, developed the integer congruence, repetition and projection arguments and checked the decisive steps of the three parallel directions. Arithmetic, inverse-root patterns and simultaneous returns were initially assigned about 7–10 minutes apiece, then separate readers about 3–4 minutes apiece with follow-up checks. The arithmetic reader also audited the repetition argument and sharpened the bound to $q-1$. The inverse-root review gave the version with row generators and larger separation of the misses. The returns proof includes the regular starting point clarification and discards a possible fresh row. No credit balance was visible. The reviews are internal, with no external peer review or Lean build. The working claims above remain subject to independent review.

The initial moment approach in the scratch notes pays for many high-denominator conditions and has no proof of nonzero evaluation. The single-prime fixed-scale displacement variant forces the count at every prime to vanish by the same leading coefficient argument as part 1 of Proposition 171, even allowing added shifts with denominator a power of two. The proposed single rectangle with tiny displacements also runs into the real size obstruction. Only the displayed versions of the member results are adopted. Wider tolerances, preliminary continuations and other variants in the reports have no separate acceptance here. No earlier result has been retracted.

**Checks.** With integer and rational arithmetic, scripts/interpolation.py checked 175 interpolation values, 72 original and 216 displaced congruences with denominator clearing, 199 tail inequalities at thirds by cubing, four finite-difference identities, 3,320 derivative identities and 80 least-common-multiple divisibilities. These finite checks do not decide existence of a violating vector or a prime-event configuration.

**Persistence and files.** The incoming primary was backed up before consolidation. Sections 1–10 remain byte-identical except for the continuation line in §6. The header, bottom line and numbering guide have been updated. The ledger records the new limitations. The protocol and Paper I.5 are unchanged. The numbered sync helper was tested by push and read-back before research, restarted on recovery, and stopped after verifying the final save. The [separate Checkpoint 89 folder](checkpoints/CP89/) retains the reports, scratch calculations and executable checks outside the reading pack. The full recovery state including the assembled draft is available at [the verified save](https://github.com/LouisMlt/ca-contact-jumps/tree/370c88fc7386b237f08b71e415a2cc6f0ccbe5c1/research/ongoing_checkpoint/recovery/CP89). Paths beginning with `CP89/` in this table are relative to `research/ongoing_checkpoint/recovery/` at `370c88fc7386b237f08b71e415a2cc6f0ccbe5c1`. These SHA-256 values describe the pre-consolidation state. The outgoing hashes accompany the four-file ZIP.

| File | SHA-256 |
|---|---|
| `.scratch/alpha1-separation-CP88.md` | `534f0ece8f362d2e7a5718ada7c2127b3f488e7d19ee2f6d02be1452dd303798` |
| `research/alpha1-separation.md` | `534f0ece8f362d2e7a5718ada7c2127b3f488e7d19ee2f6d02be1452dd303798` |
| `research/alpha1-separation-failed-approaches.md` | `56b631aaae3e1475461c0cc406d30e7791766978674e6c5cf9f1d0b41231eb29` |
| `research/open-math-research-protocol.md` | `8eafcb70e2bde25f13a5a87f714ceef4f55736eb98a2cfbb0675b2d54b6befda` |
| `research/paper1_5_alpha1.tex` | `e04fbf7f42b2d525933d24b890f57642d1e36d25302cb3f4ed59771114dff6b4` |
| `research/ongoing_checkpoint/recovery/scripts/sync.sh` | `0118226e8bb2c1a2e09005a2a269a2a2b2849f351c60912951e468766fc7e080` |
| `CP89/current-state.md` | `6ba84b112b67c1cb0cd5082ab615ed57bc5502e31c5a4444fa12e3a46e00dfe4` |
| `CP89/member-reports/arithmetic.md` | `2e2265b1588ca95876be5a4f8c45aef79467145814138b89076e362d689e8617` |
| `CP89/member-reports/germs.md` | `5f16d09cce1e71f711cc493035db080c72f8c9d25f74047ff276bce614540cda` |
| `CP89/member-reports/rarith.md` | `bd83821f90a2af4b2f61f2385ded3d5cbbe806a5fe5ca2d1ed79c188822b9eb4` |
| `CP89/member-reports/return.md` | `220e5c236a21364f55ea8a6b1565ea132e049b9a7d1c9bce6f5e8a9b1a9d9c4f` |
| `CP89/member-reports/rgerms.md` | `0a266c864718c16e8114834e80011b9c9924b5ad87437cf62b1441fe7be2dbec` |
| `CP89/member-reports/rreturn.md` | `ea63042d44ad6ca58b3a984205f596a52a27d6f3a211010fb23e9499e2e88dd5` |
| `CP89/scratch/architecture.md` | `4bf574720eefe4e2ee46b54f4bab9e43532d21688fe304a690e0542a64eccbde` |
| `CP89/scratch/section.md` | `047c167edcfc5ca58f9cdc5e68e10d200a15f81cb22dc5a3607cd986a010a805` |
| `CP89/scripts/interpolation.py` | `7c4cf9adc86e66bc3574758fa4f74d7850d8c314dd5d2fe05cc3b6ae649ce5ec` |

## 12. Checkpoint 90 — Testing the arithmetic of a common height

### 12.1 The original obstruction and a correction

The objective is bounded $\limsup_j J_j(k,1)$ for **each fixed** positive integer $k$ or a genuine counterexample. For this quantifier the transfer in §1.2 costs nothing essential. A bound for every $k$ excludes every finite span constant by taking a larger fixed level. In particular a direct contact proof would also settle the following difficulty. One fresh event and arbitrarily many distinct higher events at distance $O(\log p)$ from it suffice for failure, even if the combined weight of the latter is $o(\log p)$. Indeed the entire list has weight at least $\log p$. Bounded weight leakage in a contact argument therefore cannot settle the count.

Use $X$ and $\mathcal W_X$ from §1.1. In this section $p_i$ are distinct prime bases, $b_i\ge2$ are integer exponents, $L_i=\log p_i$ and $x_i=b_i L_i$. Equations (252), (306) give
$$
 x_i=X+O(\log X),\qquad
 x_i+\log x_i=X+\log b_i+\log(1-1/p_i)+O(X^3e^{-X}). \tag{414}
$$
In particular on $L_i\ge L\ge10\log X$ the last two terms following $\log b_i$ together are $O(e^{-L})$ since $L\le X/2+O(1)$. The ordering agrees with that of the distinct $b_i$ there and the $x_i$ have spacing $\gg1/X$, by the mean value theorem and $b_i\le 2X$. Passing to unbounded multiplicity in this enlarged window is only a necessary consequence of an unbounded jump. The reverse implication is not claimed.

**Correction to Paper I.5 (written, coordinator-checked).** The displayed clearing of denominators in the proof of (5.1) is incorrect. At level one, with $R=R_E=A_E$, $R_i=1+1/S_i$, $D=D_E$, strictness for the complement gives
$$
 \frac{w_i}D<\frac{R(1-R_i^{-1})}{R-1},
 \qquad W_i+w_i<r_E .
$$
Strictness for the singleton gives $\ell_E<W_i$. Consequently for any $i,j$ and for $h$ attaining the **maximum position** $W_h$,
$$
 W_j-W_i<D-w_j,\qquad
 \operatorname{diam} W(E)<D-w_h<(m-1)\log W_h \tag{415}
$$
at late heights for $m=|E|\ge2$. The last inequality uses $p_i\le S_i$ and $W_i\le W_h$ with $W_i\to\infty$. The stronger deletion of the largest weight in the printed (5.1) has no proof from this argument.

For instance in a real-base model take one fresh prime $p$, $w=\log p$, and real bases with exponents $4,5$ and positions $pw+w/8,pw+3w/4$, respectively. Existence follows by continuity and monotonicity. The higher weights divided by $w$ tend to $1/4,1/5$. The two higher singleton intervals each overlap the interior of the fresh singleton interval. For two overlapping singleton intervals the union of the events has left endpoint below both left endpoints and right endpoint above both right endpoints by direct multiplication in §1.2. Thus either higher singleton has both strict cuts against the other two. For the fresh singleton use that the left endpoint of the pair of higher events is at most the larger of their left endpoints and its right endpoint at least the smaller of their right endpoints, by expanding the products in §1.2. All strict cuts hold, yet the normalized span $3/4$ exceeds $1/4+1/5$. This example only tests the cut algebra.

For $m=3,4$ the corrected (415) suffices for (5.2) by the printed comparison with $T(z)=z\log z$, allowing equality $W_e=T(z_e)$ for a fresh event. The printed strict lower bound in (4.3) needs this same qualification. Indeed the endpoints have comparable $W$ and $\log W_h\sim\log z_{\min}$, giving a gap $\le m+o(1)$. Three fresh primes would span at least $(4+o(1))\log W_h$. For exactly two, apply (415) to those two in order. The upper bound in units of $\log W_h$ is at most $1+1/2+1/3+o(1)$ by higher exponent spacing, against a lower bound $2+o(1)$. Hence at least two events are higher. After exclusion of two fresh primes, the same upper bound applies to any pair and is strictly below $3$ even with the logarithm taken at the pair maximum. This gives the needed implications under HP(7) or HNC.

To obtain an eventual bound of two under these hypotheses apply the first merge reaching size three in Paper I.5 §3 to **each** late jump of size at least three. This gives a strict block of size three or four in $t$ order and distinct bases by late spacing. To see unordered strictness, at any fixed partial mass the fractional prefix in that order maximizes $U$ because $u_i/w_i=1/t_i$. On each interval of prefix masses the exponential of the interpolated $U$ lies below or on the chord of the two prefix values by convexity. At every interior mass this chord is strictly below the full chord by ordered strictness. This proves every proper subset test. The unconditional transfer and (373) have no need of the larger deletion. The original TeX remains unchanged.

### 12.2 Four nodes and a norm obstruction

**Lemma 173 (unconditional, written, coordinator-checked).** Let $0<m<n<M$ be integers, $b_j$ positive integers at the four indices $j=0,m,n,M$. Suppose $0<z<1,\ t>0$ satisfy
$$
 1+jt=(b_j/b_0)z^j \quad(j=0,m,n,M),\qquad Mt=o(1). \tag{416}
$$
In this asymptotic statement the integers can all vary. Necessarily
$$
 1\ll b_m m(M-m)t . \tag{417}
$$
If the indices have gcd one, $b_j\le 2X$ and $-M\log z=O(\log X)$, then $M=O(\log X)$ as well.

**Proof.** Eliminating $t$ gives the two trinomials
$$
 F_j(Z)=M b_j Z^j-j b_M Z^M-(M-j)b_0,\qquad j=m,n. \tag{418}
$$
Thus $z,t$ are algebraic. At any embedding sending them to $z',t'$ put $p=-2\log|z'/z|/t$. At the four nodes the quadratic $|1+v t'|^2$ agrees with
$$
 f_p(v)=(1+vt)^2 e^{-pvt}.
$$
If $p=0$, $t'=t$ by coefficient comparison. Otherwise by Rolle the third derivative
$$
 -p t^3 e^{-pvt}\big((p(1+vt))^2-6p(1+vt)+6\big)
$$
vanishes on $(0,M)$. Hence $p$ approaches the set $\{3-\sqrt3,3+\sqrt3\}$. In particular the second derivative has size $O(t^2)$ throughout the interval, so $|t'|\ll t$ by Rolle again.

Put $\alpha=b_0(M-m)z^{-m}$ and $\xi=b_M m z^{M-m}$. We have
$$
 \alpha+\xi=M b_m,\qquad
 \alpha^{M-m}\xi^m=(b_0(M-m))^{M-m}(b_M m)^m.
$$
Both are algebraic integers by substitution, since the leading coefficient is a unit. Thus
$$
 \theta=b_m(M-m)-\alpha=\frac{b_m m(M-m)t}{1+mt}
$$
is a nonzero algebraic integer with all conjugates of modulus $\ll b_m m(M-m)t$. Its norm proves (417).

For the last assertion the smaller root for $p$ is impossible. The sign of $f_p''$ is the sign of $2-4p(1+vt)+p^2(1+vt)^2$, negative throughout near $3-\sqrt3$, inconsistent with a matching quadratic of nonnegative second derivative. Near $3+\sqrt3$ there is at most one possible $p$. Indeed the displayed third derivative divided by $t^3$ is strictly decreasing in $p$ there, uniformly for $0\le vt\le Mt$, by differentiation at $vt=0$ and continuity. The difference of two candidate functions would have a third derivative of strict sign despite matching a quadratic at four nodes. For fixed $p$ the quadratic is unique, determining $\Re t'$ and $|t'|$, hence giving at most two choices. Given $t'$, the powers of $z'$ in (416) determine $z'$ by gcd one. Thus $d=[\mathbb Q(z):\mathbb Q]\le3$, and $|z'|\le z$ at every embedding.

Write $|\operatorname{Norm}(z)|=A/B$ in lowest terms, $B>A\ge1$. The norms of $\alpha,\xi$ give $A^m\le(b_0(M-m))^d$ and $B^{M-m}\le(b_M m)^d$. Also $(B/A)^M=X^{O(1)}$ by $-M\log z=O(\log X)$ and the bound on $p$. Multiplying yields $2^M\le B^M\le (2XM)^{2d} X^{O(1)}$. This proves the claim. $\square$

**Theorem 174 (unconditional, written, coordinator-checked).** There is an absolute $c>0$ such that the following holds for large $X$. Choose four higher hits, put $L=\min_i L_i$ and take $E>0$. If all four $x_i$ have distance $\le e^{-E}$ from a common progression
$$
 \{A+k v:0\le k\le M,\ k\in\mathbb Z\},\qquad A,v\in\mathbb R,\quad M\ge1,
$$
then
$$
 M\log X>c\min(E,L). \tag{419}
$$
Primality is unnecessary for this assertion if the integer bases are distinct.

**Proof.** Suppose $M\log X\le c T$, $T=\min(E,L)$, with $c$ small. Thus $T$ exceeds a sufficiently large absolute multiple of $\log X$. By (414) and the spacing following it, the indices are distinct. Order them increasingly after reflecting if necessary, translate to start at zero and reduce $M$ to the occupied width, writing the indices as $0,m,n,M$. With $u=(x_M-x_0)/M>0$ the errors $x_j-x_0-ju$ are at most $2e^{-E}$ by linear interpolation of the endpoint errors. Put
$$
 z_0=e^{-u},\qquad t_0=u/x_0.
$$
Then $Mu=O(\log X)$, $Mt_0\gg X^{-2}$, and $z_0\ge X^{-O(1)}$. Subtract (414) at zero from the other identities and exponentiate to obtain
$$
 (b_j/b_0) z_0^j=1+jt_0+O(e^{-T}).
$$
Consequently $F_m(z_0),F_n(z_0)=O(X^{O(1)}e^{-T})$ and
$$
 z_0 F_m'(z_0)=-M m b_0(M-m)t_0+O(X^{O(1)} e^{-T}).
$$
The main term has magnitude at least $X^{-O(1)}$. Both polynomials and their first two derivatives are polynomially bounded on $[0,1]$ since $M\le X$. The distances of $z_0$ to both ends exceed an inverse power of $X$. The mean value theorem on either side of $z_0$ therefore gives a real root $z\in(0,1)$ of $F_m$ within $X^{O(1)}e^{-T}$, and $|F_n(z)|\le X^{O(1)}e^{-T}$.

Let $F$ be the primitive irreducible factor of $F_m$ containing $z$, of leading coefficient $a$ and roots $\zeta$. Then
$$
 |a|\prod_{\zeta}\max(1,|\zeta|)\le \sum_j |[Z^j]F_m|\ll MX .
$$
Indeed the expression is multiplicative and at least one for each nonzero integer factor. Its logarithm is the circular mean of the log modulus by factoring and using the power series for $\log(1-w)$ inside the unit disk, or taking radii decreasing to one outside the root moduli equal to one. If $F_n(z)\ne0$, its resultant with $F$ is a nonzero integer, the product $a^M\prod_\zeta F_n(\zeta)$ up to sign. This identity follows by diagonalizing multiplication by $F_n$ at the distinct roots of $F$ in the polynomial quotient, or by the Sylvester determinant. Isolating the small factor gives
$$
 1\le |\operatorname{Res}(F,F_n)|\le \exp(-T+O(M\log X)),
$$
impossible for small $c$. Hence both polynomials vanish exactly. Set $t=((b_M/b_0)z^M-1)/M=t_0+O(X^{O(1)}e^{-T})>0$. Now (416) holds, yet
$$
 b_m m(M-m)t\ll (X/L)M^2\frac{\log X}{MX}\le O(c),
$$
contradicting (417) after decreasing $c$. $\square$

**Corollary 175 (unconditional, written, coordinator-checked, external input (298)).** Fix $0<\epsilon<1$. Uniformly for every such progression with $M\le X^{1-\epsilon}$, only $O_\epsilon(1)$ higher prime hits satisfy the proximity test with $E=X^{1-\epsilon/2}$.

**Proof.** Put $U=X^{1-3\epsilon/4}$. At most three hits with $L_i\ge U$ qualify by (419). Of the others suppose there are $n>2+8/\epsilon$, fixed before the height limit. The matrix with rows $(1,k_i)$ has $n-2$ independent integral left null vectors with entries $O(M)$, by the minors of two rows with different indices, or by differences if all indices coincide. Multiplying their coordinates by $b_i$ gives $n-2$ independent rational forms in the $L_i$ of coefficient height $O(\log X)$ and values $O_n(M e^{-E})$. The logs are rationally independent by prime factorization. Use É. Gaudron, [*Minorations simultanées de formes linéaires de logarithmes de nombres algébriques*](https://arxiv.org/abs/1004.3652v3), Théorème 2.1, pp. 3–4, in the archimedean rational case with auxiliary parameter $e$, zero constant terms, $\log a_i=eU$, $T_u=\mathbb Q^n$ and $s=n-2$. Its negative log bound on the maximum is
$$
 O_n((\log X)^2 U^{n/(n-2)})=o(E),
$$
a contradiction. The theorem statement and specialization were checked in the source. $\square$

**Why three is different (barrier, written).** Even a fixed index pattern $0,1,3$ can occur on the actual geometric curves with real bases. Write
$$
 r+2s\sqrt3=(3+2\sqrt3)(7+4\sqrt3)^j,\qquad
 b_0=s,\quad b_1=(r-1)/2,\quad b_3=3(b_1-1).
$$
Here $r$ is odd, $s$ integral and $r^2-12s^2=-3$. Thus $b_1^2+b_1+1=3b_0^2$ and $b_1^3-b_0^2 b_3=1$. Put $h_i=H(X+\log b_i)$ with $H+\log H$ equal to its argument. For $X=c b_1^{3/2}$ on compact positive $c$-ranges,
$$
 2h_0-3h_1+h_3=(1+o(1))\log(1-b_1^{-3})
       +(1+o(1))\,3(\log\sqrt3)^2/X^2 .
$$
Indeed expand at $X+\log b_0$ with shifts tending to $\log\sqrt3,3\log\sqrt3$, using $H'=H/(1+H)$ and $H''=H/(1+H)^3$. The signs differ for constants $c$ on opposite sides of $\sqrt3\log\sqrt3$. For the exact positive real inverse bases $W(q_i,b_i)=e^X$, each $b_i\log q_i$ differs from $h_i$ by $O(e^{-c'\sqrt{b_1}})$ by (414). Continuity preserves a crossing on the exact curves. The example supplies no nearby primes at the required precision.

### 12.3 How much can exact lifting buy?

**External hypothesis, unverified.** The following implications use two explicit hypotheses. Neither is used in §12.2 or §12.4.

* For each fixed $s$ there is an exponent $B_s\ge8$. Given $H\ge2$, a real $s$-tuple $z$ with $|z_i|,e^{\pm z_i}\le e^H$ and $T\ge H^{B_s}$, there is a real tuple $z'$ at sup distance $\le\exp(-T/H^{B_s/4})$ such that every integer polynomial of total degree and logarithmic coefficient height at most $H$ taking modulus $\le e^{-T}$ on $(z,e^z)$ vanishes on $(z',e^{z'})$. Call this simultaneous lifting. This is a restriction of the claim of K. He and W. Jian, [Hexagon 2612.05839v1](https://hexagonmath.org/2612.05839v1), Definition 1.1 and Theorem 1.2(i),(ii), with no discrete variables or algebraic shifts. Their tests with conjugates preserve realness. We use only sufficiently large budgets and can enlarge the exponent.
* Real Schanuel in fixed dimension says that $r$ rationally independent reals together with their exponentials have transcendence degree at least $r$ over $\mathbb Q$. This is part of the claim in [OpenAI, *Schanuel's conjecture*, Theorem 1.1](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Schanuels-conjecture-December-11-2026/paper.pdf). It also follows from the full He–Jian claim. Indeed if the transcendence degree were smaller, every $r$-coordinate subtuple of the $2r$ entries would have a fixed polynomial equation. Fix a budget containing all these equations and the tuple. Theorem 1.2(iv) with $h=r$ gives a nonzero integer row of bounded size independent of $T$ vanishing on the corrected arguments. As $T\to\infty$ a row recurs, contradicting independence by (i).

**Small bases.** Assuming simultaneous lifting in dimension three, there exists $\delta_0>0$ such that at most one hit has $L_i\le X^{\delta_0}$. Take two such primes $p,q$, arguments $(L,M,t)=(\log p,\log q,a\log p-b\log q)$ with exponents $a,b$. Then $t=O(\log X)$ by (414). Use $H=10(1+\max(L,M)+\log X)$ and $T=X/2$ with $\delta_0 B_3<1$. The tests
$$
 e^L-p,\quad e^M-q,\quad t-aL+bM,\quad
 p(q-1)L e^t-q(p-1)M \tag{420}
$$
fit the budget. The first three vanish and force the real tuple to remain fixed. The last has size $\le e^{-T}$ by subtracting (414) with its geometric terms retained, since $p q=e^{o(X)}$. Exact vanishing would make $L/M$ rational, impossible. This argument specifically encodes the **difference** of the long exponents in one coordinate, so its exponential remains moderate. The coefficient heights of the first two equations still cost $L,M$.

**Theorem 176 (conditional on real Schanuel, written, coordinator-checked).** Fix $\delta>0$. Let $N$ distinct integers $1\le b_i\le X^{1-\delta}$ have positive reals $\xi_i=X+O(\log X)$ satisfying
$$
 \xi_i+\log \xi_i=C+\log b_i . \tag{421}
$$
For fixed $N$ and sufficiently large $X$, the rational row space
$$
 \{d\in\mathbb Q^N:\ \sum d_i=0,\ \sum d_i\xi_i=0\}
$$
has dimension at most one. Further, the ratios $\xi_i/\xi_0$ have transcendence degree at least $N-3$. The model allows $C$ to vary freely.

**Proof.** Choose an affine basis $\xi_0,\ldots,\xi_r$ over $\mathbb Q$, so the differences $u_i=\xi_i-\xi_0$, $1\le i\le r$, are rationally independent. Put $t_i=u_i/\xi_0$, $t_0=0$. Since $e^{-u_i}=b_0(1+t_i)/b_i$, real Schanuel implies
$$
 \operatorname{trdeg}_{\mathbb Q}\mathbb Q(t_1,\ldots,t_r)\ge r-1 . \tag{422}
$$
A further node $\xi_a=\sum_{i=0}^r a_i\xi_i$ with rational $\sum a_i=1$ has $A=\sum a_i t_i$. By (421),
$$
 (1+A)\prod_{i=0}^r(1+t_i)^{-a_i}
   =b_a\prod_{i=0}^r b_i^{-a_i}.
$$
Clear powers by a common denominator. Differentiating this algebraic identity over $\mathbb Q$ gives
$$
 \sum_{i=1}^r a_i(t_i-A)\,\frac{dt_i}{1+t_i}=0 . \tag{423}
$$
These are formal field differentials. Indeed derivatives independently prescribed on a transcendence basis extend over each algebraic generator by differentiating its minimal polynomial, whose derivative is nonzero in characteristic zero. The evaluations on the $t_i$ therefore have rank at least $r-1$. Hence the rows in (423) have rank at most one over the field of the $t_i$. Including index zero preserves this, since the entries $a_i(t_i-A)$ including that index sum to zero. No row is zero and its support is exactly the support of $a$ by distinctness of the nodes.

Suppose two further nodes have coordinates $a,d$, with corresponding values $A,D$. The rows are proportional, say $a_i(t_i-A)=\lambda d_i(t_i-D)$, and have identical support $I$. On it
$$
 t_i=A+(D-A)c_i,\qquad c_i=\frac{\lambda d_i}{\lambda d_i-a_i}.
$$
The denominators are nonzero since $A\ne D$. All $c_i$ are distinct and nonzero. Taking the $a$-weighted sum gives
$$
 \sum_{i\in I}\frac{a_i d_i}{\lambda d_i-a_i}=0 .
$$
The poles $a_i/d_i$ are distinct, with nonzero residues, so $\lambda$ and the $c_i$ are algebraic. With $h=(\xi_d-\xi_a)/\xi_a$ we have $\xi_i/\xi_a=1+c_i h$ on $I$ and
$$
 \prod_{i\in I}(1+c_i h)^{l a_i}=\prod_{i\in I}(b_i/b_a)^{l a_i}
$$
for a common positive denominator $l$. The left side is a nonconstant rational function of $h$ with distinct linear factors. Thus $h$ is algebraic. All the indicated ratios to $\xi_a$, including $\xi_d/\xi_a$, are now algebraic. The corresponding differences are algebraic multiples of $\xi_a$, with algebraic exponentials by (421). Two rationally independent differences would contradict real Schanuel in dimension two. They therefore lie on a rational line. This includes at least four distinct nodes since $|I|\ge2$.

Order these points starting at the smallest and express them as $\xi_*+j u$ with $u>0$ and primitive nonnegative integer indices. Take four of them, including the endpoints, and divide their indices by their gcd, rescaling $u$. With $t=u/\xi_*$ and $z=e^{-u}$, (421) gives (416). Lemma 173 gives $M\ll\log X$, then $b_m m(M-m)t\ll X^{-\delta}(\log X)^2$, a contradiction. Thus $r\ge N-2$ and (422) proves the second claim. $\square$

**Corollary 177 (conditional on both hypotheses, written, coordinator-checked).** Fix $N\ge4$. For some $\eta>0$, any $N$ higher hits with $L_i>X^{\delta_0}$ have a simultaneous perturbation of their $L_i$ by $\le e^{-X^{\delta_0/2}}$ such that all the following tests vanishing to tolerance $e^{-X^{\delta_0}/2}$ become exact. Use integer polynomials in the $L_i$ of total degree and logarithmic coefficient height at most $X^\eta$. At the new point the $x_i=b_i L_i$ have at most one rational affine dependence and the $L_i/L_0$ have transcendence degree at least $N-3$.

Indeed apply lifting to $z_i=\log L_i$, with exponentials $L_i$, and include the equations
$$
 b_i e^{z_i}+z_i-b_0 e^{z_0}-z_0=0 .
$$
The errors are $O(e^{-X^{\delta_0}})$ by (414). Use $T=X^{\delta_0}/2$, $H=2X^\eta$, $\eta B_N<\delta_0/2$. The budget covers both types of tests. Exponentiating the displaced coordinates costs $O(X)$ in the error. The resulting $\xi_i=b_i e^{z_i'}$ satisfy (421) exactly for a common $C$, and $b_i\le X^{1-\delta_0/2}$ eventually. Apply Theorem 176.

For example, under these assumptions no two independent integer rows with zero row sums and coefficients $\le e^{X^{\eta/2}}$ in absolute value can both kill the vector $(x_i)$ to the stated tolerance. More generally, if $N$ hits are all approximated in $x$ by one real affine combination of $d$ integer columns with entries of size at most $e^{X^{\eta/2}}$ and errors $\le e^{-X^{\delta_0}}$, then $N\le d+2$. Indeed for $d\le N-3$ take two independent rows from the left kernel of the columns and the constant column using maximal minors. The fixed-size determinant cost fits the budget.

In (403)–(406), fix $0<\epsilon<1/60$. On the strip outside (404), $L>X^{1/4-\epsilon}$, so the small-base threshold can be taken below this power. Four edges forming a forest on the primes are impossible under the two hypotheses. Use their vertices as the list and cross multiply the equalities of the four normalized ratios $(M_i/L_i)/\rho_i$ with the first. The resulting three tests have height $O(\log X)$ and exponentially small errors. After lifting, the ratios at every vertex relative to vertex zero are rational functions over $\mathbb Q$ of the common ratio and the root ratio of each component other than the one containing zero, by following the forest. There are $N-4$ components. This gives transcendence degree at most $N-4$, contradicting Corollary 177. Thus the remaining graph has at most six edges, since each component of $v$ vertices costs $v-1$ forest edges and has at most $\binom v2$ edges. Together with §11.2 this would remove the restriction (404) for this range of $\epsilon$. Nothing in the argument forces a common ratio table in an unbounded jump.

### 12.4 What is lost by coarsening the window?

**Proposition 178 (barrier, written, coordinator-checked, inherited short-interval prime theorem).** Fix $n\ge2$, distinct positive integers $d_1,\ldots,d_n$ and $D\ge1$. Let $T\to\infty$ and take **any** integer $a=a(T)\to\infty$ with $Y=T/a$ satisfying $Y/\log T\to\infty$. Put $b_i=a d_i$. There exist constants $\rho>\sigma>\kappa>0$ depending only on the fixed data, distinct primes $p_i$ and $X\asymp T$ such that $L_i=\log p_i\asymp Y$,
$$
 |\log W(p_i,b_i)-X|\le e^{-\rho Y},
 \qquad
 |P(L_2/L_1,\ldots,L_n/L_1)|>e^{-\sigma Y} \tag{424}
$$
for **every** nonzero integer polynomial $P$ of total degree $\le D$ and coefficient modulus $\le e^{\kappa Y}$. One can ensure that even the first two positions are farther apart than any fixed power of $T$. Thus even in a prescribed pattern of exponent multiples, passing to this coarser scale can destroy the possibility of forcing a bounded-degree equation. This is not a counterexample to WSC.

**Proof.** Vary $X$ on $[T,2T]$. Put $h=H(X+\log a)$, $\xi_i=H(X+\log b_i)$, $\lambda_i=\xi_i/b_i$. The ratios $\lambda_i/\lambda_1$ are analytic germs in $z=1/h$ at zero, since
$$
 \xi_i=h+u_i,\qquad u_i+\log(1+zu_i)=\log d_i .
$$
The $n-1$ ratios are algebraically independent as germs over $\mathbb C$. Indeed a relation would give a polynomial relation in the $\xi_i$ by clearing powers of $\xi_1$. With $s=e^{X-X_0}$ near one at any sufficiently large real $X_0$ and $a$ held fixed, the equations are $\xi_i e^{\xi_i}=a d_i e^{X_0}s$. The single-coordinate sheet permutations proved in §11.4 apply at distinct positive starting values. Moving one sheet through infinitely many values while fixing the others forces every coefficient polynomial in the remaining variables to vanish, first at ordinary points of a small arc and then identically. Induction excludes the relation. This argument uses just the inverse functions and their analytic continuation.

Let $F_i(z)$ denote the $m=\binom{n-1+D}{D}$ monomials in these ratios. For $m$ distinct points in the indicated $z$ interval,
$$
 |\det(F_i(z_j))|\gg T^{-C}\prod_{i<j}|z_j-z_i|
$$
with fixed $C$. Indeed take a constant change of basis to germs of distinct initial Taylor orders $k_1<\cdots<k_m$, rescale $v=Tz$ in a fixed compact subinterval of $(0,\infty)$ and scale column $i$ by $T^{k_i}$. The columns converge with $m$ derivatives to nonzero multiples of $v^{k_i}$. After division by the Vandermonde, convergence is uniform also at collisions, by successive divided differences and their integral formula obtained by iterating the fundamental theorem of calculus. The limiting quotient never vanishes. At repeated nodes use successive derivatives divided by factorials in each cluster. A nonzero sum of $m$ distinct powers cannot have $m$ positive zeros with multiplicity, by dividing out the smallest power, differentiating and using Rolle inductively. Compactness proves the bound.

Fix $\sigma>0$ small, chosen below. If a polynomial of coefficient norm at least one had modulus $\le2e^{-\sigma Y}$ at $m$ points of spacing $\ge e^{-\sigma Y/(2m^2)}$, matrix inversion by cofactors would contradict the norm, since $\log T=o(Y)$. Its exceptional set is therefore covered by at most $m-1$ intervals of twice that spacing. There are at most $\exp(m\kappa Y+O_m(1))$ tests. For $\kappa<\sigma/(4m^3)$ the union has length $o(1/T)$ while the possible $z$ interval has length $\asymp 1/T$. Choose $X$ outside the exceptional sets in this coordinate.

Put $q_i=\exp(\lambda_i)$, so $q_i^{b_i}\log q_i=e^X$ and $\lambda_i\ge c_0Y$ for fixed $c_0>0$. Use R. C. Baker, G. Harman and J. Pintz, [*The Difference Between Consecutive Primes, II*](https://doi.org/10.1112/plms/83.3.532), Proc. London Math. Soc. **83** (2001), 532–562, in the form of §3.4. Assume $d_2>d_1$ for the description of the rounding, interchanging the displacement choices for labels 1 and 2 otherwise and keeping the ratio tests unchanged. Choose a prime within $O(q_i^{0.525})$ below $q_i$ for $i\ne2$, and below $q_2-q_2^{0.7}$ within $O(q_2^{0.525})$ of that value for $i=2$. These are distinct because the log bases are separated on scale $Y$. The log errors are $O(e^{-0.3c_0 Y})$. The log of the geometric correction is $O(1/q_i)$ and the derivative of $\log W(e^v,b_i)$ is at most $b_i+1/v$. Thus the first bound of (424) holds for $\rho=c_0/5$. The change in each test is $O_D(e^{\kappa Y-0.3c_0Y})$ with constants also depending on the fixed labels and $n$, giving the second bound with $\sigma=\rho/2$. For the separation clause with $d_2>d_1$, the displacement of the second log position is $(1+o(1))b_2 q_2^{-0.3}$ in magnitude, dominating the first error. Its absolute position displacement is $\exp(X-o(X))$ since $a\to\infty$. This proves the assertion. $\square$

The construction works in the compact band by taking $a\asymp\sqrt T$, or with $a$ tending to infinity arbitrarily slowly. For fixed $n\ge3$, taking $D=1$ also rules out the grid in Corollary 175 at tolerances much finer than $e^{-\sigma Y}$ and polynomial index size, by the same two-column minors. The true window has logarithmic error $O(X^3e^{-X})$. The distinction is especially important when the proof retains only $\log W_i-X=O(e^{-cY})$ before attempting to produce short relations.

### 12.5 Strategic assessment and transfer of proof methods

**Verdict.** The original proof burden is essentially unchanged. There is a new unconditional obstruction to four accurately aligned log powers, and a way to detect the loss of information in one proposed route to alignment. Neither establishes an alignment mechanism. No family constructed here violates WSC. The cut correction in §12.1 repairs a sufficient criterion. Even a proof for level one alone would leave the quantifier over levels open.

**Which target survives the reassessment?** We used the dependency synthesis of the original §§1–86 through CP84, the corrections ledger, Paper I.5 and the full subsequent arguments in §§7–11. This is a reassessment of the available mathematical content. The compaction does not contain every early proof. Three distinctions change the priority order.

1. The transfer in §1.2 and CP87 (373) give two genuinely necessary tasks, $C_{\rm fin}=\infty$ and $\Lambda=0$. One cannot discard the first by improving the diffuse bound. In the counting language (304), even one fixed radius with unbounded cardinality defeats the assertion, while the mass condition needs only a liminf over radii. A uniform bound in the whole $X^3$ window, a summable majorant (296) and pair separation at all heights are stronger objectives in their respective uses. The one-height benchmark (56) alone is too weak. The independent selections from §§2.3 and 4.3 explain why increasingly sharp bounds on components or on a common table can miss the whole witness. The graph may have only isolated vertices.
2. The early common-anchor selection (54), (140), (247) is stronger than a recurring pattern at a few offsets. It gives repeated tests with divergent reciprocal mass under the special premise excluding (31) everywhere. CP85–86 developed related offset laws, and CP87–88 made the selected-radius distinction usable under finite local counts. CP89 §11.4 exploits the common anchor to test height-dependent polynomials. Here the same analytic independence, combined with short-interval primes, produces (424). In particular there is no general justification for extracting a low-degree equation from a **fixed** pattern at that coarser tolerance. This does not treat the infinite return system or every exponential constant. There is still no uniformity for a growing pattern, and no reason for the light lists in (305) to obey the common-anchor premise.
3. The viable part of CP88–89 is the retention of a common height with arithmetic data. The tests (389) and (391) keep the large prime powers. The new comparison (420) retains the full exponential precision using one additional small argument. By contrast passing from (414) to the pure inverse curves uses up much of that precision. The new norm argument gets past the difficulty of ruling out an accurately supplied progression even with **moving** labels. The Pell example shows why simply reducing the four nodes to three fails on real bases. Proposition 178 also tests the opposite hypothesis that (414) at the scale of its geometric correction might itself force many small equations.

**Two attempts to force structure.** The first attempted to extract information by taking a dual to the CP89 congruence. Here is an obstruction for the central columns of (400), even when their scales vary. Write $a_i^*=A_{ijk}(\tau)-2^{m+k}$ and $Z_i^*=2^{m+k}(p_i p_j-1)$, with the subscript now denoting the entire column. Take $J=s-\lfloor\log_3 s\rfloor$. By the local calculation in §11.1 a common denominator $Q$ prime to 3 clears all $a_i^*$ with $3^J\mid Qa_i^*$. For **any** $\lambda\in[0,1]$ choose $u$ nearest $\lambda 3^J$ and an integer $t$ with $3^J t\equiv u\bmod Q$. Then $t a_i^*\equiv u a_i^*/3^J\bmod1$ for every column. On hits,
$$
 \|t a_i^*-\lambda Z_i^*\|\le 2\cdot 2^{-s/3}+3^{-J}|Z_i^*|=o(B^{-1})
$$
uniformly, since $|Z_i^*|\le 2^{m+d+N/500}$. Thus even simultaneous approximation to every scalar multiple of the label vector at this precision is automatic. This calculation alone says nothing about a rectangle in the projected span. A useful dual argument must extract additional constraints, for instance on the permitted representatives $t$, or prove an image bound after (411). The dimension estimate (402) cannot substitute for this step.

The second attempted to encode many primes by one cheap polynomial on normalized rational coordinates. There is an intrinsic cost even **assuming** the full He–Jian claim. Its exponent $B$ in dimension $(0,s,0)$ must satisfy $7B/8\ge s+2$. To see this, fix $s$ distinct primes. Their logs are algebraically independent under the claim by §12.3, and the tests fixing their exponentials pin the real arguments. Take $D=\lfloor H\rfloor$ and polynomials of total degree $\le D$ on these arguments with each coefficient of the form
$$
 \sum_{j=0}^{D-1}a_j2^{j/D},\qquad 0\le a_j\le\lfloor e^{H/2}\rfloor,\quad a_j\in\mathbb Z .
$$
The field has degree $D$ by Eisenstein. Differences of coefficients are algebraic integers with all conjugates bounded by $2D e^{H/2}$, so have logarithmic height at most $H$ eventually. Independence over the algebraic numbers follows by multiplying conjugate equations. Thus $\exp(\Omega_s(H^{s+2}))$ distinct real values lie in an interval of length $\exp(O_s(H))$, with the primes fixed. Two differ by at most $\exp(-c_s H^{s+2})$. At $T=H^B$ the full Theorem 1.2(ii) allows algebraic coefficients and uses threshold $\exp(-H^{7B/8})$. If $7B/8<s+2$ it forces equality at this pinned point, a contradiction.

For example with $n$ primes of log size $\asymp L$ take $p_i/2^{\lfloor L_i/\log2\rfloor}$. At degree $D\le H$ a direct count compares $\exp(O_n(D^n H))$ polynomials of logarithmic height $\le H$ with a grid of spacing $2^{-D\max_i\lfloor L_i/\log2\rfloor}$ in an interval of length $\exp(O_n(H))$. The guarantee by this count requires $D^{n-1}H\gtrsim_n L$. For $s\ge n$ and $H^B=O(L)$ this misses by a power. This limits the counting argument only. A special equation or an estimate restricted to a much smaller family of tests could behave differently.

**Outside proofs and the transfers attempted.** The following are proof readings and checks of individual steps. An author's report of Lean verification is distinguished from a local build. None was rebuilt here. The published results of Gaudron and Baker–Harman–Pintz cited above are the external estimates used in the unconditional arguments. No recent AI proof or unreviewed headline result is needed for those arguments.

- **Selected scales and a private modulus.** G. Tsoukalas et al., [AlphaProof Nexus, arXiv:2605.22763v2](https://arxiv.org/abs/2605.22763v2), Appendix B.4, Erdős 12(i) and 125, pp. 31–35, report Lean proofs. In the [Lean file for 125](https://github.com/google-deepmind/alphaproof-nexus-results/blob/main/APNOutputs/ErdosProblems/erdos_125.variants.positive_lower_density.lean) (blob dd6f9a90a4699f4e8508c04d0c7202525bddf16d), we checked the statements of `density_multi_scale` with factor $11/12$ and `target_theorem_0` on lower density. In [125](https://www.erdosproblems.com/125), fix the old cutoff $N_0$ first. Choose $3^k,4^m$ close with minimum $M$ so that $N_0|3^k-4^m|/M$ is small. The upper digits still give an admissible sum below $N_0$. The residual width is at most $N_0|3^k-4^m|+(3^k-1)/2+(4^m-1)/3$. This contracts the count divided by scale by $5/6+o(1)$ along chosen scales, sufficient for zero **lower** density. Applied to (304), the direction of the limit is right. But dividing an event into high and low digits does not give a new event at the lower scale, and a collection of returns (140) supplies no such map for all hits. In 12(i) ternary digits prevent carries inside a block, while a new odd prime modulus divides that block and every later block is 1 modulo it. In our congruence test only the interpolation columns have a freely chosen multiplier. The prime powers already have prescribed sizes. The automatic phases above illustrate what goes wrong when using a common modulus.
- **An integer tail.** T. Feng et al., [arXiv:2601.22401v3](https://arxiv.org/abs/2601.22401v3), §2.2, pp. 11–15, Erdős 1051. Remark 2.2 flags a strict inequality error in the original output and reports Barreto's Lean formalization. With $P_n=\prod_{j\le n} b_j$, rationality with denominator $q$ puts the scaled tail $K_n=qP_n R_n$ in the positive integers. Telescoping gives $K_{n+1}\le qP_n$ and $b_{n+1}K_n=qP_{n-1}+K_{n+1}$. Thus $P_{n+1}\ll P_n^2$, making $2^{-n}\log P_n$ convergent after a summable one-sided adjustment. The improved tail bound then forces $L^2\ge L^3$ for the resulting limit $L$ of $b_n^{1/2^n}$, contrary to $L>1$. We lack nested denominators from one height to the next. The usable idea was to force a positive integer **at one height**, in (417), with the other nodes controlling all its conjugates. The trinomials avoid a product of denominators over an unbounded list.
- **Consistency from overlaps.** For Aletheia see [arXiv:2602.10177v3](https://arxiv.org/abs/2602.10177v3), §3.3, and the actual FirstProof problem 9 argument in [Feng et al., arXiv:2602.21201v3](https://arxiv.org/abs/2602.21201v3), Appendix C.5. The latter reports four positive expert reviews for solution A. Compare D. Miao, G. Lerman and J. Kileel in [Abouzaid et al., arXiv:2602.05192v2](https://arxiv.org/abs/2602.05192v2), Appendix B.9. The $5$-minors in the four flattenings force a rank bound of four. Injective three-dimensional blocks then overlap in dimension at least two, making separate scalings consistent despite missing entries. We used the rank principle in (423). One possible differential relation forces any two extra rows to have identical support, then their common scalar satisfies a rational equation. The price is (422), currently conditional.
- **Killing exceptional restrictions at once.** From [Noemesis](https://github.com/kbr-/noemesis) we followed the mathematical work of K. Braun, [arXiv:2609.23015v2](https://arxiv.org/abs/2609.23015v2), §§2.3, 7, Lemma 7.4 and Theorem 7.8, with Lean verification reported. Restricting a polynomial linear in each row to each of $M$ high-rank flats costs at most an $e^{-k^2/m}$ fraction of the dimension. A single multiplier survives the joint kernel when $k^2\ge m\log(4M)$. The Boolean identities control its use on the other constraints. For the masks in §9.8 one can impose vanishing on a collection of missing patterns this way. Nonzero as a polynomial is insufficient. Every useful evaluation on hits might vanish as well. This requires a rank bound for the specialized evaluations. The analogous loss occurs in (402).
- **Four corners and digit witnesses.** O. Bordellès, [arXiv:2612.50033v1](https://arxiv.org/abs/2612.50033v1), §2.1, Lemma 1, uses a mixed finite difference within $4\delta$ of an integer. A derivative between $\lambda$ and $c_1\lambda$ rules out sides $a,b$ with $4\delta<\lambda ab\le c_1\lambda ab<1/2$. For the array $x_i-x_j$ the difference is identically zero. For $p_i p_j$ it is an integer product with no small upper bound. In (416) a different cancellation, subtracting a quadratic before differentiating three times, works without a rectangular array. S. Korsky, [Hexagon 2701.00892v1](https://hexagonmath.org/2701.00892v1), Lemmas 2.1 and 3.1 and §6, uses first nonzero digits and witness maps to control reuse of a color in Schur constructions. An attempted use on exponent labels would need control of carries through the map $b\mapsto H(X+\log b)$. That map has no digit compatibility in our hypotheses. Both works were treated as preprints.
- **Exact cancellation.** Q. Tang, L. Wu and S. Xu, [Hexagon 2612.01271v1](https://hexagonmath.org/2612.01271v1), Lemmas 2.1–2.2, report AI discovery and a Lean formalization of their product-form Lang–Waldschmidt counterexample. For $\mathcal L(t^j)=(4^{-j}-1)/(2j+1)$, fix four nodes $0,1,1/4,3/20$ and solve for the last quadratic factor of the monic node polynomial $P$ so $\mathcal L(P)=\mathcal L(tP)=0$. This gives $5/8,11/12$. The first error $\mathcal L(t^2P)=-23/921600$ fixes the leading term of a logarithmic form. We checked these identities independently. The nodes and weights can be designed there. For (389) both are constrained by prime powers. Bounds depending on a conjectural product of heights need independent justification, and the example is no counterexample to separation here.
- **Interpolating at moving scales.** See OpenAI, [*The irrationality exponent of π is 2*](https://github.com/openai/math/blob/main/preprints/The-irrationality-exponent-of-pi-is-2-September-24-2026/paper.pdf), §2, Theorem 2.1, and S. Krisman, [Hexagon 2612.00577v1](https://hexagonmath.org/2612.00577v1), Theorem 2.1 citing Liu–Jiang–Zhang and Lemma 3.1. The interpolation weights are separated before choosing approximations to one period. The denominator argument also uses valuations at a fixed finite set of primes. In (391) the real coefficients move, the important primes vary, and the supposedly distinct scales have bit lengths $X+o(X)$. Even very different base logs do not remedy the last defect. We used neither interpolation theorem. Krisman reports Lean verification with the scope specified there.
- **Finite precision on an exponential graph.** In OpenAI, [*Effective Zilber–Pink for mixed Shimura varieties*](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Effective-Zilber-Pink-for-mixed-Shimura-varieties-December-11-2026/paper.pdf), §7.4, Theorem 7.6(ii) and §9.1, the discrepancy between an algebraic and a horizontal frame has an algebraic logarithmic derivative. Bounding successive orders of this discrepancy against dimension is relevant to lifting. Low complexity there is subpower. The difference between subpower and sublinear is decisive here. He–Jian, cited in §12.3, use that comparison and a shared set of columns for the short-row condition. We checked the logical specialization, including the scale and the real constraints, without verifying the deep comparison theorem or its claimed consequences. This is why the lifting and Schanuel arguments have separate evidence labels.
- **Back at contact sets.** L. Milhiet, [Hexagon 2612.07269v1](https://hexagonmath.org/2612.07269v1), §§5–7, uses Maynard clusters free of higher transitions and a strict clean-block slope comparison for $\alpha<1$. See also [2612.07311v1](https://hexagonmath.org/2612.07311v1), Theorems 2–4, on conservation, density and conditional Borel statistics, and [2701.00531v2](https://hexagonmath.org/2701.00531v2), Theorems 1–3, on curvature and sieve bounds for margins. The linear abscissa at this endpoint has zero curvature. Density estimates allow exceptional jumps of arbitrarily sparse occurrence. The arguments inspected in these preprints therefore furnish no endpoint exclusion.

For provenance, direct requests to the Erdős Problems site, problem 125 and its forum were blocked (HTTP 403). We used the [community problem database](https://github.com/teorth/erdosproblems) for context and the authors' actual proof texts above. We also checked the [First Proof Project's official commentary](https://1stproof.org/documents/FirstProofSolutionsComments.pdf), §4.9. Kileel discusses a different test answer using the same minors and a torus stabilizer. That evaluation is distinct from the expert reports in the Aletheia paper. We do not infer acceptance by a website from a manuscript or infer formal verification of an adaptation from that of the source proof.

### 12.6 Proof burden, checks and handoff

**Status and next allocation.** NOT YET. Neither an unconditional bound for every fixed positive integer $k$ nor a genuine counterexample has been obtained. Before and after this checkpoint one must handle both the fixed-radius cardinality obstruction and diffuse positive mass. We should keep the exact transfer but give priority to a comparison at the original arithmetic precision. A further improvement to a ratio table, or to the width of the forbidden grid, is low priority until a source of such structure is proved.

There is a useful exact scale check for any proposed replacement. Put $G_i=p_i^{b_i+1}L_i/(p_i-1)$, including fresh events. Then $0<G_i-W_i\le 2L_i$, so the two diameters differ by at most $2D_E$. Consequently WSC for $G$ is **equivalent** to WSC for $W$ with the original joint limit. For any one index $j$,
$$
 G_i-G_j=\frac{e^{x_j}}{(p_i-1)(p_j-1)}
 \left[p_i(p_j-1)L_i e^{x_i-x_j}-p_j(p_i-1)L_j\right].
$$
It suffices and is necessary that the maximum absolute value of these differences divided by $D_E$ tend to infinity, since that maximum lies between half and all of the diameter. This is just bookkeeping, but identifies the family and the size of the tests one actually needs. In particular allowing a change of the level constant is harmless here. Losing a factor $e^{o(X)}$ in the permitted absolute diameter is not harmless.

A specific, **stronger** sufficient estimate for (328) would be that in every growing list of distinct primes with both minima diverging, $\max L_i=o(X)$ and $x_i=X+O(\log X)$ uniformly, at least one of the displayed brackets exceeds $e^{-X/2}$ in modulus. Indeed the lists of higher hits from (328) have all brackets $\le e^{-X+o(X)}$. Even this sufficient estimate needs only one pair in the list. It does not demand that every pair separate, or prescribe a rate of growth of the list. The next question is whether the sparse four-term graph tests (420), sharing an anchor, admit a separation estimate that costs essentially the sum of the **base** log heights and $\log X$, instead of a power of the largest such height. The generic exponent calculation in §12.5 shows why merely increasing the number of coordinates in unrestricted lifting is unlikely to work. A separate possible route is an arithmetic contradiction to the very small simultaneous product in (391) that is uniform at moving primes. No such input is known here.

For a counterexample the task is to place actual primes on the exact geometric curves with common absolute error $O(D_E)$ on a growing list, or to build diffuse positive mass directly. The rounding error in §12.4 is exponentially too large. For the recurrent case, reopen a selected-radius descent if a map taking actual high events to actual lower-scale events with a strict count contraction is found. For the CP89 congruence, reopen on new control of the image in (411) or of the mixed-scale arithmetic beyond the automatic phases. For the CP90 grid exclusion, reopen if the hits themselves force sufficiently accurate integer-indexed approximations. None of these reopening conditions is assumed necessary for the original problem.

**Research and reviews.** Codex used inherited settings, with three independent directions initially allocated roughly 10–14 minutes each and two subsequent proof readers roughly 3–6 minutes each. No credit balance was visible. The coordinator reassessed the active dependency record, read outside proofs, developed the lifting, norm, resultant and differential arguments, and checked the versions adopted here. The first three working records cover the following.

- The direct investigation reconsidered the jump test, compared moving-center estimates and attacked (406). The history investigation combined the short congruence, rational compression and affine restrictions. Their conditional approaches to the strip were superseded in the main text by the common forest argument. The automatic scalar obstruction is retained.
- The adversarial investigation tested strict cuts, possible prime constructions and what could actually disprove the conjecture. The clearing error led to (415) and a check of the downstream sufficient criteria. No change was made to the read-only Paper I.5.
- Following interruption, one reader checked the four-node and rank arguments and sharpened the degree and norm step. The other checked the cuts and lifting budget and developed the prime barrier. The displayed arguments include the coordinator's rederivations. The second derivative sign, the uniqueness of the nontrivial conjugate modulus, the factor height in the resultant and the uniformity at colliding determinant nodes matter to these versions.

Two members encountered usage limits before final delivery in the initial round. We recovered all three saved mathematical records and the coordinator notes. Unsaved work cannot be certified or recovered. Auxiliary determinant estimates for (406), further three-point tests, polynomial winding calculations and stronger variants in the reports remain working notes without separate acceptance. No candidate unconditional proof is awaiting a verdict. Reviews were internal. No new result was formally verified or externally peer-reviewed.

**Checks.** With assertions enabled, the CP90 script checked the symbolic third derivative, 168 pairs of planted and perturbed resultant examples with the norm identities, 32 exact Pell recurrences and three rational quadrature identities. It numerically bracketed 30 inverse roots of the full geometric sum for the two choices $c=0.7,1.3$ at $j=3,\ldots,7$. At $j=3$ both signs are negative. The first test incorrectly expected the asymptotic signs at every sampled index. The geometric correction to the largest exponent still matters there. The exception is retained in the script. At $j=4,\ldots,7$ the signs are opposite. These are finite checks only. The asymptotic assertion uses the expansion in §12.2.

**Persistence and files.** Incoming branch tip 1711e9f8603297e58ae4c6476c43ddc3d5f614a2. The numbered sync helper was tested by push and read-back before research (45d9b363c728238ee8b7c98278c5350d44479045), then used for incremental saves. On resumption we reconciled at d8e3bb4917dbaf6fe9be86db74a793b4cafbf7ea, repeated the remote check at 1228863ef9a3867711f46dbe2177a6455f9b53cf and restarted the watcher. We verified the last remote save, read the draft back and stopped the watcher before consolidation. The [verified recovery directory](https://github.com/LouisMlt/ca-contact-jumps/tree/99e5ef566f1c88b83e5103cfa3bbeb82c5999f99/research/ongoing_checkpoint/recovery/CP90) contains the assembled draft, index, script and full working reports. The [separate CP90 folder](checkpoints/CP90/) retains the reports, notes and script outside the active reading pack. Source downloads are excluded.

The primary was backed up before consolidation. Sections 1–11 remain byte-identical except for the continuation line in §6. The header, bottom line and numbering guide have been updated, and the ledger records the new limitations. The protocol and Paper I.5 remain unchanged. The SHA-256 values below are for the incoming files and final recovery records. Paths beginning with <code>CP90/</code> are relative to <code>research/ongoing_checkpoint/recovery/</code> at <code>99e5ef566f1c88b83e5103cfa3bbeb82c5999f99</code>. Outgoing hashes accompany the four-file ZIP.

| File | SHA-256 |
|---|---|
| `.scratch/alpha1-separation-CP89.md` | `dbe3ffdab51be10741dc4507856dca653685bb72a631da70e8989306b49b707e` |
| `research/alpha1-separation.md` | `dbe3ffdab51be10741dc4507856dca653685bb72a631da70e8989306b49b707e` |
| `research/alpha1-separation-failed-approaches.md` | `97b65efbf4e60d77f4afd6f1a81466fc80fcc8a4f0dd76fc16387664fcc307ff` |
| `research/open-math-research-protocol.md` | `8eafcb70e2bde25f13a5a87f714ceef4f55736eb98a2cfbb0675b2d54b6befda` |
| `research/paper1_5_alpha1.tex` | `e04fbf7f42b2d525933d24b890f57642d1e36d25302cb3f4ed59771114dff6b4` |
| `research/ongoing_checkpoint/recovery/scripts/sync.sh` | `0118226e8bb2c1a2e09005a2a269a2a2b2849f351c60912951e468766fc7e080` |
| `CP90/current-state.md` | `602243fe96f39f7dd10d6ce560d54ccebe97584e59012b08831c169c526dee34` |
| `CP90/scratch/lift.md` | `f085fb8112e50f9fb4317c48ea648e72bda5f01cc1d0b5c4355c001587ac2d94` |
| `CP90/scratch/section.md` | `c665426d78f517b70cf14935209f552b453087c4e84a12cc58fa662cadb7b68e` |
| `CP90/scratch/sources.md` | `4e039991735cddb3966a98bf2fe86bc2c959c816a66f1bb28f2ff654faa1d8b1` |
| `CP90/member-reports/adversary.md` | `333e55e6c7142a93175485d6afeddd4c9e708f45eaa4687efc4f732f42044a5e` |
| `CP90/member-reports/direct.md` | `2c9fa52e42f5e3956a756329986e2f51ebb258c43da34678ef9d81a5f9b9d5eb` |
| `CP90/member-reports/history.md` | `186ba083c7705d9cf320b05b0c70b50abd06cc00046aaf8db9fa69f8d0f961b8` |
| `CP90/member-reports/proofread.md` | `76f08bcd4da8fbb2dea4f571b0b393ac86473024efec67930943627bd20ecae9` |
| `CP90/member-reports/review.md` | `32a6a02c3791f8c2f4f40a370b546fa541490fa9babb93da159fe303059c858c` |
| `CP90/scripts/checks.py` | `1ad6e1e46bcbbd4765b16c02694c9a0c17d8e79ba17be97e61d768867ade5291` |
