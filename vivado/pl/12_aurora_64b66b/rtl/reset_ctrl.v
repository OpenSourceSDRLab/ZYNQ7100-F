
module reset_ctrl (
	input	wire		initclk,
	input   wire        fpga_rst_n,
	input	wire		channelup,
	input	wire		laneup,
	output	reg  		reset,
	output	reg  		gt_reset
);


parameter  RST_TIME    =   100000000;
      
reg 	[31:0]	rst_cnt=0;
(*ASYNC_REG="TRUE"*)reg 	[4:0]	link_ready=0;
(*ASYNC_REG="TRUE"*)reg   [4:0] rstn_pipe=0;


always @ (posedge initclk) begin
		link_ready<={link_ready[3:0],channelup&laneup};
		rstn_pipe <= {rstn_pipe[3:0],fpga_rst_n};
end

 always @ (posedge initclk) begin
  if (link_ready[4:3] == 2'b10) begin
  	rst_cnt <='d0;
  end
  else if (rstn_pipe[4] == 1'b0) begin
  	rst_cnt <='d0;
  end
  else if(rst_cnt <= (RST_TIME + 4096))begin
  	rst_cnt<=rst_cnt + 1'b1;
  end
 end

always @ (posedge initclk) begin
	if(rst_cnt == 'd1024)
		gt_reset <= 1'b1;
	else if (rst_cnt == (RST_TIME + 256)) begin
		gt_reset <= 1'b0;
	end
end

always @ (posedge initclk) begin
	if(rst_cnt == 'd1)
		reset <= 1'b1;
	else if (rst_cnt == (RST_TIME + 4096)) begin
		reset <= 1'b0;
	end
end

endmodule