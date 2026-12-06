# PicoRV32 SoC with MMIO MAC Accelerator

![Verilog](https://img.shields.io/badge/RTL-Verilog%20%7C%20SystemVerilog-2563eb)
![Platform](https://img.shields.io/badge/PDK-SKY130-0f766e)
![Flow](https://img.shields.io/badge/Physical%20design-OpenLane%202-7c3aed)
[![OpenLane flow](https://github.com/saumyankedia-netizen/riscv-automotive-soc-accelerator/actions/workflows/openlane.yml/badge.svg)](https://github.com/saumyankedia-netizen/riscv-automotive-soc-accelerator/actions/workflows/openlane.yml)

A small RISC-V system-on-chip prototype that connects a PicoRV32 CPU to a multi-cycle arithmetic accelerator through memory-mapped I/O. The repository includes synthesizable RTL, standalone and system-level SystemVerilog testbenches, a firmware image, an OpenLane 2 configuration for SkyWater SKY130, and implementation reports.

> **Project scope:** academic hardware prototype. “Automotive safety” is the application context; this design is not ISO 26262 certified, production qualified, or silicon validated.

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

### Physical-design snapshot

![OpenLane layout views from the project report](reports/images/06_gdsii_full_die.svg)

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
| `reports/` | Design, verification, timing, QoR, power, and physical-design notes |

## Run the simulations

Requirements: [Icarus Verilog](https://steveicarus.github.io/iverilog/) with SystemVerilog support. GTKWave is optional for viewing waveforms.

On Windows, from the repository root:

```bat
run_sim.bat
```

The script compiles and runs the standalone accelerator testbench followed by the full SoC testbench. It writes VCD waveforms under `sim/` for inspection.

The checked-in reports document **9 standalone accelerator cases** and **5 processor-level firmware cases**. Review the actual simulator output when rerunning; the report is not a substitute for a fresh run on your machine.

## Physical-design flow

The GitHub Actions workflow runs OpenLane 2 with the `sky130` PDK and `openlane/soc_core/config.json`, then uploads available GDS, DEF, and report files as a workflow artifact. Browse **Actions → RTL to GDSII Flow (OpenLane 2 / Sky130)** to inspect a run and download its artifact.

The project reports a compute-only multiplication comparison of **4 accelerator compute cycles versus 76 software loop cycles (19×)**. This excludes firmware setup, MMIO traffic, and end-to-end application latency; it is not a whole-program speedup claim.

See [the RTL-to-GDSII implementation report](reports/02_RTL_to_GDSII_Implementation_Report.md) for constraints and flow details. A flow configuration or uploaded artifact does not, by itself, establish foundry signoff or silicon validation.

## Current limitations

- The resume and project notes identify setup violations at slow corners that still need review.
- The RTL overflow flag is documented as ineffective and needs correction before relying on it.
- The 19× figure is a compute-only microbenchmark.
- This prototype does not implement an INT8 CNN accelerator yet; extending the MAC toward INT8 is future work.
- No automotive functional-safety certification or production readiness is claimed.

## Reports and evidence

- [SoC and accelerator design](reports/01_SoC_Accelerator_Design_Report.md)
- [RTL-to-GDSII implementation](reports/02_RTL_to_GDSII_Implementation_Report.md)
- [Verification and simulation](reports/03_Verification_and_Simulation_Report.md)
- [Timing, QoR, power, and constraints](reports/05_Timing_QoR_Power_and_Constraints_Report.md)
- [Automotive safety context and roadmap](reports/04_Automotive_Safety_and_Roadmap.md)

## Credits and references

- Processor core: [YosysHQ PicoRV32](https://github.com/YosysHQ/picorv32)
- PDK: [SkyWater SKY130](https://github.com/google/skywater-pdk)
- Open-source flow: [OpenLane 2](https://github.com/efabless/openlane2)

This is a student project developed at Pandit Deendayal Energy University. Third-party IP and tools retain their respective licenses; see the source files and upstream projects for license terms.
