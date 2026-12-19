module FSM_chip (
    input  clk_pad,
    input  rst_pad,
    input  din_pad,
    output unlock_pad
);

    wire clk, rst_n, din, unlock;

    FSM u_FSM (
        .clk    (clk),
        .rst_n  (rst_n),
        .din    (din),
        .unlock (unlock)
    );

    pc3d01 u_pad_clk (
        .PAD (clk_pad),
        .CIN (clk)
    );

    pc3d01 u_pad_rst (
        .PAD (rst_pad),
        .CIN (rst_n)
    );

    pc3d01 u_pad_din (
        .PAD (din_pad),
        .CIN (din)
    );

    pc3o01 u_pad_unlock (
        .I   (unlock),
        .PAD (unlock_pad)
    );

endmodule
