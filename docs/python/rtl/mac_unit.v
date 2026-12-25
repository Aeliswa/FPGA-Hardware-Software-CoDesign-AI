
module mac_unit (
    input  wire [7:0]  A,
    input  wire [7:0]  B,
    input  wire [15:0] C,
    output wire [16:0] Y
);

    wire [15:0] product;

    assign product = A * B;
    assign Y = {1'b0, product} + {1'b0, C};

endmodule
