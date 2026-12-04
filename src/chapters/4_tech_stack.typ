== Tools and Technologies

This section summarizes the software, libraries, and dataset used in the project, with a brief explanation of each role.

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

=== Programming Language

#tech-entry(
  "../media/technologies/python-logo.png",
  "Python logo",
  [Python 3.14 runs the data pipeline, shared schedule evaluator, classical and quantum solvers, experiments, and API.],
)

=== Quantum Framework

#tech-entry(
  "../media/technologies/qiskit-logo.png",
  "Qiskit logo",
  [Qiskit 2.6.2 builds and compiles the circuits used by the quantum experiments. Qiskit Aer 0.18.4 runs them in ideal statevector mode and in a noisy trajectory simulation; all reported quantum timings are simulator timings.],
)

=== Supporting Libraries

#tech-entry(
  "../media/technologies/numpy-logo.svg",
  "NumPy logo",
  [NumPy is used to process measured state and bitstring data. In this project, it supports the correction of measurement errors and the analysis of extrapolation to zero noise.],
)

#tech-entry(
  "../media/technologies/matplotlib-logo.svg",
  "Matplotlib logo",
  [Matplotlib generates the figures from saved experiment results, linking the displayed rates and comparisons to the underlying run data.],
)

=== API and User Interface

#tech-entry(
  "../media/technologies/fastapi-logo.png",
  "FastAPI logo",
  [FastAPI exposes the project operations through API endpoints, with Pydantic validating submitted data and Uvicorn serving the application. The comparison in this report evaluates solver behavior directly; the API is part of the surrounding project, not the experimental baseline.],
)

#tech-entry(
  "../media/technologies/react-logo.svg",
  "React logo",
  [React, Vite, and TypeScript form the project's web dashboard stack. The dashboard is integrated with the backend API and provides controls for GAS, QAOA, and branch and bound. The experiments evaluate solver behavior directly, so dashboard interaction is outside the reported results.],
)

=== Testing and Development Tools

#tech-entry(
  "../media/technologies/pytest-logo.png",
  "pytest logo",
  [pytest runs automated checks for data validation, agreement between the shared cost function and solver outputs, oracle behavior, and experiment interfaces.],
)

#tech-entry(
  "../media/technologies/vscode-logo.svg",
  "Visual Studio Code logo",
  [Visual Studio Code is the team's development environment for the Python implementation and Typst report.],
)

#tech-entry(
  "../media/technologies/github-mark.png",
  "GitHub logo",
  [GitHub hosts the project repository and its version-controlled source code and experiment updates.],
)

=== Timetable Data Source

#tech-entry(
  "../media/technologies/unitime-logo.png",
  "UniTime logo",
  [The project uses the Purdue Computer Science Fall 2007 dataset for class, room, student group, availability, and time preference records.],
)
