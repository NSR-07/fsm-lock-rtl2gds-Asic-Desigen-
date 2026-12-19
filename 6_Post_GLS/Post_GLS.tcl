xrun \
    -v tsl18fs120_scl_ss.v \
    -v tsl18cio150_max.v \
    FSM_chip_postRoute_withPG.v \
    FSM_tb.sv \
    -top FSM_tb \
    -access +rwc \
    -timescale 1ns/1ps \
    -log gls_post_layout.log
