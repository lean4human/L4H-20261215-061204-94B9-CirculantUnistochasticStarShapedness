# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are circulant unistochastic matrices star-shaped about the flat matrix?

## Original statement

    For each positive integer $d$, let $\mathcal{C}_d$ be the set of real $d\times d$ circulant matrices and $\mathcal{U}_d$ the set of unistochastic matrices of that size. Let $W_d$ be the flat van der Waerden matrix with entries
    $$
    (W_d)_{jk}=\frac{1}{d}\qquad(0\le j,k<d).
    $$
    
    Is $\mathcal{C}_d\cap\mathcal{U}_d$ star-shaped about $W_d$ in every positive dimension? For every $d\ge 1$ and every $B\in\mathcal{C}_d\cap\mathcal{U}_d$, must the following hold throughout the segment from $W_d$ to $B$?
    $$
    (1-t)W_d+tB\in\mathcal{C}_d\cap\mathcal{U}_d
    \qquad t\in[0,1].
    $$
    
    The source establishes this through dimension four. Corollary 16 gives star-shapedness of $\mathcal{U}_3$, and Theorem 17 establishes the circulant assertion in dimension four.

## Source or original work

    Grzegorz Rajchel-Mieldzioć, Kamil Korzekwa, Zbigniew Puchała, Karol Życzkowski. Algebraic and geometric structures inside the Birkhoff polytope. arXiv:2101.11288v1 (2021). Section V, Conclusions and Outlook, printed and PDF page 13, the first restriction in the sentence on star-shapedness.

## Definitions and assumptions

    A matrix $B$ is circulant if $B_{j+\ell,k}=B_{j,k-\ell}$ for all indices modulo $d$. It is unistochastic if $B_{jk}=|U_{jk}|^2$ for some complex unitary matrix $U$. This condition already implies bistochasticity. The circulant condition is on $B$, and the witnessing $U$ may be any complex unitary. Definition 6 uses $\mathcal{C}_d^2$ for the matrices admitting a circulant unitary witness.
