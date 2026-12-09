# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Karp–Sitnik conjecture on the monotonicity of the shifted Kummer ratio

## Original statement

    Define Kummer's confluent hypergeometric function by
    
    $$M(s;c;x)={}_1F_1(s;c;x)=\sum_{n=0}^{\infty}\frac{(s)_n}{(c)_n\,n!}x^n.$$
    
    Here $(s)_n=\prod_{k=0}^{n-1}(s+k)$ is the rising factorial, with $(s)_0=1$.
    
    Fix real $a,b,c,\delta$ with $c>0$ and $\delta>0$, and put
    
    $$R(x)=\frac{M(b+\delta;c;x)\,M(a;c;x)}{M(a+\delta;c;x)\,M(b;c;x)}.$$
    
    If $0<a<b$, then $R$ is strictly decreasing on $(0,\infty)$ and its image is exactly $(A,1)$, where
    
    $$A=\frac{\Gamma(a+\delta)\Gamma(b)}{\Gamma(b+\delta)\Gamma(a)}.$$
    
    If $a<b<c-\delta$, then $R$ is strictly increasing on $(-\infty,0)$ and its image is exactly $(B,1)$, where
    
    $$B=\frac{\Gamma(c-a-\delta)\Gamma(c-b)}{\Gamma(c-b-\delta)\Gamma(c-a)}.$$

## Source or original work

    D. Karp and S. M. Sitnik, Log-convexity and log-concavity of hypergeometric-like functions, arXiv:0902.3073v1 (18 February 2009), Journal of Mathematical Analysis and Applications (2010), DOI 10.1016/j.jmaa.2009.10.057. arXiv:0902.3073v1, §3, printed and PDF p. 8, unnumbered Conjecture following Theorem 4, referring to equations (10) and (11) on p. 7. The definition of the Kummer function is equation (1) on p. 1.

## Definitions and assumptions

    All parameters and $x$ are real. Both clauses assume $c>0$ and $\delta>0$. The positive-ray clause assumes $0<a<b$. The negative-ray clause assumes $a<b<c-\delta$.
