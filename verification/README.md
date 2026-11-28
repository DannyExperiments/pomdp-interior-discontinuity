# Exact replay

Run `python3 verification/check.py` from the repository root with the Python standard library. The first part checks the images of six generating rays at the two endpoints of the lower-duration cone argument. There are three actions, giving 36 checks. Linearity in the starting masses and affinity in duration explain why these endpoints are relevant.

The second part constructs the reachable Markov chain of physical state and finite controller memory directly from the transition table, then solves its hitting-probability equations with rational Gaussian elimination. Twenty duration and run-length pairs are compared with the trial formula, including the worked value 81/97. The analytic proof establishes the statement for all admissible durations and policies. [Full proof](../PROOF.md)
