# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kalmykov–Karp Conjecture 1: Nonpositive Function Turánian for p ≥ q

## Original statement

    Let $p,q\in\mathbb N$ with $p\ge q$, and let $\mathbf a=(a_1,\ldots,a_p)$ and $\mathbf b=(b_1,\ldots,b_q)$ have strictly positive real entries. Write $e_k$ for the elementary symmetric polynomial of degree $k$ in the entries of a vector, with $e_0=1$. Assume condition (12):
    $$
    \frac{e_p(\mathbf a)}{e_q(\mathbf b)}\le
    \frac{e_{p-1}(\mathbf a)}{e_{q-1}(\mathbf b)}\le\cdots\le
    \frac{e_{p-q+1}(\mathbf a)}{e_1(\mathbf b)}\le e_{p-q}(\mathbf a).
    $$
    For $t\ge 1$, define the function in (10) by its convergent real series
    $$
    f(t;x)=\sum_{n=0}^{\infty}\frac{\prod_{i=1}^p\Gamma(a_i+t+n)}{\prod_{j=1}^q\Gamma(b_j+t+n)}\frac{x^n}{n!}.
    $$
    For every $\mu\ge1$, $\alpha,\beta\ge0$ and real $x\ge0$ at which all four series at $t=\mu,\mu+\alpha,\mu+\beta,\mu+\alpha+\beta$ converge, prove the nonpositive function Turánian inequality from (9):
    $$
    \Delta_f(\alpha,\beta;x)=f(\mu+\alpha;x)f(\mu+\beta;x)-f(\mu;x)f(\mu+\alpha+\beta;x)\le0.
    $$
    This is the function conclusion of the second branch of Theorem 3, extended to real shifts by Conjecture 1.

## Source or original work

    Section 3, Conjecture 1 (p. 6 of arXiv v1): “All conclusions of Theorem 3 hold for all α, β ≥ 0 if µ ≥ 1.” Theorem 3, second paragraph (p. 5), reads “If p ≥ q and conditions (12) are satisfied, then ∆f (α, β; x) ≤ 0 for x ≥ 0, β ≥ 0 and α ∈ N. Moreover, if α ≤ β + 1, then δm ≤ 0 for all m ∈ N0.” The positive-parameter convention and ratio chain come from Lemma 3 and the preceding paragraph. Equations (9) and (10) give the Turánian and its Gamma-weighted series. Section 1 and the term asymptotics determine the common convergent domain used in the target. The conjecture in this version is dated 21 November 2016.

## Definitions and assumptions

    All shifts are real. The elementary symmetric ratio chain in (12) means every consecutive comparison, indexed by $0\le j<q$, between $e_{p-j}(\mathbf a)/e_{q-j}(\mathbf b)$ and $e_{p-j-1}(\mathbf a)/e_{q-j-1}(\mathbf b)$. All denominators in the chain are positive. Empty products equal $1$, and for $q=0$ the chain is vacuous. The case $p=q=0$ is harmless, since $f(t;x)=e^x$ is independent of $t$.
    
    Theorem 3 prints $x\ge0$ without a convergence qualification. With the strictly positive parameters used here, the common domain of the four series in (10) is exactly:
    - If $p=q$, every $x\ge0$.
    - If $p=q+1$, $0\le x<1$, together with $x=1$ when $\sum_{j=1}^q b_j-\sum_{i=1}^p a_i>\mu+\alpha+\beta$.
    - If $p\ge q+2$, only $x=0$.
    
    Section 1 gives an analytic-continuation convention for $p=q+1$ on $\mathbb C\setminus[1,\infty)$ and describes the open unit disk for series convergence. The finite boundary sum at $x=1$ is included here by (10) whenever it exists. For $p\ge q+2$ the positive-parameter power series has radius zero. This registration interprets (9) on the common real convergence domain of its four factors. Its Lean target uses four actual `HasSum` hypotheses. The printed unrestricted phrase $x\ge0$ has no stipulated real series value at divergent arguments. The condition $\alpha\le\beta+1$ in Theorem 3 pertains to the coefficient clause.
