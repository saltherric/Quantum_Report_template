#set heading(outlined: false)
= ABSTRACT

University course timetabling assigns classes to time slots while avoiding lecturer, room, student-group, and availability conflicts. This project compares brute force, branch-and-bound, Grover Adaptive Search (GAS), and the Quantum Approximate Optimization Algorithm (QAOA) on a real UniTime benchmark using one shared cost function. A data pipeline selected an eight-class, four-slot instance with four valid timetables among 65,536 possibilities. The exact optimum has cost 3: branch-and-bound proves it after 345 search nodes, while brute force evaluates all 65,536 schedules. A rule-based quantum oracle, verified against the classical cost function, lets GAS find the optimum in all three main-instance runs using a mean of 91.7 oracle calls. Three-layer QAOA finds the optimum in three of five runs with substantially shallower circuits. Noise experiments show that Grover circuits lose their signal at a two-qubit error rate of 10⁻³, while shallow QAOA retains more of its ideal success rate. At this small scale, classical search is faster in practice; the simulator results do not demonstrate a quantum advantage.

*Keywords:* university timetabling, UniTime, branch-and-bound, Grover Adaptive Search, QAOA, quantum simulation, noise mitigation.

= LIST OF ABBREVIATIONS
#v(-0.75em)
#block(above: 0pt, below: 0pt)[
  #set par(first-line-indent: (amount: 0pt, all: true))
  #grid(
    columns: (0.7in, 1fr),
    column-gutter: 0.4in,
    row-gutter: 0.75em,
    [*B&B:*], [branch-and-bound.],
    [*BBHT:*], [Boyer-Brassard-Høyer-Tapp search with an unknown number of solutions.],
    [*COBYLA:*], [Constrained Optimization BY Linear Approximation.],
    [*CX:*], [controlled-NOT, the two-qubit gate counted in the circuit comparisons.],
    [*GAS:*], [Grover Adaptive Search.],
    [*NISQ:*], [Noisy Intermediate-Scale Quantum.],
    [*QAOA:*], [Quantum Approximate Optimization Algorithm.],
    [*QFT:*], [Quantum Fourier Transform.],
    [*ZNE:*], [Zero-Noise Extrapolation.],
  )
]

#set heading(outlined: false)
= TABLE OF CONTENTS
#outline(
  title: none,
  indent: level => if level == 0 { 0in } else if level <= 2 { 0.125in } else {
    0.25in
  },
  depth: 3,
)

#set heading(outlined: true)
= LIST OF FIGURES
#outline(target: figure.where(kind: image), title: none)
