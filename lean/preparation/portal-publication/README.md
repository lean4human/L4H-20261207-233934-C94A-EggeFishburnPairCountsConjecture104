# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Egge’s Conjecture 10.4 on counting Fishburn permutations avoiding pairs of patterns

## Original statement

    A Fishburn permutation is a permutation $\pi$ of $\{1,\ldots,n\}$ with no indices $i,j$ such that $1\le i<i+1<j\le n$ and $\pi_i=\pi_j+1<\pi_{i+1}$. A permutation avoids a classical pattern if no subsequence has the relative order of that pattern. Let $F_n(\sigma,\tau)$ denote the set of Fishburn permutations of length $n$ that avoid both $\sigma$ and $\tau$. For every integer $n\ge 1$, Egge conjectures that
    
    $$|F_n(1324,2143)|=|F_n(1423,2143)|=|F_n(1423,3124)|=(n-1)2^{n-2}+1.$$
    
    At $n=1$ the formula gives $1$.

## Source or original work

    Eric S. Egge, Pattern-Avoiding Fishburn Permutations and Ascent Sequences, arXiv:2208.01484v1 (2022). §10, Conjecture 10.4, p. 36. §1, pp. 1–3, defines Fishburn permutations and classical pattern avoidance.

## Definitions and assumptions

    The length $n$ is a positive integer. The entries of each one-line permutation are $1$ through $n$, each used exactly once.
