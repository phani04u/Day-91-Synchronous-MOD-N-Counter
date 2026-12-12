`timescale 1ns / 1ps
module syn_modn_counter_tb;

    parameter  N = 30;
    localparam W = $clog2(N);

    reg          clk;
    reg          rst;
    wire [W-1:0] q;
    // Device under test
    syn_modn_counter #(.N(N)) UUT (
        .clk(clk),
        .rst(rst),
        .q(q)
    );
    // Clock: period 10 ns, rising edges at 5, 15, 25 ...
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end

    // Reset: ON at the edge at 5 ns, OFF before the edge at 15 ns
    initial begin
        rst = 1;
        #12 rst = 0;
        #(2*N*10 + 20);              // 2 full counts plus margin
        $finish;
    end
endmodule