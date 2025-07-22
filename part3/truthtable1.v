module top_module( 
    input x3,
    input x2,
    input x1,
    output f
);

//x3'x2x1', x3'x2x1, x3x2'x1, x3x2x1

assign f = (~x3&x2)|(x3&x1);

endmodule