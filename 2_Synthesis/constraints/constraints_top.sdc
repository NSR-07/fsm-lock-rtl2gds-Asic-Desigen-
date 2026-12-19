# ==============================================================
#  File      : constraints_top.sdc
#  Ports     : clk_pad, rst_pad, in_pad (inputs) | out_pad (output)
#  Frequency : 50 MHz (CLK_PERIOD = 20.0 ns)
# ==============================================================


# ==============================================================
#  SECTION 0 : UNITS
# ==============================================================
set_units -time        1.0ns
set_units -capacitance 1.0pF


# ==============================================================
#  SECTION 1 : PARAMETERS
# ==============================================================

# --- Clock ---
set CLK_PERIOD  20.0                               ;# 50 MHz

set CLK_SKEW_setup  [expr $CLK_PERIOD * 0.025]    ;# 0.5 ns  (2.5% of period)
set CLK_SKEW_hold   [expr $CLK_PERIOD * 0.025]    ;# 0.5 ns  (2.5% of period)

set CLK_MINRISE     [expr $CLK_PERIOD * 0.125]    ;# 2.5 ns
set CLK_MAXRISE     [expr $CLK_PERIOD * 0.200]    ;# 4.0 ns
set CLK_MINFALL     [expr $CLK_PERIOD * 0.125]    ;# 2.5 ns
set CLK_MAXFALL     [expr $CLK_PERIOD * 0.200]    ;# 4.0 ns

# --- Clock Source Latency ---
set CLK_LAT_MAX_LATE   1.25                        ;# ns
set CLK_LAT_MIN_LATE   0.75                        ;# ns
set CLK_LAT_MAX_EARLY  1.00                        ;# ns
set CLK_LAT_MIN_EARLY  0.75                        ;# ns

# --- Port Transition ---
set MIN_PORT  1.0                                  ;# ns
set MAX_PORT  2.5                                  ;# ns

# --- Input / Output Delays ---
#  in  : data input (55% / 15% of period)
set IN_DELAY_MAX  [expr $CLK_PERIOD * 0.55]       ;# 11.0 ns
set IN_DELAY_MIN  [expr $CLK_PERIOD * 0.15]       ;#  3.0 ns

#  rst : synchronous reset (same budgeting as in)
set RST_DELAY_MAX [expr $CLK_PERIOD * 0.55]       ;# 11.0 ns
set RST_DELAY_MIN [expr $CLK_PERIOD * 0.15]       ;#  3.0 ns

#  out : output (35% / 15% of period)
set OUT_DELAY_MAX [expr $CLK_PERIOD * 0.35]       ;#  7.0 ns
set OUT_DELAY_MIN [expr $CLK_PERIOD * 0.15]       ;#  3.0 ns

# --- Output Load ---
set OUT_LOAD  5                                    ;# pF


# ==============================================================
#  SECTION 2 : CLOCK DEFINITION
#  Clock is defined directly on the 'clk' port of FSM_0101.
#  Waveform: rises at 0 ns, falls at 10 ns (50% duty cycle).
# ==============================================================
create_clock -name      clk_pad                        \
             -period    $CLK_PERIOD                \
             -waveform  [list 0 [expr $CLK_PERIOD / 2.0]] \
             [get_ports clk_pad]


# ==============================================================
#  SECTION 3 : CLOCK SOURCE LATENCY
#  Models delay from the actual clock source (PLL/pad) to the
#  clock port of this block. Four corners: max/min x late/early.
# ==============================================================
set_clock_latency -source -max -late   $CLK_LAT_MAX_LATE  [get_clocks clk_pad]
set_clock_latency -source -min -late   $CLK_LAT_MIN_LATE  [get_clocks clk_pad]
set_clock_latency -source -max -early  $CLK_LAT_MAX_EARLY [get_clocks clk_pad]
set_clock_latency -source -min -early  $CLK_LAT_MIN_EARLY [get_clocks clk_pad]


# ==============================================================
#  SECTION 4 : CLOCK UNCERTAINTY
#  Covers jitter + skew on the clock network.
#  Setup: worst-case tightening of timing window.
#  Hold : same margin applied for hold check.
# ==============================================================
set_clock_uncertainty -setup $CLK_SKEW_setup [get_clocks clk_pad]
set_clock_uncertainty -hold  $CLK_SKEW_hold  [get_clocks clk_pad]


# ==============================================================
#  SECTION 5 : CLOCK TRANSITION
#  Models rise/fall slew at the clock pin.
# ==============================================================
set_clock_transition -rise -min $CLK_MINRISE [get_clocks clk_pad]
set_clock_transition -rise -max $CLK_MAXRISE [get_clocks clk_pad]
set_clock_transition -fall -min $CLK_MINFALL [get_clocks clk_pad]
set_clock_transition -fall -max $CLK_MAXFALL [get_clocks clk_pad]


# ==============================================================
#  SECTION 6 : INPUT DELAYS
#  Constrain 'in' and 'rst' with respect to clk_pad.
#  MAX = latest data arrives before clock edge (setup critical).
#  MIN = earliest data arrives after clock edge (hold critical).
# ==============================================================

# --- Serial input 'in' ---
set_input_delay -add_delay -clock clk_pad \
                -max $IN_DELAY_MAX \
                [get_ports din_pad]

set_input_delay -add_delay -clock clk_pad \
                -min $IN_DELAY_MIN \
                [get_ports din_pad]

# --- Synchronous reset 'rst' ---
set_input_delay -add_delay -clock clk_pad \
                -max $RST_DELAY_MAX \
                [get_ports rst_pad]

set_input_delay -add_delay -clock clk_pad \
                -min $RST_DELAY_MIN \
                [get_ports rst_pad]


# ==============================================================
#  SECTION 7 : OUTPUT DELAYS
#  Constrain 'out' with respect to clk_pad.
# ==============================================================

# --- Pattern-detected output 'out' ---
set_output_delay -add_delay -clock clk_pad \
                 -max $OUT_DELAY_MAX \
                 [get_ports unlock_pad]

set_output_delay -add_delay -clock clk_pad \
                 -min $OUT_DELAY_MIN \
                 [get_ports unlock_pad]


# ==============================================================
#  SECTION 8 : INPUT TRANSITION (slew at input ports)
#  MAX_PORT = slow/weak driver scenario.
#  MIN_PORT = fast/strong driver scenario.
# ==============================================================
set_input_transition -max $MAX_PORT [get_ports din_pad]
set_input_transition -min $MIN_PORT [get_ports din_pad]

set_input_transition -max $MAX_PORT [get_ports rst_pad]
set_input_transition -min $MIN_PORT [get_ports rst_pad]


# ==============================================================
#  SECTION 9 : OUTPUT LOAD
#  5 pF fanout load on output 'out'.
# ==============================================================
set_load $OUT_LOAD [get_ports unlock_pad]


# ==============================================================
#  SECTION 10 : FALSE PATHS
#  General template — apply to any port/pin that is truly
#  asynchronous to the capturing clock.
# ==============================================================
# set_false_path -from [get_ports <async_signal>]


# ==============================================================
#  SECTION 11 : DONT USE CELLS (library-specific)
#  Uncomment and update for your target library.
# ==============================================================
# set_dont_use true [get_lib_cells <LIB>/adiode]
# set_dont_use true [get_lib_cells <LIB>/cload1]


# ==============================================================
#  SECTION 12 : WIRE LOAD (pre-layout synthesis only)
# ==============================================================
set_wire_load_mode "enclosed"
