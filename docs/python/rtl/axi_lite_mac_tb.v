module axi_lite_mac_tb;

    reg clk = 0;
    reg resetn = 0;

    reg [5:0] awaddr = 0;
    reg awvalid = 0;
    wire awready;

    reg [31:0] wdata = 0;
    reg [3:0] wstrb = 4'b1111;
    reg wvalid = 0;
    wire wready;

    wire [1:0] bresp;
    wire bvalid;
    reg bready = 0;

    reg [5:0] araddr = 0;
    reg arvalid = 0;
    wire arready;

    wire [31:0] rdata;
    wire [1:0] rresp;
    wire rvalid;
    reg rready = 0;

    // DUT
    axi_lite_mac dut (
        .clk(clk),
        .resetn(resetn),
        .s_axi_awaddr(awaddr),
        .s_axi_awvalid(awvalid),
        .s_axi_awready(awready),
        .s_axi_wdata(wdata),
        .s_axi_wstrb(wstrb),
        .s_axi_wvalid(wvalid),
        .s_axi_wready(wready),
        .s_axi_bresp(bresp),
        .s_axi_bvalid(bvalid),
        .s_axi_bready(bready),
        .s_axi_araddr(araddr),
        .s_axi_arvalid(arvalid),
        .s_axi_arready(arready),
        .s_axi_rdata(rdata),
        .s_axi_rresp(rresp),
        .s_axi_rvalid(rvalid),
        .s_axi_rready(rready)
    );

    always #5 clk = ~clk;

    // Standard write operation
    task write_register;
        input [5:0] address;
        input [31:0] data;
        begin
            @(negedge clk);
            awaddr = address;
            awvalid = 1;
            wdata = data;
            wvalid = 1;

            wait (awready && wready);
            @(posedge clk);
            @(negedge clk);

            awvalid = 0;
            wvalid = 0;

            wait (bvalid);

            bready = 1;
            @(posedge clk);
            @(negedge clk);
            bready = 0;
        end
    endtask

    // Standard read operation
    task read_register;
        input [5:0] address;
        reg [31:0] read_value;
        begin
            @(negedge clk);
            araddr = address;
            arvalid = 1;

            wait (arready);
            @(posedge clk);
            @(negedge clk);
            arvalid = 0;

            wait (rvalid);
            read_value = rdata;

            $display("READ address=%h data=%h",
                     address, read_value);

            rready = 1;
            @(posedge clk);
            @(negedge clk);
            rready = 0;
        end
    endtask

    // AW channel arrives before W channel
    task write_address_first;
        begin
            @(negedge clk);
            awaddr = 6'h04;
            awvalid = 1;

            wait (awready);
            @(posedge clk);
            @(negedge clk);
            awvalid = 0;

            @(negedge clk);
            wdata = 32'd11;
            wvalid = 1;

            wait (wready);
            @(posedge clk);
            @(negedge clk);
            wvalid = 0;

            wait (bvalid);
            bready = 1;
            @(posedge clk);
            @(negedge clk);
            bready = 0;
        end
    endtask

    // W channel arrives before AW channel
    task write_data_first;
        begin
            @(negedge clk);
            wdata = 32'd12;
            wvalid = 1;

            wait (wready);
            @(posedge clk);
            @(negedge clk);
            wvalid = 0;

            @(negedge clk);
            awaddr = 6'h04;
            awvalid = 1;

            wait (awready);
            @(posedge clk);
            @(negedge clk);
            awvalid = 0;

            wait (bvalid);
            bready = 1;
            @(posedge clk);
            @(negedge clk);
            bready = 0;
        end
    endtask

    // Write with selected byte strobes
    task write_register_strobe;
        input [5:0] address;
        input [31:0] data;
        input [3:0] strobe;
        begin
            @(negedge clk);
            awaddr = address;
            awvalid = 1;
            wdata = data;
            wstrb = strobe;
            wvalid = 1;

            wait (awready && wready);
            @(posedge clk);
            @(negedge clk);

            awvalid = 0;
            wvalid = 0;

            wait (bvalid);
            bready = 1;
            @(posedge clk);
            @(negedge clk);

            bready = 0;
            wstrb = 4'b1111;
        end
    endtask

    // Test BVALID response backpressure
    task test_write_response_stall;
        begin
            @(negedge clk);
            awaddr = 6'h04;
            awvalid = 1;
            wdata = 32'd25;
            wvalid = 1;

            wait (awready && wready);
            @(posedge clk);
            @(negedge clk);

            awvalid = 0;
            wvalid = 0;

            wait (bvalid);

            repeat (3) @(posedge clk);

            if (bvalid)
                $display("PASS: BVALID held until BREADY.");
            else
                $fatal(1, "FAIL: BVALID dropped early.");

            @(negedge clk);
            bready = 1;
            @(posedge clk);
            @(negedge clk);
            bready = 0;
        end
    endtask

    // Test RVALID and RDATA backpressure
    task test_read_response_stall;
        begin
            @(negedge clk);
            araddr = 6'h04;
            arvalid = 1;

            wait (arready);
            @(posedge clk);
            @(negedge clk);
            arvalid = 0;

            wait (rvalid);

            repeat (3) @(posedge clk);

            if (rvalid && rdata == 32'd25)
                $display("PASS: RVALID and RDATA held until RREADY.");
            else
                $fatal(1, "FAIL: Read response was not held.");

            @(negedge clk);
            rready = 1;
            @(posedge clk);
            @(negedge clk);
            rready = 0;
        end
    endtask

    // Main verification sequence
    initial begin

        $display("Starting AXI-Lite MAC test...");

        repeat (2) @(posedge clk);
        @(negedge clk);
        resetn = 1;

        // AW before W
        write_address_first();
        read_register(6'h04);

        // W before AW
        write_data_first();
        read_register(6'h04);

        // Configure MAC inputs
        write_register(6'h04, 32'd10);
        write_register(6'h08, 32'd6);
        write_register(6'h0C, 32'd4);

        // Start MAC operation
        write_register(6'h00, 32'd1);

        // Read result and status
        read_register(6'h14);
        read_register(6'h10);

        if (dut.result == 17'd64 && dut.done == 1'b1)
            $display("PASS: AXI-Lite MAC result verified.");
        else
            $fatal(1, "FAIL: Expected result 64.");

        // Byte-strobe verification
        write_register_strobe(6'h0C, 32'h00000000, 4'b1111);
        write_register_strobe(6'h0C, 32'h00000034, 4'b0001);
        write_register_strobe(6'h0C, 32'h00001200, 4'b0010);

        read_register(6'h0C);

        if (dut.input_c == 16'h1234)
            $display("PASS: Byte-strobe verification.");
        else
            $fatal(1, "FAIL: Byte-strobe verification.");

        // Response backpressure tests
        test_write_response_stall();
        test_read_response_stall();

        $display("--------------------------------");
        $display("ALL AXI-LITE TESTS COMPLETED.");
        $display("--------------------------------");

        $finish;

    end

endmodule
