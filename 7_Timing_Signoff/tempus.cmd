#######################################################
#                                                     
#  Tempus Timing Solution Command Logging File                     
#  Created on Thu Jul  9 16:37:52 2026                
#                                                     
#######################################################

#@(#)CDS: Tempus Timing Solution v22.11-s001_1 (64bit) 09/16/2022 15:45 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: NanoRoute 22.11-s001_1 NR220910-1931/22_11-UB (database version 18.20.592) {superthreading v2.19}
#@(#)CDS: AAE 22.11-e006 (64bit) 09/16/2022 (Linux 3.10.0-693.el7.x86_64)
#@(#)CDS: CTE 22.11-e010_1 () Sep  5 2022 07:16:46 ( )
#@(#)CDS: SYNTECH 22.11-e002_1 () Aug  2 2022 07:54:00 ( )
#@(#)CDS: CPE v22.11-e028

set_design_mode -process 180
set_table_style -no_frame_fix_width -nosplit
read_lib -min {../library/tsl18fs120_scl_ff.lib  ../library/tsl18cio150_min.lib} -max {../library/tsl18fs120_scl_ss.lib  ../library/tsl18cio150_max.lib}
read_lib -lef {../library/tsl180l6.lef  ../library/tsl18fs120_scl.lef  ../library/tsl18cio150_6lm.lef}
read_verilog ../5_Physical_Design/5_Routing/FSM_chip_postRoute_withPG.v
set_top_module FSM_chip
read_spef ../5_Physical_Design/5_Routing/FSM_chip_postRoute.spef
read_sdc ../5_Physical_Design/5_Routing/FSM_chip_postRoute.sdc
set_analysis_mode -analysisType onChipVariation
set_analysis_mode -cppr true
set_delay_cal_mode -siAware true
set_si_mode -enable_delay_report true
set_si_mode -enable_glitch_report true
set_si_mode -enable_glitch_propagation true
update_timing -full
report_timing
report_timing -late
report_timing -early
write_sdf -version 2.1 -edges noedge -recrem split -setuphold merge_when_paired \
          -recompute_parallel_arcs FSM_postTiming.sdf
check_design -type timing -out_file reports/check_design.rpt
check_timing -verbose                > ${reportDir}/check_timing.rpt
report_annotated_parasitics > reports/annotated.rpt
report_analysis_coverage             > ${reportDir}/coverage.rpt
report_clocks                        > ${reportDir}/clocks.rpt
report_case_analysis                 > ${reportDir}/case_analysis.rpt
report_inactive_arcs                 > ${reportDir}/inactive_arcs.rpt
report_constraint -all_violators > reports/allviol.rpt
report_analysis_summary              > ${reportDir}/analysis_summary.rpt
report_timing -path_type summary_slack_only -late -max_paths 5 \
                                     > ${reportDir}/start_end_slack.rpt
report_timing -late  -max_paths 50 -nworst 1 -path_group clk \
                                     > ${reportDir}/ext_clk_setup.rpt
report_timing -early -max_paths 50 -nworst 1 -path_group clk \
                                     > ${reportDir}/ext_clk_hold.rpt
report_timing -path_type end_slack_only                              \
                                     > ${reportDir}/setup_1.rpt
report_timing -path_type end_slack_only -early                       \
                                     > ${reportDir}/hold_1.rpt
report_timing -late  -max_paths 100  > ${reportDir}/setup_100.rpt
report_timing -early -max_paths 100  > ${reportDir}/hold_100.rpt
