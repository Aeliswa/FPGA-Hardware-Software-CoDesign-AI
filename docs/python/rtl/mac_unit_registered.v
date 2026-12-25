module mac_unit_registered (
    input  wire        clk,
    input  wire        reset,
    input  wire [7:0]  A,
    input  wire [7:0]  B,
    input  wire [15:0] C,
    output reg  [16:0] Y
);

    wire [15:0] product;

    assign product = A * B;

    always @(posedge clk) begin
        if (reset)
            Y <= 17'd0;
        else
            Y <= {1'b0, product} + {1'b0, C};
    end

endmodule


MAC unit is combinational: it produces the result directly from its inputs.
Now we'll create a registered version that captures the result on a clock edge.
