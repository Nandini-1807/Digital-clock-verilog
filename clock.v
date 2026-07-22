module clock(
    input clk,
    input rst,
    output [6:0] seg
);

wire one_sec;
wire [5:0] sec;
wire [5:0] min;
wire [4:0] hr;

clock_divider cd(
    .clk(clk),
    .rst(rst),
    .one_sec(one_sec)
);

counter cnt(
    .clk(one_sec),
    .rst(rst),
    .sec(sec),
    .min(min),
    .hr(hr)
);

seven_segment ss(
    .num(sec % 10),
    .seg(seg)
);

endmodule
