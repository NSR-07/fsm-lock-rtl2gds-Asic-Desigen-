# Requirements / Environment

This project was developed and run in a Cadence-based ASIC lab environment.

## Operating System
- Red Hat Linux (lab environment)

## EDA Tools (Cadence)
| Tool | Use |
|---|---|
| Cadence Xcelium (`xrun`) | Functional simulation and gate-level simulation (GLS) |
| Cadence Genus | RTL synthesis (netlist/SDC/SDF generation) |
| Cadence Conformal LEC | Logic equivalence checking (RTL vs synthesized netlist) |
| Cadence Innovus | Physical design: floorplan, power plan, placement, CTS, routing |
| Cadence Tempus | Static timing analysis / timing signoff |

## Technology / PDK
- SCL 180 nm (`tsl18fs120` standard cell library, `tsl18cio150` IO library)
- Required library files (not included in this repo due to licensing/size):
  - `tsl18fs120_scl_ss.lib`, `tsl18fs120_scl_ff.lib`
  - `tsl18fs120_scl.v`
  - `tsl18cio150_max.lib`, `tsl18cio150_min.lib`, `tsl18cio150_typ.lib`
  - `tsl18cio150_max.v`
  - LEF/GDS/map files used by Innovus (`tsl180l4.lef`, `tsl18cio150_4lm.lef`, `tsl18fs120_scl.lef`, `gds2_fe_4l.map`, etc.)

Place the required PDK files in the `library/` directory before running the flow.

## Inputs
- RTL: `2_Synthesis/RTL/FSM.v`, `2_Synthesis/RTL/FSM_chip.v`
- Constraints: `2_Synthesis/constraints/constraints_top.sdc`
- Testbench: `4_Pre_GLS/FSM_tb.sv`

## Notes
- Scripts contain lab-specific paths/settings; update paths to match your local Cadence/PDK installation.
- Run stages in order: Functional Sim → Synthesis → LEC → Pre-GLS → PnR → Post-GLS → Timing Signoff.
