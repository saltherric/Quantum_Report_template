= INTRODUCTION <ch_introduction>

== Presentation of the Project <sec_project_overview>

This project compares classical and quantum methods for preparing a university timetable. The task is to assign eight selected classes to four time slots while respecting lecturer, room, student-group, and availability rules. The comparison includes brute force, branch-and-bound, Grover Adaptive Search, and QAOA. Each method will use the same class data and scoring rules. The quantum methods will be tested in a simulator, so the results will describe these simulations and will not demonstrate performance on quantum hardware.

== Problem

A timetable must satisfy required rules while also considering preferences. A schedule that breaks a required rule is not valid, while a schedule that misses a preference may still be usable but less suitable. The methods search in different ways, so to compare them fairly they must solve the same timetabling problem and have their schedules checked by the same scoring method.

== Project Goal and Objectives

The goal is to compare four search methods on one small timetabling problem and report their results accurately.

The planned objectives are:

- prepare and document the selected UniTime class records;
- define the hard rules and preferences used to score each schedule;
- implement brute force and branch-and-bound as classical methods;
- implement Grover Adaptive Search and QAOA in simulation;
- compare the methods after checking their outputs.

== Scope and Current Status

The test instance contains eight classes and four time slots, giving 65,536 possible schedules. This small size allows brute force to check every schedule and provide a reference answer. Data preparation, solver implementation, and the comparison experiment are not yet complete. This report describes the project design; measured solver results are not yet available. The selected class identifiers and final preference settings will be recorded when the data preparation is complete.
