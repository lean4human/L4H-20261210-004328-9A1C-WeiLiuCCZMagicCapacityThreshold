# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wei–Liu conjecture on the CCZ magic capacity threshold under local depolarizing noise

## Original statement

    Is the magic capacity threshold of the controlled-controlled-$Z$ gate under independent local depolarizing noise equal to $1/3$?
    
    Let $A$ contain three system qubits and $B$ three reference qubits. For a six-qubit input density matrix $\rho$, apply $U=\mathrm{CCZ}\otimes I_B$ and then apply the single-qubit depolarizing channel $\mathcal E_\lambda$ independently to the three qubits of $A$. Write
    $$
    \mathcal N_\lambda(\rho)=(\mathcal E_\lambda^{\otimes 3}\otimes\operatorname{id}_B)(U\rho U^\dagger).
    $$
    Let $\mathrm{STAB}_6$ be the real convex hull of the pure six-qubit stabilizer density matrices. The conjecture asserts that both conditions hold.
    
    1. For every $\lambda\in[1/3,1]$ and every pure six-qubit stabilizer input $\rho$, $\mathcal N_\lambda(\rho)\in\mathrm{STAB}_6$.
    2. For every $\lambda\in[0,1/3)$ there is a pure six-qubit stabilizer input $\rho$ with $\mathcal N_\lambda(\rho)\notin\mathrm{STAB}_6$.

## Source or original work

    Fuchuan Wei and Zi-Wen Liu, “Noise robustness and threshold of many-body quantum magic”, arXiv:2410.21215v1 (2024). Section VII (Discussion), p. 6, left column, the paragraph beginning “We have some additional remarks”, final sentence.

## Definitions and assumptions

    The gate $\mathrm{CCZ}=\operatorname{diag}(1,1,1,1,1,1,1,-1)$ acts on $A$. The noise channel is $\mathcal E_\lambda(M)=(1-\lambda)M+\lambda\operatorname{Tr}(M)I_2/2$ with $0\le\lambda\le1$. The reference $B$ is left untouched.
    
    Pure stabilizer input density matrices are $|\psi\rangle\langle\psi|$ with state vectors
    $$
    |\psi\rangle=|K|^{-1/2}\sum_{x\in K} i^{\sum_{j=1}^6 b_j x_j}(-1)^{q(x)}|x\rangle,
    $$
    where $K$ is a nonempty affine subspace of $\mathbb F_2^6$, $b\in\mathbb F_2^6$, and $q\colon\mathbb F_2^6\to\mathbb F_2$ is a quadratic form. The exponent of $i$ uses the integer representatives $0$ and $1$ of the bits. The magic capacity maximizes robustness of magic over these inputs, and that robustness is $1$ exactly on $\mathrm{STAB}_6$.
