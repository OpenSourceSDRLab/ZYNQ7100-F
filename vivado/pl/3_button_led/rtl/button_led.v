module button_led(
    input  i_clk    ,
    input  [3:0] i_button ,
    output [3:0] o_led
);
wire [3:0]  w_button;
genvar i;
generate
    for(i = 0;i < 4;i = i + 1) begin:button_filter_gen
        button_filter button_filter_u0(
            .i_clk    (i_clk      ),
            .i_button (i_button[i]    ),
            .o_button (w_button[i]   )
        );
        assign o_led[i] = ~w_button[i];
    end
endgenerate

endmodule