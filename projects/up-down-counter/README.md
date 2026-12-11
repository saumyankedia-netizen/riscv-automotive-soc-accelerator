# 4-bit up/down counter

## Scope

Synchronous 4-bit counter with asynchronous active-low reset, enable, and selectable count direction. Counting wraps naturally from 15 to 0 when counting up and from 0 to 15 when counting down.

## Files

- `rtl/up_down_counter.v` — synthesizable RTL reference implementation.

## Provenance and status

The resume describes a 4-bit counter taken through an RTL-to-GDSII flow. The original RTL, constraints, implementation logs, and physical verification outputs were not present in this workspace. This file is a newly prepared portfolio reference implementation; it does not establish that the historical flow was rerun and carries no GDSII, timing, or DRC/LVS claim.

## Suggested next evidence

Add a self-checking testbench for reset, enable hold, direction changes, and wraparound. To document an ASIC flow, include the exact tool/library versions, SDC, raw reports, and physical verification logs.
