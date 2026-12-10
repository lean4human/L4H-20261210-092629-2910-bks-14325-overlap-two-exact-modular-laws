# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact modular laws for overlap-two packings of 14325

## Original statement

    For a positive integer $j$, let $A(j)$ count permutations $\sigma$ of $\{1,\ldots,3j+2\}$ in which each length-five window starting at $1+3t$, for $0\le t<j$, has relative order $14325$. Equivalently, with $(r_1,r_2,r_3,r_4,r_5)=(1,4,3,2,5)$, require the following for every such $t$ and all $a,b\in\{1,\ldots,5\}$.
    
    $$\sigma_{3t+a}<\sigma_{3t+b}\quad\Longleftrightarrow\quad r_a<r_b.$$
    
    Additional occurrences at other positions are allowed. Do both of the following laws hold for every $j\ge 1$?
    
    $$
    A(j)\bmod 10 =
    \begin{cases}
    1 & \text{if } j+1=2^k\text{ for some integer }k\ge 1,\\
    6 & \text{otherwise}.
    \end{cases}
    $$
    
    $$4\nmid A(j)\quad\Longleftrightarrow\quad\exists\, i,p\in\mathbb{Z}_{\ge 0}\text{ with }p\le i\text{ and } j+1=2^i+2^p.$$
    
    The second law asks for an exact description of the exceptions to divisibility by 4. Its reverse implication is part of the TrureTuring preregistration and goes beyond the direction explicitly asserted in §7, item 11.

## Source or original work

    Natasha Blitvić, Mohammed Slim Kammoun, and Einar Steingrímsson. Permutations, Pattern Covers, Posets and Positivity: Part I: Patterns and Posets. arXiv:2610.29846v1 (21 October 2026). DOI 10.48550/arXiv.2610.29846. §7, item 11, both modular observations, printed and PDF p. 49. The exact modulo-4 exception criterion is specified in the TrureTuring preregistration. Packing conventions are in §2, Definitions 2.2, 2.3 and 2.6 and Remark 2.7, pp. 6–7.

## Definitions and assumptions

    Each qualifying permutation is counted once. The exception criterion includes $p=0$ and $p=i$.
