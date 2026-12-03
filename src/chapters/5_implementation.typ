== Project Workflow

The planned workflow begins by preparing the class records and checking the rules and preferences. The team will run the classical methods, then use their results to check the quantum methods. Each schedule will be checked with the same evaluator, and the best schedules and search effort will be compared.

#figure(
  block(
    width: 100%,
    height: 1.05in,
    fill: luma(97%),
    stroke: 0.8pt + luma(150),
    inset: 12pt,
  )[
    #align(center)[
      *FIGURE PLACEHOLDER* \
      Insert a screenshot of the implemented workflow or solver output here.
    ]
  ],
  kind: image,
  supplement: [Figure],
  caption: [Example of the implemented workflow or solver output.],
)

== Quantum Simulation

Grover Adaptive Search and QAOA will be tested using a quantum simulator. A simulator runs on a classical computer, so its execution time is not the same as running a circuit on quantum hardware.

#figure(
  block(
    width: 100%,
    height: 1.05in,
    fill: luma(97%),
    stroke: 0.8pt + luma(150),
    inset: 12pt,
  )[
    #align(center)[
      *FIGURE PLACEHOLDER* \
      Insert an exported circuit diagram after implementation.
    ]
  ],
  kind: image,
  supplement: [Figure],
  caption: [Circuit diagram for a completed quantum method.],
)

== Results and Evidence

The four solver implementations and comparison experiment are not complete, so measured schedules, scores, run times, and success rates are not yet available. No method is identified as the best until its results have been measured and checked with the shared evaluator.

#figure(
  block(
    width: 100%,
    height: 1.05in,
    fill: luma(97%),
    stroke: 0.8pt + luma(150),
    inset: 12pt,
  )[
    #align(center)[
      *FIGURE PLACEHOLDER* \
      Insert a chart based on the completed experiment data.
    ]
  ],
  kind: image,
  supplement: [Figure],
  caption: [Measured comparison of the four methods.],
)

== Limitations

The study uses only eight classes, and the quantum methods are tested in simulation rather than on quantum hardware. Results will apply to this small instance and should not be treated as proof of performance on larger timetabling problems or quantum devices.
