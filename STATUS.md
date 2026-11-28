# Status

An eight-state counterexample answers the interior-continuity question in Ivan Novikov’s Remark 7. The two branches of the asymptotic value have analytic proofs. The exact replay checks the invariant and selected finite controller calculations. Internally reviewed, not peer reviewed.

[Proof](PROOF.md) · [Math review](audits/MATHEMATICAL_AUDIT.md) · [Literature](audits/LITERATURE.md)

## Partial Lean evidence

For every stage duration 0 < h ≤ ½ and every finite sequence of actions and nonabsorbing signals, Lean proves that the hidden-state masses stay in the cone from the paper. At any such history the mass entering the rewarding absorbing state on the next action is at most the mass entering the other absorbing state. Starting from equal mass x in each initial type, the observations W then R following Wait then Test give good and bad masses h²x and hx/2. For positive h and x, the good mass is larger exactly when h > ½. [Scope and remaining analytic steps](formalization/README.md)
