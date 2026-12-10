# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sekhon’s conjecture on refinement of ultra-Euclidean functions

## Original statement

    Let $R$ be an integral domain and $f\colon R\setminus\{0\}\to\mathbb N$ an ultra-Euclidean function, with $\mathbb N=\{0,1,2,\ldots\}$. Define its refinement by
    $$
    \widetilde f(a)=\min\{f(ac):c\in R\setminus\{0\}\},\qquad a\in R\setminus\{0\}.
    $$
    Must $\widetilde f$ be ultra-Euclidean on $R$ for every such $R$ and $f$?

## Source or original work

    Senan Sekhon, A Necessary and Sufficient Condition for Uniqueness of Euclidean Division, arXiv:2604.24399v2 (2026). Section 5, p. 6, unnumbered conjecture. [Fixed PDF, p. 6](https://arxiv.org/pdf/2604.24399v2#page=6)

## Definitions and assumptions

    An integral domain here is a commutative ring with $1\ne0$ and no zero divisors. A function $g\colon R\setminus\{0\}\to\mathbb N$ is ultra-Euclidean if both conditions hold.
    
    1. For every $a\in R$ and every $b\in R\setminus\{0\}$ there exist $q,r\in R$ with $a=qb+r$, and either $r=0$ or $r\ne0$ and $g(r)<g(b)$.
    2. For all $a,b\in R\setminus\{0\}$ with $a+b\ne0$, one has $g(a+b)\le\max\{g(a),g(b)\}$.
    
    The minimum in the refinement is attained. Its defining set contains $f(a)$ by taking $c=1$.
