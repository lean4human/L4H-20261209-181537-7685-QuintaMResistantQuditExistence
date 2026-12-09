# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Existence of pure m-resistant qudit states (Quinta–André–Burchardt–Życzkowski, Conjecture 1)

## Original statement

    For every integer $N\ge 3$ and every integer $0\le m\le N-2$, does there exist a finite local dimension $d$ and a unit vector $|\psi\rangle\in(\mathbb{C}^{d})^{\otimes N}$ whose density matrix $\rho=|\psi\rangle\langle\psi|$ satisfies all three conditions?
    
    1. The initial state is entangled.
    2. For every set $J$ of $m$ parties, the reduced state $\operatorname{Tr}_{J}(\rho)$ is entangled.
    3. For every set $J$ of $m+1$ parties, $\operatorname{Tr}_{J}(\rho)$ is fully separable.

## Source or original work

    Gonçalo M. Quinta, Rui André, Adam Burchardt and Karol Życzkowski. Cut-resistant links and multipartite entanglement resistant to particle loss. arXiv:1908.10390v1, 27 August 2019. Phys. Rev. A 100, 062329 (2019). DOI 10.1103/PhysRevA.100.062329. arXiv:1908.10390v1, § V, Conjecture 1, p. 10, left column directly above § VI. The definition of m-resistance is in § III, p. 3, right column. The pure-state context is in the opening of § V, p. 8, and the admissible range is stated in § VI, p. 10.

## Definitions and assumptions

    All $N$ parties have the same local space $\mathbb{C}^{d}$, and $d$ may depend on $N$ and $m$. The partial trace $\operatorname{Tr}_{J}$ removes exactly the parties in $J$. A reduced state is fully separable if it is a finite convex combination of tensor products of local positive semidefinite trace-one matrices. Entanglement means failure of full separability.
