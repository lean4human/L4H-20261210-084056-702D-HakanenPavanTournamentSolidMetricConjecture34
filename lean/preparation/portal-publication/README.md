# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hakanen–Pavan Conjecture 3.4 on the solid-metric dimension of tournaments

## Original statement

    Prove that for every tournament $T$ on $n$ vertices, its solid-metric dimension satisfies $\beta_S(T)\ge b$ for each of the six pairs
    $$ (n,b)\in\{(6,4),(7,5),(8,5),(9,5),(10,5),(11,6)\}. $$

## Source or original work

    Anni Hakanen and Pavan P D, Solid-Resolving Sets on Directed Graphs, arXiv:2610.35041v1, 26 October 2026. §3.1, Conjecture 3.4, printed and PDF p. 8. Directed distance and Definition 1.1, p. 3.

## Definitions and assumptions

    A tournament is an orientation of a complete graph, with no loops and exactly one arc between each pair of distinct vertices. The distance $d(u,v)$ is the length of a shortest directed path from $u$ to $v$, and equals $\infty$ if $v$ is unreachable from $u$. For a nonempty vertex set $X$, put $d(u,X)=\min_{x\in X}d(u,x)$.
    
    A set $S\subseteq V(T)$ is solid-resolving if, for every vertex $v\in V(T)$ and every nonempty subset $X\subseteq V(T)$ with $X\ne\{v\}$, there is a vertex $w\in S$ satisfying $d(w,v)\ne d(w,X)$. The solid-metric dimension $\beta_S(T)$ is the minimum cardinality of such an $S$. The quantifier ranges over all tournaments of the specified orders, including those that are not strongly connected.
