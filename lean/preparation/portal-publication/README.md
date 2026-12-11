# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is deciding graphical symplectic matroid representability over the four-element field NP-hard?

## Original statement

    For an arbitrary finite multigraph \(G\), let \(\mathcal S(G)\) be Chow's graphical symplectic matroid. Is it NP-hard to decide whether \(\mathcal S(G)\) is representable over the four-element field \(\mathbb F_4\)? Ganguly cites the NP-completeness of deciding whether a cubic graph admits a proper \(3\)-edge-colouring as a point of comparison.

## Source or original work

    Sayantan Ganguly, Representability of Graphical Symplectic Matroids, arXiv:2611.01241v2 (2026). Section Nine, Question Nine Point Three, printed page Thirty-Nine. The definitions used are in Definitions Two Point Nine and Two Point Ten, and the restricted flow equivalence is Theorem Six Point Two.

## Definitions and assumptions

    The input is any finite multigraph, with loops and parallel edges allowed. For each edge \(e\), an admissible selection contains at most one of \(e\) and \(e^*\). A selection is independent in \(\mathcal S(G)\) exactly when each component of the selected spanning subgraph is a tree or has a unique cycle containing an odd number of starred edges. Isolated vertices count as trees. A loop is a cycle of length one and two parallel edges can form a cycle of length two.
    
    A representation over \(\mathbb F_4\) is a full-row-rank matrix \(H=[X\mid Z]\) with \(k=\operatorname{rank}\mathcal S(G)\) rows and a pair of columns for each edge, satisfying \(XZ^{\mathsf T}=ZX^{\mathsf T}\). An admissible set of \(k\) columns has nonzero determinant exactly when it corresponds to a basis of \(\mathcal S(G)\).
    
    Theorem 6.2, cited in the question, shows that for a loopless graph with no two vertex-disjoint cycles, \(\mathbb F_4\)-representability is equivalent to a nowhere-zero \(4\)-flow on \(G^\circ\), the graph obtained by deleting loops and bridges from \(G\). The question itself concerns the full multigraph input class. NP-hardness means that every language in NP has a polynomial-time many-one reduction to the decision problem, with the graph presented by an explicit incidence list.

## Source attribution

Authors: Sayantan Ganguly

Location: Section Nine, Question Nine Point Three, printed page Thirty-Nine. Definitions Two Point Nine and Two Point Ten and Theorem Six Point Two supply the cited definitions and restricted equivalence.

Sayantan Ganguly posed the general decision-complexity question. Timothy Y. Chow introduced graphical symplectic matroids, and P. Sarvepalli posed the broader representability problem. Ganguly proves the restricted flow equivalence in Theorem Six Point Two and cites Ian Holyer for the complexity of cubic graph edge colouring.

Previous manuscript commit: `07041d064a9ccb11c452340c28a241da4e5f0c00`

## 中文题面

对任意有限多重图 \(G\)，令 \(\mathcal S(G)\) 表示 Chow 的图辛拟阵。判定 \(\mathcal S(G)\) 能否在四元域 \(\mathbb F_4\) 上表示，是否为 NP 困难？作为对照，Ganguly 引用了立方图能否正确地用三种颜色进行边着色的判定问题，该问题已知为 NP 完全。

## 中文假设

输入为任意有限多重图，允许自环和平行边。对每条边 \(e\)，可容许选择在 \(e\) 和 \(e^*\) 中至多取一个。在 \(\mathcal S(G)\) 中，一个可容许选择独立，当且仅当所选边构成的生成子图的每个连通分量都是树，或恰有一个圈且圈上的带星边数为奇数。孤立顶点计作树。自环是长度为一的圈，两条平行边可以构成长度为二的圈。

\(\mathbb F_4\) 上的表示是一个满行秩矩阵 \(H=[X\mid Z]\)，行数为 \(k=\operatorname{rank}\mathcal S(G)\)，每条边对应一对列，并且 \(XZ^{\mathsf T}=ZX^{\mathsf T}\)。任意含 \(k\) 列的可容许列集，其行列式非零当且仅当该列集对应 \(\mathcal S(G)\) 的一个基。

原问题援引的定理六点二指出，对于没有自环且不存在两个顶点互不相交的圈的图，四元域上的可表示性等价于 \(G^\circ\) 存在无零 \(4\)-流，其中 \(G^\circ\) 是从 \(G\) 中删去所有自环和桥所得的图。本题的判定范围是所有有限多重图。NP 困难指每个 NP 语言都可以多项式时间多对一归约到这个判定问题，图采用显式的边端点表作为输入。
