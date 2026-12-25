# Relative density of primes with a short span between their neighbors

## Original statement

Let $q<p<r$ be three consecutive primes in increasing order. Select the middle prime $p$ exactly when $r-q<2\log p$, where $\log$ is the natural logarithm. Exclude $2$, which has no preceding prime.

Write $a(n)$ for the $n$th selected prime in increasing order, starting at $n=1$, and let $\pi(x)$ count all primes at most $x$. Are there infinitely many selected primes, with
$$\lim_{n\to\infty}\frac{n}{\pi(a(n))}=1-\frac{3}{e^2}\,?$$

## Source or original work

Alain Rocchelli proposed this limit in May 2025. Robert Israel supplied an extended table. A later note by ckpxgfnksd-max reports a positive lower density. Open Math Agents contributors studied a complementary formulation.

## Definitions and assumptions

Both neighbors must be immediate. The span $r-q$ is the sum $(p-q)+(r-p)$ of the two gaps. The threshold is evaluated at $p$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Primes with a short span between their neighbors

https://raw.githubusercontent.com/oeis/oeisdata/1e1949b90910bdfb004d00629912506087e5a27a/seq/A381/A381850.seq

Paper 6b2e6fe62bb559634f695e49 / 3 / root

SHA-256: 0b4faeac0f90b2742aa8a0fc1cc31c08943f248d1d0a17e6e19b5544f8e8120c

Alain Rocchelli, OEIS A381850, revision forty, lines five and six for membership and line nine for the conjectured limit. Line twenty one gives the first index.

%N A381850 Primes p preceded and followed by primes whose difference is less than 2*log(p).
%C A381850 Primes prime(k) such that prime(k+1) - prime(k-1) < 2*log(prime(k)).
%C A381850 Since the geometric mean is never greater than the arithmetic mean: this sequence is a subsequence of A383652.
%H A381850 Robert Israel, <a href="/A381850/b381850.txt">Table of n, a(n) for n = 1..10000</a>
%F A381850 Conjecture: Limit_{n->oo} n / PrimePi(a(n)) = 1-(3/e^2).
