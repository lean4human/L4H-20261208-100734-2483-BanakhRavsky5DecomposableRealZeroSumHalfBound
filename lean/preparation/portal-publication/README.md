# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Banakh–Ravsky Problem 5 on zero-sum subsets of decomposable real sets

## Original statement

    Does every finite decomposable set $D \subseteq \mathbb{R}$ satisfy $z(D) \le \frac{1}{2}|D|$?

## Source or original work

    Taras Banakh and Alex Ravsky, Zero-sum subsets of decomposable sets in Abelian groups, arXiv:1903.03577v3, 2 May 2019. DOI 10.48550/arXiv.1903.03577. §1, p. 2, Problem 5. Decomposability is defined in the opening paragraph on p. 1, and z(D) is defined immediately before Problem 4 on p. 2.

## Definitions and assumptions

    A finite set $D \subseteq \mathbb{R}$ is decomposable if $D \ne \varnothing$ and every $x \in D$ can be written as $x = y+w$ with $y,w \in D$. The two summands may coincide.
    
    For a given $D$, let $z(D)$ be the minimum of $|T|$ over nonempty subsets $T \subseteq D$ satisfying $\sum_{x\in T}x = 0$. If there is no such subset, set $z(D)=|D|+1$.
