= IMPLEMENTATION <ch_implementation>

This chapter presents the benchmark preparation, shared solver model, implementation, and measured results.

== Data and Problem Setup

The implementation separates data preparation, the shared timetable model, solver runs, and result reporting. One validator and cost evaluator check every candidate schedule.

#figure(
  image("../media/figures/solver-workflow.svg", width: 100%, alt: "Workflow from UniTime source data through a shared timetable model to four solvers and common validation."),
  caption: [Shared data and validation path for all four solvers.],
)

The source is UniTime's `pu-fal07-cs` dataset: 630 classes, 72 rooms, 136 group constraints, and 2,003 students, paired with Purdue's committed solution. The pipeline cleans and validates the records before selecting a main eight-class instance and two four-class instances for oracle checks and noise experiments. To avoid false conflicts, repeated student-constraint identifiers are distinguished by their source position, and classes without listed instructors receive distinct synthetic instructor IDs. Each class keeps its original room; the quantum registers encode time slots.

The shared model checks lecturer, room, and student-group conflicts, lecturer/course availability, and room availability. Hard-rule violations receive a penalty; real time preferences add smaller costs. Room preferences are constant because each class keeps its original room. On the main instance, the hard-rule penalty is five, greater than the maximum possible preference cost, and the exact optimum has cost three. The independent validator and cost evaluator agree on every tested schedule. Room availability is implemented but does not bind in the selected main instance, so no artificial restrictions are added.

== Solver Implementation

Brute force evaluates every slot assignment. Branch-and-bound assigns classes recursively, tries lower-cost slots first, and prunes a partial schedule only when its lower bound cannot improve the incumbent. Both methods are exact; classical searches are capped at 1,048,576 candidate schedules, with larger requests rejected using HTTP 422.

The GAS oracle uses data and cost registers. It adds conditional cost terms, subtracts a threshold, applies the inverse QFT, marks schedules below that threshold, and reverses the arithmetic to clear the cost register. Its rule-based construction does not enumerate schedules to build a table of answers. The main instance uses 16 data qubits and eight cost qubits; the compiled 24-qubit oracle has 35,100 CX gates and depth 61,498 per call.

GAS begins with the hard-rule penalty as its threshold, selects randomized Grover iteration counts, and lowers the threshold when a cheaper measured schedule is found. Every candidate is evaluated classically. QAOA uses the same cost terms on the 16 data qubits, with a cost operation and RX mixer per layer and COBYLA to select the angles. The experiments use one to three layers, 512 shots per optimizer evaluation, and 4,096 shots in the final run; each sampled schedule is checked by the shared evaluator.

== Experiments and Results

Four of the 65,536 main-instance schedules satisfy every hard rule, a random-valid rate of about 0.006%. The small and loose instances have valid rates of 14.1% and 21.1%, respectively. Both classical solvers find the exact minimum: brute force evaluates 65,536 main-instance schedules, while branch-and-bound proves the same optimum after 345 nodes. On each four-class instance, brute force evaluates 256 schedules; branch-and-bound visits 65 nodes on the small instance and 109 on the loose instance.

The rule-based oracle uses more CX gates than a truth-table oracle, which encodes a classically precomputed list of answers. It uses 9,184 gates versus 6,120 on the small instance, and 35,100 versus 3,368 on the main instance. The comparison makes the trade-off explicit: the rule-based oracle avoids enumerating the answer set in advance, but requires a larger circuit.

#figure(
  image("../media/chart_oracle_cx.png", width: 100%, alt: "Grouped bar chart comparing CX-gate counts for truth-table and rule-based oracles on the small and main instances."),
  caption: [Oracle CX-gate counts by implementation.],
)

GAS found the main-instance optimum in all three runs, using 29, 57, and 189 oracle calls (mean 91.7). Its first valid measurement in each run was optimal. On the loose instance it found the optimum in four of five runs.

#figure(
  image("../media/chart_gas_seeds.png", width: 100%, alt: "Bar chart of main-instance GAS oracle calls by seed: 189, 57, and 29, with an approximate 100-call estimate."),
  caption: [GAS oracle calls by seed.],
)

QAOA found the main-instance optimum in none of five one-layer runs, two of five two-layer runs, and three of five three-layer runs. About 0.04% of its main-instance samples were valid, above the 0.006% random baseline. On the loose instance, its valid rate increased from 40% at one layer to 48% at three layers, compared with a 21.1% random baseline; all five runs at each tested depth found the optimum. Three-layer QAOA uses 2,976 CX gates, compared with about 35,200 for one GAS iteration.

The noise experiments use depolarizing error p on CX gates, p/10 on single-qubit gates, and readout error 0.01 per measured bit. They are limited to the eight-data-qubit loose instance because noisy simulation of the main 24-qubit GAS circuit is too expensive. At CX error 10⁻⁴, the noise-aware cap allows at most one Grover iteration; at 10⁻³, it allows none. With one iteration, the ideal success rate of 0.981 falls to 0.521 at 10⁻⁴ and 0.203 at 10⁻³, near or below the 0.211 random baseline.

#figure(
  image("../media/chart_noise_vs_k.png", width: 100%, alt: "Line chart of valid-schedule share for zero to three Grover iterations under ideal conditions and two CX error rates, with a random-guess baseline."),
  caption: [Valid-schedule share by Grover iteration.],
)

At 10⁻⁴, Richardson extrapolation estimates a 0.752 success rate, compared with 0.581 from linear extrapolation; at 10⁻³, neither method restores the lost signal. Three-layer QAOA retains a 0.427 valid-sample rate against an ideal rate of 0.480; readout correction and extrapolation raise the estimate to 0.477. Values beyond the noise-aware Grover cap are diagnostic comparisons, not permitted settings.

#figure(
  image("../media/chart_mitigation.png", width: 100%, alt: "Bar chart comparing ideal, raw noisy, readout-corrected, linear-extrapolated, and Richardson-extrapolated valid-schedule rates for one Grover iteration at CX error 10 to the minus four."),
  caption: [Valid-schedule rates after noise mitigation.],
)

Effort units differ by method and should not be treated as equivalent. On the main instance, GAS reaches the optimum in all three runs with a mean of 91.7 oracle calls, but simulated runs take 12–72 minutes. Three-layer QAOA reaches the optimum in three of five runs, averaging 60.8 final circuit runs of 512 shots. At this scale, the exact classical methods remain more practical; the simulator experiments show trade-offs in oracle size, circuit depth, sampling, and noise.

#figure(
  image("../media/chart_effort_main.png", width: 100%, alt: "Log-scale horizontal bar chart comparing main-instance effort: 65,536 brute-force evaluations, 345 branch-and-bound nodes, 91.7 mean GAS oracle calls, and 60.8 mean three-layer QAOA circuit runs."),
  caption: [Solver effort on the main instance.],
)

== Verification and Reproducibility

Oracle tests compare its phase with the classical threshold predicate and confirm that the cost register is cleared. They cover all 256 schedules in both small instances at multiple thresholds and all 65,536 main-instance schedules at the hard-rule penalty. The tests also confirm that oracle construction and GAS do not invoke brute-force enumeration.

The automated suite has 134 passing tests covering data preparation, cost evaluation, classical search, oracle behavior, GAS, QAOA, noise, mitigation, API validation, and comparison output. Experiments save Markdown and CSV results so the figures can be regenerated from their run data. All reported quantum results and timings come from the stated simulator configurations.
