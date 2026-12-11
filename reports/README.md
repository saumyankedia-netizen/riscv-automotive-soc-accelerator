# SoC implementation evidence

The repository's prior narrative reports and hand-drawn layout illustrations were not traceable to matching raw EDA reports, so they have been removed. Do not cite their historical timing, area, power, coverage, speedup, DRC, or LVS numbers.

The reproducible evidence currently available is the [GitHub Actions OpenLane run](https://github.com/saumyankedia-netizen/riscv-automotive-soc-accelerator/actions/runs/47664215553), which completed successfully on 6 December 2026 and uploaded the `soc_core_gdsii` artifact. Download the artifact from the run page to inspect its GDS, DEF, and reports. The checked-in `openlane/soc_core/config.json` sets `RUN_LVS` to `false`, so this project does not claim an LVS result. DRC and signoff conclusions should be made only from the actual artifact and logs.

## Reproduce

The GitHub Actions workflow in `.github/workflows/openlane.yml` runs OpenLane 2 against the checked-in `openlane/soc_core/config.json` and uploads available output files. Review the workflow log and artifact for each run; a passing workflow alone does not establish foundry signoff or silicon validation.
