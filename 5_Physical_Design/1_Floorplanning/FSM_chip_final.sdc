# ####################################################################

#  Created by Genus(TM) Synthesis Solution 21.14-s082_1 on Wed Jul 08 11:42:26 IST 2026

# ####################################################################

set sdc_version 2.0

set_units -capacitance 1000fF
set_units -time 1000ps

# Set the current design
current_design FSM_chip

create_clock -name "clk_pad" -period 20.0 -waveform {0.0 10.0} [get_ports clk_pad]
set_clock_transition -min 2.5 [get_clocks clk_pad]
set_clock_transition -max 4.0 [get_clocks clk_pad]
set_load -pin_load 5.0 [get_ports unlock_pad]
group_path -weight 1.000000 -name C2C -from [list \
  [get_cells {u_FSM/present_state_reg[1]}]  \
  [get_cells {u_FSM/present_state_reg[0]}]  \
  [get_cells u_FSM/unlock_reg] ] -to [list \
  [get_cells {u_FSM/present_state_reg[1]}]  \
  [get_cells {u_FSM/present_state_reg[0]}]  \
  [get_cells u_FSM/unlock_reg] ]
group_path -weight 1.000000 -name C2O -from [list \
  [get_cells {u_FSM/present_state_reg[1]}]  \
  [get_cells {u_FSM/present_state_reg[0]}]  \
  [get_cells u_FSM/unlock_reg] ] -to [get_ports unlock_pad]
group_path -weight 1.000000 -name I2C -from [list \
  [get_ports clk_pad]  \
  [get_ports rst_pad]  \
  [get_ports din_pad] ] -to [list \
  [get_cells {u_FSM/present_state_reg[1]}]  \
  [get_cells {u_FSM/present_state_reg[0]}]  \
  [get_cells u_FSM/unlock_reg] ]
group_path -weight 1.000000 -name I2O -from [list \
  [get_ports clk_pad]  \
  [get_ports rst_pad]  \
  [get_ports din_pad] ] -to [get_ports unlock_pad]
set_clock_gating_check -setup 0.0 
set_input_delay -clock [get_clocks clk_pad] -add_delay -max 11.0 [get_ports din_pad]
set_input_delay -clock [get_clocks clk_pad] -add_delay -min 3.0 [get_ports din_pad]
set_input_delay -clock [get_clocks clk_pad] -add_delay -max 11.0 [get_ports rst_pad]
set_input_delay -clock [get_clocks clk_pad] -add_delay -min 3.0 [get_ports rst_pad]
set_output_delay -clock [get_clocks clk_pad] -add_delay -max 7.0 [get_ports unlock_pad]
set_output_delay -clock [get_clocks clk_pad] -add_delay -min 3.0 [get_ports unlock_pad]
set_input_transition -min 1.0 [get_ports rst_pad]
set_input_transition -max 2.5 [get_ports rst_pad]
set_input_transition -min 1.0 [get_ports din_pad]
set_input_transition -max 2.5 [get_ports din_pad]
set_wire_load_mode "enclosed"
set_dont_use true [get_lib_cells tsl18fs120_scl_ss/slbhb2]
set_dont_use true [get_lib_cells tsl18fs120_scl_ss/slbhb1]
set_dont_use true [get_lib_cells tsl18fs120_scl_ss/slbhb4]
set_clock_latency -source -max -late 1.25 [get_clocks clk_pad]
set_clock_latency -source -max -early 1.0 [get_clocks clk_pad]
set_clock_latency -source -min 0.75 [get_clocks clk_pad]
set_clock_uncertainty -setup 0.5 [get_clocks clk_pad]
set_clock_uncertainty -hold 0.5 [get_clocks clk_pad]
