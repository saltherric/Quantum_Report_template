= LITERATURE REVIEW <ch_literature>

This review covers the research most relevant to the project: course timetabling, quantum search, QAOA, and noise mitigation.

== Timetabling and Classical Search

Course timetabling combines many interacting constraints, and prior work reviews a range of exact and heuristic approaches @chen2021. This project uses the Purdue Computer Science Fall 2007 benchmark published by UniTime rather than synthetic data @unitime. Brute force gives an exact reference on the selected small instance; branch-and-bound prunes partial schedules only when their lower bound cannot improve the best complete schedule found.

== Quantum Search and Optimization

Grover search uses phase marking and interference to increase the chance of measuring a target; its query scaling motivates studying quantum search when valid schedules are rare @grover1996. When the number of marked states is unknown, randomized iteration counts avoid requiring that value in advance @boyer1998. Grover Adaptive Search extends threshold search to optimization: it lowers the cost threshold as better candidates are measured @gilliam2021. In this project, the oracle is built from constraint and preference rules, and each measured schedule is checked with the shared classical evaluator.

QAOA alternates cost and mixing operations, with a classical optimizer selecting their parameters @farhi2014. It is an approximate method, so the resulting samples still need validity checks against the timetable rules.

== Noise and Project Scope

Gate errors limit the useful depth of near-term quantum circuits @preskill2018. This study tests zero-noise extrapolation with gate folding @giurgica2020 and measurement-error correction using calibration data @bravyi2021. These techniques can improve estimated rates, but they do not verify an individual noisy sample.

The cited work describes the component methods; this project compares them on one real-data instance with a shared cost function and exact classical reference. The small simulated experiments assess implementation and resource trade-offs; they do not establish an advantage on larger problems.
