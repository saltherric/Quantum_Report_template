= BACKGROUND AND CONCEPTS <ch_background>

== Timetabling as a Search Problem

The solver assigns each class one of four available time slots. A schedule is valid only when it meets all five hard rules: no lecturer, room, or student group is double-booked; each class and lecturer are available at the selected time; and the assigned room is available. Real time preferences distinguish otherwise valid schedules. Room preferences do not change the ranking in this experiment because each class keeps its original room.

Even a small timetable can have many possible assignments. The eight-class instance contains 65,536 schedules, but only four are valid. This gap between a large candidate set and a small set of acceptable answers motivates using both exact search and methods that bias the search toward promising candidates.

== Classical Search

Brute force visits every possible timetable, scores it, and keeps the cheapest one. Its advantage is clarity: the result is exact and provides a reference against which the other methods can be checked.

Branch-and-bound builds a timetable one class at a time. At each step, the solver estimates the cheapest result that any completion of the partial schedule could achieve. If that estimate is already no better than the best complete timetable found so far, the branch is discarded. Trying low-cost slots first helps find a strong candidate early, which makes later pruning more effective.

== Qubits, Circuits, and Oracles

A qubit can be measured as zero or one, but before measurement it can carry amplitudes for both outcomes. Hadamard gates prepare a uniform spread over possible bit patterns. That alone does not find a good schedule: a measurement still produces a random candidate. Quantum search relies on interference to increase the chance of seeing states marked by an oracle.

Two qubits encode one class's slot. The main instance therefore uses sixteen data qubits. Its rule-based oracle also needs a cost register. The oracle marks schedules below a chosen cost threshold, then uncomputes its temporary cost information so the circuit can be reused in a Grover iteration.

== Grover Search and Adaptive Optimization

Grover search alternates two operations: the oracle changes the phase of marked schedules, and the diffuser increases their amplitudes relative to the rest. Repeating this process makes marked answers more likely to appear when measured. The probability rises and then falls again, so using too many iterations can undo some of the improvement.

The best fixed iteration count depends on how many schedules are marked. The BBHT method avoids needing that count in advance by choosing the number of iterations at random from a gradually widening range @boyer1998. Grover Adaptive Search applies this idea to optimization: it begins with a threshold that asks for any valid timetable, then lowers the threshold whenever measurement produces a cheaper schedule @durrhoyer1996 @gilliam2021. A classical cost check verifies each measured candidate.

== Quantum Approximate Optimization Algorithm

QAOA alternates a circuit that encodes the timetable cost with a mixing operation that changes the candidate distribution @farhi2014. A classical optimizer adjusts the circuit angles using sampled costs. More layers make the circuit deeper and give the optimizer more parameters to tune. QAOA can favor low-cost schedules, but it does not guarantee that a run will return a valid schedule or prove that its best sample is optimal.

== Noise and Mitigation

The simulator applies depolarizing error to gates and a small readout error to measured bits. Circuit depth matters: a schedule passes through many imperfect operations in a deep circuit, so the final samples can lose the structure the algorithm tried to create.

Readout mitigation corrects measured frequencies using calibration data. Zero-noise extrapolation runs folded versions of a circuit at several noise levels, then estimates what the measured quantity would be at zero noise. Post-selection checks every measured timetable against the hard rules. These steps can improve averages or reject invalid schedules; none can repair an individual measurement.

== Measures Used in the Results

The random-valid baseline is the fraction of all possible schedules that satisfy the hard rules. A solver's valid-sample rate is the share of its measurements that are valid; its optimal-sample rate is the share that attain the exact minimum cost. The approximation ratio summarizes how close the average sampled cost is to the best possible cost, with one representing the optimum.

Effort is reported in the unit natural to each method: complete cost evaluations for brute force, visited nodes for branch-and-bound, oracle calls for GAS, and circuit runs and shots for QAOA. These units are not interchangeable. Simulator execution times are stated only as simulator timings and are not estimates of quantum-hardware runtime.
