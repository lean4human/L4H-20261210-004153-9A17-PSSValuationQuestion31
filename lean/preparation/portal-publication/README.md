# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Popoli–Shallit–Stipulanti Question 31 on valuations preserving abelian complexity

## Original statement

    Let $A$ be a finite alphabet and let $w:\mathbb{N}\to A$ be a one-sided infinite word. For each $n\ge 0$, let $L_n(w)$ be the set of all contiguous length-$n$ factors of $w$.
    
    The abelian complexity $\rho_w^{\mathrm{ab}}(n)$ is the number of distinct Parikh vectors $(|u|_a)_{a\in A}$ of factors $u\in L_n(w)$, where $|u|_a$ counts occurrences of the letter $a$. A valuation is a map $v:A\to\mathbb{N}$. Define the additive complexity under $v$ by
    $$\rho_{w,v}^{\mathrm{add}}(n)=\left|\left\{\sum_{a\in A}v(a)|u|_a:u\in L_n(w)\right\}\right|.$$
    
    Is it true that for every finite alphabet $A$ and every such word $w$, there exists a valuation $v:A\to\mathbb{N}$ satisfying
    $$\rho_{w,v}^{\mathrm{add}}(n)=\rho_w^{\mathrm{ab}}(n)\qquad\text{for every }n\ge 0?$$

## Source or original work

    Pierre Popoli, Jeffrey Shallit and Manon Stipulanti, Additive word complexity and Walnut, arXiv:2410.02409v1, 3 October 2024. FSTTCS 2024, DOI 10.4230/LIPIcs.FSTTCS.2024.32. §5, Question 31, p. 15 (PDF and printed page), including the preceding definition of a valuation. The definitions of abelian equivalence, additive complexity, Parikh vectors and contiguous factors are on pp. 1–3 (Definition 1, Definition 3 and §2).

## Definitions and assumptions

    The alphabet is finite and the word is indexed from zero. The valuation may take zero and may assign the same value to different letters. The Parikh vectors count the original letters in $A$. One valuation must work for all factor lengths.
