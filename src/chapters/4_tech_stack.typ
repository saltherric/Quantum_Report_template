= TECHNOLOGIES <ch_technologies>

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

== Technologies and Their Roles

The following tools appear in the implemented workflow. Each figure identifies a tool used by the team, and the text below explains its role in this study. Version numbers are included where available.

== Programming Language

#tech-entry(
  "../media/technologies/python-logo.png",
  "Python logo",
  [Python 3.14 is the main implementation language. The data pipeline prepares the UniTime records, while the shared model evaluates schedules for both classical and quantum methods. The same environment also runs the experiments and API, which keeps the reported outputs tied to the solver implementation rather than a separate calculation.],
)

== Quantum Framework

#tech-entry(
  "../media/technologies/qiskit-logo.png",
  "Qiskit logo",
  [Qiskit 2.6.2 builds and compiles the circuits used by the quantum experiments. Qiskit Aer 0.18.4 runs them in ideal statevector mode and in a noisy trajectory simulation; every quantum timing in the results is therefore a simulator timing, not a hardware benchmark.],
)

== Supporting Libraries

#tech-entry(
  "../media/technologies/numpy-logo.svg",
  "NumPy logo",
  [NumPy is used for numerical post-processing of measured state and bitstring data. In this project that includes calculations needed by measurement-error correction and the zero-noise extrapolation analysis.],
)

#tech-entry(
  "../media/technologies/matplotlib-logo.svg",
  "Matplotlib logo",
  [Matplotlib is the plotting library used to turn the saved experiment outputs into figures. Plots should be regenerated from the corresponding run data so that a displayed rate or comparison can be traced back to the experiment.],
)

== API and User Interface

#tech-entry(
  "../media/technologies/fastapi-logo.png",
  "FastAPI logo",
  [FastAPI exposes the project operations through API endpoints, with Pydantic validating submitted data and Uvicorn serving the application. The comparison in this report evaluates solver behavior directly; the API is part of the surrounding project, not the experimental baseline.],
)

#tech-entry(
  "../media/technologies/react-logo.svg",
  "React logo",
  [React, Vite, and TypeScript form the project's web dashboard stack. Frontend work is paused, and the dashboard is not needed to run or interpret the solver experiments described here. Its status is stated explicitly so it is not mistaken for a completed part of the comparison.],
)

== Testing and Development Tools

#tech-entry(
  "../media/technologies/pytest-logo.png",
  "pytest logo",
  [pytest runs the project's automated checks. The tests cover data validation, agreement between the shared cost function and solver outputs, oracle behavior, and experiment interfaces; 134 tests pass.],
)

#tech-entry(
  "../media/technologies/vscode-logo.svg",
  "Visual Studio Code logo",
  [Visual Studio Code is the team's editor for working with the Python implementation and Typst report. The Typst build can be run from the project environment to regenerate the PDF after report changes.],
)

#tech-entry(
  "../media/technologies/github-mark.png",
  "GitHub logo",
  [GitHub hosts the project repository and development history. Feature branches and reviewed changes keep experiment and implementation updates traceable.],
)

== Timetable Data Source

#tech-entry(
  "../media/technologies/unitime-logo.png",
  "UniTime logo",
  [The Purdue Computer Science Fall 2007 dataset provides the classes, rooms, student-group relationships, availability, and time preferences used here. The selected records remain real benchmark data; missing instructor values are handled without assigning unrelated classes a shared artificial instructor.],
)
