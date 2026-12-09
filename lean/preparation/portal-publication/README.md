# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Tamura–Palacios–Petojević Conjecture 7.2 on transmission tails in trees

## Original statement

    Let $T$ be a finite simple undirected tree on $n$ vertices, and let $P_n$ be the path on $n$ vertices. The transmission of a vertex $v$ is $\operatorname{Tr}_T(v)=\sum_{x\in V(T)}d_T(v,x)$, where $d_T$ is graph distance. Write the transmissions in nondecreasing order as $t_1\le\cdots\le t_n$, and set
    $$
    D_k(T)=\sum_{i=n-k+1}^n t_i-\sum_{i=1}^k t_i.
    $$
    The conjecture asserts that $D_k(T)\le D_k(P_n)$ for every integer $1\le k\le\lfloor n/2\rfloor$, where $D_k(P_n)$ is defined using the transmissions of the path.

## Source or original work

    Shunya Tamura, José Luis Palacios and Aleksandar Petojević, The Hitting Time Asymmetry Index of Graphs, arXiv:2612.03860v1 (2 December 2026), DOI 10.48550/arXiv.2612.03860. §7, Conjecture 7.2, p. 24. Vertex transmission is defined in §1, p. 2, and the two tail sums are defined in §6, p. 16.

## Definitions and assumptions

    The graph is a finite simple undirected tree with $n\ge 2$. The ordered list contains one value for every vertex and retains ties. Both graphs use the same order $n$ and the same index $k$.
