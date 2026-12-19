(globals
 version = 3
 io_order = default
)
(iopad
 (top
 (inst name="u_pvdi_VDD"   place_status=placed )
 (inst name="u_pvda_VDDO"  place_status=placed )
 )
 (bottom
 (inst name="u_pv0i_VSS"   place_status=placed )
 (inst name="u_pv0a_VSSO"  place_status=placed )
 )
 (left
 (inst name="u_pad_clk"    place_status=placed )
 (inst name="u_pad_rst"    place_status=placed )
 (inst name="u_pad_din"    place_status=placed )
 )
 (right
 (inst name="u_pad_unlock" place_status=placed )
 )
 (topleft
 (inst name="corner_1"
 cell = pfrelr
 place_status = fixed
 orientation = R180
 )
 )
 (topright
 (inst name="corner_2"
 cell = pfrelr
 place_status = fixed
 orientation = R90
 )
 )
 (bottomright
 (inst name="corner_3"
 cell = pfrelr
 place_status = fixed
 orientation = R0
 )
 )
 (bottomleft
 (inst name="corner_4"
 cell = pfrelr
 place_status = fixed
 orientation = R270
 )
 )
)

