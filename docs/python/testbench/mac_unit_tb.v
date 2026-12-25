`timescale 1ns/1ps

module mac_unit_tb;

    reg  [7:0]  A;
    reg  [7:0]  B;
    reg  [15:0] C;
    wire [16:0] Y;

    integer passed;
    integer failed;

    mac_unit uut (
        .A(A),
        .B(B),
        .C(C),
        .Y(Y)
    );

    initial begin

        passed = 0;
        failed = 0;

        $display("Starting Automated MAC Verification");

        A = 8'd4; B = 8'd5; C = 16'd3;
        #10;
        check_result(17'd23);

        A = 8'd10; B = 8'd6; C = 16'd4;
        #10;
        check_result(17'd64);

        A = 8'd15; B = 8'd8; C = 16'd10;
        #10;
        check_result(17'd130);

        $display("--------------------------------");
        $display("TOTAL PASSED: %0d", passed);
        $display("TOTAL FAILED: %0d", failed);
        $display("--------------------------------");

        if (failed == 0)
            $display("FINAL RESULT: ALL TESTS PASSED");
        else
            $display("FINAL RESULT: VERIFICATION FAILED");

        $finish;

    end

    task check_result;
        input [16:0] expected;

        begin
            if (Y === expected) begin
                passed = passed + 1;
                $display("PASS: Expected=%0d, Actual=%0d",
                         expected, Y);
            end
            else begin
                failed = failed + 1;
                $display("FAIL: Expected=%0d, Actual=%0d",
                         expected, Y);
            end
        end
    endtask

endmodule
