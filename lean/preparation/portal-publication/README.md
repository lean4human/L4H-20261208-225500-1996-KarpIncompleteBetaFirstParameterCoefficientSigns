# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp’s Conjecture 2 on first-parameter coefficient signs of the normalized incomplete beta function

## Original statement

    For the normalized incomplete beta function
    $$
    I_x(a,b)=\frac{\int_0^x t^{a-1}(1-t)^{b-1}\,dt}{\int_0^1 t^{a-1}(1-t)^{b-1}\,dt},
    $$
    equation (1) gives the power series
    $$
    g(a,b;x)=x^{-a}(1-x)^{-b}I_x(a,b)=\sum_{j=0}^{\infty} c_j(a,b)x^j,
    \qquad
    c_j(t,b)=\frac{\Gamma(t+b+j)}{\Gamma(b)\Gamma(t+j+1)}.
    $$
    For positive real shifts $\alpha,\beta$, let $\psi_n$ be the coefficient of $x^n$ in
    $$
    g(a+\alpha,b;x)g(a+\beta,b;x)-g(a,b;x)g(a+\alpha+\beta,b;x).
    $$
    Equivalently, by equation (6),
    $$
    \psi_n=\sum_{k=0}^n \bigl[c_k(a+\alpha,b)c_{n-k}(a+\beta,b)
    -c_k(a,b)c_{n-k}(a+\alpha+\beta,b)\bigr].
    $$
    Is it true that for every $a,b,\alpha,\beta>0$ and every integer $n\ge0$,
    $$
    0<b<1\implies\psi_n<0,\qquad
    b>1\implies\psi_n>0?
    $$
    These two strict coefficient sign assertions express strict coefficient-wise Wright log-convexity and strict coefficient-wise Wright log-concavity, respectively, of $a\mapsto g(a,b;x)$ as in Conjecture 2.

## Source or original work

    D. B. Karp, Normalized incomplete beta function: log-concavity in parameters and other properties, arXiv:1509.05120v1 (17 September 2015). §3, Conjecture 2 (p. 10), with equations (1) (p. 3), (5) and (6) (p. 9). Published in Journal of Mathematical Sciences 217(1) (2016), 91–107, DOI 10.1007/s10958-016-2958-z.

## Definitions and assumptions

    The four parameters $a,b,\alpha,\beta$ are strictly positive real numbers. The expansion uses real $0<x<1$, as in equation (1) of the paper. Each $\psi_n$ is a finite Cauchy-product coefficient independent of $x$, so the universal assertion about coefficients has no additional $x$ hypothesis in Lean. The indices include $n=0$. Both branches of Conjecture 2 are retained; for $b=1$ neither strict sign is required. In this case $c_j(t,1)=1$ and hence $\psi_n=0$. Neither shift is required to be an integer.
