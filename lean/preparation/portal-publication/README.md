# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Lewis–Won Conjecture 2.4 on a sharp rook-placement bound for crossword grids with few black squares

## Original statement

    For an $n\times n$ crossword grid $G$, let $|\mathrm{RP}(G)|$ count its complete non-attacking rook placements. For a grid with $k$ black squares, set
    $$
    B(n,k)=\frac{n^{4k}}{2^{4k}}\,(n-3k)!.
    $$
    
    1. For every sequence of nonnegative integers $k=k(n)$ with $k=o(n)$, for all sufficiently large $n$, every $n\times n$ crossword grid $G$ with exactly $k(n)$ black squares satisfies
    $$
    |\mathrm{RP}(G)|\le B(n,k(n)).
    $$
    
    2. There exist a sequence $k=k(n)$ with $k=o(n)$ and $n\times n$ crossword grids $G_n$ with exactly $k(n)$ black squares such that
    $$
    \lim_{n\to\infty}\frac{|\mathrm{RP}(G_n)|}{B(n,k(n))}=1.
    $$

## Source or original work

    Joel Brewster Lewis and Robert Won, Non-attacking rook placements on crossword grids, arXiv:2609.03081v1 (2 September 2026), DOI 10.48550/arXiv.2609.03081. Section 2, Conjecture 2.4, printed and PDF page 6. Grid and complete rook-placement definitions on page 3.

## Definitions and assumptions

    A crossword grid is an array of black and white squares. A complete non-attacking rook placement is a subset of the white squares meeting each maximal contiguous horizontal or vertical run of white squares exactly once. The condition $k=o(n)$ means $k(n)/n\to0$ as $n\to\infty$.
