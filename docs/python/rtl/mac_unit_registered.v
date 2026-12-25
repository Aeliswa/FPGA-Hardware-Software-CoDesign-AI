module mac_unit_registered (
    input wire clk,
    input wire reset,
    input wire [7:0] A,
    input wire [7:0] B,
    input wire [15:0] C,
    output reg [16:0] Y
);

    wire [15:0] product;
    wire [16:0] result;

    assign product = A * B;
    assign result = {1'b0, product} + {1'b0, C};

    always @(posedge clk) begin
        if (reset)
            Y <= 17'd0;
        else
            Y <= result;
    end

endmodule
