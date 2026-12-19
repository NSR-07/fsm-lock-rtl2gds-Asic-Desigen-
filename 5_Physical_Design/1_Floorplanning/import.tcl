########################################################################
##                              IMPORTING DESIGN
########################################################################

set design_mode 180
set init_design_netlisttype {Verilog}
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

## Specifies changes in the handling of different ERROR or WARN messages,
## -no_limit removes any limit on the Error and warning messages in log file.

# set_message -no_limit

## To specifies the process technology value,
## -process Specifies the process technology value (in nm) to set for all the applications.

setDesignMode -process $design_mode

## To initializes a design using the Tcl globals.
## It can be called only if design/library information is not already loaded.

init_design

##################################################################################################
## Reports generation:
## check_timing - It performs a variety of consistency and completeness checks on the timing
##                constraints specified for a design,
## checkDesign  - Checks for missing or inconsistent library and design data at any stage of the
##                design and writes the results to a text report,
## reportGateCount - Reports the size of the imported design, measured in gate counts,
## reportNetStat- Reports statistical data of the design netlist such as number of nets, number of
##                IOs, number of pins in the design and number of terms per net(s),
## saveDesign   - Saves files for design import, floorplan, placement, routing, and power switch
##                state information in the specified directory,
##################################################################################################

checkUnique -verbose

check_timing -verbose

checkDesign -all > ./${init_top_cell}_design.rpt

reportGateCount -hinst FSM_chip -level 10 -outfile ./${init_top_cell}_gatecount.rpt

reportNetStat > ./${init_top_cell}_netcount.rpt

saveDesign ./${init_top_cell}_importdesign.enc
