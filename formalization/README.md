# Partial Lean verification

For every stage duration 0 < h ≤ ½ and every finite sequence of actions and nonabsorbing signals, Lean proves that the hidden-state masses stay in the cone from the paper. At any such history the mass entering the rewarding absorbing state on the next action is at most the mass entering the other absorbing state. Starting from equal mass x in each initial type, the observations W then R following Wait then Test give good and bad masses h²x and hx/2. For positive h and x, the good mass is larger exactly when h > ½.

The certificate encodes the unnormalized filter for the eight-state witness, including impossible live branches with mass zero and the two terminal transitions. It covers the finite-history invariant and a single successful test. Summing over policies, restarting after failure, the long-streak limit and convergence of discounted rewards are arguments in the paper.

The definitions use t with t+t=1 for the equal split, over a linearly ordered commutative ring. The lower-duration bound includes the boundary h=½. From this directory with Lean 4.30.0 installed, run

```sh
lean -DwarningAsError=true BeliefFilter.lean > axioms.actual
diff -u expected-axioms.txt axioms.actual
```

[Source](BeliefFilter.lean) · [Proof](../PROOF.md) · [Independent finite replay](../verification/check.py)
