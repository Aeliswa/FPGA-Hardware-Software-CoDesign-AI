`timescale 1ns/1ps

module mac_unit_tb;

    reg  [7:0]  A;
    reg  [7:0]  B;
    reg  [15:0] C;
    wire [16:0] Y;

    mac_unit uut (
        .A(A),
        .B(B),
        .C(C),
        .Y(Y)
    );

    initial begin

        $display("Starting MAC Unit Verification");

        // Test 1
        A = 8'd4;
        B = 8'd5;
        C = 16'd3;
        #10;
        $display("Test 1: Y = %d", Y);

        if (Y !== 17'd23)
            $display("TEST 1 FAILED");
        else
            $display("TEST 1 PASSED");

        // Test 2
        A = 8'd10;
        B = 8'd6;
        C = 16'd4;
        #10;
        $display("Test 2: Y = %d", Y);

        if (Y !== 17'd64)
            $display("TEST 2 FAILED");
        else
            $display("TEST 2 PASSED");

        // Test 3
        A = 8'd15;
        B = 8'd8;
        C = 16'd10;
        #10;
        $display("Test 3: Y = %d", Y);

        if (Y !== 17'd130)
            $display("TEST 3 FAILED");
        else
            $display("TEST 3 PASSED");

        $display("MAC UNIT VERIFICATION COMPLETED");

        $finish;
    end

endmodule
