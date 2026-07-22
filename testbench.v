`timescale 1ns/1ps

module testbench;

reg clk;
reg rst;
wire [6:0] seg;

digital_clock uut(
    .clk(clk),
    .rst(rst),
    .seg(seg)
);

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin
    rst = 1;
    #20 rst = 0;

    #1000;
    $finish;
end

endmodule
