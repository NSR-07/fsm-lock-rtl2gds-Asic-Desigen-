xrun \
    -v ../library/tsl18fs120_scl_ss.v \
    -v ../library/tsl18cio150_max.v \
    FSM_chip_final.v \
    FSM_tb.sv \
    -top FSM_tb \
    -access +rwc \
    -timescale 1ns/1ps \
    -log gls_pre_layout.log 
