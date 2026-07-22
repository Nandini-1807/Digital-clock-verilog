module clock_divider(
    input clk,
    input rst,
    output reg one_sec
);

reg [25:0] count;

always @(posedge clk or posedge rst)
begin
    if(rst)
    begin
        count <= 0;
        one_sec <= 0;
    end
    else if(count == 49999999)
    begin
        count <= 0;
        one_sec <= ~one_sec;
    end
    else
        count <= count + 1;
end

endmodule
