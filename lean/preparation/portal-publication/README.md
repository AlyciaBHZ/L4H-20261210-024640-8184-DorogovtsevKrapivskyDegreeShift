# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Dorogovtsev–Krapivsky conjecture on distinct upper degrees of deterministic simplicial complexes (Equation 34)

## Original statement

    In the unconstrained deterministic simplicial complex (DSC) model, define the finite family $C_s$ of nonempty simplices by
    $$
    C_0=\{\{v_0\}\},\qquad
    C_{s+1}=C_s\cup\bigcup_{\sigma\in C_s}
    \bigl\{\{v(s+1,\sigma)\}\cup\beta:\beta\subseteq\sigma\bigr\}.
    $$
    Here $\beta$ may be empty. A $d$-simplex has $d+1$ vertices. For any $\tau\in C_n$, define its upper degree by
    $$
    k_{C_n}(\tau)=\#\{\rho\in C_n:\tau\subseteq\rho,\ |\rho|=|\tau|+1\}.
    $$
    Let
    $$
    K^{(d)}(n)=\{k_{C_n}(\tau):\tau\in C_n,\ |\tau|=d+1\}
    $$
    be the set of distinct upper degrees of the $d$-simplices at generation $n$. Is it true that, for every choice of the vertex data satisfying the stated assumptions and all $d,n\in\mathbb N$ with $d\ge 1$ and $n\ge d+1$,
    $$
    K^{(d)}(n)=\{0\}\cup K^{(0)}(n-d)?
    $$
    The source writes the distinct values in ascending order. Set equality expresses exactly equality of those lists.

## Source or original work

    arXiv:2507.07402v1, §II.C, Eq. (34), printed and PDF p. 5. The model, upper degree and distinct-value list are defined in §II.A (p. 2), p. 2 and §II.C, Eq. (32) (p. 4), respectively.

## Definitions and assumptions

    Let $V$ be any type with decidable equality, $v_0\in V$ a primordial vertex, and $v:\mathbb N\times\operatorname{Finset}(V)\to V$ an injective map such that $v(s,\sigma)\ne v_0$ for all $s\in\mathbb N$ and finite subsets $\sigma$ of $V$. Thus each step and each existing simplex receive their own fresh vertex. The growth starts from a single vertex and proceeds without a dimension constraint.
