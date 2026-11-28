`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2024/11/06 20:55:13
// Design Name: 
// Module Name: aurora_test_data
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module aurora_test_data(

    input         user_clk_out   ,
    input         user_reset_out,
    input         m_axis_tready  ,
    output        m_axis_tvalid  ,
    output [63:0] m_axis_tdata
);

reg [63:0]r_test_data;


assign m_axis_tvalid = m_axis_tready;
assign m_axis_tdata  = r_test_data;


always@(posedge user_clk_out)
begin
    if(user_reset_out)
        r_test_data <= 0;
    else if(r_test_data == 1023 && m_axis_tvalid)
        r_test_data <= 0;
    else if(m_axis_tvalid)
        r_test_data <= r_test_data + 1;
end



endmodule
