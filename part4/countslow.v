module top_module (
    input clk,
    input slowena,
    input reset,
    output [3:0] q
);

always @(posedge clk) begin
    q <= reset ? 4'b0 : (slowena ? (q==4'b1001 ? 4'b0 : q+1) : q);
end

endmodule
