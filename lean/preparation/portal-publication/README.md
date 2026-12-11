# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum block-length bound for abelian right repetitivity

## Original statement

    Let $\Sigma$ be a finite nonempty alphabet and let $w=(w_n)_{n\in\mathbb Z}$ be a bi-infinite word over $\Sigma$. The word is periodic if there is a positive integer $p$ with $w_{n+p}=w_n$ for every $n\in\mathbb Z$. Two finite blocks are abelian equivalent if each letter occurs equally often in both.
    
    For a positive integer $k$, call $w$ $(k,L)$-abelian right repetitive if, for every cut $i\in\mathbb Z$ between $w_i$ and $w_{i+1}$, there is an integer $d$ with $1\le d\le L$ such that the factor $w_{i+1}\cdots w_{i+kd}$ consists of $k$ consecutive, pairwise abelian-equivalent blocks of length $d$.
    
    Determine the least bound $L(k)$ for each positive integer $k$. At $L(k)$ there must exist a finite nonempty alphabet and a nonperiodic bi-infinite word that is $(k,L(k))$-abelian right repetitive. At $L(k)-1$, every $(k,L(k)-1)$-abelian right repetitive bi-infinite word over every finite nonempty alphabet must be periodic.

## Source or original work

    Sergey Avgustinovich, Juhani Karhumäki, and Svetlana Puzynina, On abelian versions of critical factorization theorem. The right-repetitive part of Open Problem 6.1 on printed page 14. DOI 10.1051/ita/2011121.

## Definitions and assumptions

    The block length $d$ may vary with the cut. The bound $L(k)$ depends only on $k$. The conditions use ordinary periodicity across the entire word. For $k=1$ the least bound is $1$. Example 4.2 supplies a nonperiodic binary word for $k=2$ and bound $2$, and bound $1$ forces a constant word when $k\ge 2$. Theorem 4.1 gives $L(k)\le k+1$ for every positive $k$. The Lean goal represents determining the bound by asking for a computable function of $k$ whose value satisfies both threshold conditions.
