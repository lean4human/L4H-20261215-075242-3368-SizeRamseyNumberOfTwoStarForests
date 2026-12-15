# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Burr–Erdős–Faudree–Rousseau–Schelp conjecture on the size Ramsey number of two star forests

## Original statement

    Is the following equality true for every pair of star forests specified below?
    
    $$\widehat r(F_1,F_2)=\sum_{k=2}^{s+t}\ell_k,\qquad
    \ell_k=\max_{\substack{1\le i\le s,\ 1\le j\le t\\ i+j=k}}\bigl(n_i+m_j-1\bigr).$$

## Source or original work

    S. A. Burr, P. Erdős, R. J. Faudree, C. C. Rousseau and R. H. Schelp, Ramsey-minimal graphs for multiple copies, Indagationes Mathematicae 40 (1978), 187–195, also published as Proceedings 81(2), DOI 10.1016/1385-7258(78)90036-7. Printed p. 194, first question in “Questions”. Indexed as Erdős Problem 561.

## Definitions and assumptions

    Let $s,t\ge 1$ be integers. Let $n_1\ge\cdots\ge n_s\ge 1$ and $m_1\ge\cdots\ge m_t\ge 1$ be integers. The star $K_{1,a}$ has one center and $a$ leaves. Set
    $$F_1=\bigsqcup_{i=1}^{s}K_{1,n_i},\qquad F_2=\bigsqcup_{j=1}^{t}K_{1,m_j},$$
    where the components within each forest are vertex-disjoint. The size Ramsey number $\widehat r(F_1,F_2)$ is the minimum number of edges among finite simple graphs $H$ such that every red–blue coloring of the edges of $H$ contains a red copy of $F_1$ or a blue copy of $F_2$. Copies are ordinary subgraphs and may have additional edges in the host.
