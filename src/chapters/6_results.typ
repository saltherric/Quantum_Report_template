= RESULTS AND DISCUSSION <ch_results>

== Valid-Schedule Baselines

Only four of the 65,536 main-instance schedules satisfy every hard rule. A uniformly chosen schedule therefore has about a 0.006% chance of being valid. The small instance has a 14.1% valid rate, and the loose instance has a 21.1% valid rate. Results from the smaller instances are useful for checking circuits and noise behavior, but they are not as restrictive as the main timetable.

== Classical Search

Both classical solvers return the exact minimum. Brute force checks all 65,536 main-instance schedules. Branch-and-bound proves the same optimum after visiting 345 nodes, pruning partial timetables that cannot improve the best schedule found so far. The logarithmic scale in the chart below makes both counts visible on one plot.

#figure(
  image("../media/figures/classical-search.svg", width: 100%, alt: "Logarithmic bar chart comparing 65,536 brute-force schedule evaluations with 345 branch-and-bound nodes."),
  caption: [Search effort on the eight-class main instance.],
)

On the small instance, brute force evaluates 256 schedules and branch-and-bound visits 65 nodes. On the loose instance, the corresponding counts are 256 evaluations and 109 nodes. Both smaller instances have an optimum cost of four.

== Oracle Resources

The project replaced its original truth-table oracle with one assembled from the constraint rules. The truth-table circuit can be smaller because it encodes a known list of answers, but producing that list requires classical enumeration first. The chart below compares the compiled CX counts for both constructions.

#figure(
  image("../media/figures/oracle-resources.svg", width: 100%, alt: "Horizontal bar chart comparing compiled CX-gate counts for truth-table and rule-based oracles on the small and main instances."),
  caption: [Compiled CX-gate counts by oracle and instance.],
)

The rule-based main oracle also needs a cost register, bringing its total to 24 qubits. Its compiled depth is 61,498. These resources are a substantial cost of making the oracle honest: its logic comes from the timetable rules rather than from answers computed beforehand.

== Grover Adaptive Search

GAS reached the optimum in all three main-instance runs. The measured oracle-call totals were 29, 57, and 189, with a mean of 91.7. The variation is expected because GAS randomizes how many Grover iterations it tries in each round. The mean is close to the approximate 100-call estimate for searching this instance.

#figure(
  image("../media/figures/gas-run-calls.svg", width: 100%, alt: "Bar chart of the three main-instance GAS runs, which used 29, 57, and 189 oracle calls, with an approximate 100-call estimate marked."),
  caption: [Oracle calls in three main-instance GAS runs.],
)

The first valid schedule measured in each main run was already optimal. On the loose instance, GAS found the optimum in four of five runs; one run stopped at a higher cost. This is the expected distinction from the exact classical methods: GAS can find a good schedule efficiently in oracle calls, but an individual run does not prove that no better schedule exists.

== Quantum Approximate Optimization

QAOA circuits are much shallower than one GAS iteration on the main instance. The three-layer QAOA circuit uses 2,976 CX gates, compared with about 35,200 for one GAS iteration. QAOA found the main-instance optimum in none of the five one-layer runs, two of five two-layer runs, and three of five three-layer runs. However, only about 0.04% of its main-instance samples were valid, despite a 0.006% random baseline.

#figure(
  image("../media/figures/qaoa-valid-rates.svg", width: 100%, alt: "Two-panel horizontal bar chart comparing QAOA valid-sample rates at one, two, and three layers against random baselines for the main and loose instances."),
  caption: [Valid-sample rates for QAOA and random baselines.],
)

On the loose instance, the valid rate rose from 40% with one layer to 48% with three layers, compared with a 21.1% random baseline. All five runs at each tested depth found the optimum on that instance. These results show that QAOA can bias samples toward valid schedules, but do not make it an exact solver. Every sampled timetable still needs classical checking.

== Noise and Error Mitigation

The noise-aware cap allows at most one Grover iteration on the loose instance at a CX error rate of 10⁻⁴ and none at 10⁻³. The measured circuit results in the chart below show why: with one iteration, the ideal success rate of 0.981 falls to 0.521 under 10⁻⁴ noise. Readout correction raises it slightly, and zero-noise extrapolation raises the estimate further. At 10⁻³, the raw rate is 0.203, below the 0.211 random baseline.

#figure(
  image("../media/figures/grover-noise.svg", width: 100%, alt: "Horizontal bar chart of Grover success probabilities, showing ideal, raw noisy and mitigated values against the random-valid baseline."),
  caption: [Grover success under noise and error mitigation.],
)

At 10⁻⁴, Richardson extrapolation estimates a 0.752 success rate, higher than the linear estimate of 0.581; the two fits differ because extrapolation is sensitive to measurement noise. At 10⁻³, the mitigation methods do not restore the lost signal. In ten-run GAS experiments, the cap reduced average oracle calls at 10⁻⁴. At 10⁻³ it reduced the search to random sampling with classical validation, which still worked on the loose instance because more than one fifth of its schedules are valid. The same fallback would rarely find a valid main-instance schedule.

The noise comparison is limited to the small loose instance. The main rule-based GAS circuit is too expensive for the reported noisy trajectory simulations. On the loose instance, three-layer QAOA retained a 0.427 valid rate against an ideal rate of 0.480; readout correction and extrapolation raised the estimate to 0.477. This suggests that the shallower QAOA circuit tolerates the tested noise better, but it does not establish performance on physical hardware.

== Comparison of the Four Methods

On the main instance, brute force finds the exact optimum after 65,536 cost evaluations, while branch-and-bound proves it after 345 nodes and about one millisecond. GAS reaches the optimum in all three runs, averaging 91.7 oracle calls, but each oracle call is a large circuit and each simulated run takes 12 to 72 minutes. Three-layer QAOA finds the optimum in three of five runs; its final sampling effort averages 60.8 circuit runs of 512 shots.

These effort units describe different kinds of work and should not be treated as equal. Simulator time also does not predict quantum-hardware time. At this scale, the exact classical methods are plainly more practical. The quantum experiments instead show the trade-off between Grover's lower oracle-call count, the cost of a rule-based oracle, QAOA's shallower approximate circuits, and the effect of noise.
