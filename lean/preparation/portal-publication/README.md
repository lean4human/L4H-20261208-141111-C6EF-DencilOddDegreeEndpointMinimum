# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dencil’s Conjecture 24.1 on the Odd-Degree Endpoint Minimum

## Original statement

    Let $n\ge 3$ be any odd integer and let $\alpha$ be any real number with $1<\alpha\le 2$. For every real $x\in[-1,1]$, Dencil’s sign polynomial satisfies
    
    $$Q_{\alpha,n}(-1)\le Q_{\alpha,n}(x).$$

## Source or original work

    J. A. D. Miuran Dencil, Boundary modulus monotonicity and sharp parameter classification for terminating hypergeometric polynomials, arXiv:2612.04540v1, 2 December 2026. DOI 10.48550/arXiv.2612.04540. §24, Conjecture 24.1 (Odd-degree endpoint minimum), PDF p. 42. Coefficients in §1.4, (1.1), pp. 3–4. Sign polynomial in §§5 and 19, pp. 9 and 29.

## Definitions and assumptions

    For the terminating polynomial $P_{\alpha,n}(z)=\sum_{j=0}^n c_j z^j$, the translated polynomial $P_{\alpha,n}-1$ has coefficients $c_1,\ldots,c_n$ in positive degrees. Define
    $$
    c_j=\frac{(-\alpha)_j(-n)_j}{(1-\alpha-n)_j\,j!}\quad(0\le j\le n),
    \qquad
    \beta_k=-\sum_{j=1}^{n-k}c_jc_{j+k},
    \qquad
    Q_{\alpha,n}(x)=\sum_{k=1}^{n-1} k\beta_k U_{k-1}(x).
    $$
    Here $(a)_j=\prod_{i=0}^{j-1}(a+i)$ is the rising factorial with $(a)_0=1$. The polynomials $U_m$ are the Chebyshev polynomials of the second kind, specified by $U_0(x)=1$, $U_1(x)=2x$, and $U_{m+2}(x)=2xU_{m+1}(x)-U_m(x)$. Use polynomial evaluation at both endpoints.
