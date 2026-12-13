# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Transcendence of Ding’s indicator and Thue–Morse-coupled Stern generating functions

## Original statement

    For each integer $m\ge 2$, let $a_m$ be the indicator Stern sequence. Let $b_2$ be the dual mod-two Stern sequence and $s_{\mathrm{TM}}$ the Thue–Morse-coupled Stern sequence. Use the recurrences below to define their ordinary generating functions.
    
    $$
    A_m(x)=\sum_{n\ge 0}a_m(n)x^n,\qquad
    B_2(x)=\sum_{n\ge 0}b_2(n)x^n,\qquad
    S_{\mathrm{TM}}(x)=\sum_{n\ge 0}s_{\mathrm{TM}}(n)x^n.
    $$
    
    Establish that $A_m(x)$ for every integer $m\ge 2$, $B_2(x)$, and $S_{\mathrm{TM}}(x)$ are each transcendental over $\mathbb{Q}(x)$.

## Source or original work

    Yubo Ding, Structure, Complexity, and Sharp Boundaries of Meta-Automatic and Meta-Regular Sequences, arXiv preprint, version one, 2026. Section Thirteen, Question Five, the transcendence clause on page forty-two.

## Definitions and assumptions

    Each sequence $u$ takes values in the nonnegative integers and is initialized by $u(0)=0$ and $u(1)=1$. For every integer $n\ge 1$, the sequences satisfy the following recurrences.
    
    $$
    \begin{aligned}
    a_m(2n)&=a_m(n),&
    a_m(2n+1)&=a_m(n)+a_m\!\left(n+\mathbf{1}_{m\nmid a_m(n)}\right),\\
    b_2(2n)&=b_2(n),&
    b_2(2n+1)&=b_2(n)+b_2\!\left(n+1-(b_2(n)\bmod 2)\right),\\
    s_{\mathrm{TM}}(2n)&=s_{\mathrm{TM}}(n),&
    s_{\mathrm{TM}}(2n+1)&=s_{\mathrm{TM}}(n)+2s_{\mathrm{TM}}\!\left(n+(s_{\mathrm{TM}}(n)\bmod 2)\right)+1 .
    \end{aligned}
    $$
    
    The indicator $\mathbf{1}_{m\nmid a_m(n)}$ is one if $m$ does not divide $a_m(n)$ and zero otherwise. Each series is taken in $\mathbb{Q}[[x]]$. For each of the indicated series $F(x)$, the assertion is that every nonzero polynomial $P(x,y)\in\mathbb{Q}[x,y]$ gives $P(x,F(x))\ne 0$ in $\mathbb{Q}[[x]]$. Clearing denominators makes this equivalent to transcendence over $\mathbb{Q}(x)$ in the formal Laurent series field $\mathbb{Q}((x))$.
