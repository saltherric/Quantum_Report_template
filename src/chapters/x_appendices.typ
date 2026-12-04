= APPENDICES

This appendix contains simulator logs and dashboard captures supporting the results in Chapter IV.

== Run Logs

The GAS screenshots show consecutive parts of the same three-seed run.

#figure(
  stack(
    dir: ttb,
    spacing: 0.08in,
    image("../media/Screenshot 2026-12-03 154542.png", width: 100%, alt: "Main-instance GAS console output showing seed 0 and the beginning of seed 1."),
    image("../media/Screenshot 2026-12-03 154625.png", width: 100%, alt: "Continuation of the main-instance GAS console output, completing seed 1 and showing seed 2."),
  ),
  caption: [Main-instance GAS run across three seeds.],
)

#figure(
  image("../media/Screenshot 2026-12-03 182459.png", width: 100%, alt: "Noise-study console output for the loose instance across CX error rates and mitigation settings."),
  caption: [Loose-instance noise study.],
)

== Dashboard Captures

These captures show solver output and validation details.

#figure(
  image("../media/appendix-dashboard-01-brute-force.png", width: 100%, alt: "Brute Force dashboard showing its run summary, timetable, validation status, and schedule details."),
  caption: [Brute-force dashboard result.],
)

#pagebreak()

#figure(
  image("../media/appendix-dashboard-02-branch-bound.png", width: 100%, alt: "Branch and Bound dashboard showing search nodes, optimality status, timetable, validation, and schedule details."),
  caption: [Branch-and-bound dashboard result.],
)

#pagebreak()

#figure(
  image("../media/appendix-dashboard-03-gas-rounds.png", width: 100%, alt: "GAS dashboard with round-by-round thresholds, iteration counts, measured costs, improvements, and oracle calls."),
  caption: [GAS round history.],
)

#figure(
  image("../media/appendix-dashboard-04-gas-timetable.png", width: 100%, alt: "GAS dashboard showing the selected timetable and constraint validation."),
  caption: [GAS timetable and validation.],
)

#pagebreak()

#figure(
  image("../media/appendix-dashboard-05-qaoa-run.png", width: 100%, alt: "QAOA dashboard showing run metrics, a selected timetable, validation, and schedule details."),
  caption: [QAOA run summary.],
)

#pagebreak()

#figure(
  image("../media/appendix-dashboard-06-gas-run.png", width: 100%, alt: "GAS dashboard showing round history, the selected timetable, validation, and schedule details."),
  caption: [GAS run summary.],
)

#pagebreak()

#figure(
  image("../media/appendix-dashboard-07-qaoa-latest.png", width: 100%, alt: "QAOA dashboard showing execution metrics, valid rate, selected timetable, validation, and schedule details."),
  caption: [QAOA valid rate and schedule.],
)
