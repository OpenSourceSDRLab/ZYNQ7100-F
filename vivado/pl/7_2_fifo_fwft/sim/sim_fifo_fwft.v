`timescale 1ns / 1ns
module sim_fifo_fwft();

reg clk;
reg [7:0] r_wr_data = 0;
reg       r_wr_en  ;
reg       r_rd_en  ;
wire[7:0] w_rd_data;
wire      w_full   ;
wire      w_empty  ;
initial begin
    clk = 0;
    r_rd_en = 0;
    r_wr_en = 0;
end
always#5 clk = ~clk;
always@(posedge clk)
begin
    if(w_empty)
        r_rd_en <= 0;
    else if(!w_empty)
        r_rd_en <= 1;
    else
        r_rd_en <= r_rd_en;
end
always@(posedge clk)
begin
    if(w_full)
        r_wr_en <= 0;
    else if(!w_full)
        r_wr_en <= 1;
    else
        r_wr_en <= r_wr_en;
end
always@(posedge clk)
begin
    if(r_wr_en)
        r_wr_data <= r_wr_data + 1;
end
fifo_fwft fifo_fwft_u0 (
  .clk    (clk      ), 
  .din    (r_wr_data), 
  .wr_en  (r_wr_en  ), 
  .rd_en  (r_rd_en  ), 
  .dout    (w_rd_data), 
  .full    (w_full   ), 
  .empty  (w_empty  )  
);
endmodule 
