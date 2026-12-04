= LITERATURE REVIEW <ch_literature>

== University Timetabling

Timetabling has long been studied as a combinatorial optimization problem. Even, Itai, and Shamir established the computational complexity of timetable and multicommodity-flow problems @even1976. Surveys by Schaerf and by Burke and Petrovic describe exact approaches such as constraint programming and branch-and-bound, as well as heuristic methods including local search and tabu search @schaerf1999 @burke2002.

UniTime provides an open-source university timetabling system and real benchmark datasets. Its Purdue data includes courses, rooms, student conflicts, instructor information, and time and room preferences @unitime @muller2009. This project uses that benchmark rather than generating synthetic class relationships.

== Classical Exact Search

Land and Doig introduced branch-and-bound for discrete programming @land1960. It explores partial assignments and prunes a branch when a valid lower bound proves that no completion can improve the incumbent solution. Its worst-case complexity remains exponential, but effective bounds can substantially reduce practical search. In this project, brute force provides a simple exact reference, while branch-and-bound measures the value of pruning on the same cost function.

== Grover Search and Unknown Solution Counts

Grover's algorithm amplifies the probability of measuring a marked state using an oracle and a diffusion operation @grover1996. The query complexity is quadratic in the search-space size, and this bound is optimal for unstructured search @bennett1997 @zalka1999. The original method performs best when the number of marked states is known; Boyer, Brassard, Høyer, and Tapp show how randomized iteration counts can find a solution even when that number is unknown @boyer1998.

Dürr and Høyer extend Grover search to minimum finding by repeatedly searching for a value below the best value found so far @durrhoyer1996. GAS applies this adaptive threshold idea to constrained optimization @gilliam2021. These methods motivate the project's quantum search solver, which classically verifies each measured candidate but does not enumerate all schedules to build its oracle.

== Quantum Cost Encoding

Gilliam, Woerner, and Gonciulea describe a cost-register construction for Grover Adaptive Search on constrained polynomial binary optimization problems @gilliam2021. Cost terms are added in the phase domain, transformed with an inverse QFT, compared with a threshold, and uncomputed. Draper's work provides the underlying quantum addition method @draper2000. This construction is relevant because the project's oracle is derived from constraint and preference terms rather than a precomputed list of good schedules.

== Quantum Approximate Optimization Algorithm

Farhi, Goldstone, and Gutmann introduced QAOA as alternating cost and mixer operations whose parameters are optimized classically @farhi2014. QAOA can produce approximate solutions, but low-depth circuits do not guarantee an optimum. Hadfield et al. develop constrained mixers for combinatorial problems, while Zhou et al. study parameter choices and performance for near-term implementations @hadfield2019 @zhou2020. Lucas surveys penalty-based Ising formulations for hard optimization problems @lucas2014. Here QAOA uses the same cost terms as the other solvers, enabling a direct comparison without claiming that the standard mixer preserves feasibility.

== Noise and Error Mitigation

Preskill describes the noisy intermediate-scale quantum (NISQ) setting, where imperfect gates limit useful circuit depth @preskill2018. Zero-noise extrapolation (ZNE) estimates noise-free expectation values from circuits run at amplified noise levels @temme2017 @kandala2019. Gate folding is one digital method for amplifying noise while preserving the ideal circuit operation @giurgica2020. Readout errors can be mitigated separately using calibration and matrix inversion @bravyi2021. These ideas inform the project's depolarizing-noise study, readout correction, ZNE, post-selection, and noise-aware GAS iteration cap.

== Research Gap and Relevance

Quantum scheduling studies have used different formulations and baselines, making direct comparisons difficult. This work narrows that gap by using real UniTime data, applying the same cost function to all four solvers, verifying the quantum oracle against the classical evaluator, and reporting simulator noise results. The instance is intentionally small enough for exact classical checking, so the results evaluate methods and resource trade-offs rather than claim quantum advantage.
