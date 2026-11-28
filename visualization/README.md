# Reading the success-run surface

The horizontal coordinates are stage duration and the number of consecutive successes required to commit. The height is the probability of eventually reaching the positive absorbing state under that policy. The red line at duration ½ has constant height ½. The teal curve is the selected run length. To the right the odds grow by a factor of 2h per success. To the left this same policy can do worse than committing immediately.

The [animation](trials.gif) plays directly on GitHub. For adjustable duration, run length and view angle, [download the explorer](explorer.zip), unzip it, and open the enclosed HTML. The example button selects duration ¾ and four successes. Its exact height is 81/97. The analytic bound over all policies appears in the [full proof](../PROOF.md).
