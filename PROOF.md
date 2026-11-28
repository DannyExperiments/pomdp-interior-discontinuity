# An interior discontinuity in the asymptotic value of a POMDP

**Theorem.** There is a finite partially observed Markov decision process (POMDP) with a fixed initial distribution, deterministic state signals, a fixed reward function, and a fixed base transition kernel $P$, for which replacing $P$ by $P_h=(1-h)I+hP$ gives

$$
V(h)=
\begin{cases}
1/2,&0<h\le 1/2,\\
1,&1/2<h\le 1.
\end{cases}
$$

Here $V(h)$ is the limit of the optimal normalized discounted value as the discount parameter tends to zero with $h$ fixed. In particular, the right limit at $h=1/2$ differs from the value there. This answers the continuity question in Novikov’s §5.2, Remark 7. [Original paper](https://arxiv.org/pdf/2603.16055v2#page=14)

## 1. The model

There are eight states and three actions. The player observes the current signal before choosing an action, and the next state follows the row of $P_h$ for the current state and action. On each transition this kernel executes the base row with probability $h$ and holds the state fixed with probability $1-h$. A singleton in the table denotes a point mass. Each pair in braces denotes the uniform distribution on its two members.

| State | Signal | Wait | Test | Commit |
|---|---|---|---|---|
| $W_0$ | W | $W_1$ | $F$ | $+$ |
| $W_1$ | W | $W_0$ | $R_G$ | $+$ |
| $W_B$ | W | $W_B$ | $\{R_B,F\}$ | $-$ |
| $R_G$ | R | $W_0$ | $W_0$ | $W_0$ |
| $R_B$ | R | $W_B$ | $W_B$ | $W_B$ |
| $F$ | F | $\{W_0,W_B\}$ | $\{W_0,W_B\}$ | $\{W_0,W_B\}$ |
| $+$ | + | $+$ | $+$ | $+$ |
| $-$ | − | $-$ | $-$ | $-$ |

Initially the state is equally likely to be $W_0$ or $W_B$. The current-stage reward is one in $+$ and zero in every other state for all actions. Policies may randomize and use the entire observed signal-action history. For discount parameter $0<\lambda\le1$, stage $i\ge1$ has weight $\lambda h(1-\lambda h)^{i-1}$. Write $V_\lambda(h)$ for the supremum of the expected weighted reward over these policies. Every state-action pair has the same support for all $0<h<1$, since its possible successors are exactly its current state and the support of its base row.

The probability of ever reaching $+$ bounds the expected discounted reward from above. To see this, write $T$ for the first stage in state $+$. When $T<\infty$, absorption there makes the total weighted reward $(1-\lambda h)^{T-1}$. When $T=\infty$ the total is zero. For any single fixed policy and fixed $h>0$, bounded convergence therefore identifies its limiting discounted reward with its probability of reaching $+$.

## 2. All policies at durations up to one half

Fix $0<h\le1/2$. Conditional on any positive-probability history ending in W, use $(x_0,x_1,b)$ for the masses of $W_0,W_1,W_B$. At a history ending in R, use $(r_G,r_B)$ for the two masses. They may be carried without normalization, since every inequality below is homogeneous. We claim that every history satisfies

$$
 x_0\ge x_1,\qquad x_0+x_1\le b
 \quad\text{at W},\qquad
 r_G\le r_B\quad\text{at R}.
$$

At the initial signal W the masses are $(1/2,0,1/2)$. For the induction step, condition on the next action of positive conditional probability. At a fixed observed history its distribution is common to all hidden states compatible with that history. The masses advance by the selected kernel; for each next signal keep only the states giving that signal. The following list verifies the claim on every branch.

- At W, Wait interchanges the first two masses in the base update and fixes $b$. Their sum is preserved and their difference is multiplied by $1-2h\ge0$.
- At W, Test followed by W multiplies every mass by $1-h$. Test followed by R gives $(h x_1,h b/2)$, which are ordered because $2x_1\le x_0+x_1\le b$. The only other signal is F, which identifies the single state $F$.
- At W, Commit followed by W again multiplies all masses by $1-h$. The masses entering the two absorbing states are $h(x_0+x_1)$ for $+$ and $hb$ for $-$.
- At R, each action either keeps the R masses in their current proportions or returns to W with masses $(h r_G,0,h r_B)$. These satisfy the W inequalities.
- At F, each action either gives another F signal or returns to W with equal masses on $W_0,W_B$ and zero on $W_1$. The two absorbing states persist under every action.

First entry into either absorbing state occurs only on a W/Commit transition. At every such history the mass first entering $+$ is at most the mass first entering $-$. Weight by the probability of the history and of the selected action, and sum over the disjoint first-entry events through stage $n$. Letting $n$ increase yields $\Pr(T<\infty)\le\Pr(\text{ever }-)$. The two absorption events are disjoint even when a policy can avoid absorption forever. This gives $\Pr(T<\infty)\le1/2$ and hence $V_\lambda(h)\le1/2$.

For the reverse bound, always choose Commit. Each W stage has exit probability $h$, so exit occurs almost surely. The initial type is balanced and the exit probability is the same for each type. Thus this policy reaches $+$ with probability $1/2$. The fixed-policy limit above proves $\lim_{\lambda\downarrow0}V_\lambda(h)=1/2$, including the threshold $h=1/2$.

## 3. A streak policy above one half

Now suppose $1/2<h\le1$. A trial begins at initialization or on a return from F to W. Its type is good in $W_0$ and bad in $W_B$. Each trial starts with equal type probabilities even after conditioning on the observed history at reset: once at $F$, each nonfreeze return assigns probability $1/2$ to each type, independently of how long that return took.

Fix a positive integer $N$. In a new trial the policy sets its success count to zero and repeats the following cycle.

1. At W, perform exactly one Wait stage. Then Test until the observed signal changes from W to R or F.
2. On R count one success and Wait until W returns. If the count has reached $N$, repeat Commit until absorption. Otherwise start another cycle.
3. On F discard the count and Wait until W returns, beginning a fresh trial.

At the beginning of each cycle the state conditional on type is $W_0$ or $W_B$. The single Wait moves a good state to $W_1$ with probability $h$. It always leaves a bad state at $W_B$. While testing, a further W signal is possible only on an identity update. These holds have probability $1-h$ in each current W state and preserve that state. At the first executed base Test, a good type succeeds precisely from $W_1$, whereas a bad type succeeds with probability $1/2$. Thus the success probability in a cycle is $h$ given good and $1/2$ given bad. On a success, each subsequent return from R sends the good type to $W_0$ and the bad type to $W_B$, restoring the two starting states for the next cycle.

The geometric waiting times for a nonfreeze have parameter $h>0$ and are finite almost surely. Each trial ends after at most $N$ cycles. By conditional multiplication, the probability of a successful trial of the good type is $a=h^N/2$ and of the bad type is $b=2^{-N}/2$. A successful trial commits and reaches its corresponding absorbing state almost surely. Every unsuccessful trial returns to F, from which the same balanced trial law restarts. The success probability $a+b$ is positive. Consequently the eventual probability of positive absorption is

$$
 \sum_{j=0}^\infty (1-a-b)^j a
 =\frac{a}{a+b}
 =\frac{(2h)^N}{1+(2h)^N}.
$$

For example, $h=3/4$ and $N=4$ give posterior odds of $81:16$ upon a streak and eventual positive absorption probability $81/97$. This policy uses only the observed signals, its mode and a counter through $N$.

With $h$ and $N$ fixed, the discounted reward tends to this policy's positive absorption probability. The optimum at each discount is at least the reward of this policy. Therefore $\liminf_{\lambda\downarrow0} V_\lambda(h)$ is at least the displayed probability **for every fixed $N$**. Since $2h>1$, taking $N\to\infty$ gives a lower bound of one. No discounted value exceeds one, which proves the upper branch. This order of limits allows the time needed to achieve a long streak to grow with $N$.

## Relation to earlier examples

Novikov’s Example 1 concerns the endpoint $h=1$. Chatterjee, Saona and Ziliotto studied discontinuity under more general perturbations of the joint transition and signal law. In Proposition 1 and Figure 1, Fijalkow, Gimbert, Horn and Oualhadj already obtain the threshold between two success probabilities, with geometric restarts. [Probabilistic-automata construction](https://arxiv.org/pdf/1709.03122#page=4) The result here supplies an interior jump along one fixed identity-mixture kernel with deterministic signals, together with the bound over all behavioral policies on the low-duration side. [Novikov, §5.2](https://arxiv.org/pdf/2603.16055v2#page=14) · [Chatterjee–Saona–Ziliotto](https://arxiv.org/abs/1904.13360) · [Literature review](audits/LITERATURE.md)
