# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Spectral-projection criterion for the universal weight gap

## Original statement

    Let $H$ be a real symmetric $n\times n$ matrix ($n\ge1$) and $u$ a unit vector. For an orthonormal eigenbasis $v_j$ the weight of $v_j$ is $\langle v_j,u\rangle^2$. The universal weight gap means: for every orthonormal eigenbasis and every index of a maximal eigenvalue, some other index has strictly larger weight. Let $E_0$ be the top eigenspace and $E_1,\dots,E_r$ the eigenspaces of the distinct smaller eigenvalues; put $q_j=\|P_{E_j}u\|^2$ ($P$ the orthogonal projection) and $m_j=\dim E_j$. Then the universal weight gap holds iff $q_0<\max_{1\le j\le r}q_j/m_j$, the maximum over an empty family being $0$.

## Source or original work

    Mathesis: stepanov-herrmann-guhr-2021-correlation-top-eigenvector-weight, version 2.
    Original manuscript: https://github.com/mathesis-papers/10.5281-zenodo.23927427-resolving-question-iii-5-of-stepanov-herrmann-guhr-arxiv-2104-08966v1-p-7/blob/8ff0191262e9231cb66e4cff034eb4fb36efa4e6/versions/v2/manuscript/note.tex
    Statement location: quote_1: bytes 11045..11160 sha256 f7e26240dcbfbd5da015f66a7cf09b892628884624bd2534ce2649387883b526; quote_2: bytes 11204..11548 sha256 b1cfcf67255b9b4be557a7c5ac6413991a6977e1923696d6b08ed6b56eb76f16
    Mathesis target: mathesis-papers/10.5281-zenodo.23927427-resolving-question-iii-5-of-stepanov-herrmann-guhr-arxiv-2104-08966v1-p-7/direct-591cee16a6f3e536937c6e6e
    Source SHA-256: 098be8ad303f92e1ba85f5c9e4056927956fec16ee98cabc48621b9a6151889e
    Target SHA-256: 5d4ba1eb4f0f82e8d92af4c194f1b12986f12838df579c91df9af878ea2eed01
    Public package SHA-256: 01e3daa7c4f9e5fc7274f2e76c88ba6c5930d797f8ee5c5c97380562242e7a69

## Definitions and assumptions

    definitions: For real symmetric $H$ and a unit vector $u$, weights in an orthonormal eigenbasis are $w_j=\langle v_j,u\rangle^2$. Universal weight gap: for every orthonormal eigenbasis and every index of a maximal eigenvalue another index has strictly larger weight. $E_0$ top eigenspace, $E_j$ eigenspaces of smaller distinct eigenvalues, $q_j=\|P_{E_j}u\|^2$ (orthogonal projection), $m_j=\dim E_j$.
    
    domains: $n\ge1$; $H$ real symmetric $n\times n$; $u\in\mathbb R^n$ with $\|u\|=1$.
    
    quantifiers: For all $n\ge1$, $H$, $u$: gap $\iff q_0<\max_{j\ge1}q_j/m_j$.
    
    assumptions: $H$ real symmetric, $u$ a unit vector.
    
    boundaries: Scalar matrix ($r=0$): RHS is 0, gap fails. $q_j=0$ allowed.
    
    nonvacuity: Applied in cor:circle to $C=ss^T$; any real symmetric matrix qualifies.
    
    prerequisites: Spectral theorem; existence of orthonormal bases with equal-magnitude components of a given vector.
