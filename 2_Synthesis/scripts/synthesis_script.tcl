##############################################################################
## Preset global variables and attributes
##############################################################################

set DESIGN FSM_chip   ;# Write your top module name
set GEN_EFF medium
set MAP_OPT_EFF high
set DATE [clock format [clock seconds] -format "%b%d-%T"] 

set _OUTPUTS_PATH ../Syn_Output/outputs_${DATE}
set _REPORTS_PATH ../Syn_Reports/reports_${DATE}
set _LOG_PATH ../Syn_Log/logs_${DATE}
# set _LEC_PATH [file normalize ../../]
set _RTL_PATH [file normalize ../RTL]

set_db / .init_lib_search_path {. ../../library}     ;# library folder
set_db / .init_hdl_search_path ". ${_RTL_PATH}"     ;# RTL folder
# set_db / .script_search_path {. ../scripts}   ;# if you have helper scripts

set_db / .information_level 7                 ;# more verbose output

## Enable clock gating (recommended for power savings)
# set_db / .lp_insert_clock_gating true

## Higher effort = more accurate power numbers, but slower 
set_db / .lp_power_analysis_effort high

## Prevent auto-ungrouping of hierarchy during synthesis
## IMPORTANT: keep this - makes LEC easier and preserves design structure
set_db auto_ungroup none

###############################################################
## Library setup
###############################################################

read_libs -max_libs {tsl18fs120_scl_ss.lib  tsl18cio150_max.lib} \
          -min_libs {tsl18fs120_scl_ff.lib  tsl18cio150_min.lib}

#####################################################################
## Load Design
####################################################################

puts "LOAD DESIGN ......."
read_hdl { FSM_chip.v FSM.v }                           ;# list all verilog files: top.v sub1.v sub2.v

puts "ELABORATE DESIGN ......."
elaborate $DESIGN
puts "Runtime & Memory after elaboration"
time_info Elaboration

check_design -unresolved

####################################################################
## Constraints Setup
####################################################################

read_sdc ../constraints/constraints_top.sdc     ;# your SDC file

## Create output directories
if {![file exists ${_LOG_PATH}]}     { file mkdir ${_LOG_PATH} }
if {![file exists ${_OUTPUTS_PATH}]} { file mkdir ${_OUTPUTS_PATH} }
if {![file exists ${_REPORTS_PATH}]} { file mkdir ${_REPORTS_PATH} }

check_timing_intent

###################################################################################
## Define cost groups for timing analysis
###################################################################################

if {[llength [all_registers]] > 0} { 
  define_cost_group -name I2C -design $DESIGN
  define_cost_group -name C2O -design $DESIGN
  define_cost_group -name C2C -design $DESIGN
  path_group -from [all_registers] -to [all_registers] -group C2C -name C2C
  path_group -from [all_registers] -to [all_outputs]   -group C2O -name C2O
  path_group -from [all_inputs]    -to [all_registers] -group I2C -name I2C
}

define_cost_group -name I2O -design $DESIGN
path_group -from [all_inputs] -to [all_outputs] -group I2O -name I2O

## Path adjust: tighten timing budget to leave margin for P&R
## Only apply if you want extra margin - comment out for first run
## then enable if post-route timing is failing
# path_adjust -from [all_inputs]    -to [all_outputs]   -delay -1300 -name PA_I2O
# path_adjust -from [all_inputs]    -to [all_registers] -delay -1500 -name PA_I2C
# path_adjust -from [all_registers] -to [all_outputs]   -delay -1500 -name PA_C2O
# path_adjust -from [all_registers] -to [all_registers] -delay -1500 -name PA_C2C

## Report exceptions count (good sanity check)
puts "Number of exceptions: [llength [vfind design:$DESIGN -exception *]]"
report_timing -lint -verbose

##################################################################################################
## Synthesize to generic
##################################################################################################

set_db / .syn_generic_effort $GEN_EFF
syn_generic
puts "Runtime & Memory after syn_generic"
time_info GENERIC

report_dp > $_REPORTS_PATH/generic_datapath.rpt
write_snapshot -outdir $_REPORTS_PATH -tag generic
report_summary -directory $_REPORTS_PATH

##################################################################################################
## Synthesize to gates (mapping)
##################################################################################################

set_db / .syn_map_effort $MAP_OPT_EFF
syn_map
puts "Runtime & Memory after syn_map"
time_info MAPPED

write_snapshot -outdir $_REPORTS_PATH -tag map
report_summary -directory $_REPORTS_PATH
report_dp > $_REPORTS_PATH/map_datapath.rpt

foreach cg [vfind / -cost_group *] {
  report_timing -group [list $cg] > $_REPORTS_PATH/${DESIGN}_[vbasename $cg]_post_map.rpt
}

## Generate LEC script: RTL vs gate-level netlist
# write_do_lec \
    -revised_design fv_map \
    -logfile ${_LEC_PATH}/LEC_RTL2Netlist/rtl2intermediate.lec.log \
    > ${_OUTPUTS_PATH}/rtl2intermediate.lec.do

##################################################################################################
## Optimize netlist
##################################################################################################

set_db / .syn_opt_effort $MAP_OPT_EFF
syn_opt
puts "Runtime & Memory after syn_opt"
time_info OPT

write_snapshot -outdir $_REPORTS_PATH -tag syn_opt
report_summary -directory $_REPORTS_PATH

foreach cg [vfind / -cost_group *] {
  report_timing -group [list $cg] > $_REPORTS_PATH/${DESIGN}_[vbasename $cg]_post_opt.rpt
}

##################################################################################################
## Incremental optimization (light final pass)
##################################################################################################

set_db / .syn_opt_effort low
syn_opt -incremental
puts "Runtime & Memory after incremental syn_opt"
time_info INCREMENTAL

##################################################################################################
## Final reports and outputs
##################################################################################################

report_clock_gating > $_REPORTS_PATH/${DESIGN}_clockgating.rpt
report_power > $_REPORTS_PATH/${DESIGN}_power.rpt
report_area > $_REPORTS_PATH/${DESIGN}_area.rpt
report_timing -max_paths 20 -nworst 10 -path_type full > $_REPORTS_PATH/${DESIGN}_final_timing_full.rpt
report_timing -path_type summary > $_REPORTS_PATH/${DESIGN}_timing_summary.rpt
report_dp > $_REPORTS_PATH/final_datapath.rpt
report_messages > $_REPORTS_PATH/${DESIGN}_messages.rpt

write_snapshot -outdir $_REPORTS_PATH -tag final
report_summary -directory $_REPORTS_PATH

## Output files
write_hdl  > ${_OUTPUTS_PATH}/${DESIGN}_final.v
write_sdc  > ${_OUTPUTS_PATH}/${DESIGN}_final.sdc
write_sdf  > ${_OUTPUTS_PATH}/${DESIGN}_final.sdf
write_script > ${_OUTPUTS_PATH}/${DESIGN}_final.script

## Generate LEC script: gate-level netlist vs final optimized netlist
# write_do_lec \
#    -golden_design fv_map \
#    -revised_design ${DESIGN}_final \
#    -logfile ${_LEC_PATH}/LEC_Netlist2Final/intermediate2final.lec.log \
#    > ${_OUTPUTS_PATH}/intermediate2final.lec.do

puts "Final Runtime & Memory."
time_info FINAL

puts "============================================"
puts "Normal Synthesis Finished"
puts "--------------------------------------------"
puts "Outputs : ${_OUTPUTS_PATH}"
puts "Reports : ${_REPORTS_PATH}"
puts "Logs    : ${_LOG_PATH}"
puts "============================================"

file copy [get_db / .stdout_log] ${_LOG_PATH}/.
