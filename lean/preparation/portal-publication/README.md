# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The dominant eigenspace of the star-graph second moment

## Original statement

    Determine the full eigenspace of $M$ at its largest eigenvalue $\lambda<1$, for every star size and local dimension in the model. Here the eigenvalue $1$ corresponds to the fixed space of the global Haar moment. The desired eigenspace governs the leading term of the moment's decay toward Haar.
    
    The formal target asks for an exact projector onto this eigenspace by using the permutation symmetry of the leaves. For the two-dimensional single-site permutation space, write $u$ and $v$ for the normalized vectorizations of the identity and the swap on two copies. Use the orthonormal basis formed by normalizing $u+v$ and $u-v$, in that order. The range of the edge projector in its two active sites is spanned by $u\otimes u$ and $v\otimes v$. For $1\le k\le m$, let $S_k$ be the sum of the $k$ edge projectors of a star with $k$ leaves, restricted to the product of the two-dimensional permutation spaces. Let $B_{q,k}$ be the matrix of left multiplication $A\mapsto S_k A$ on the space of matrices invariant under simultaneous permutation of the row and column leaves. An orbit is indexed by the two center bits and the counts of the four ordered pairs of leaf bits.
    
    Show that the set of distinct eigenvalues of the full operator is
    $$R=\{0\}\cup\bigcup_{k=1}^{m}\{r\in\mathbb R:\det(mrI-B_{q,k})=0\}.$$
    For $\lambda=\max\{r\in R:r<1\}$, verify that
    $$Q=\prod_{r\in R\setminus\{\lambda\}}\frac{M-rI}{\lambda-r}$$
    is the orthogonal projector onto the desired eigenspace. Its columns span that space, including when the eigenvalue has multiplicity greater than one.

## Source or original work

    Daniel Belkin, James Allen, and Bryan K. Clark, Apparent Universal Behavior in Second Moments of Random Quantum Circuits, second arXiv version, July 2026. Final paragraph of Section Six point Two, page Fifteen. The single-step operator and its ordering are defined in Sections Two point One and Three point Two.

## Definitions and assumptions

    Let $m\ge 1$ and $q\ge 2$ be integers. Take the star $K_{1,m}$ with center $0$ and $m$ leaves, with local Hilbert space $\mathbb C^q$ at every vertex. At each step choose a leaf $i$ uniformly and independently, draw an independent normalized Haar unitary on $\mathbb C^q\otimes\mathbb C^q$ at the center and leaf, and extend it by the identity to the other sites. Let $P_i$ be the average of $\overline U\otimes\overline U\otimes U\otimes U$ for that edge, where the bar is entrywise conjugation. The one-step vectorized second moment is $M=m^{-1}\sum_{i=1}^m P_i$. Independent steps give powers of $M$.
