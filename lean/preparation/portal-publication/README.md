# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Erdős Problem 524 on the almost-sure upper and lower envelopes of random polynomial maxima

## Original statement

    For positive integers $n$, let
    
    $$
    M_n(t)=\max_{x\in[-1,1]}\left|\sum_{k=1}^{n}(-1)^{\varepsilon_k(t)}x^k\right|.
    $$
    
    For $n\ge3$, define the two scales.
    
    $$
    U_n=\sqrt{2n\log\log n},\qquad
    L_n=\sqrt n\,\exp\!\left[-\left(\frac{3\pi^2}{4}\right)^{1/3}
      (\log\log n)^{1/3}\right].
    $$
    
    Does there exist a real constant $K>0$, independent of $t$, such that for Lebesgue-almost every $t\in(0,1)$ both limits hold?
    
    $$
    \limsup_{n\to\infty}\frac{M_n(t)}{U_n}=1,\qquad
    \liminf_{n\to\infty}\frac{M_n(t)}{L_n}=K.
    $$
    
    For each $\eta>0$, the first equality gives an eventual upper bound with factor $1+\eta$ and infinitely many $n$ exceeding the bound with factor $1-\eta$. The second gives an eventual lower bound with factor $K-\eta$ and infinitely many $n$ below the bound with factor $K+\eta$.

## Source or original work

    Raphaël Salem and Antoni Zygmund, 1954, Chapter VI, section 1, pages 299–301. Paul Erdős, Some unsolved problems, 1961, section V, item 3, page 253.

## Definitions and assumptions

    For $t\in(0,1)$, write $t=\sum_{k=1}^{\infty}\varepsilon_k(t)2^{-k}$, where $\varepsilon_k(t)\in\{0,1\}$. Use the terminating binary expansion at dyadic rationals, a set of Lebesgue measure zero. For a fixed $t$, every degree uses the same sequence of signs $(-1)^{\varepsilon_k(t)}$. Almost everywhere refers to Lebesgue measure restricted to $(0,1)$. All logarithms are natural.
