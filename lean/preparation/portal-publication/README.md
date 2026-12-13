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

## Source attribution

Authors: James Fullwood, Arthur J. Parzygnat

Location: §3, Remark 1, final paragraph and Eq. (15). §5 states the equivalent conjecture on nonnegativity of dynamical mutual information.

Fullwood and Parzygnat posed the conjecture in Remark One and gave its equivalent mutual-information form in Section Five. Fullwood and Yang proved the single-qubit input case for arbitrary finite output dimension in Theorem Four Point One. Trureturing contributors later formalized a refutation of the full conjecture using a five-dimensional Werner–Holevo channel.

Previous manuscript commit: `3c36e35c27562b5e9a641f9c494b26b7e388e1e2`

## 中文题面

设 $\rho$ 和 $\mathcal E$ 分别为下述初态和信道。记 $E_{ij}=|i\rangle\langle j|$ 为输入矩阵单位，$I_m$ 为输出空间的单位矩阵。以输入因子在前定义 Jamiołkowski 矩阵及两时刻量子跨时态
$$
J(\mathcal E)=\sum_{i,j=1}^n E_{ij}\otimes\mathcal E(E_{ji}),\qquad
W_{\rho,\mathcal E}
=\tfrac12\big[(\rho\otimes I_m)J(\mathcal E)+J(\mathcal E)(\rho\otimes I_m)\big].
$$
对厄米矩阵 $X$，设 $S(X)=-\sum_i\lambda_i\log|\lambda_i|$，其中 $\lambda_i$ 为按重数计的特征值，$\lambda_i=0$ 的项取零。此定义在密度矩阵上与冯·诺依曼熵一致。

对每个这样的 $(\rho,\mathcal E)$，是否都有
$$
S(W_{\rho,\mathcal E})\le S(\rho)+S\bigl(\mathcal E(\rho)\bigr)?
$$
等价地，动力学互信息 $I(\mathcal E,\rho)=S(\rho)+S(\mathcal E(\rho))-S(W_{\rho,\mathcal E})$ 是否总是非负？
