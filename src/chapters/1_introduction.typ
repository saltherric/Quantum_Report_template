= INTRODUCTION <ch_introduction>

This chapter introduces the project, defines the problem and objectives, and sets out the study's scope and organization.

== Presentation of the Project <sec_project_overview>

This project compares two classical and two quantum methods for university course timetabling using real data from the UniTime Purdue Computer Science Fall 2007 benchmark. Every method receives the same selected classes, hard constraints, soft preferences, and cost function. The classical methods are exhaustive brute force and branch and bound; the quantum methods are Grover Adaptive Search (GAS) and QAOA. All quantum circuits are evaluated with Qiskit Aer simulation. An earlier project phase used an oracle based on a truth table: it enumerated schedules classically, then asked Grover search to find answers that were already known. The current comparison uses a cost oracle built from rules and measures each method using its appropriate effort unit.

== Problem Statement

Timetabling is difficult because the number of schedules grows exponentially. The eight class test already has 65,536 possible assignments; larger instances quickly become impractical to enumerate. A schedule must satisfy lecturer, room, student group, and availability rules, while also respecting preferences wherever possible. Comparisons between classical and quantum methods can be misleading when solvers use different data, optimize different objectives, or use an oracle containing classically computed answers. Noise is another concern because deep circuits may lose useful information before measurement. This project studies these issues with one real dataset and cost function, an exact classical reference, an oracle built from rules, and simulator noise experiments.

== Project Goal

The goal is to compare brute force, branch and bound, GAS, and QAOA on one timetabling problem drawn from real data. The comparison measures solution quality, effort, circuit resources, and sensitivity to noise.

== Project Objectives

The project objectives are:

- prepare and validate real UniTime instances, retaining real availability and preference data;
- express five hard constraints and soft time preferences in one cost function;
- implement brute force and an exact branch and bound search;
- construct and exhaustively verify a threshold oracle built from rules;
- implement GAS without requiring the number of good schedules in advance;
- implement QAOA with one to three layers on the same cost function;
- choose iteration limits that account for noise and test extrapolation to zero noise on a smaller instance;
- report measured results with explicit effort units and simulator limitations.

== Project Scope

The main instance has eight classes, four slots, and 16 data qubits. Two smaller instances with four classes each are used for oracle checks and noise experiments. All quantum circuits run in Qiskit Aer, so the results apply only to the tested simulator, configurations, and instances. The study compares the solvers on these instances; it does not test industrial scale problems or compare against UniTime's own solver. The React dashboard is not part of the experiments.

== Project Progress

The team prepared and validated the benchmark data, established the shared scoring model and exact classical reference, and completed the oracle, GAS, QAOA, and noise experiments. Chapter IV presents the methods and measured results.

== Organization of the Report

Chapter II reviews timetabling and quantum optimization research. Chapter III presents the technologies and concepts used in the project. Chapter IV describes implementation and measured simulator results. Chapter V concludes with completed work, challenges, limitations, and future directions.
