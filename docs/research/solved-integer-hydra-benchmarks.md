# Solved integer Hydra benchmarks

The existing function-field results provide independently solved dynamical systems against which to evaluate the eventual RCPT and subsequent numen-analytic results. It would be desirable to establish analogous benchmarks over ℚ.

## Checked paper controls

For positive integers, the shortened $x+1$ map is $T_1(x)=\lceil x/2\rceil$. It fixes 1 and strictly decreases above 1. For the nearest-integer $2x/3$ map on **all integers**, the outputs on $3n,3n+1,3n+2$ are respectively $2n,2n+1,2n+1$. The error is at most $1/3$, giving strict magnitude decrease for $|x|>1$. Each of $-1,0,1$ is fixed. All three slopes have real size $2/3$ and 2-adic size $1/2$, so each coding converges uniformly at both places. General inputs have no assumed common global lift.

See [B01–B04](claim-provenance.md#benchmarks) for scope and provenance. These elementary dynamics supply controls. A verified application of a scoped repair remains outstanding. An independent classification by the machinery would be a further objective.

## Original candidates

- The shortened \(x+1\) map.
- The rounded \(ax/p\) family, where \(p\) is prime and \(1<a<p\), admitting both Archimedean and non-Archimedean numen convergence.
- Integer Hydra maps exhibiting mixed Archimedean expansion and contraction but possessing independently established global convergence.

The last category would be particularly valuable because elementary monotonic descent would not suffice to explain convergence.

These examples may help distinguish essential properties of cross-prime analysis from incidental properties of particular dynamical systems. Candidate constructions remain subject to mathematical and bibliographic verification.

Beyond serving as validation cases for the RCPT, independently solved Hydra systems may provide constructive grounds for discovering additional analytical hypotheses sufficient for global dynamical classification. By recovering known results through numen analysis, independently of their existing dynamical proofs, we may identify reusable analytical conditions, investigate their generality across global fields, and isolate the outstanding proof obligations for classical Collatz.
