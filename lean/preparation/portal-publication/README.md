# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Are all three dicyclic subset counts even? (Mandal–Neetu, Question 6.3)

## Original statement

    Determine whether, for every pair of positive integers $n,m$ with $n\ge 3$ and $2\le m\le 2n$, the three counts $S_{\mathrm{Dic}_{4n}}(m)$, $D_{\mathrm{Dic}_{4n}}(m)$ and $B_{\mathrm{Dic}_{4n}}(m)$ are all even.

## Source or original work

    Sagar Mandal and Neetu, Exact and Asymptotic Counts of MSTD, MDTS, and Balanced Sets in Dicyclic Groups, arXiv:2602.09073v1 (9 February 2026). DOI 10.48550/arXiv.2602.09073. §6, Question 6.3, printed p. 18 (PDF p. 18). The versioned TeX source is Main.tex, line 792.

## Definitions and assumptions

    Write $G=\mathrm{Dic}_{4n}$ for the dicyclic group of order $4n$ with presentation $\langle a,b\mid a^{2n}=1,\ b^2=a^n,\ b^{-1}ab=a^{-1}\rangle$.
    
    For an $m$-element subset $A\subseteq G$, let $AA=\{xy\mid x,y\in A\}$ and $AA^{-1}=\{xy^{-1}\mid x,y\in A\}$. The two entries may coincide. The counts $S_G(m)$, $D_G(m)$ and $B_G(m)$ count the subsets $A$ for which $|AA|>|AA^{-1}|$, $|AA|<|AA^{-1}|$ and $|AA|=|AA^{-1}|$, respectively. Each count ranges over all $m$-element subsets of $G$ satisfying its comparison.
