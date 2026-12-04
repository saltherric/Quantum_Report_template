= CONCLUSION <ch_conclusion>

The results show that exact classical search remains more practical at this scale. This chapter summarizes the work, its limitations, and possible next steps.

== Summary

This project compared brute force, branch-and-bound, Grover Adaptive Search, and QAOA on real UniTime timetabling data under one shared cost function. A validated data pipeline selected a main instance with eight classes, four time slots, and four valid timetables. Branch-and-bound proved the optimum cost of 3 in 345 nodes, compared with 65,536 brute-force evaluations. A rule-based oracle was verified against the classical evaluator on every main-instance timetable; GAS reached the optimum in all three main runs with a mean of about 92 oracle calls. Three-layer QAOA reached the optimum in three of five main-instance runs. The simulator noise study showed that one Grover iteration's success rate fell from 0.981 ideally to 0.521 at CX error 10⁻⁴ and to 0.203 at 10⁻³. ZNE recovered part of the signal at 10⁻⁴ but did not recover it at 10⁻³. QAOA was shallower and retained more of its valid-sample rate on the tested loose instance. The practical conclusion is bounded: classical search is superior at this problem size, while quantum results illustrate query complexity, circuit costs, approximation, and noise rather than a demonstrated quantum advantage.

#pagebreak()

== Completed Tasks

Table 1 summarizes the main project features and their completion status.

#figure(
  table(
    columns: (4fr, 1.4fr),
    table.header([Feature], [Status]),
    [UniTime data pipeline and selected datasets.],
    [Completed],
    [Shared timetable cost evaluator and validation.],
    [Completed],
    [Classical solvers: brute force and branch-and-bound.],
    [Completed],
    [Quantum solvers: GAS, QAOA, and rule-based oracle.],
    [Completed],
    [Noise mitigation and solver experiments.],
    [Completed],
    [Frontend/API integration and automated tests (134 passing).],
    [Completed],
    [Live deployment to Render and Vercel.],
    [Completed],
  ),
  caption: [Completed Tasks],
)

== Experiences and Challenges

The initial real-data cut did not exercise enough of the hard constraints because many source classes lacked instructor and student-group information. A more connected selection based on real relationships made four of the five rules binding. The data also reused one student-constraint identifier for many distinct records; grouping on that identifier created false conflicts, which validation against Purdue's committed solution exposed. The pipeline now keeps those records separate. Simulation cost was another practical challenge. The main GAS circuit uses 24 qubits and takes about nine seconds per oracle call in simulation; complete runs took 12–72 minutes. A naive stopping rule also stopped the search before it found a valid main-instance schedule. The final procedure starts its no-improvement stopping count only after the first valid timetable is found.

== Limitations

- The main problem has only eight classes and four slots; its results cannot be extrapolated to larger instances.
- Room availability is implemented but cannot bind on the selected data; room preference is constant per class.
- Most classes in the source dataset have no real instructor.
- All quantum results are from Qiskit Aer with a simple depolarizing and readout noise model.
- The main-instance noise study was not run because noisy trajectory simulation at 24 qubits is too expensive.
- GAS and QAOA results use three to ten runs per setting, so estimates have sampling uncertainty.
- ZNE improves averages, depends on its fit, and does not correct individual shots.

== Future Work

Future work could test additional simulator noise models and mitigation settings; reduce oracle qubits and gate counts; explore warm-started QAOA, additional layers, or constraint-preserving mixers; and compare against classical heuristics such as simulated annealing on somewhat larger instances. Any larger-scale quantum decomposition should be evaluated as a separate method and compared with strong classical baselines.
