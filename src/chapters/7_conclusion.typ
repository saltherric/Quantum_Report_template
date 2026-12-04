= CONCLUSION <ch_conclusion>

== Summary

This project compared brute force, branch-and-bound, Grover Adaptive Search, and QAOA on real UniTime timetabling data under one shared cost function. A validated data pipeline selected a main instance with eight classes, four time slots, and four valid timetables. Branch-and-bound proved the optimum cost of 3 in 345 nodes, compared with 65,536 brute-force evaluations. A rule-based oracle was verified against the classical evaluator on every main-instance timetable; GAS reached the optimum in all three main runs with a mean of about 92 oracle calls. Three-layer QAOA reached the optimum in three of five main-instance runs.

The simulator noise study showed that one Grover iteration's success rate fell from 0.981 ideally to 0.521 at CX error 10⁻⁴ and to 0.203 at 10⁻³. ZNE recovered part of the signal at 10⁻⁴ but did not recover it at 10⁻³. QAOA was shallower and retained more of its valid-sample rate on the tested loose instance. The practical conclusion is bounded: classical search is superior at this problem size, while quantum results illustrate query complexity, circuit costs, approximation, and noise rather than a demonstrated quantum advantage.

== Completed Tasks

The work produced a validated real-data pipeline, a shared cost evaluator, and two exact classical solvers. The quantum work replaced the truth-table oracle with a rule-based construction, tested its behavior against the classical evaluator, and implemented GAS and QAOA. The team also measured noise effects, applied readout correction and zero-noise extrapolation, and assembled a four-method comparison. The automated test suite has 134 passing tests across the pipeline, solvers, oracle, noise tools, and API.

== Experiences and Challenges

The initial real-data cut did not exercise enough of the hard constraints because many source classes lacked instructor and student-group information. A more connected selection based on real relationships made four of the five rules binding. The data also reused one student-constraint identifier for many distinct records; grouping on that identifier created false conflicts, which validation against Purdue's committed solution exposed. The pipeline now keeps those records separate.

Simulation cost was another practical challenge. The main GAS circuit uses 24 qubits and takes about nine seconds per oracle call in simulation; complete runs took 12–72 minutes. A naive stopping rule also stopped the search before it found a valid main-instance schedule. The final procedure starts its no-improvement stopping count only after the first valid timetable is found.

== Limitations

- The main problem has only eight classes and four slots; its results cannot be extrapolated to larger instances.
- Room availability is implemented but cannot bind on the selected data; room preference is constant per class.
- Most classes in the source dataset have no real instructor.
- All quantum results are from Qiskit Aer with a simple depolarizing and readout noise model.
- The main-instance noise study was not run because noisy trajectory simulation at 24 qubits is too expensive.
- GAS and QAOA results use three to ten runs per setting, so estimates have sampling uncertainty.
- ZNE improves averages, depends on its fit, and does not correct individual shots.

== Future Work

Future work could run circuits on physical quantum hardware or with hardware-calibrated noise; reduce oracle qubits and gate counts; explore warm-started QAOA, additional layers, or constraint-preserving mixers; and compare against classical heuristics such as simulated annealing on larger instances. Any larger-scale quantum decomposition should be evaluated as a separate method and compared with strong classical baselines.
