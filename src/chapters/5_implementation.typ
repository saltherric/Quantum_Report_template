= IMPLEMENTATION <ch_implementation>

== System Architecture

The implementation separates data preparation, the shared problem model, solver implementations, and result reporting. A single validator and cost evaluator are used to check every returned timetable.

#figure(
  image("../media/figures/solver-workflow.svg", width: 100%, alt: "Workflow from UniTime source data through a shared timetable model to four solvers and common validation."),
  caption: [Shared data and validation path for all four solvers.],
)

== Real Data Pipeline

The source is the UniTime `pu-fal07-cs` dataset: 630 classes, 72 rooms, 136 group constraints, and 2,003 students, paired with Purdue's committed solution. The data pipeline acquires and verifies its inputs, extracts structured tables, cleans them, selects feasible real instances, validates them, and exports the selected data and reports.

The pipeline handles reused identifiers carefully. Eighty student-conflict constraints share one source ID; grouping by that ID would combine unrelated constraints. The pipeline therefore keys constraints by their position in the source file. Missing instructors are not all assigned one shared identity, which would create false clashes. Instead, classes without a listed instructor use distinct synthetic instructor IDs.

The slot model uses a weekday and time point. Classes selected together have compatible meeting patterns, so two classes assigned the same slot represent a real overlap. Each class keeps its Purdue room; only time slots are encoded by the quantum register.

The main instance uses UniTime class IDs 940, 1037, 1038, 1039, 1052, 1053, 1055, and 1056, with Friday slots at 07:30, 08:30, 11:30, and 16:30. It has four valid schedules among 65,536. The small instance uses IDs 940, 1037, 1038, and 1053; the loose instance uses 940, 948, 1037, and 1053. Both four-class instances use the small instance's four selected Friday time points.

The pipeline validates schema, references, availability, qubit budget, Purdue's committed solution, and feasibility. A separate binding check disables one hard constraint at a time and recounts valid schedules. Four of the five rules affect the main instance. If lecturer conflicts are temporarily removed, eight schedules become valid; removing room conflicts raises that count to 160. Removing student-group conflicts or lecturer/course availability yields 10 or 864 valid schedules, respectively. Removing room availability leaves the count unchanged at four: the selected data contains no room-availability restriction that affects these classes. The rule remains implemented and tested, but the report does not add synthetic room restrictions to make it appear active.

== Constraints and Shared Cost Function

The five hard rules are lecturer conflicts, room conflicts, student-group conflicts, lecturer/course availability, and room availability. Each hard-rule violation adds penalty P. Real time preferences add smaller non-negative soft costs. Room preferences are constant per class because each room is fixed, so they cannot affect which schedule is best.

Preference strengths are grouped into three small integer levels, with stronger preferences receiving larger weights. For each class, the best available time slot is assigned no preference cost. A hard-rule penalty is chosen to exceed the largest possible total preference cost; on the main instance that penalty is five, so any valid schedule is cheaper than any schedule that breaks a hard rule. The independent validator and cost evaluator agree on every schedule in the tested datasets. The exact best main-instance schedule has cost three.

#figure(
  image("../media/figures/cost-terms.svg", width: 100%, alt: "Counts of main-instance cost terms for lecturer, room, student-group, availability and time-preference constraints."),
  caption: [Hard-rule and preference terms in the shared cost model.],
)

== Classical Solvers

Brute force enumerates every possible slot assignment, evaluates its cost, and records the optimum. The exact branch-and-bound solver assigns classes recursively, trying lower-cost slots first. At each node it adds the fixed cost to a lower bound for unassigned classes; branches whose bound cannot improve the incumbent are pruned. Since all terms are non-negative, this bound preserves exactness.

Classical searches are limited to 1,048,576 candidate schedules. Larger requests are rejected with HTTP 422 rather than allowed to run without bound.

== Rule-Based Threshold Oracle

The GAS oracle uses a data register for class slots and a cost register for the accumulated cost. For a threshold, the circuit adds each conditional cost term using phase rotations, subtracts the threshold, applies the inverse QFT, and flips the phase when the resulting signed value is negative. It then reverses the arithmetic so the cost register is returned to zero. The marked schedules are those whose cost is below the threshold.

The cost register is sized to prevent overflow. The main and small instances use eight cost qubits; the loose instance uses seven. The main oracle therefore uses 24 qubits in total, comprising 16 data and eight cost qubits. Its compiled circuit has 35,100 CX gates and depth 61,498 per oracle call. Unlike the earlier truth-table oracle, it is built directly from the cost rules: it does not first enumerate the schedules or need the number of valid answers.

Correctness tests compare the oracle's phase with the classical predicate and verify that the cost register is uncomputed. The small instances are tested over all 256 schedules at multiple thresholds; the main instance is checked over all 65,536 schedules at the hard-rule penalty. The tests also confirm that oracle construction and GAS do not invoke brute-force enumeration.

== Grover Adaptive Search

GAS starts with the hard-rule penalty as its threshold, so the first search asks for any valid schedule. It selects a randomized number of Grover iterations using the BBHT approach, measures one schedule, evaluates that schedule classically, and lowers the threshold when a better candidate is found. The search stops after the configured rounds without improvement. Its effort is the total number of oracle calls across rounds; circuit runs are reported separately.

== QAOA

QAOA uses the same cost terms on the 16 data qubits. Each layer applies a cost operation followed by an RX mixer; a classical COBYLA optimizer adjusts the angles. The experiments compare circuits with one, two, and three layers, using 512 shots per optimizer evaluation and 4,096 shots in the final run. QAOA may return invalid candidates, so every sample used in the comparison is checked by the shared evaluator.

== Noise Model and Mitigation

The noise experiments use a depolarizing error rate p on each CX gate, p/10 on single-qubit gates, and readout error 0.01 per measured bit. Noisy simulation is limited to the eight-data-qubit loose instance because trajectory simulation of the main 24-qubit GAS circuit is too expensive.

The noise-aware GAS cap limits the number of iterations so that the estimated preparation and gate errors remain within a budget of about one expected error. ZNE uses gate folding at noise scales of one, three, and five, then applies readout correction and linear or Richardson extrapolation. Every measured schedule is rechecked classically; mitigation estimates success rates and does not turn a single noisy measurement into a verified answer.

== Testing and Reproducibility

The automated test suite has 134 passing tests covering data preparation, cost evaluation, classical search, oracle behavior, GAS, QAOA, noise, mitigation, API validation, and comparison output. Experiments write Markdown and CSV results so figures can be regenerated from their run data. The measured values reported in Chapter VI are simulator results.
