#######################################################
#                                                     
#  Innovus Command Logging File                     
#  Created on Thu Jul  9 15:21:49 2026                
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
restoreDesign /home/vlsi/C2S/FSM_R2G/5_Physical_Design/1_Floorplanning/FSM_chip_fp_filler.enc.dat FSM_chip
setDrawView fplan
encMessage warning 1
encMessage debug 0
globalNetConnect VDD_CORE -type pgpin -pin VDD -all
globalNetConnect VSS_CORE -type pgpin -pin VSS -all
globalNetConnect VDDO_CORE -type pgpin -pin VDDO -all
globalNetConnect VSSO_CORE -type pgpin -pin VSSO -all
globalNetConnect VDD_CORE -type tiehi
globalNetConnect VSS_CORE -type tielo
setAddRingMode -stacked_via_top_layer TOP_M -stacked_via_bottom_layer M1 -via_using_exact_crossover_size 1 -orthogonal_only true -skip_via_on_pin { standardcell } -skip_via_on_wire_shape { noshape }
addRing -nets {VDD_CORE VSS_CORE} -type core_rings -follow core -center 1 -layer {top M5 bottom M5 left TOP_M right TOP_M} -width {top 10 bottom 10 left 10 right 10} -spacing {top 30 bottom 30 left 30 right 30} -offset {top 10 bottom 10 left 10 right 10} -snap_wire_center_to_grid None
setAddStripeMode -spacing_type edge_to_edge -stacked_via_top_layer TOP_M -stacked_via_bottom_layer M1 -via_using_exact_crossover_size false -split_vias false -orthogonal_only true -allow_jog { padcore_ring  block_ring } -skip_via_on_wire_shape {  noshape }
addStripe -nets {VDD_CORE VSS_CORE} -layer TOP_M -direction vertical -width 5 -spacing 5 -set_to_set_distance 220 -start_from left -start_offset 70 -switch_layer_over_obs true -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit TOP_M -padcore_ring_bottom_layer_limit M1 -block_ring_top_layer_limit TOP_M -block_ring_bottom_layer_limit M1 -use_wire_group 0 -snap_wire_center_to_grid None -skip_via_on_pin { standardcell }
addStripe -nets {VDD_CORE VSS_CORE} -layer M5 -direction horizontal -width 3 -spacing 5 -set_to_set_distance 220 -start_from bottom -start_offset 70 -switch_layer_over_obs true -max_same_layer_jog_length 2 -padcore_ring_top_layer_limit TOP_M -padcore_ring_bottom_layer_limit M1 -block_ring_top_layer_limit TOP_M -block_ring_bottom_layer_limit M1 -use_wire_group 0 -snap_wire_center_to_grid None -skip_via_on_pin { standardcell }
setSrouteMode -viaConnectToShape { ring stripe followpin }
sroute -connect { padPin corePin } -layerChangeRange { M1(1) TOP_M(6) } -padPinPortConnect { allPort oneGeom } -padPinTarget { nearestTarget } -corePinTarget { firstAfterRowEnd } -allowJogging 1 -crossoverViaLayerRange { M1(1) TOP_M(6) } -nets {VDD_CORE VSS_CORE} -allowLayerChange 1 -targetViaLayerRange { M1(1) TOP_M(6) }
verifyConnectivity -type all -connLoop -error 10000 -warning 5000 > ./FSM_chip.connectivity.rpt
checkDesign -all > ./FSM_chip_PP_design.rpt
timeDesign -prePlace > ./timing_prePlace.rpt
saveDesign ./FSM_chip_fp_powerplan.enc
clearDrc
zoomBox 29.42900 130.43500 917.34900 925.31300
zoomBox 84.56400 207.62500 839.29700 883.27200
zoomBox 130.69700 274.55500 772.22000 848.85500
zoomBox 168.41600 332.56600 713.71100 820.72100
zoomBox 200.47700 381.87500 663.97800 796.80700
zoomBox 341.51200 469.12700 490.10200 602.14700
zoomBox 352.55500 476.01800 478.85700 589.08500
zoomBox 370.78200 486.69400 462.03500 568.38500
zoomBox 383.62500 494.66900 449.55600 553.69100
zoomBox 388.61500 497.80300 444.65600 547.97200
zoomBox 402.43400 503.81700 436.85100 534.62800
zoomBox 398.48900 502.00200 438.98000 538.25000
zoomBox 358.75400 472.96400 450.01300 554.66000
