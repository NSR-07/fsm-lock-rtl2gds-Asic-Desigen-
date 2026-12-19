# FSM Lock System — RTL to GDSII (ASIC Design Flow)

A sequence-detector based **digital lock** implemented as a Finite State Machine (FSM) and taken through a complete **RTL-to-GDSII** ASIC flow using Cadence tools on Red Hat Linux. The design detects the serial input sequence `1011` and asserts an `unlock` signal.

> This repository documents the full ASIC implementation flow — from RTL and functional verification to synthesis, physical design, and timing signoff.

## Project Overview

| Item | Details |
|---|---|
| **Design** | Sequence detector FSM (digital lock) |
| **Sequence / series** | `1 0 1 1` (serial bit stream on `din`, MSB-first in time as `1→0→1→1`) |
| **Detector type** | Overlapping sequence detector (reuses the last `1` as a possible start of next match) |
| **Output** | `unlock` = HIGH when correct sequence is received |
| **Reset** | Active-low asynchronous reset (`rst_n`) |
| **Clock** | 50 MHz (`clk`, 20 ns period) |
| **Top module** | `FSM_chip` (core + IO pads) |
| **Core module** | `FSM` |
| **Technology / PDK** | SCL 180 nm (`tsl18fs120` standard cell, `tsl18cio150` IO) |
| **Flow** | RTL → GDSII |

## FSM Design

The lock detects the bit sequence **`1011`**. States represent progress through the sequence:

| State | Meaning | On `din=1` | On `din=0` |
|---|---:|---:|---:|
| `s0` (Idle) | No match | → `s1` | → `s0` |
| `s1` | Saw `1` | → `s0` | → `s2` |
| `s2` | Saw `10` | → `s3` | → `s0` |
| `s3` | Saw `101` | stay `s3`, **unlock** | → `s0` |

`unlock` is registered and asserted when the FSM is in `s3` and `din` is `1` (completing `1011`).

### RTL Modules
- `2_Synthesis/RTL/FSM.v` — FSM core (sequence detector logic).
- `2_Synthesis/RTL/FSM_chip.v` — chip-level wrapper that connects the core to IO pads (`pc3d01` input pads, `pc3o01` output pad).

## Repository Structure

```text
FSM_R2G/
├── 1_Functional_Simulation/      # RTL functional simulation (Xcelium)
│   └── functional.sh
├── 2_Synthesis/                  # Logic synthesis (Genus)
│   ├── RTL/                      # FSM.v, FSM_chip.v
│   ├── constraints/              # constraints_top.sdc (50 MHz)
│   ├── scripts/                  # synthesis_script.tcl
│   ├── Syn_Output/               # Netlist, SDC, SDF outputs
│   ├── Syn_Reports/              # Area/timing/power reports
│   └── Syn_Log/
├── 3_LEC/                        # Logic Equivalence Check (Conformal)
│   ├── rtl2final_V2.lec.do
│   └── script_LEC.sh
├── 4_Pre_GLS/                    # Pre-layout gate-level simulation (Xcelium)
│   ├── FSM_tb.sv
│   └── Pre_GLS.sh
├── 5_Physical_Design/            # Place & Route (Innovus)
│   ├── 1_Floorplanning/
│   ├── 2_Powerplanning/
│   ├── 3_Placement/
│   ├── 4_ClockTreeSynthesis/
│   └── 5_Routing/                # GDS, post-route netlist/SPEF/SDF
├── 6_Post_GLS/                   # Post-layout gate-level simulation
│   └── Post_GLS.tcl
├── 7_Timing_Signoff/             # STA / timing signoff (Tempus)
│   ├── tempus_run.tcl
│   ├── reports.tcl
│   └── reports/
├── library/                      # PDK/lib/map files (not included in repo)
└── docs/images/                  # Layout screenshots
```

## Tools Used

| Stage | Tool | Purpose |
|---|---|---|
| Functional simulation | **Cadence Xcelium** (`xrun`) | RTL simulation |
| Logic synthesis | **Cadence Genus** | RTL → gate-level netlist |
| Equivalence check | **Cadence Conformal LEC** | RTL vs synthesized netlist equivalence |
| Gate-level simulation | **Cadence Xcelium** (`xrun`) | Pre/Post-layout GLS with SDF |
| Physical design (PnR) | **Cadence Innovus** | Floorplan, power plan, placement, CTS, routing |
| Timing signoff | **Cadence Tempus** | Static timing analysis (setup/hold) |
| OS / environment | **Red Hat Linux** | Execution environment |

## ASIC Flow (RTL to GDS)

1. **Functional Simulation** — verify FSM behavior with `FSM_tb.sv` (incorrect `1100` and correct `1011` sequences).
2. **Synthesis** — synthesize `FSM_chip` with SCL 180 nm libs (`tsl18fs120_scl_ss/ff`, `tsl18cio150_max/min`) using Genus; generate netlist/SDC/SDF.
3. **LEC** — prove logical equivalence between RTL and synthesized netlist (Conformal).
4. **Pre-layout GLS** — simulate synthesized netlist with standard-cell/IO models in Xcelium.
5. **Floorplanning** — define die/core area, margins, and IO placement (Innovus).
6. **Power Planning** — power rings/stripes and power routing.
7. **Placement** — standard-cell placement and optimization.
8. **CTS** — clock tree synthesis (`ccopt`) and post-CTS timing fix.
9. **Routing** — detailed routing, post-route optimization, SPEF/GDS export.
10. **Post-layout GLS** — simulate post-route netlist with back-annotated timing.
11. **Timing Signoff** — setup/hold STA with Tempus and report generation.

## Key Constraints

Defined in `2_Synthesis/constraints/constraints_top.sdc`:
- Clock: `clk_pad`, 20.0 ns period (50 MHz), 50% duty cycle.
- Clock uncertainty (setup/hold): 0.5 ns.
- Clock transition and source latency modeled for max/min corners.
- Input delays: `din_pad`, `rst_pad` (max 11 ns / min 3 ns).
- Output delay: `unlock_pad` (max 7 ns / min 3 ns).
- Output load: 5 pF.

## Results (from included reports/logs)

- **LEC (RTL → final):** Equivalent / PASS (no non-equivalent points reported).
- **DRC (routing):** No DRC violations reported (`verify_drc`).
- **Connectivity:** All nets/terms properly connected (`verifyConnectivity`).
- **Gate area (reported):** 9.408 µm² (from floorplan gatecount report; see synthesis reports for detailed area).
- **Signoff reports:** setup/hold, clocks, coverage, and violation reports generated in `7_Timing_Signoff/reports/`.

> Note: Detailed numbers depend on the specific run/log. Refer to reports under `2_Synthesis/Syn_Reports/`, `5_Physical_Design/*/`, and `7_Timing_Signoff/reports/` for exact run data.

## Layout Screenshots

| Layout View 1 | Layout View 2 |
|---|---|
| ![Layout view 1](docs/images/layout_view_1.png) | ![Layout view 2](docs/images/layout_view_2.png) |

## Additional Documentation

- [`PROJECT_INFO.md`](PROJECT_INFO.md) — project details and FSM sequence/series information.
- [`REQUIREMENTS.md`](REQUIREMENTS.md) — tool, OS, and PDK/library requirements.

## How to Run (Cadence lab environment)

> These scripts were written for a Red Hat Linux environment with Cadence tools and the SCL 180 nm PDK installed. Tool commands/paths may need adjustment for your setup.

```bash
# 1. Functional simulation
cd 1_Functional_Simulation
sh functional.sh

# 2. Synthesis (Genus)
cd ../2_Synthesis/scripts
genus -files synthesis_script.tcl

# 3. Logic Equivalence Check (Conformal)
cd ../../3_LEC
sh script_LEC.sh

# 4. Pre-layout GLS
cd ../4_Pre_GLS
sh Pre_GLS.sh

# 5. Physical Design (Innovus)
# Run stage TCLs in order: Floorplan -> Powerplan -> Placement -> CTS -> Routing
# (launch Innovus in each stage directory and source the corresponding .tcl)

# 6. Post-layout GLS
# Run from 6_Post_GLS using the post-route netlist/SDF

# 7. Timing signoff (Tempus)
cd ../7_Timing_Signoff
# tempus -files tempus_run.tcl
```

## PDK / Library Note

The original workspace `library/` contained SCL 180 nm technology files (standard-cell/IO LEF, LIB, GDS, Verilog models, and map files). These are **not included** in this public repository due to licensing/size constraints. To rerun the flow, place the required SCL 180 nm library files in `library/` and update paths as needed.

## Author

Created as an ASIC RTL-to-GDSII implementation project for a sequence-detector FSM lock.
