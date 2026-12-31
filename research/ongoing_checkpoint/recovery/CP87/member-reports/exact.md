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
