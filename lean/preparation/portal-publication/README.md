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

## Source attribution

Authors: S. A. Burr, P. Erdős, R. J. Faudree, C. C. Rousseau, R. H. Schelp

Location: Printed p. 194, Questions, first conjecture. The asymmetric arrow and the size Ramsey number are defined in the introduction on p. 187.

Burr, Erdős, Faudree, Rousseau and Schelp posed the equality and proved the case of constant leaf counts on each side. Győri and Schelp, Davoodi, Javadi, Kamranian and Raeisi, and Chunlin You proved special cases. Ying Chen formalized the universal upper bound. Peilin Liu and Raditya Muhyidin Wijaya supply full written arguments. Robert Leshner and Raditya Muhyidin Wijaya supply fixed Lean proofs of the full equality.

Previous manuscript commit: `6ee6a67e3084be1f862bdfa2e82ae8f6ddfcebd7`

## 中文题名

Burr–Erdős–Faudree–Rousseau–Schelp 关于两个星森林边数 Ramsey 数的猜想

## 中文题面

对下述每一对星森林，以下等式是否成立？

$$\widehat r(F_1,F_2)=\sum_{k=2}^{s+t}\ell_k,\qquad
\ell_k=\max_{\substack{1\le i\le s,\ 1\le j\le t\\ i+j=k}}\bigl(n_i+m_j-1\bigr).$$

## 中文假设

设 $s,t\ge 1$ 为整数，$n_1\ge\cdots\ge n_s\ge 1$ 和 $m_1\ge\cdots\ge m_t\ge 1$ 均为整数列。星图 $K_{1,a}$ 有一个中心和 $a$ 个叶子。令
$$F_1=\bigsqcup_{i=1}^{s}K_{1,n_i},\qquad F_2=\bigsqcup_{j=1}^{t}K_{1,m_j},$$
每个森林内的分量两两顶点不交。边数 Ramsey 数 $\widehat r(F_1,F_2)$ 是满足以下性质的有限简单图 $H$ 的最少边数。任意将 $H$ 的边染成红、蓝两色，必有一个红色的 $F_1$ 副本或一个蓝色的 $F_2$ 副本。副本按普通子图计算，宿主图可在这些顶点上有额外的边。

## 中文来源说明

S. A. Burr、P. Erdős、R. J. Faudree、C. C. Rousseau、R. H. Schelp，《Ramsey-minimal graphs for multiple copies》，Indagationes Mathematicae 40（1978），187–195 页，Proceedings 81(2)，DOI 10.1016/1385-7258(78)90036-7。 印本第 194 页 Questions 节的第一问。现代索引编号为 Erdős 561。

## Mathematical value

The target tests the exact edge minimum for arbitrary unequal star sizes on the two sides, including repeated sizes and single-edge stars.

## 中文价值说明

冻结目标保留两侧任意星大小、重复大小和单边星，精确检验保证两色 Ramsey 性质所需的最少边数。
