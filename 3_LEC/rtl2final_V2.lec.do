tclmode
# ==============================================================
# LEC (Logic Equivalence Check) - Simplified reference script
# Purpose: Compare RTL (golden) vs synthesized netlist (revised)
# to confirm synthesis did not change design functionality.
# ==============================================================

set logfile ./rtl2final.log
set_log_file $logfile -replace

# --- Load standard cell libraries (same as used in synthesis) ---
read_library -liberty -both \
    ../library/tsl18fs120_scl_ss.lib \
    ../library/tsl18cio150_max.lib

# --- Load golden design (original RTL) ---
read_design -verilog2k -golden -noelab ../2_Synthesis/RTL/FSM_chip.v ../2_Synthesis/RTL/FSM.v
elaborate_design -golden -root {FSM_chip}

# --- Load revised design (synthesized netlist) ---
read_design -verilog95 -revised -noelab ./FSM_chip_final.v
elaborate_design -revised -root {FSM_chip}

# --- Run the comparison ---
set_system_mode lec
add_compared_points -all
compare

# --- Detailed reports ---
report_compare_data -class nonequivalent -class abort -class notcompared
report_verification -verbose
report_statistics

# --- Quick pass/fail counts ---
puts "No of compare points = [get_compare_points -count]"
puts "No of diff points    = [get_compare_points -NONequivalent -count]"
puts "No of abort points   = [get_compare_points -abort -count]"
puts "No of unknown points = [get_compare_points -unknown -count]"

if {[get_compare_points -count] == 0} {
    puts "ERROR: No compare points detected"
}
if {[get_compare_points -NONequivalent -count] > 0} {
    puts "ERROR: Different Key Points detected"
}
if {[get_compare_points -abort -count] > 0} {
    puts "ERROR: Abort Points detected"
}
if {[get_compare_points -unknown -count] > 0} {
    puts "ERROR: Unknown Key Points detected"
}

# --- Final summary table (pass/fail overview) ---
analyze_results -logfiles $logfile

exit -f
