# PicoRV32 SoC with MMIO MAC Accelerator

![Verilog](https://img.shields.io/badge/RTL-Verilog%20%7C%20SystemVerilog-2563eb)
![Platform](https://img.shields.io/badge/PDK-SKY130-0f766e)
![Flow](https://img.shields.io/badge/Physical%20design-OpenLane%202-7c3aed)
[![OpenLane flow](https://github.com/saumyankedia-netizen/riscv-automotive-soc-accelerator/actions/workflows/openlane.yml/badge.svg)](https://github.com/saumyankedia-netizen/riscv-automotive-soc-accelerator/actions/workflows/openlane.yml)

A hardware portfolio repository centered on a PicoRV32 SoC with an MMIO-controlled arithmetic accelerator. It also contains compact RTL portfolio implementations for a synchronous FIFO and a 4-bit up/down counter, plus a CMOS characterization project brief. Each project states what source and evidence are actually present.

> **Project scope:** academic hardware prototype. “Automotive safety” is application context only; the design is not ISO 26262 certified, production qualified, or silicon validated. FIFO and counter source files in `projects/` are portfolio reference implementations added to make the listed project topics inspectable; they are not represented as recovered historical source or as measured physical-design results.

## What is implemented

- PicoRV32 integration with a simple memory/valid-ready interface
- MMIO decoder and GPIO output register
- Accelerator commands for **ADD**, **MUL**, and **MAC**
- Signed 32-bit operands and a 64-bit accumulator/result path
- START / BUSY / DONE control and status flow, exercised by firmware polling
- Unit and processor-level simulations
- OpenLane 2 physical-design setup targeting SkyWater SKY130A, with a GitHub Actions workflow

## Architecture

```mermaid
flowchart LR
    CPU[PicoRV32 RV32I] <--> BUS[Memory interface]
    BUS <--> DEC[MMIO decoder]
    DEC <--> MAC[ADD / MUL / MAC accelerator]
    DEC --> GPIO[GPIO register]
    CPU --> MEM[Instruction/data memory model]
```

The accelerator is controlled through MMIO registers. Firmware writes operands and an operation, sets START, polls BUSY/DONE, then reads the result. The design uses a multi-cycle handshake so the CPU-to-peripheral interaction is visible in simulation.

For the actual SoC flow output, use the linked GitHub Actions run and its downloadable artifact.

## Repository map

| Path | Purpose |
| --- | --- |
| `rtl/soc_top.v`, `rtl/soc_core.v` | SoC and physical-design top-level integration |
| `rtl/dummy_accelerator.v` | Multi-cycle arithmetic accelerator |
| `rtl/mmio_decoder.v` | Address decode and peripheral register access |
| `rtl/picorv32.v` | PicoRV32 core source |
| `sim/tb_dummy_accelerator.sv` | Standalone accelerator testbench |
| `sim/tb_soc_top.sv` | CPU/SoC firmware integration testbench |
| `sim/firmware.hex` | Bare-metal test program image |
| `openlane/` | OpenLane 2 configuration and timing constraints |
| `.github/workflows/openlane.yml` | CI flow for OpenLane 2 on SKY130 |
| `reports/` | Available SoC flow evidence and limitations |
| `projects/synchronous-fifo/` | 16 × 8 synchronous FIFO RTL portfolio implementation |
| `projects/up-down-counter/` | 4-bit up/down counter RTL portfolio implementation |
| `projects/cmos-characterization/` | Resume-aligned project scope and evidence checklist; no fabricated Virtuoso results |

## Run the simulations

Requirements: [Icarus Verilog](https://steveicarus.github.io/iverilog/) with SystemVerilog support. GTKWave is optional for viewing waveforms.

On Windows, from the repository root:

```bat
run_sim.bat
```

The script compiles and runs the standalone accelerator testbench followed by the full SoC testbench. It writes VCD waveforms under `sim/` for inspection.

The testbenches are included as source, but prior numeric test claims were removed because matching raw simulator logs were not available in the repository. Review the simulator output when rerunning.

## Physical-design flow

The GitHub Actions workflow runs OpenLane 2 with the `sky130` PDK and `openlane/soc_core/config.json`, then uploads available GDS, DEF, and report files as a workflow artifact. [Open the latest workflow run](https://github.com/saumyankedia-netizen/riscv-automotive-soc-accelerator/actions/workflows/openlane.yml) to inspect its logs and download the artifact. The checked-in OpenLane configuration has LVS disabled, so this repository does not claim an LVS pass. A successful workflow is not foundry signoff or silicon validation.

See [the implementation evidence note](reports/README.md) for the available run artifact and evidence limits. A flow configuration or uploaded artifact does not, by itself, establish foundry signoff or silicon validation.

## Current limitations

- The resume notes setup violations at slow corners that still need review; supporting raw reports are not included here.
- The RTL overflow flag needs correction before relying on it.
- No PPA or verification metric is claimed without matching raw run logs.
- This prototype does not implement an INT8 CNN accelerator yet; extending the MAC toward INT8 is future work.
- No automotive functional-safety certification or production readiness is claimed.

## Resume project materials

See [the project portfolio index](projects/README.md) for the FIFO, counter, and CMOS characterization material and its provenance notes.

## Credits and references

- Processor core: [YosysHQ PicoRV32](https://github.com/YosysHQ/picorv32)
- PDK: [SkyWater SKY130](https://github.com/google/skywater-pdk)
- Open-source flow: [OpenLane 2](https://github.com/efabless/openlane2)

This is a student project developed at Pandit Deendayal Energy University. Third-party IP and tools retain their respective licenses; see the source files and upstream projects for license terms.
