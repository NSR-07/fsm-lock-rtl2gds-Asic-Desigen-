#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Thu Jul  9 12:15:50 2026                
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
set init_design_netlisttype Verilog
set init_verilog ./FSM_chip_final.v
set init_top_cell FSM_chip
set init_lef_file {
	../../library/tsl180l6.lef 
	../../library/tsl18fs120_scl.lef 
	../../library/tsl18cio150_6lm.lef}
set init_io_file ./FSM_chip.io
set init_mmmc_file ./FSM_chip.view
set init_gnd_net {VSS_CORE VSSO_CORE}
set init_pwr_net {VDD_CORE VDDO_CORE}
set floorplan_default_site CoreSite
save_global FSM_chip_chip.globals
setDesignMode -process 180
init_design
checkUnique -verbose
check_timing -verbose
checkDesign -all > ./FSM_chip_design.rpt
reportGateCount -hinst FSM_chip -level 10 -outfile ./FSM_chip_gatecount.rpt
reportNetStat > ./FSM_chip_netcount.rpt
saveDesign ./FSM_chip_importdesign.enc
setPreference ConstraintUserYGrid 0.005
setPreference ConstraintUserXGrid 0.005
setFPlanMode -snapCoreGrid userDefine -user_define_grid {0 0 0.005 0.005}
floorPlan -site CoreSite -d 1000 1000 100 100 100 100
add_tracks -honor_pitch
checkFPlan -outFile ./FSM_chip_floorplan.rpt
saveDesign ./FSM_chip_floorplan.enc
addIoFiller -prefix FILLER -cell {pfeed30000 pfeed10000 pfeed02000 pfeed01000 pfeed00540 pfeed00120 pfeed00040}
addIoFiller -fillAnyGap -prefix FILLER -cell pfeed00010
verify_drc > ./FSM_chip.drc.rpt
verifyConnectivity -type all -connLoop -error 10000 -warning 5000
timeDesign -prePlace -outDir ./FSM_chip_timing.rpt
saveDesign ./FSM_chip_fp_filler.enc
fit
