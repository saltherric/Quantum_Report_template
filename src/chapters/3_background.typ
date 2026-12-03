= DETAIL CONCEPT <ch_detail_concept>

#let tech-entry(path, alt, explanation) = block(breakable: false)[
  #figure(
    block(width: 100%)[
      #align(center)[
        #image(path, width: 3in, height: 0.9in, fit: "contain", alt: alt)
      ]
    ],
    kind: image,
    supplement: [Figure],
    caption: [#alt.],
    placement: none,
  )
  #explanation
]

== Tools and Technologies

The following subsections describe the planned technologies, their roles, and status. Versions are shown as planned values where specified. React frontend work is paused.

=== Programming Language

#tech-entry(
  "../media/technologies/python-logo.png",
  "Python logo",
  [Python is the planned language for preparing the timetable data and implementing the solver methods. Its planned version is 3.14.],
)

=== Quantum Framework

#tech-entry(
  "../media/technologies/qiskit-logo.png",
  "Qiskit logo",
  [Qiskit is planned for developing the quantum circuits, with Qiskit Aer planned for simulating them on a classical computer. Their planned versions are 2.6.2 and 0.18.4, respectively.],
)

=== Supporting Libraries

#tech-entry(
  "../media/technologies/numpy-logo.svg",
  "NumPy logo",
  [NumPy is planned for numerical arrays and calculations. Its version has not been specified.],
)

#tech-entry(
  "../media/technologies/matplotlib-logo.svg",
  "Matplotlib logo",
  [Matplotlib is planned for preparing charts from experiment results. Its version has not been specified.],
)

=== API and User Interface

#tech-entry(
  "../media/technologies/fastapi-logo.png",
  "FastAPI logo",
  [FastAPI is planned for the application's API. Its version has not been specified.],
)

#tech-entry(
  "../media/technologies/react-logo.svg",
  "React logo",
  [React is the planned user-interface framework, but frontend work is currently paused. Its version has not been specified.],
)

=== Testing and Development Tools

#tech-entry(
  "../media/technologies/pytest-logo.png",
  "pytest logo",
  [pytest is planned for automated testing. Its version has not been specified.],
)

#tech-entry(
  "../media/technologies/vscode-logo.png",
  "Visual Studio Code logo",
  [VS Code is the project's code editor.],
)

#tech-entry(
  "../media/technologies/github-mark.png",
  "GitHub logo",
  [GitHub provides a place to host the project's source code and track its history.],
)

=== Timetable Data Source

#tech-entry(
  "../media/technologies/unitime-logo.png",
  "UniTime logo",
  [UniTime is the planned source for the selected class records. The class identifiers and preparation steps will be recorded when data selection is complete.],
)

== The Timetabling Problem

The planned test instance is a small UniTime timetabling problem with eight classes and four available time slots. Each class must be assigned one slot, giving 65,536 possible schedules to check. The proposed quantum encoding uses 16 data qubits to represent the class assignments; the circuit design and final qubit count will be confirmed during implementation.

== Hard Rules and Preferences

Five hard rules are part of the planned model:

- classes taught by the same lecturer must not conflict;
- classes requiring the same room must not conflict;
- classes attended by the same student group must not conflict;
- lecturer and course availability must be respected;
- room availability must be respected.

The model will also include soft preferences from the timetable data. These preferences help distinguish between valid schedules. Their final values and weights will be recorded when the selected data is prepared.

== How the Methods Will Be Compared

All four methods will use the same class records and scoring rules. Brute force can provide a reference answer, and branch-and-bound will be checked against it. Schedules produced by the quantum methods will also be checked using the same evaluator. The comparison will then report schedule quality and the work required by each method.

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
      Insert the project workflow diagram here.
    ]
  ],
  kind: image,
  supplement: [Figure],
  caption: [Data preparation and four-method comparison workflow.],
)
