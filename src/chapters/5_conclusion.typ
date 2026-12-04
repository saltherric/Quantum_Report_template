= CONCLUSION <ch_conclusion>

At this scale, exact classical search remains the practical choice. The sections below summarize the results, completed work, limitations, and next steps.

== Summary

This project compared brute force, branch and bound, Grover Adaptive Search, and QAOA on real UniTime timetabling data under one shared cost function. A validated data pipeline selected a main instance with eight classes, four time slots, and four valid timetables. Branch and bound proved the optimum cost of 3 in 345 nodes, compared with 65,536 evaluations by brute force. An oracle built from rules was verified against the classical evaluator on every timetable in the main instance; GAS reached the optimum in all three main runs with a mean of about 92 oracle calls. QAOA with three layers reached the optimum in three of five runs on the main instance. The simulator noise study showed that one Grover iteration's success rate fell from 0.981 ideally to 0.521 at CX error 10⁻⁴ and to 0.203 at 10⁻³. ZNE recovered part of the signal at 10⁻⁴ but not at 10⁻³. QAOA was shallower and retained more of its valid sample rate on the tested loose instance. For these instances, exact classical search is the more practical option. The simulator experiments compare query counts, circuit resources, and noise; they do not demonstrate a quantum advantage.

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
    [Classical solvers: brute force and branch and bound.],
    [Completed],
    [Quantum solvers: GAS, QAOA, and oracle built from rules.],
    [Completed],
    [Noise mitigation and solver experiments.],
    [Completed],
    [Frontend/API integration and automated tests.],
    [Completed],
    [Live deployment to Render and Vercel.],
    [Completed],
  ),
  caption: [Completed Tasks],
)

== Experiences and Challenges

The initial selection from real data did not exercise enough of the hard constraints because many source classes lacked instructor and student group information. A more connected selection based on real relationships made four of the five rules binding. The data also reused one student constraint identifier for many distinct records; grouping on that identifier created false conflicts, which validation against Purdue's committed solution exposed. The pipeline now keeps those records separate. Simulation cost was another practical challenge. The main GAS circuit uses 24 qubits and takes about nine seconds per oracle call in simulation; complete runs took 12 to 72 minutes. A naive stopping rule stopped the search before it found a valid schedule in the main instance. The final procedure starts counting rounds without improvement only after the first valid timetable is found.

== Limitations

- The main problem has only eight classes and four slots; its results cannot be extrapolated to larger instances.
- Each class retains its benchmark room, so room preferences do not vary across schedules.
- Most classes in the source dataset have no real instructor.
- All quantum results are from Qiskit Aer with a simple depolarizing and readout noise model.
- The noise study for the main instance was not run because noisy trajectory simulation at 24 qubits is too expensive.
- GAS and QAOA results use three to ten runs per setting, so estimates have sampling uncertainty.
- ZNE improves averages, depends on its fit, and does not correct individual shots.

== Future Work

Future work could test additional simulator noise models and mitigation settings, reduce oracle qubits and gate counts, and explore QAOA initialized with classical solutions, additional layers, or mixers that preserve constraints. Larger instances could also be compared with classical heuristics such as simulated annealing. If the problem is decomposed into smaller quantum subproblems, that approach should be evaluated separately against strong classical baselines.
