# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Prime terms in the first ten million choices of Shannon’s nearest radical sequence

## Original statement

    Among the first $10^7$ terms of Shannon’s nearest unused sequence with a shared factor and new adjacent product radical, the prime terms in order of appearance are exactly
    $2,7,31,53,23,83,1847,1223,37,127,5531,2591$.
    The last occurs at $a(6547201)=2591$.

## Source or original work

    Scott R. Shannon reported this finite computation and added the second seed to the prime list in the fifth revision.

## Definitions and assumptions

    Start with $a(1)=1$ and $a(2)=2$. Write $\operatorname{rad}(t)$ for the product of the distinct prime divisors of $t$. At step $n\ge3$ put $u=a(n-1)$. Among unused positive integers $x$ with $\gcd(x,u)>1$ and
    $$\operatorname{rad}(xu)\ne\operatorname{rad}(a(j)a(j+1))\quad(1\le j\le n-2),$$
    choose one minimizing $|x-u|$. In a tie choose the smaller integer.
