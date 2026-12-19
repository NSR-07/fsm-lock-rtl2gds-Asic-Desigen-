
//input ports
add mapped point clk_pad clk_pad -type PI PI
add mapped point rst_pad rst_pad -type PI PI
add mapped point din_pad din_pad -type PI PI

//output ports
add mapped point unlock_pad unlock_pad -type PO PO

//inout ports




//Sequential Pins
add mapped point u_FSM/unlock/q u_FSM/unlock_reg/Q -type DFF DFF
add mapped point u_FSM/present_state[1]/q u_FSM/present_state_reg[1]/Q -type DFF DFF
add mapped point u_FSM/present_state[0]/q u_FSM/present_state_reg[0]/Q -type DFF DFF



//Black Boxes



//Empty Modules as Blackboxes
