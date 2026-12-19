# Project Information

## Project Name
FSM Lock System — 1011 Sequence Detector (RTL to GDSII)

## Description
This project implements a digital lock using a Finite State Machine (FSM) that detects the serial bit sequence **`1011`** on input `din`. When the correct sequence is detected, the output `unlock` is asserted. The design was taken through a complete ASIC RTL-to-GDSII flow.

## FSM Series / Sequence
- **Sequence (series):** `1, 0, 1, 1` (`1011`)
- **Input:** serial `din` (sampled on rising edge of `clk`)
- **Reset:** active-low `rst_n` (returns FSM to idle state `s0`)
- **Detection type:** overlapping sequence detector
- **Output behavior:** `unlock` is registered and goes HIGH when `present_state == s3` and `din == 1` (sequence completed)

### State Meaning
| State | Code | Meaning |
|---|---:|---|
| `s0` | `00` | Idle / no match |
| `s1` | `01` | Detected `1` |
| `s2` | `10` | Detected `10` |
| `s3` | `11` | Detected `101` (next `1` completes `1011`) |

## Design Files
- Core RTL: `2_Synthesis/RTL/FSM.v`
- Chip wrapper (with IO pads): `2_Synthesis/RTL/FSM_chip.v`
- Testbench: `4_Pre_GLS/FSM_tb.sv`
- Constraints: `2_Synthesis/constraints/constraints_top.sdc`

## Verification Cases (Testbench)
1. **Incorrect sequence:** `1,1,0,0` → `unlock` should remain LOW.
2. **Correct sequence:** `1,0,1,1` → `unlock` should go HIGH.

## ASIC Flow
1. Functional Simulation (Cadence Xcelium)
2. Synthesis (Cadence Genus)
3. Logic Equivalence Check (Cadence Conformal LEC)
4. Pre-layout Gate-Level Simulation (Cadence Xcelium)
5. Floorplanning (Cadence Innovus)
6. Power Planning (Cadence Innovus)
7. Placement (Cadence Innovus)
8. Clock Tree Synthesis (Cadence Innovus)
9. Routing (Cadence Innovus)
10. Post-layout Gate-Level Simulation
11. Timing Signoff (Cadence Tempus)

## Implementation Details
- Clock: `clk_pad`, 20 ns period (50 MHz)
- Technology: SCL 180 nm (`tsl18fs120` standard cells, `tsl18cio150` IO pads)
- Final routed GDS: `5_Physical_Design/5_Routing/FSM_chip_route.gds`
- LEC result: Equivalent / PASS (see `3_LEC/rtl2final.log`)
- DRC check: No DRC violations reported (see `5_Physical_Design/1_Floorplanning/FSM_chip.geom.rpt`)

## Included Images
- `docs/images/layout_view_1.png` — layout screenshot (provided)
- `docs/images/layout_view_2.png` — layout screenshot (provided)

## Notes
- This is an academic/training ASIC design project.
- Proprietary PDK/library files are excluded from the repository.
