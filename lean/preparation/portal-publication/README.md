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
