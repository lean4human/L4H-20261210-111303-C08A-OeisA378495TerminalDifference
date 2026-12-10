# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Terminal difference conjecture for OEIS A378495

## Original statement

    For $2\le k\le n$, let $T(n,k)$ count the derangements in $S_n$ whose cycle decomposition has no cycle of length $k$. A derangement is a permutation with no fixed point. Show that for every natural number $n\ge 5$,
    
    $$T(n,n-2)-T(n,n)=\frac{(n-3)!\,(n-4)(n-1)}{2}.$$

## Source or original work

    Peter Kagey, OEIS A378495 (entry dated November 29, 2024), revision 70. The conjecture is the final line of FORMULA. The description and COMMENTS give the counting interpretation.

## Definitions and assumptions

    The only hypothesis is $n\ge 5$. The counts are taken as rational numbers for the subtraction, and division by $2$ is in $\mathbb{Q}$.
