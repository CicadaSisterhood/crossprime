# Two tests for ground-field recognition

Supplement to the [deferred investigation](../numen-equations.md). These are informal paper arguments developed for this brief. Neither has been formalized here.

## A binary Hydra with an exact criterion

On $\mathbb Z$ select $B_j(z)=(3z+j)/2$ by parity $j=0,1$. The output is integral exactly on the selected class. At $v=3$ every binary stream has a value

$$
x_0=\sum_{n\ge0}\frac{a_n3^n}{2^{n+1}}\in\mathbb Z_3
$$

by expansion of the finite compositions and decay of the terms. Write $x_n$ for the value of the stream starting at digit $n$. Then **$x_0\in\mathbb Q$ exactly when the stream is eventually periodic**.

For a preperiod $u$ and repeating block $w$ of length $m>0$, the block contracts at 3. The answer is $B_u(c_w/(1-(3/2)^m))$ by the full-width argument in the brief. For example, $1^\infty$ gives $-1$ and $0\,1^\infty$ gives $-3/2$. Both are 3-adic integers. Only the first is a global integer.

Conversely suppose $x_0=A/D$ in lowest terms with $D>0$. Then $3\nmid D$. From $2x_n=3x_{n+1}+a_n$ all tails are rational. Inductively,

$$
D x_{n+1}=(2D x_n-Da_n)/3\in\tfrac13\mathbb Z\cap\mathbb Z_3=\mathbb Z.
$$

In the real absolute value, $|x_n|\le M=\max(1,|x_0|)$ persists because $(2M+1)/3\le M$. Thus there are at most $2\lfloor DM\rfloor+1$ possible states. The residue of $2x_n$ modulo 3 determines $a_n$ uniquely on this orbit, hence also the successor. A repeated state forces a periodic tail.

Take $a_n=1$ exactly at squares $n=k^2$, $k\ge0$. Infinitely many ones with unbounded gaps exclude eventual periodicity, so the equation has **no rational solution**. After any finite observed prefix one can append either zeros or this square stream. The two continuations give opposite answers. The digit rule supplies evidence unavailable from the prefix.

## What fails when distinct digits give the same value?

Take $K=\mathbb Q$, $v=\infty$, selector modulo 4 and $B_j(z)=(z+j)/2$ for $0\le j<4$. Each branch maps its own residue class into $\mathbb Z$, so this is a Hydra under Siegel v5 Def. 5.3. It fails the stronger integrality condition of Def. 5.4 because parity alone suffices. This example tests the unrestricted question only.

The value is $\sum_{n\ge0}a_n/2^{n+1}$. Both blocks $10$ and $02$ act by $z\mapsto z/4+1/2$. Choose $02$ at square block indices starting from zero and $10$ elsewhere. The even-position subsequence has zeros exactly at squares, so the address cannot be eventually periodic. Yet every block fixes $2/3$, and the full sequence tends to $2/3$ since the bounded residual after any prefix is scaled by $2^{-n}$ at width $n$.

Here even the tail values form a finite set. At block boundaries the state is always $2/3$, and within blocks there are only two possibilities. The state no longer determines the next digit. This isolates the failed proof step while leaving open what stronger hypotheses would restore it.
