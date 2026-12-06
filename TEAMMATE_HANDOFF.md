# Neural Network Report Handoff for Nicolas Soltys

**From:** Alan Lu's neural-network and integration work
**Status:** Ready for documentation review and team sign-off

Alan's component now has a validation-only tuning record, a frozen candidate configuration, confirmation evidence on new seeds, a detailed report, and reproducibility commands. Your next task in this folder is to integrate the verified material into the group report without mixing the initial baseline and later confirmation experiments.

## Results for the final draft

| Condition | Network MAE | SIR MAE | Network improvement |
| --- | ---: | ---: | ---: |
| 70% standard reporting | 0.01443 +/- 0.00006 | 0.01784 +/- 0.00005 | 19.1% |
| 50% reporting sensitivity | 0.01557 +/- 0.00018 | 0.02427 +/- 0.00024 | 35.9% |

These values are means and population standard deviations across confirmation seeds 4346, 4347, and 4348, with 750 held-out outbreaks per seed. The network exceeded the 10% improvement goal on all three seeds.

## What to include

- The 21-input, 32-tanh-hidden-unit, one-linear-output architecture.
- Training-only `log1p` feature scaling and target standardization.
- Adam with learning rate 0.002, batch size 32, 300 maximum epochs, and patience 30.
- Validation-only selection across nine candidates and three tuning seeds.
- The paired 70/15/15 split protocol and confirmation seeds fixed before test evaluation.
- The 50% reporting-mismatch interpretation without retraining.
- The low-case limitation and synthetic-data scope.
- The unbounded output design and the observation that no confirmation prediction left the simulated beta range.
- Exact commands, versions, settings, contribution records, and artifact locations in the reproducibility appendix.

## Source material

| Resource | Location |
| --- | --- |
| Alan's full report | `neural_network/BASELINE_REPORT.md` |
| Alan's work log | `neural_network/WORK_LOG.md` |
| Tuning evidence | `artifacts/alan_validation_tuning/results.json` |
| Frozen candidate configuration | `configs/alan_candidate.json` |
| Confirmation summary | `artifacts/alan_candidate_final/summary.json` |
| Effective settings and versions | `artifacts/alan_candidate_final/run_settings.json` |
| Figures | `artifacts/alan_candidate_final/seed_<seed>/figures/` |

The workspace root is not a Git repository, so the runner, configuration, shared tests, and artifacts require explicit packaging. Before submission, ask every member to verify the section describing their component and to record their actual contribution.
