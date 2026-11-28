module dp_ram(
    input       i_clk ,
    input [1:0] i_key 
);
wire [1:0] w_button;
reg [1:0] r_button;
genvar i;
generate
    for(i = 0;i < 2;i = i + 1) begin:button_filter_gen
        button_filter button_filter_u0(
            .i_clk    (i_clk      ),
            .i_button (i_key[i]    ),
            .o_button (w_button[i]   )
        );
    end

endgenerate
reg  r_wr_tri=0;
reg  r_rd_tri=0;
always@(posedge i_clk)
begin
    if(r_wr_tri || ~w_button[0])
       r_wr_tri <= 1;
    else
       r_wr_tri <= r_wr_tri;
end
always@(posedge i_clk)
begin
    if(r_rd_tri || r_wr_tri &&  ~w_button[1])
       r_rd_tri <= 1;
    else
       r_rd_tri <= r_rd_tri;
end
reg        r_wr_en  =0;
reg [9: 0] r_wr_addr=0;
reg [7: 0] r_wr_data=0;
reg [9: 0] r_rd_addr=0;
wire [7: 0] w_rd_data;
always@(posedge i_clk)
begin
    if(r_wr_addr == 1023)
        r_wr_addr <= r_wr_addr;
    else if(r_wr_en)
        r_wr_addr <= r_wr_addr + 1;
    else
        r_wr_addr <= 0;
end
always@(posedge i_clk)
begin
    if(r_wr_en)
        r_wr_data <= r_wr_data + 1;
    else
        r_wr_data <= 0;
end
always@(posedge i_clk)
begin
    if(r_rd_addr == 1023)
        r_rd_addr <= r_rd_addr;
    else if(r_rd_tri)
        r_rd_addr <= r_rd_addr + 1;
end
always@(posedge i_clk)
begin
    if(r_wr_addr == 1023)
        r_wr_en <= 0;
    else if(r_wr_tri)
        r_wr_en <= 1;
end
blk_mem_gen_0 blk_mem_gen_0 (
  .clka     (i_clk    ),   
  .ena      (r_wr_tri ),     
  .wea      (r_wr_en  ),     
  .addra    (r_wr_addr), 
  .dina     (r_wr_data),   
  .douta    (), 
  .clkb     (i_clk    ),   
  .enb      (r_rd_tri ),     
  .web      (0        ),     
  .addrb    (r_rd_addr), 
  .dinb     (0        ),   
  .doutb    (w_rd_data)  
);
ila_0 ila_0 (
	.clk(i_clk), // input wire clk
	.probe0({
    r_wr_tri ,
    r_wr_en  ,
    r_wr_addr,
    r_wr_data,
    r_rd_tri,
    r_rd_addr,
    w_rd_data
  }) // input wire [63:0] probe0
);

endmodule