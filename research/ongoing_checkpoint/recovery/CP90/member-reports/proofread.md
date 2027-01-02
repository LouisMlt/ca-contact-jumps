# CP90 proof audit of the exact lift

**Member-reported, pending review.** Independent audit of scratch/lift.md. No scripts or external black boxes used. Working assumption throughout is the *exact* model of distinct positive integral labels $b_i\le X^{1-\delta}$ for fixed $\delta>0$, $x_i+\log x_i=C+\log b_i$, $x_i\asymp X$. Transference from approximate prime hits and real Schanuel are open assumptions. Goal NOT YET.

**First improvement by Rolle.** If the line has five nodes $0\le m\le M$ including both endpoints, $x_m=x_0(1+mt)$, $t>0$, then $Mt\ll\log X/X$ by the model. For any conjugate pair $t',z'$ as in scratch/lift.md and $s=2\log|z'/z|$, the right side $(1+mt)^2e^{sm}$ matches a quadratic at five nodes. For $s\ne0$ its third derivative is
$$s t^2 e^{sm}[(s(m+1/t))^2+6s(m+1/t)+6].$$
Two distinct zeros in $(0,M)$ are necessary. This requires $s<0$ and $1+Mt>(3+\sqrt3)/(3-\sqrt3)$, impossible. Thus $s=0$ for every embedding. Coefficient comparison gives $\Re t'=t$ and $|t'|^2=t^2$, hence $t'=t$ and $z'=z$ by the gcd. This reduces the five-node situation to the rational case. Next check four nodes, divisibility and the differential argument. No visible credit balance.
