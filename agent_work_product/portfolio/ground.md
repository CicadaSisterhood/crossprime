# Ground-field recognition with overlapping digit images

[Question](../../investigations/backlog/numen-equations.md) and [original examples](../../investigations/backlog/numen-equations/examples.md). Paper deductions. The reviewer supplied the variable prime-power argument with separated digits. The lead added the reverse argument below. No priority or formal verification claim. Compare M. C. Siegel, [v5](https://arxiv.org/pdf/2601.17030v5), Definitions 5.3–4 p. 10 and Lemma 6.1 pp. 14–15 (local PDF in resources). Use the brief's full widths, outermost first, even without centering. The following statements are independent of correspondence.

## Recognition theorem

For a finite alphabet let $d\ge2$, $q$ a prime not dividing $d$, $m_j=\pm q^{e_j}$ with $e_j>0$, $|m_j|>d$ in the ordinary absolute value. Let $b_j$ be integers and $B_j(z)=(m_jz+b_j)/d$. At $q$ every stream has a value by uniform contraction on $\mathbb Z_q$. Its value is rational iff the stream is eventually periodic under **either** condition

1. the $b_j$ are distinct modulo $q$, or
2. the digits are the classes modulo $d$ and $m_j j+b_j=0\pmod d$.

In (2) the unit multipliers modulo $d$ give exact selection. No digit separation at $q$ is needed.

Write $x_n=B_{a_n}(x_{n+1})$ for tail values. If $x_0=A/D$ reduced with $D>0$, then $q\nmid D$ and
$$D x_{n+1}=(d D x_n-D b_{a_n})/m_{a_n}\in\mathbb Z[1/q]\cap\mathbb Z_q=\mathbb Z$$
by induction. The real bound $M=\max(|x_0|,\max_j |b_j|/(|m_j|-d))$ persists by the triangle inequality. There are at most $N=2\lfloor DM\rfloor+1$ states. In (1) $d x_n$ modulo $q$ determines the digit and successor. Hence preperiod plus period is at most $N$.

In (2), put $h=\max_{p\mid d}\lceil v_p(D)/v_p(d)\rceil$. For every such prime the recurrence raises a negative valuation to at least $\min(0,v_p(d)+v_p(x_n))$ and preserves integrality thereafter. Thus for $n\ge h$, reduction of $x_{n+1}$ modulo $d$ is defined and gives $a_n$. Each later state uniquely determines its **predecessor** by the selected map. For each $n\ge h$, two of $x_n,\ldots,x_{n+N}$ agree. Applying the predecessor map shows $x_n$ lies on a cycle. Adjacent cyclic states belong to the same cycle, on which the map is a permutation. Consequently the digits repeat from $h$ with period at most $N$. This abstract argument applies to infinite backward paths in any finite functional graph when the edge label is fixed by its source.

For a genuine overlap take $d=2,q=3,m_0=m_1=3,b_0=0,b_1=3$. Both images of $\mathbb Z_3$ equal $3\mathbb Z_3$. A stronger example with actual coding collisions is **not** implied by this equality. Indeed scaling by 3 here reduces to the brief's separated example. For an example where separation fails even after common scaling take $d=4,q=3,m_j=9,b_j=-j$. Four digits cannot separate modulo 3. The proof uses only the selector. For the brief's real example $B_j=(z+j)/2$ modulo 4, $10$ and $02$ give the same affine map $z/4+1/2$. Alternating the choice according to square indices gives a nonperiodic stream with value $2/3$ by contraction. The selector cannot recover the label from parity. This example is outside both hypotheses.

## Recovery and exclusion

For arbitrary invertible scalar affine branches over a global field and $uw^\infty$, write $B_w(z)=mz+c$. If $|m|_v<1$, return $B_u(c/(1-m))$. Each proper prefix $t$ of $w$ gives residual $m^k(B_t(0)-c/(1-m))$ before applying $B_u$, proving full convergence. If $|m|_v\ge1$, consecutive full-block differences before $B_u$ are $m^kc$, forcing $c=0$ for convergence. Comparing each phase to zero then forces every $B_t(0)=0$. These conditions suffice and give $B_u(0)$, including identity blocks. For linear operators the block and phase identities still hold globally with vector differences. In a completion supporting the operators, contraction gives a unique local fixed point. Global invertibility of $I-M_w$ gives a global candidate whose convergence must still be checked. A single projection need not support the operators (ledger L02).

For $d=2,m_j=3,b_j=j$ at 3, $1^\infty$ gives the integer $-1$, and $01^\infty$ gives the noninteger $-3/2$. Ones exactly at square positions give no rational solution by the unbounded gaps and infinitely many ones. Any finite prefix permits both a zero continuation and this nonperiodic continuation. There is even an algorithmic obstruction for total computable streams. Given a machine, output 1 at square index $n$ if and only if it has halted within $n$ steps. A hypothetical rationality decider would thus decide nonhalting. This reduction uses a uniformly computable digit rule, without an oracle for convergence. It leaves effective recognition for restricted rule languages open.
