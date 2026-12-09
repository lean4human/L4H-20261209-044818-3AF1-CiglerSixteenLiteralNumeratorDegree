# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact numerator degree in Cigler’s Conjecture 16

## Original statement

    Is the following assertion true? For every pair of integers $k,m$ with $k\ge 1$ and $m\ge 1-k$, there exists a polynomial $Q(x)$ satisfying both equalities, with the identity from equation (30).
    
    $$
    \left(1+(-1)^k x^{2k-1}\right)^{\binom{k+m}{2}+1}
    \sum_{N\ge 0} D_{2k-1,m}(N)x^N=Q(x),
    \qquad \deg Q=\pi_{2k+1}(m+k-1)+k.
    $$

## Source or original work

    Johann Cigler. Some experimental observations about Hankel determinants of convolution powers of Catalan numbers. arXiv:2308.07642v2 (2023). DOI 10.48550/arXiv.2308.07642. §3, Conjecture 16, equation (30) and the degree equality immediately following it, p. 10. Definitions: equations (1)–(2), p. 1, and second polygonal numbers, p. 9.

## Definitions and assumptions

    Use the Catalan numbers and their generating series
    
    $$
    C_n=\frac{1}{n+1}\binom{2n}{n},\qquad C(x)=\sum_{n\ge 0} C_nx^n.
    $$
    
    For a positive integer $r$ and an integer $t$, set $C_{r,t}=[x^t]C(x)^r$ if $t\ge 0$ and $C_{r,t}=0$ if $t<0$. For every integer shift $m$ and every integer size $N\ge 0$, use the Hankel determinants
    
    $$
    D_{r,m}(N)=\det(C_{r,i+j+m})_{0\le i,j<N},\qquad D_{r,m}(0)=1.
    $$
    
    The second $j$-gonal number is $\pi_j(t)=t((j-2)t+(j-4))/2$. Interpret the identity coefficientwise in $\mathbb C[[x]]$, with $Q\in\mathbb C[x]$. The degree is the ordinary degree of a nonzero polynomial.
