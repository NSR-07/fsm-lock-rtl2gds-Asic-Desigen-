#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Thu Jul  9 15:53:19 2026                
#                                                     
#######################################################

#@(#)CDS: Innovus v21.15-s110_1 (64bit) 09/23/2022 13:08 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 21.15-s110_1 NR220912-2004/21_15-UB (database version 18.20.592) {superthreading v2.17}
#@(#)CDS: AAE 21.15-s039 (64bit) 09/23/2022 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 21.15-s038_1 () Sep 20 2022 11:42:13 ( )
#@(#)CDS: SYNTECH 21.15-s012_1 () Sep  5 2022 10:25:51 ( )
#@(#)CDS: CPE v21.15-s076
#@(#)CDS: IQuantus/TQuantus 21.1.1-s867 (64bit) Sun Jun 26 22:12:54 PDT 2022 (Linux 3.10.0-693.el7.x86_64)

set_global _enable_mmmc_by_default_flow      $CTE::mmmc_default
suppressMessage ENCEXT-2799
getVersion
getVersion
getVersion
win
encMessage warning 0
encMessage debug 0
is_common_ui_mode
restoreDesign /home/vlsi/C2S/FSM_R2G/5_Physical_Design/2_Powerplanning/FSM_chip_fp_powerplan.enc.dat FSM_chip
setDrawView fplan
encMessage warning 1
encMessage debug 0
set_global report_timing_format {instance arc net cell slew delay arrival required}
set_analysis_view -setup {worst} -hold {best}
setAnalysisMode -analysisType onChipVariation -cppr both
setNanoRouteMode -drouteUseMultiCutViaEffort high
set_ccopt_property buffer_cells {bufbd1 bufbd2 bufbd3 bufbd4 bufbd7 bufbda bufbdf bufbdk}
set_ccopt_property inverter_cells {invbd2 invbd4 invbd7 invbda invbdf invbdk}
setRouteMode -earlyGlobalMaxRouteLayer 6
create_route_type -name leaf_rule -top_preferred_layer 2 -bottom_preferred_layer 1 -preferred_routing_layer_effort high
create_route_type -name trunk_rule -top_preferred_layer 3 -bottom_preferred_layer 2 -preferred_routing_layer_effort high
create_route_type -name top_rule -top_preferred_layer 4 -bottom_preferred_layer 3 -preferred_routing_layer_effort high
set_ccopt_property -net_type leaf route_type leaf_rule
set_ccopt_property -net_type trunk route_type trunk_rule
set_ccopt_property -net_type top route_type top_rule
set_ccopt_property primary_delay_corner max_delay
set_ccopt_property route_type_autotrim false
create_ccopt_clock_tree_spec -file ./FSM_chip_ccopt.spec
get_ccopt_clock_trees
ccopt_check_and_flatten_ilms_no_restore
set_ccopt_property cts_is_sdc_clock_root -pin clk_pad true
create_ccopt_clock_tree -name clk_pad -source clk_pad -no_skew_group
set_ccopt_property target_max_trans_sdc -delay_corner max_delay -early -clock_tree clk_pad 2.500
set_ccopt_property target_max_trans_sdc -delay_corner max_delay -late -clock_tree clk_pad 4.000
set_ccopt_property source_latency -delay_corner max_delay -early -rise -clock_tree clk_pad 0.750
set_ccopt_property source_latency -delay_corner max_delay -early -fall -clock_tree clk_pad 0.750
set_ccopt_property source_latency -delay_corner max_delay -late -rise -clock_tree clk_pad 1.250
set_ccopt_property source_latency -delay_corner max_delay -late -fall -clock_tree clk_pad 1.250
set_ccopt_property source_latency -delay_corner min_delay -early -rise -clock_tree clk_pad 0.750
set_ccopt_property source_latency -delay_corner min_delay -early -fall -clock_tree clk_pad 0.750
set_ccopt_property source_latency -delay_corner min_delay -late -rise -clock_tree clk_pad 1.250
set_ccopt_property source_latency -delay_corner min_delay -late -fall -clock_tree clk_pad 1.250
set_ccopt_property clock_period -pin clk_pad 20
set_ccopt_property timing_connectivity_info {}
create_ccopt_skew_group -name clk_pad/constraints -sources clk_pad -auto_sinks
set_ccopt_property include_source_latency -skew_group clk_pad/constraints true
set_ccopt_property extracted_from_clock_name -skew_group clk_pad/constraints clk_pad
set_ccopt_property extracted_from_constraint_mode_name -skew_group clk_pad/constraints constraints
set_ccopt_property extracted_from_delay_corners -skew_group clk_pad/constraints {max_delay min_delay}
check_ccopt_clock_tree_convergence
get_ccopt_property auto_design_state_for_ilms
ctd_win -id before_ccopt
set_ccopt_property -delay_corner max_delay -net_type top target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type top target_max_trans 2
set_ccopt_property -delay_corner max_delay -net_type trunk target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type trunk target_max_trans 2
set_ccopt_property -delay_corner max_delay -net_type leaf target_max_trans 2
set_ccopt_property -delay_corner min_delay -net_type leaf target_max_trans 2
set_ccopt_property -skew_group clk_pad/constraints -delay_corner min_delay target_skew 0.5
set_ccopt_property -delay_corner min_delay target_skew 0.5
set_ccopt_property source_driver u_pad_clk/CIN -clock_tree clk_pad
set_ccopt_property balance_mode cluster
ccopt_design -cts
