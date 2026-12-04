= APPENDICES

== Appendix A: Selected Instances

The source is the Purdue Computer Science Fall 2007 UniTime dataset. The main instance uses classes 940, 1037, 1038, 1039, 1052, 1053, 1055, and 1056 with Friday slots at 07:30, 08:30, 11:30, and 16:30. The small instance uses classes 940, 1037, 1038, and 1053 with Friday slots at 07:30, 09:30, 11:30, and 14:30. The loose instance uses classes 940, 948, 1037, and 1053 at the same four times as the small instance. The main, small, and loose instances contain four, 36, and 54 valid timetables, respectively.

== Appendix B: Reported Experiment Settings

- Classical search: exact brute force and branch-and-bound; requests above 1,048,576 schedules are rejected.
- GAS: rule-based cost-threshold oracle, randomized Grover iteration counts, one measured schedule per circuit run.
- QAOA: one, two, and three circuit layers; COBYLA parameter optimization; 512 shots per optimization evaluation and 4,096 shots in the final run.
- Noise model: CX depolarizing rates of 10⁻⁵, 10⁻⁴, and 10⁻³; single-qubit error set to one tenth of the CX rate; readout error of 0.01 per measured bit.
- ZNE: gate folding at noise scales of one, three, and five, with linear and Richardson extrapolation.
- Automated tests: 134 passing tests.
