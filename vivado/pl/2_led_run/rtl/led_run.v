module led_run(
    input        i_clk ,
    output [3:0] o_led
);
reg [3: 0]ro_led = 4'b0001;
reg [31:0]r_cnt  = 32'd0;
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
    if(r_cnt == P_MAX_CNT - 1 && ro_led == 4'b1000)
        ro_led <= 4'b0001;
    else if(r_cnt == P_MAX_CNT - 1)
        ro_led <= ro_led << 1;
    else
        ro_led <= ro_led;
end
endmodule