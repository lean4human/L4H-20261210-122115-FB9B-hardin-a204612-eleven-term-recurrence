# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s eleven-term recurrence conjecture for OEIS A204612

## Original statement

    For each positive integer $n$, let $a(n)$ count the $(n+1)\times 5$ arrays with entries in $\{0,1\}$ for which the integer determinants of the adjacent $2\times 2$ blocks are nondecreasing along every row of blocks from left to right and along every column of blocks from top to bottom.
    
    Prove the empirical recurrence from OEIS A204612 for every integer $n>15$.
    
    $$
    \begin{aligned}
    a(n)={}&18a(n-1)-73a(n-2)-256a(n-3)+2060a(n-4)\\
           &-1216a(n-5)-12612a(n-6)+18224a(n-7)+20992a(n-8)\\
           &-40064a(n-9)-9984a(n-10)+24576a(n-11).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A204612 (entry dated 17 January 2012), FORMULA, the line prefixed “Empirical:”.

## Definitions and assumptions

    The top-left position of a block specifies its place in the grid of determinants. For entries $u,v$ in its top row and $w,z$ in its bottom row, its determinant is $uz-vw$ in $\mathbb{Z}$. The OEIS sequence starts at $n=1$. The condition $n>15$ puts all eleven lag indices within this range.
