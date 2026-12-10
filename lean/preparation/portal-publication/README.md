# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s OEIS A239907 conjecture on alternating counts of blocks of ones

## Original statement

    For a nonnegative integer $n$, let $L(n)$ be its binary length, with $L(0)=0$. For $k\ge 1$, let $c(n,k)$ be the number of occurrences of $k$ consecutive ones in the binary expansion of $n$, counting overlapping occurrences. For example, $c(7,2)=2$ because the block $11$ occurs twice in $111$.
    
    No blocks longer than $L(n)$ occur. OEIS A239907 uses the following alternating sum.
    $$
    a(n)=n-\sum_{k=1}^{L(n)}(-1)^{k+1}c(n,k)
    $$
    
    The following count gives the valuation form of OEIS A329320.
    $$
    b(n)=\#\left\{i\in\mathbb N\mid 0\le i<L(n),\ v_2\!\left(1+\left\lfloor n/2^i\right\rfloor\right)\text{ is odd}\right\}
    $$
    
    Here $v_2(m)$ is the exponent of $2$ in a positive integer $m$. For $n>0$, the defining sum for A329320 has summands $1-\mathrm{A035263}(1+\lfloor n/2^i\rfloor)$ over the same indices. The valuation description of A035263 identifies each summand with the indicator of odd valuation. At $n=0$, use the empty range, so $a(0)=b(0)=0$.
    
    Prove Kurkov’s conjecture that $a(n)=n-b(n)$ for every nonnegative integer $n$.

## Source or original work

    N. J. A. Sloane, The On-Line Encyclopedia of Integer Sequences, A239907 (7 April 2014). Mikhail Kurkov’s conjecture appears in FORMULA, dated 13 October 2021.

## Definitions and assumptions

    The binary expansion has no leading zeros. All occurrences are counted by starting position. The argument of $v_2$ is always positive, and the alternating sum and both subtractions are taken in $\mathbb Z$.
