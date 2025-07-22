// module count4(
// 	input clk,
// 	input enable,
// 	input load,
// 	input [3:0] d,
// 	output reg [3:0] Q
// );

module top_module (
    input clk,
    input reset,
    input enable,
    output [3:0] Q,
    output c_enable,
    output c_load,
    output [3:0] c_d
);

count4 the_counter (clk, c_enable, c_load, c_d, Q);

always @(*) begin
    c_enable = enable;
    c_load = reset || (enable && Q == 4'b1100);
    c_d = 4'b0001;
end

endmodule
