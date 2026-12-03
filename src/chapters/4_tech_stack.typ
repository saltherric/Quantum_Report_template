= IMPLEMENTATION <ch_implementation>

== Planned Solver Work

The four methods have different roles in the comparison. Their current development status is shown below.

#figure(
  table(
    columns: (1.4fr, 2.6fr, 1.3fr),
    table.header([Method], [Role in the comparison], [Development status]),
    [Brute force], [Check every possible schedule and provide a reference answer], [Not started],
    [Branch-and-bound], [Avoid checking partial schedules that cannot improve the best one], [Not started],
    [Grover Adaptive Search], [Use a quantum search circuit to look for a better schedule], [Not started],
    [QAOA], [Use a tunable quantum circuit to produce candidate schedules], [Not started],
  ),
  caption: [Planned roles and current status of the four search methods.],
)

== Data and Scoring

The project will use eight selected class records from UniTime. The selected class identifiers and data-preparation steps will be recorded when the selection is complete. The same scoring rules will be used by every method, and the evaluator will check the hard rules and preferences for each schedule. The final preference details and scoring settings will be documented before the comparison is run.
