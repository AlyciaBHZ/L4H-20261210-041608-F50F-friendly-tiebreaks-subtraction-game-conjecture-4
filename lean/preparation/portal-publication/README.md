# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bhagat–Kulkarni–Larsson–Murali Conjecture 4 on friendly tie-breaking

## Original statement

    Let $S$ be a finite nonempty set of positive integers and let $h\ge 0$ be an integer. Two players take turns removing $s\in S$ tokens from a single heap, with $s$ at most the current heap size. Each player keeps the tokens they remove. Play stops when no move is legal. Each player maximizes their own total in pure subgame-perfect equilibrium, computed by backward induction.
    
    Write $o_X^1(h)$ and $o_X^2(h)$ for the equilibrium payoffs of the first and second players under a common tie-breaking convention $X$. When there is no legal move, set both payoffs to zero. Otherwise, a move $s$ gives the candidate pair
    $$
    \bigl(s+o_X^2(h-s),\ o_X^1(h-s)\bigr).
    $$
    Select a candidate with maximum first coordinate. Among such candidates, maximize the second coordinate for friendly tie-breaking ($X=\mathrm{FvF}$) and minimize it for antagonistic tie-breaking ($X=\mathrm{AvA}$).
    
    Conjecture 4 asserts that for every such $S$ and every $h\ge 0$,
    $$
    o_{\mathrm{AvA}}^i(h)\le o_{\mathrm{FvF}}^i(h)
    \qquad (i=1,2).
    $$

## Source or original work

    Anjali Bhagat, Tanmay Kulkarni, Urban Larsson, and Divya Murali. Tie-breaking in self interest cumulative subtraction games. arXiv:2510.24280v2 (2026). §2, p. 5, Conjecture 4 and the coordinatewise order convention immediately below it. Definition 2 is on pp. 4–5.

## Definitions and assumptions

    Both players use the same subtraction set and commit to their tie-breaking conventions at every subgame. The coordinates refer to the mover and the other player in each subgame.
