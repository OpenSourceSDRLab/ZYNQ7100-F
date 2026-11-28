module LED(
    input        i_clk,
    output [3:0] o_led
);
reg [3: 0]ro_led=4'b1111;
reg [31:0]r_cnt =0;
localparam P_MAX_CNT = 50_000_000/2;
assign o_led = ro_led;
always@(posedge i_clk)
begin
    if(r_cnt == P_MAX_CNT - 1)
        r_cnt <= 0;
    else 
        r_cnt <= r_cnt + 1;
end
always@(posedge i_clk)
begin 
    if(r_cnt == P_MAX_CNT - 1)
        ro_led <= ~ro_led;
    else
        ro_led <= ro_led;
end
endmodule