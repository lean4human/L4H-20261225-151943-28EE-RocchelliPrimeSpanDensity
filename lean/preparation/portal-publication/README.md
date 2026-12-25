# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Relative density of primes with a short span between their neighbors

## Original statement

    Let $q<p<r$ be three consecutive primes in increasing order. Select the middle prime $p$ exactly when $r-q<2\log p$, where $\log$ is the natural logarithm. Exclude $2$, which has no preceding prime.
    
    Write $a(n)$ for the $n$th selected prime in increasing order, starting at $n=1$, and let $\pi(x)$ count all primes at most $x$. Are there infinitely many selected primes, with
    $$\lim_{n\to\infty}\frac{n}{\pi(a(n))}=1-\frac{3}{e^2}\,?$$

## Source or original work

    Alain Rocchelli proposed this limit in May 2025. Robert Israel supplied an extended table. A later note by ckpxgfnksd-max reports a positive lower density. Open Math Agents contributors studied a complementary formulation.

## Definitions and assumptions

    Both neighbors must be immediate. The span $r-q$ is the sum $(p-q)+(r-p)$ of the two gaps. The threshold is evaluated at $p$.
