# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Fullwood–Parzygnat conjecture on entropy subadditivity for quantum states over time

## Original statement

    For a state $\rho$ and a channel $\mathcal E$ as specified below, let $E_{ij}=|i\rangle\langle j|$ be the input matrix units and let $I_m$ be the output identity. Define the input-first Jamiołkowski matrix and the two-time quantum state by
    $$
    J(\mathcal E)=\sum_{i,j=1}^n E_{ij}\otimes\mathcal E(E_{ji}),\qquad
    W_{\rho,\mathcal E}
    =\tfrac12\big[(\rho\otimes I_m)J(\mathcal E)+J(\mathcal E)(\rho\otimes I_m)\big].
    $$
    For a Hermitian matrix $X$ with eigenvalues $\lambda_i$ counted with multiplicity, set $S(X)=-\sum_i\lambda_i\log|\lambda_i|$, with zero summands at $\lambda_i=0$. This agrees with the von Neumann entropy on density matrices.
    
    Does
    $$
    S(W_{\rho,\mathcal E})\le S(\rho)+S\bigl(\mathcal E(\rho)\bigr)
    $$
    hold for every such pair? Equivalently, is $I(\mathcal E,\rho)=S(\rho)+S(\mathcal E(\rho))-S(W_{\rho,\mathcal E})$ always nonnegative?

## Source or original work

    James Fullwood and Arthur J. Parzygnat, “On Dynamical Measures of Quantum Information,” Entropy 27(4), 331 (2025), doi:10.3390/e27040331. §3, Remark 1, final paragraph and Eq. (15). §5 states the equivalent conjecture on nonnegativity of dynamical mutual information.

## Definitions and assumptions

    Let $n,m\ge1$ be arbitrary finite input and output dimensions. Let $\rho\in M_n(\mathbb C)$ be positive semidefinite with $\operatorname{Tr}\rho=1$. Let $\mathcal E:M_n(\mathbb C)\to M_m(\mathbb C)$ be complex linear, completely positive, and trace preserving. In these dimensions the channel may equivalently be given by an arbitrary finite family of Kraus matrices $K_k\in M_{m\times n}(\mathbb C)$ with $\sum_k K_k^\dagger K_k=I_n$ and $\mathcal E(X)=\sum_k K_k X K_k^\dagger$. The logarithm is natural.
