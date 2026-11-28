# Claims and evidence

| Claim | Status | Evidence |
|---|---|---|
| A fixed eight-state, three-action POMDP has common transition support throughout the open duration interval | Direct finite construction, internally reviewed | The nonnegative lazy mixture gives positive mass precisely to the base-row support and the current state for every interior duration. [Transition table](PROOF.md) |
| For $0<h\le1/2$ the asymptotic value is ½ | Analytic theorem, internally reviewed | History-by-history propagation bounds the first positive absorption flux for every behavioral policy. Always committing gives the matching limit. [Proof](PROOF.md) |
| For $1/2<h\le1$ the asymptotic value is 1 | Analytic theorem, internally reviewed | A policy tests a streak, resets on failure and commits after $N$ successes. Its eventual positive absorption probability is $(2h)^N/(1+(2h)^N)$. [Proof](PROOF.md) |
| The value has an interior discontinuity from the right at $h=1/2$ | Analytic corollary, internally reviewed | Follows from the two exact branches above. [Manuscript](paper/manuscript.pdf) |
| Exact checks of finite calculations in the example | Computational corroboration | [Replay](verification/check.py) · [Reproduction instructions](REPRODUCIBILITY.md) |
| Relationship to the prior endpoint and general-kernel examples | Literature assessment | [Prior-art report](audits/LITERATURE.md) |

## Partial Lean evidence

For every stage duration 0 < h ≤ ½ and every finite sequence of actions and nonabsorbing signals, Lean proves that the hidden-state masses stay in the cone from the paper. At any such history the mass entering the rewarding absorbing state on the next action is at most the mass entering the other absorbing state. Starting from equal mass x in each initial type, the observations W then R following Wait then Test give good and bad masses h²x and hx/2. For positive h and x, the good mass is larger exactly when h > ½. [Scope and remaining analytic steps](formalization/README.md)
