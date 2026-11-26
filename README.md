# Documentation and final report

**Coordinator: Nicolas Soltys.** All five members provide their method descriptions,
results, decisions, and contribution records. This directory explains the project
and collects the material needed to make the final artifact understandable and reproducible.

## What is already here

| File | Purpose |
| --- | --- |
| [Project proposal](Project%20Proposal%20%2328%20%281%29.pdf) | The original agreed scope, roles, evaluation plan, and submission requirements. |
| [PROJECT_PLAN.md](PROJECT_PLAN.md) | Current assumptions, implemented starter features, and remaining project work. |
| [GIT_WORKFLOW.md](GIT_WORKFLOW.md) | The existing component-repository push shortcuts. |
| [../README.md](../README.md) | Team responsibilities, setup, commands, and project overview. |

## What Nicolas should do next

- [ ] Review the proposal against the implementation and keep `PROJECT_PLAN.md`
  accurate when the team agrees on a change.
- [ ] Ask each coordinator for a short explanation of their component, the checks
  they ran, their final settings, and limitations they observed.
- [ ] Work with [visualization](../visualization/README.md) to select readable final
  figures and write captions that explain the reporting condition and sample size.
- [ ] Assemble the report around the problem, simulation/data, neural network,
  classical baseline, evaluation, results, and limitations.
- [ ] Explain whether the tentative 10% MAE improvement goal was met using the
  final agreed experiments. Keep preliminary smoke-run results labeled as preliminary.
- [ ] Build the reproducibility appendix from saved settings, versions, seeds,
  split sizes, commands, and output-file locations.
- [ ] Collect each member's contributions and record decisions that changed the plan.
- [ ] Have all five members review the report and packaged artifact before submission.

## What everyone should hand in

Each teammate should supply a method summary, the relevant settings, evidence from
their checks, the result files used in the report, known limitations, and a brief
contribution record. Include the command and seed used to produce each result.

Hassan and Jaden provide the simulation/data assumptions. Alan provides training
choices and validation evidence. Kaining provides baseline assumptions. The whole
team reviews the comparison with the [evaluation guide](../evaluation/README.md).

Keep the sensitivity experiment precise: the runner thins the same held-out reports
from 70% to 50%, while both estimators retain their 70% calibration. Describe this
as sensitivity to a reporting-assumption mismatch. Explain the mean-field baseline,
the network's unbounded output, and difficulty identifying beta in low-case outbreaks.

## How to reproduce evidence

From the EpiLab workspace root after following the [setup instructions](../README.md):

```powershell
.\venv\Scripts\python.exe run_experiment.py --seeds 3346 3347 3348 --output-dir artifacts/repeated
```

The seeds above are an example; use the team's frozen settings for submission.
Collect `run_settings.json` and `summary.json`, plus each seed's `metrics.json`,
`predictions.csv`, dataset metadata, training history, and figures. Use a separate
output directory for each experiment you intend to preserve.

## Ready to hand off when

Every reported number and figure can be traced to a saved run and reproduced with
the supplied commands. The report includes unfavorable findings and limitations,
and all five teammates have checked their sections. Package the root setup files
with the seven component repositories so a teammate can run the whole pipeline.
The historical COVID-19 case study remains optional and outside the starter workflow.
