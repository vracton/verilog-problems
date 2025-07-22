// module bcdcount (
// 	input clk,
// 	input reset,
// 	input enable,
// 	output reg [3:0] Q
// );

module top_module (
    input clk,
    input reset,
    output OneHertz,
    output [2:0] c_enable,
    output [3:0] c1, c2, c3
);

bcdcount counter0 (clk, reset, c_enable[0], c1);
bcdcount counter1 (clk, reset, c_enable[1], c2);
bcdcount counter2 (clk, reset, c_enable[2], c3);

always @(*) begin
    c_enable[0] = 1'b1;
    c_enable[1] = c1==4'b1001;
    c_enable[2] = c1==4'b1001&&c2==4'b1001;
    OneHertz = c1==4'b1001&&c2==4'b1001&&c3==4'b1001;
end

endmodule