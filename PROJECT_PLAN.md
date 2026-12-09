# EpiLab implementation plan

This working plan maps the Group 28 proposal to the starter implementation.
The original PDF remains the proposal of record.

## Component ownership

| Component | Initial coordinator | Starter interface |
| --- | --- | --- |
| Neural network and integration | Alan Lu | `BetaEstimator.fit/predict/save/load` |
| SIR simulation | Jaden Bongco | `SIRConfig`, `simulate_sir`, `expected_reports` |
| Dataset preparation | Hassan Dakhil | `generate_dataset`, `save_dataset`, `load_dataset` |
| Visualization and documentation | Nicolas Soltys | `save_figures`, project documentation |
| Classical baseline | Kaining Zhang | `SIRFitter.fit_one/predict` |

These are coordination responsibilities; all members contribute across milestones.

## Implemented starter

- [x] Stochastic SIR with seeded random generation and partial reporting.
- [x] About 5,000 outbreaks, known beta labels, and 70/15/15 outbreak-level splits.
- [x] Three-layer 21/32/1 NumPy network trained with backpropagation and Adam.
- [x] Train-only normalization, validation selection, model save/load.
- [x] Classical SIR least-squares fitting on the same reported daily incidence.
- [x] Held-out MAE, RMSE, inference timing, and comparison with the 10% MAE goal.
- [x] Paired 50% reporting sensitivity and low-case error summaries.
- [x] Repeated-seed runner, saved settings/versions, predictions, metrics, and figures.
- [x] Invariant and integration tests.

## Assumptions to freeze before final experiments

The proposal fixes 21 days, a 32-neuron hidden layer, 70% reporting, and the split
fractions. Starter choices fill the remaining details: population 100,000, initial
infected 10, initial recovered 0, gamma 0.1 per day, and beta sampled uniformly from
0.08 to 0.45 per day. These numeric choices match the original dataset notes.

Infections follow `Binomial(S, 1 - exp(-beta * I / N))`; recoveries follow
`Binomial(I, 1 - exp(-gamma))`. Both use the state at the start of the day. Reported
cases follow `Binomial(new_infections, reporting_probability)`. Compartments update
simultaneously. The baseline substitutes expected flows into these same hazards;
this is a mean-field approximation, not the exact mean of stochastic outbreaks.

The neural network uses log1p counts, training-only standardization, a tanh hidden
layer, and an unconstrained linear beta output. Training uses minibatch Adam at
0.001, up to 300 epochs, batch size 64, and 30-epoch early-stopping patience.
Select settings using training/validation evidence and freeze them before final
held-out evaluation. Record any changes and their reasons.

The sensitivity experiment keeps both methods calibrated to 70% reporting, then
independently thins held-out reports with probability 0.5/0.7. This preserves the
same underlying outbreaks and beta labels while producing marginal 50% reporting.
It tests a reporting-assumption mismatch. Retraining at 50% or supplying the baseline
with the true 50% reporting rate would be a separate, explicitly labeled experiment.

Low-case outbreaks currently mean at most 20 total reports over 21 days; empty
subgroups have null MAE. Inference timings are warmed batch means and exclude
training, imports, loading, and file I/O. Timing varies with hardware and batch size.
Across-seed standard deviations use the population convention, with zero for one seed.

## Final integration status

- [x] Freeze numeric parameters, low-case threshold, and final random seeds.
- [x] Use validation results to choose training settings; freeze them for final evaluation.
- [x] Run full 5,000-outbreak experiments across the agreed repeated seeds.
- [x] Interpret errors by beta, reporting level, and outbreak size. Investigate out-of-range
  network estimates and cases in which the baseline performs better.
- [x] Report whether the 10% MAE improvement goal was met, including negative findings.
- [x] Prepare final report figures, limitations, and a reproducibility appendix using saved
  settings, versions, seeds, split sizes, and metrics.
- [x] Record available contribution evidence and team decisions.
- [x] Package root runner/setup/tests in the neural-network integration repository.
- [ ] All five members review the final report and artifact before submission.

An aggregated historical COVID-19 case study is optional. It lacks ground-truth
beta labels and requires separate assumptions; it is outside the starter pipeline.
The proposal excludes diagnosis, disease identification, policy recommendations,
and real-time forecasting.
