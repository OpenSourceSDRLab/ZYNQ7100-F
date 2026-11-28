module button_filter(
    input  i_clk    ,
    input  i_button ,
    output o_button
);
reg r_button_1d = 1;
reg r_button_2d = 1;
reg ro_button  = 1;
reg [15:0] r_cnt;

localparam P_40MS_CNT = 20000000;
assign o_button = ro_button;
always@(posedge i_clk)
begin
    if(r_button_1d != r_button_2d)
        r_cnt <= P_40MS_CNT - 1;
    else if(r_cnt > 0)
        r_cnt <= r_cnt - 1;
    else
        r_cnt <= r_cnt;
end
always@(posedge i_clk)
begin
    r_button_1d <= i_button;
    r_button_2d <= r_button_1d;

end
always@(posedge i_clk)
begin
    if(r_cnt == 1)
        ro_button <= r_button_2d;
end


endmodule