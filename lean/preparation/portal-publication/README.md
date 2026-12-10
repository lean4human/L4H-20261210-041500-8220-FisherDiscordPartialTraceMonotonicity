# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Li–Luo–Zhang’s question on Fisher discord under partial trace

## Original statement

    Let $\rho_{12}$ be a density matrix on $\mathbb C^{d_1}\otimes\mathbb C^{d_2}$, let $H$ be a Hermitian observable on $\mathbb C^{d_1}$, and put $\rho_1=\operatorname{tr}_2\rho_{12}$. For a state $\sigma$ and an observable $K$, let $L$ be a symmetric logarithmic derivative and use the preprint’s normalization of the SLD Fisher information and the Wigner–Yanase skew information to define Fisher discord.
    
    $$
    \begin{aligned}
    I_{\mathrm F}(\sigma,K)&=\tfrac14\operatorname{Re}\operatorname{tr}(\sigma L^2),\\
    I_{\mathrm W}(\sigma,K)&=-\tfrac12\operatorname{Re}\operatorname{tr}\bigl([\sqrt{\sigma},K]^2\bigr),\\
    C(\sigma,K)&=I_{\mathrm F}(\sigma,K)-I_{\mathrm W}(\sigma,K).
    \end{aligned}
    $$
    
    For every finite pair of dimensions, every such $\rho_{12}$ and $H$, and every pair of Hermitian symmetric logarithmic derivatives for the joint and reduced states, does tracing out the second subsystem give the inequality below?
    
    $$
    C(\rho_1,H)\ \le\ C(\rho_{12},H\otimes I_{d_2}).
    $$

## Source or original work

    Huihui Li, Shunlong Luo and Yue Zhang, Fisher discord as a quantifier of quantum complexity, arXiv:2510.15375v1, 17 October 2025. § VI, p. 10, the unnumbered question on partial-trace monotonicity.

## Definitions and assumptions

    A density matrix is positive semidefinite with trace one. The partial trace over the second factor is $[\operatorname{tr}_2(\rho_{12})]_{ac}=\sum_b(\rho_{12})_{(a,b),(c,b)}$, and the lifted observable is $H\otimes I_{d_2}$. Here $[A,B]=AB-BA$ and $\sqrt{\sigma}$ is the positive semidefinite square root. For each of $(\sigma,K)=(\rho_{12},H\otimes I_{d_2})$ and $(\rho_1,H)$, take a Hermitian matrix $L$ satisfying
    
    $$
    \mathrm{i}[\sigma,K]=\tfrac12(L\sigma+\sigma L).
    $$
