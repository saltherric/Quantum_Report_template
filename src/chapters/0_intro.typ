#set heading(outlined: false)
= ABSTRACT

University course timetabling assigns classes to time slots while avoiding lecturer, room, student group, and availability conflicts. This project compares brute force, branch and bound, Grover Adaptive Search (GAS), and the Quantum Approximate Optimization Algorithm (QAOA) on a real UniTime benchmark using one shared cost function. A data pipeline selected an instance with eight classes and four time slots. Of 65,536 possible timetables, four are valid. Branch and bound proves the minimum cost of 3 after visiting 345 search nodes, while brute force evaluates all 65,536 schedules. A quantum oracle built from cost rules was checked against the classical evaluator. GAS found the optimum in all three runs on the main instance, averaging 91.7 oracle calls. QAOA with three layers found the optimum in three of five runs and used shallower circuits. At an error rate of 10⁻³ for gates acting on two qubits, Grover circuits lost their signal while shallow QAOA retained more of its ideal success rate. At this scale, classical search was faster; the simulator results do not show a quantum advantage.

*Keywords:* university timetabling, UniTime, branch and bound, Grover Adaptive Search, QAOA, quantum simulation, noise mitigation.

= LIST OF ABBREVIATIONS
#v(-0.75em)
#block(above: 0pt, below: 0pt)[
  #set par(first-line-indent: (amount: 0pt, all: true))
  #grid(
    columns: (0.7in, 1fr),
    column-gutter: 0.4in,
    row-gutter: 0.75em,
    [*B&B:*], [branch and bound.],
    [*BBHT:*], [Boyer, Brassard, Høyer and Tapp search when the solution count is unknown.],
    [*COBYLA:*], [Constrained Optimization BY Linear Approximation.],
    [*CX:*], [controlled NOT gate, the gate acting on two qubits in the circuit comparisons.],
    [*GAS:*], [Grover Adaptive Search.],
    [*QAOA:*], [Quantum Approximate Optimization Algorithm.],
    [*QFT:*], [Quantum Fourier Transform.],
    [*ZNE:*], [Zero Noise Extrapolation.],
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
