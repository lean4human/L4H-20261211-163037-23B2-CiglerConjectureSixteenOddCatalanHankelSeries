# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Cigler’s Conjecture 16 on odd Catalan Hankel series

## Original statement

    For every pair of integers $k\ge 1$ and $m\ge 1-k$, does there exist a nonzero polynomial $Q=Q_{2k-1,m}\in\mathbb{C}[x]$ satisfying both equalities below and all the reciprocity requirements that follow?
    
    $$
    \left(1+(-1)^k x^{2k-1}\right)^{\binom{k+m}{2}+1}
    \sum_{N\ge 0} D_{2k-1,m}(N)x^N=Q(x),
    \qquad \deg Q=\pi_{2k+1}(m+k-1)+k.
    $$
    
    Writing $d=\deg Q$, either $x^d Q(1/x)=Q(x)$ for every nonzero complex $x$ (palindromic) or $x^d Q(1/x)=-Q(x)$ for every nonzero complex $x$ (skew-palindromic). The polynomial must be palindromic in each of these cases:
    
    - $k\equiv 1\pmod{4}$ and $m$ is even.
    - $k\equiv 3\pmod{4}$ and $m$ is odd.
    - The residue of $k$ modulo four is zero or two, and that of $m$ modulo four is zero or one.

## Source or original work

    Johann Cigler. Some experimental observations about Hankel determinants of convolution powers of Catalan numbers. arXiv version two, 2023. Section Three, Conjecture Sixteen, Equation Thirty and the following degree and reciprocity clauses, page ten.

## Definitions and assumptions

    Let $C_n$ be the Catalan numbers and $C(x)$ their formal generating series.
    
    $$
    C_n=\frac{1}{n+1}\binom{2n}{n},
    \qquad C(x)=\sum_{n\ge 0} C_n x^n.
    $$
    
    For a positive integer $r$ and an integer $t$, set $C_{r,t}=[x^t]C(x)^r$ when $t\ge 0$ and $C_{r,t}=0$ when $t<0$. For an integer shift $m$ and a nonnegative integer $N$, use the following Hankel determinant. For $j\ge 3$, the function $\pi_j$ is the second polygonal-number expression.
    
    $$
    D_{r,m}(N)=\det\bigl(C_{r,i+j+m}\bigr)_{0\le i,j<N},
    \qquad D_{r,m}(0)=1,
    \qquad \pi_j(t)=\frac{t((j-2)t+(j-4))}{2}.
    $$
    
    The generating identity is coefficientwise in $\mathbb{C}[[x]]$. The degree equality concerns the actual polynomial degree, with the numerical expression evaluated exactly.
