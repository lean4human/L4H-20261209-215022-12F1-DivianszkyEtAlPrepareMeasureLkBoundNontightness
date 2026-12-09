# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Diviánszky–Márton–Bene–Vértesi conjecture on uniform improvement of the prepare-and-measure bound

## Original statement

    For a real $n\times m$ matrix $M$, let $\|A\|_1=\sum_{i,j}|A_{ij}|$ be the Manhattan norm of a real matrix, including a row vector. Define
    $$
    L(M)=\max_{v\in\{-1,1\}^n}\|vM\|_1,\qquad
    L_k(M)=\max_{W\in W_{n,k}}\|W^{\mathsf T}M\|_1,
    $$
    where $W_{n,k}$ consists of the $n\times k$ matrices with one entry equal to $1$ in each row and all other entries equal to $0$.
    
    Lemma III.4 gives $L_k(M)\le kL(M)$, and the paper shows that the coefficient $2$ is attained for $k=2$. Prove that for every integer $k\ge 3$ there exists a real constant $c_k<k$ such that every real matrix $M$ of every finite size satisfies
    $$
    L_k(M)\le c_k L(M).
    $$

## Source or original work

    Péter Diviánszky, István Márton, Erika Bene and Tamás Vértesi. Certification of qubits in the prepare-and-measure scenario with large input alphabet and connections with the Grothendieck constant. Scientific Reports 13, 13200 (2023). DOI 10.1038/s41598-023-39529-0. arXiv:2211.17185v2. §III.A, printed and PDF p. 9, the paragraph after Lemma III.5 discussing the CHSH case. The bound is Lemma III.4, Eq. (43), on p. 8. Definitions are Eqs. (39) and (40) on p. 7.

## Definitions and assumptions

    Each row of $W$ chooses one message from $k$ labels. Labels may be unused. The constant $c_k$ is chosen before the dimensions $n,m$ and matrix $M$.
