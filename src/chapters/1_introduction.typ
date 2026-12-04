= INTRODUCTION <ch_introduction>

== Presentation of the Project <sec_project_overview>

This project compares two classical and two quantum methods for university course timetabling using real data from the UniTime Purdue Computer Science Fall 2007 benchmark. Every method receives the same selected classes, hard constraints, soft preferences, and cost function. The classical methods are exhaustive brute force and branch-and-bound; the quantum methods are Grover Adaptive Search (GAS) and QAOA. Quantum circuits are evaluated with Qiskit Aer simulation, not on quantum hardware.

The study builds on an earlier phase that used a truth-table oracle. That approach first enumerated schedules classically, then asked Grover search to rediscover answers already known. The current comparison replaces it with a rule-based cost oracle and measures each method using its appropriate effort unit.

== Problematic

Timetabling is difficult because the number of schedules grows exponentially. The eight-class test already has 65,536 possible assignments; larger instances quickly become impractical to enumerate. A schedule must satisfy lecturer, room, student-group, and availability rules, while also respecting preferences wherever possible.

Comparisons between classical and quantum methods can be misleading if the solvers use different data, optimize different objectives, or rely on a quantum oracle that already contains the classically computed answers. Noise is an additional concern: deep quantum circuits may lose useful information before measurement. This project addresses these issues by using one real dataset and cost function, an exact classical reference, a rule-based oracle, and a simulator noise study.

== Project Goal

The goal is to compare brute force, branch-and-bound, GAS, and QAOA on a shared real-data timetabling problem, measuring solution quality, effort, circuit resources, and sensitivity to noise.

== Project Objectives

The project objectives are:

- prepare and validate real UniTime instances, retaining real availability and preference data;
- express five hard constraints and soft time preferences in one cost function;
- implement brute force and an exact branch-and-bound search;
- construct and exhaustively verify a rule-based threshold oracle;
- implement GAS without requiring the number of good schedules in advance;
- implement QAOA with one to three layers on the same cost function;
- assess noise-aware iteration limits and zero-noise extrapolation on a smaller instance;
- report measured results with explicit effort units and simulator limitations.

== Project Scope

The main instance has eight classes, four slots, and 16 data qubits. The study also uses two four-class instances for oracle verification and noise experiments. All quantum circuits run in Qiskit Aer; no claim about execution on physical quantum hardware is made. The study focuses on transparent, reproducible solver comparisons rather than industrial-scale optimization or a performance comparison with UniTime's own solver. The React dashboard is outside the scope of the experiments.

== Project Progress

The team first prepared and validated the real benchmark data, then established the shared scoring model and exact classical reference. The rule-based oracle, GAS, QAOA, and noise experiments followed. The latest project report records these phases as complete; the implementation and measured evidence are described in Chapters V and VI.

== Organisation of the Report

Chapter II reviews timetabling and quantum optimization research. Chapter III introduces the search, circuit, probability, and noise concepts needed to interpret the experiments. Chapter IV summarizes the technologies. Chapter V describes data preparation, the shared cost function, all four solvers, and the simulator setup. Chapter VI presents the measured results and their limitations. Chapter VII concludes with completed work, challenges, and future directions.
