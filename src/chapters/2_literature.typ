= LITERATURE REVIEW <ch_literature>

This chapter gives a short introduction to the ideas behind the planned methods. The cited papers explain the algorithms in general; they do not contain results from this timetabling project.

== Classical Search

Brute force checks every possible schedule and keeps the one with the best score. It is straightforward to understand, but the number of schedules grows quickly as more classes or time slots are added.

Branch-and-bound also explores possible schedules, but can stop exploring a partial schedule when it cannot lead to a better answer than one already found. Its benefit depends on the rules and on how well the implementation can identify branches that are not worth checking.

== Grover Search and Grover Adaptive Search

Grover search is a quantum method for finding marked answers in a search problem. It increases the chance of measuring an answer marked by the search rule. The original paper describes the general search method @grover1996.

Grover Adaptive Search uses this idea for optimization. It repeatedly searches for an answer better than the best one found so far. The project plans to use it to look for schedules with a lower score @gilliam2021. Its success must still be measured using the actual project data and simulator.

== Quantum Approximate Optimization Algorithm

QAOA is a quantum method designed for optimization problems @farhi2014. It prepares candidate answers using a quantum circuit and uses a classical computer to adjust the circuit settings. The process is repeated and the measured candidates are checked against the project's scoring rules. QAOA is intended to find a good answer, but it does not automatically guarantee the best answer. Its result has to be compared with the exact result from brute force on this small problem.
