# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s OEIS A229755 recurrence conjecture for one-column arrays with two defects

## Original statement

    Let $a(n)=T(n,1)$ be the one-column count defined below. Does the following recurrence hold over the integers for every natural number $n\ge 10$?
    
    $$
    \begin{aligned}
    a(n)={}&12a(n-1)-57a(n-2)+136a(n-3)\\
           &{}-171a(n-4)+108a(n-5)-27a(n-6).
    \end{aligned}
    $$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A229755 (entry dated 28 September 2013). A229755, NAME (definition of T(n,k)) and FORMULA, “Empirical for column k”, k=1 line with n>9. https://oeis.org/A229755

## Definitions and assumptions

    Let $a(n)=T(n,1)$ count colorings of an $n\times 1$ array by colors $0,1,2,3$ in which exactly two bonds join cells of the same color. The bonds of the full table join horizontally, vertically, diagonally or antidiagonally adjacent cells inside the array. Each bond is counted once. With one column, the bonds are precisely the pairs of consecutive rows. In row-major order, each color can occur only after all smaller colors have occurred. Using all four colors is optional.
