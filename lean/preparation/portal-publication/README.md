# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Weinstein’s conjecture that Lucas numbers are F-primitive

## Original statement

    Prove or disprove that $f_i+f_{i+2}$ is $F$-primitive for every integer $i>1$. The numbers $f_i+f_{i+2}$ are Lucas numbers in Weinstein’s indexing.

## Source or original work

    F. V. Weinstein, Notes on Fibonacci Partitions, thirteenth arXiv revision, 12 May 2018. Opening sentence of Remark Eight dot Two. The definition of primitivity is in Definition Eight dot One. The definitions of Zeckendorf partitions and simplicity are in Section Two.

## Definitions and assumptions

    Use Weinstein’s indexing $f_0=f_1=1$ and $f_{j+2}=f_{j+1}+f_j$ for every integer $j\ge 0$. For a positive integer $n$, let $F(n)$ count its partitions into distinct Fibonacci numbers. A partition is a finite set $S$ of positive indices with $\sum_{j\in S}f_j=n$.
    
    The Zeckendorf partition of $n$ is the unique such partition in which no two indices are consecutive. Call $n$ $f$-simple if all indices in its Zeckendorf partition have the same parity.
    
    For an integer $k>1$, let $m_F(k)$ be the least positive integer $n$ with $F(n)=k$. The integer $k$ is $F$-primitive if $m_F(k)$ is $f$-simple.
