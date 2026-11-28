# An interior discontinuity in the asymptotic value of a POMDP

[![Repository verification](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/verify.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/verify.yml) [![Exact example replay](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/replay.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/replay.yml) [![PDF build](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/pdf.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/pdf.yml) [![Version DOI](visualization/version-doi.svg)](https://doi.org/10.5281/zenodo.24628562) [![Partial Lean verification](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/lean.yml/badge.svg?branch=main)](https://github.com/DannyExperiments/pomdp-interior-discontinuity/actions/workflows/lean.yml)

Can the asymptotic value of a finite partially observed Markov decision process jump when the duration of each stage changes? **Yes.** In this eight-state example the value is **½** for durations up to and including ½, and **1** for larger durations up to 1. The initial law, rewards, observations and base transition kernel stay fixed. This answers Ivan Novikov’s question about continuity on the open interval. [Original question, Remark 7](https://arxiv.org/pdf/2603.16055v2#page=14)

[**Read the full proof**](PROOF.md) · [Paper (PDF)](paper/manuscript.pdf) · [LaTeX source](paper/manuscript.tex) · [Bibliography](paper/references.bib)

## Why a longer stage changes what the player can learn

A trial starts with an even chance of a good or bad hidden state. The player can test repeatedly and start fresh after a failure. Following a particular sequence of actions, a good trial passes one test cycle with probability $h$, the duration, and a bad trial passes with probability ½. A streak of $N$ successes multiplies the odds in favor of good by $(2h)^N$. At duration ¾, for instance, four successes give odds of 81 to 16. A policy that commits on that streak eventually reaches the rewarding state with probability 81/97.

![An illustrated guide to the test cycles and the duration threshold](visualization/trials.gif)

Above the threshold, longer streaks give arbitrarily high confidence before committing. At or below the threshold, the proof bounds the odds after **every** possible history, even for players using randomized actions and unlimited memory. [Download the offline explorer](https://raw.githubusercontent.com/DannyExperiments/pomdp-interior-discontinuity/v1.0.0/visualization/explorer.zip)

Fijalkow, Gimbert, Horn and Oualhadj gave a two-parameter probabilistic automaton with a threshold when one success probability overtakes the other. The counterexample implements its threshold using one fixed base kernel and proves the low-duration bound for all policies. [Prior-art comparison](audits/LITERATURE.md)

[Claims and evidence](CLAIMS_EVIDENCE_MATRIX.md) · [Mathematical audit](audits/MATHEMATICAL_AUDIT.md) · [Literature audit](audits/LITERATURE.md) · [Reproduce the checks](REPRODUCIBILITY.md) · [Citation](CITATION.cff)

Internally reviewed, not peer reviewed.

## Partial Lean verification

For every stage duration 0 < h ≤ ½ and every finite sequence of actions and nonabsorbing signals, Lean proves that the hidden-state masses stay in the cone from the paper. At any such history the mass entering the rewarding absorbing state on the next action is at most the mass entering the other absorbing state. Starting from equal mass x in each initial type, the observations W then R following Wait then Test give good and bad masses h²x and hx/2. For positive h and x, the good mass is larger exactly when h > ½. [Scope, source and replay](formalization/README.md)
