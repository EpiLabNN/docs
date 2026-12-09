# Individual contributions and sign-off

This record separates verified activity from assigned coordination roles. Git history,
component handoffs, and saved artifacts support the entries below. Every member must
confirm or correct their own statement before submission.

## Alan Lu — neural network and integration

- Validated the 21–32–1 NumPy network, preprocessing, backpropagation, early stopping,
  model serialization, and integration interfaces.
- Added validation-only candidate tuning and tests that keep confirmation-test rows out
  of selection.
- Froze settings and seeds, ran the preliminary, tuning, and confirmation experiments,
  analyzed subgroup results, and recorded limitations.
- Packaged the runner, requirements, configurations, shared tests, trained models,
  predictions, metrics, and integration branches.

Evidence: `neural_network/WORK_LOG.md`, `BASELINE_REPORT.md`, tuning and confirmation
artifacts, and the `alan/neural-network-validation` branch.

## Jaden Bongco — simulation

- Reviewed stochastic SIR equations, simultaneous daily updates, and reporting logic.
- Ran 1,600 seeded invariant checks plus zero-infected and project integration checks.
- Produced reproducible example trajectories and the simulation figure.
- Investigated the low-case count discrepancy and documented the NumPy-version cause.

Evidence: `simulator/check_simulator.py`, `SIMULATOR_REVIEW.md`,
`simulation_section.md`, and `jaden/simulator-review` history.

## Hassan Dakhil — dataset

- Added the dataset quality checker and validated all six tuning/confirmation datasets.
- Verified shapes, splits, IDs, beta coverage, metadata, round trips, low-case counts,
  and exact regeneration.
- Added line-ending-independent CSV fingerprints and documented version sensitivity.
- Wrote the data summary and report section.

Evidence: `data/check_dataset.py`, `DATASET_SUMMARY.md`, `data_section.md`, and Git
history on `data/main`.

## Nicolas Soltys — visualization and documentation

- Added a script that regenerates all final figures from saved predictions and histories.
- Selected figures and wrote captions tying every visual to seed, condition, and metric.
- Assembled the initial report PDF, decision record, and reproducibility material.

Evidence: `visualization/make_final_figures.py`, `docs/FINAL_REPORT.pdf`, and Git
history on the visualization and docs repositories.

## Kaining Zhang — classical baseline

The proposal assigns Kaining coordination of the classical SIR least-squares baseline.
The integrated team verified the current fitter’s expected-curve recovery, endpoint
behavior, paired evaluation, reporting assumptions, and error patterns. No authored
baseline commit or personal write-up from Kaining is present in the packaged repositories,
so this file does not attribute unverified implementation or analysis work.

Before submission, Kaining should add two or three factual bullets describing the work
actually completed—for example, a code review, independent checks, result interpretation,
or report edits—and cite the corresponding file, commit, or review note.

## Sign-off

| Member | Confirmed or corrected entry | Date |
| --- | --- | --- |
| Alan Lu | [ ] | |
| Jaden Bongco | [ ] | |
| Hassan Dakhil | [ ] | |
| Nicolas Soltys | [ ] | |
| Kaining Zhang | [ ] | |

## Professionalism and academic integrity

- Reported values are traceable to committed JSON/CSV artifacts and reproducible scripts.
- Preliminary and confirmation evidence are clearly separated.
- Negative findings and limitations are included.
- External research is cited in the final report.
- The project makes no claim of clinical validity or real-world diagnostic use.
- Each member is responsible for following course requirements for disclosure and use of
  software or AI-assisted tools.
