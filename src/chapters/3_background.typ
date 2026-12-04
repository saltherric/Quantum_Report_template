= DETAIL CONCEPT <ch_background>

This chapter describes the timetable model, solver approaches, and measures used to compare results.

#include "4_tech_stack.typ"

== Timetabling as a Search Problem

The solver assigns each class one of four time slots. A schedule is valid only if it avoids lecturer, classroom, and student group conflicts, respects lecturer availability, and assigns one slot to each course. These are the five hard rules checked in the experiments. Time preferences distinguish otherwise valid schedules; room preferences are constant because each class keeps its source room. The main instance has 65,536 possible assignments, but only four satisfy every hard rule. The comparison includes exhaustive search and methods that prioritize promising schedules.

== Classical Search

Brute force scores every possible timetable and returns the assignment with the lowest cost, giving an exact baseline for the other methods. Branch and bound builds a timetable one class at a time. At each step, it estimates the lowest cost any completion of the partial schedule could achieve. If that estimate cannot improve the best complete timetable found so far, the branch is discarded. Trying slots with lower costs first can find a strong candidate early and make later pruning more effective.

== Qubits, Circuits, and Oracles

A qubit can be measured as zero or one, but before measurement it can carry amplitudes for both outcomes. Hadamard gates prepare a uniform spread over possible bit patterns. That alone does not find a good schedule: a measurement still produces a random candidate. Quantum search relies on interference to increase the chance of seeing states marked by an oracle. Two qubits encode one class's slot, so the main instance uses sixteen data qubits. Its oracle, built from the timetable rules, also needs a cost register. The oracle marks schedules below a chosen cost threshold, then uncomputes its temporary cost information so the circuit can be reused in a Grover iteration.

== Grover Search and Adaptive Optimization

Grover search alternates two operations: the oracle changes the phase of marked schedules, and the diffuser increases their amplitudes relative to the rest. Repeating this process makes marked answers more likely to appear when measured. The probability rises and then falls again, so using too many iterations can undo some of the improvement. The best fixed iteration count depends on how many schedules are marked. The BBHT method avoids needing that count in advance by choosing the number of iterations at random from a gradually widening range @boyer1998. Grover Adaptive Search uses a cost threshold for optimization, lowering it when a cheaper candidate is measured @gilliam2021. A classical cost check verifies each measured candidate.

== Quantum Approximate Optimization Algorithm

QAOA alternates a circuit that encodes the timetable cost with a mixing operation that changes the candidate distribution @farhi2014. A classical optimizer adjusts the circuit angles using sampled costs. More layers make the circuit deeper and give the optimizer more parameters to tune. QAOA can favor schedules with lower costs, but it does not guarantee that a run will return a valid schedule or prove that its best sample is optimal.

== Noise and Mitigation

The simulator applies depolarizing error to gates and a small readout error to measured bits. Circuit depth matters: a schedule passes through many imperfect operations in a deep circuit, so the final samples can lose the structure the algorithm tried to create. Readout mitigation corrects measured frequencies using calibration data. Extrapolation to zero noise uses folded versions of a circuit at several noise levels to estimate the result at zero noise. Postselection checks every measured timetable against the hard rules. These steps can improve averages or reject invalid schedules; none can repair an individual measurement.

== Measures Used in the Results

The random valid baseline is the fraction of all possible schedules that satisfy the hard rules. A solver's valid sample rate is the share of its measurements that are valid; its optimal sample rate is the share that attain the exact minimum cost. The approximation ratio summarizes how close the average sampled cost is to the best possible cost, with one representing the optimum. Effort is reported in the unit natural to each method: complete cost evaluations for brute force, visited nodes for branch and bound, oracle calls for GAS, and circuit runs and shots for QAOA. These units are not interchangeable. Execution times are specific to the simulator configuration used in each experiment.
