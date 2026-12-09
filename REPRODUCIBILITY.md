# EpiLab reproducibility record

This record reproduces the frozen confirmation experiment used in the final report.
Run commands from the EpiLab workspace root with the component repositories checked
out as sibling directories.

## Environment

The saved final run records:

| Package | Version |
| --- | --- |
| Python | 3.14.7 |
| NumPy | 2.5.4 |
| SciPy | 1.18.1 |
| Matplotlib | 3.11.2 |

NumPy version matters: identical code and seeds produced 554 low-case seed-3346
outbreaks under NumPy 2.3.5 and 557 under NumPy 2.5.5. Use the committed CSV
files and normalized SHA-256 fingerprints when exact reproduction is required.

## Setup and verification

```powershell
py -m venv venv
.\venv\Scripts\python.exe -m pip install -r neural_network/requirements.txt
.\venv\Scripts\python.exe -m unittest discover -s neural_network/tests -v
$env:PYTHONUTF8 = "1"
.\venv\Scripts\python.exe -m simulator.check_simulator --project
```

Expected verification results:

- 12 shared scientific and integration tests pass;
- 1,600 seeded simulator checks plus the zero-infected check pass;
- the 5,000-outbreak simulator project check passes;
- confirmation datasets 4346, 4347, and 4348 match fresh regeneration under the
  recorded environment.

## Validation selection

The candidate ranking is preserved at
`neural_network/artifacts/alan_validation_tuning/results.json`. It ranks nine
learning-rate/batch-size settings across seeds 3346, 3347, and 3348 using training
and validation rows only. The selected configuration is learning rate 0.002,
batch size 32, 300 maximum epochs, and patience 30.

To rerun the selection and produce a separate output directory:

```powershell
.\venv\Scripts\python.exe -m neural_network.tune `
  --config neural_network/configs/default.json `
  --seeds 3346 3347 3348 `
  --output artifacts/validation_tuning_reproduction
```

Do not replace the frozen selection record unless the team intentionally begins a
new experiment and declares new confirmation seeds before viewing their test data.

## Confirmation run

```powershell
.\venv\Scripts\python.exe -m neural_network.run_experiment `
  --config neural_network/configs/alan_candidate.json `
  --output-dir neural_network/artifacts/alan_candidate_final
```

The frozen configuration uses 5,000 outbreaks per seed and confirmation seeds
4346, 4347, and 4348. Each seed has 3,500 training, 750 validation, and 750 test
outbreaks. Expected aggregate MAE values are:

| Reporting condition | Neural network | SIR baseline | Network improvement |
| --- | ---: | ---: | ---: |
| 70% standard | 0.01443 | 0.01784 | 19.1% |
| 50% reporting mismatch | 0.01557 | 0.02427 | 35.9% |

## Evidence layout

`neural_network/artifacts/alan_candidate_final/` contains:

- `run_settings.json`: effective settings, versions, and evaluation protocol;
- `summary.json`: aggregate and per-seed metrics;
- `seed_<seed>/dataset.csv` and metadata;
- `model.npz` and `history.json`;
- `predictions.csv` and `metrics.json`;
- standard and reduced-reporting figures.

Normalized confirmation-dataset SHA-256 fingerprints from NumPy 2.5.5 are:

| Seed | SHA-256 |
| ---: | --- |
| 4346 | `e059514f3da138346253af9fe373993a7f688e404e962676c8fe51a73db3e494` |
| 4347 | `e7695f6a4bea1da0a847bf2d0018de10d9cdeac85bfa6303da114d130d29d702` |
| 4348 | `d17b5fa88187d30245a622d363cac19b349dc8cad59025bd6fd71faef9e31bb2` |

The normalization converts CRLF to LF before hashing so Git line-ending changes do
not invalidate an otherwise identical CSV.

## Figures and report

```powershell
.\venv\Scripts\python.exe -m visualization.make_final_figures `
  --run neural_network/artifacts/alan_candidate_final `
  --out report_figures

powershell -NoProfile -ExecutionPolicy Bypass `
  -File docs/build_report.ps1 `
  -Output FINAL_REPORT.pdf
```

The figure command produces 18 PNG files and `figure_sources.csv`. The report build
uses local HTML/CSS and Microsoft Edge or Google Chrome; it does not download fonts,
scripts, or data.

## Frontend verification

```powershell
npm --prefix frontend install
npm --prefix frontend run check
```

The frontend is a static Next.js results site. It requires no deployment secrets or
server database. Publishing remains external to this reproduction record because the
`EpiLabNN/frontend` GitHub repository must first be created by an organization owner.
