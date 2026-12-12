`timescale 1ns / 1ps
module syn_modn_counter #(
    parameter N = 30,                // counts 0 to N-1 (N >= 2)
    parameter W = $clog2(N)          // bits needed for 0..N-1
)(
    input  wire         clk,
    input  wire         rst,         // synchronous, active high
    output reg  [W-1:0] q
);
    always @(posedge clk) begin
        if (rst)            q <= {W{1'b0}};
        else if (q == N-1)  q <= {W{1'b0}};
        else                q <= q + 1'b1;
    end
endmodule