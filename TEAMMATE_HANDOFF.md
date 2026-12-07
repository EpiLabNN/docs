# SIR Simulator Report Handoff for Nicolas Soltys

**From:** Jaden Bongco's SIR simulation work
**Status:** Simulation methods, checks and examples are ready for the report. Confirmation-run review is still open.

The simulation section explains how each outbreak becomes 21 daily reports and gives the checks and limitations behind that description. The following totals come from three chosen examples at 70% reporting.

## Results for the final draft

| β per day | Example seed | Total new infections | Total reported cases |
| --- | ---: | ---: | ---: |
| 0.09 | 545 | 1 | 0 |
| 0.25 | 42 | 375 | 269 |
| 0.42 | 42 | 6,267 | 4,413 |

## What to include

- Each outbreak starts with 99,990 susceptible, 10 infected and 0 recovered. The population is fixed at 100,000 and γ is 0.1 per day. New infections and recoveries both use start-of-day counts and update together.
- Each new infection is independently reported with probability 0.70. The 21 daily reports form the input and the known β is the target.
- The component passed 1,600 seeded checks, plus a check with zero initially infected. The separate 5,000-outbreak run at seed 3346 contained 554 outbreaks with at most 20 reports, including one all-zero observation.
- Attribute confirmation results for seeds 4346, 4347 and 4348 to Alan’s report. His log records 12 passing shared tests. Jaden’s component checks and example trajectories have their own seeds and purpose.
- Include the assumptions of uniform mixing, constant rates and same-day reporting, and explain why few reports make β difficult to estimate.
- Jaden’s contribution can be recorded as “I verified the simulator’s daily updates and reporting, generated reproducible example outbreaks, and documented the assumptions and limitations.”

## Source material

| Resource | Location |
| --- | --- |
| Simulation methods, caption and reproduction commands | `simulator/simulation_section.md` |
| Component review and open confirmation checks | `simulator/SIMULATOR_REVIEW.md` |
| Example data and figure | `simulator/sample_trajectories.csv`, `simulator/sample_trajectories.png` |
| Component check script | `simulator/check_simulator.py` |
| Alan's confirmation report and log | `neural_network/BASELINE_REPORT.md`, `neural_network/WORK_LOG.md` |

Please add the methods, limitations and contribution entry to the draft. Update the confirmation status after the team checks the root files from Alan's saved run.
