# Synchronous FIFO, 16 × 8

## Scope

Small single-clock FIFO with 16 entries of 8 bits, asynchronous active-low reset, read/write enables, and full, empty, almost-full, and almost-empty status flags. The implementation is parameterized for other depths and widths. Memory is modeled as a register array for portability; a target synthesis flow may infer a different structure.

## Files

- `rtl/sync_fifo.v` — synthesizable FIFO reference implementation.

## Interface behavior

- Writes are accepted when `wr_en` is high and the FIFO is not full.
- Reads are accepted when `rd_en` is high and the FIFO is not empty.
- A read and write in the same cycle are accepted independently according to the current full/empty state.
- `data_out` is the current head entry while non-empty; the value while empty is unspecified.
- The default almost-full threshold is 14 occupied entries; the default almost-empty threshold is 2.

## Provenance and status

The resume lists an earlier 16 × 8 synchronous FIFO project. The original source and its historical testbench/results were not present in this workspace. This source is a newly prepared portfolio reference implementation, not a recovered copy of that earlier design. No test coverage, timing, DRC, or setup/hold result is claimed for this file.

## Suggested next evidence

Add a self-checking testbench covering reset, empty/full boundaries, wraparound, simultaneous read/write, and almost-flag thresholds. If synthesizing, record tool/version, library, constraints, and raw reports alongside any reported result.
