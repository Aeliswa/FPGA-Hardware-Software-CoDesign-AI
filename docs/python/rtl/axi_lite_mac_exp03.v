module axi_lite_mac (
    input wire clk,
    input wire resetn,

    // AXI Write Address Channel
    input wire [5:0] s_axi_awaddr,
    input wire s_axi_awvalid,
    output wire s_axi_awready,

    // AXI Write Data Channel
    input wire [31:0] s_axi_wdata,
    input wire [3:0] s_axi_wstrb,
    input wire s_axi_wvalid,
    output wire s_axi_wready,

    // AXI Write Response Channel
    output reg [1:0] s_axi_bresp,
    output reg s_axi_bvalid,
    input wire s_axi_bready,

    // AXI Read Address Channel
    input wire [5:0] s_axi_araddr,
    input wire s_axi_arvalid,
    output wire s_axi_arready,

    // AXI Read Data Channel
    output reg [31:0] s_axi_rdata,
    output reg [1:0] s_axi_rresp,
    output reg s_axi_rvalid,
    input wire s_axi_rready
);

    localparam ADDR_CONTROL = 6'h00;
    localparam ADDR_INPUT_A = 6'h04;
    localparam ADDR_INPUT_B = 6'h08;
    localparam ADDR_INPUT_C = 6'h0C;
    localparam ADDR_STATUS  = 6'h10;
    localparam ADDR_RESULT  = 6'h14;

    reg [7:0] input_a;
    reg [7:0] input_b;
    reg [15:0] input_c;
    reg [16:0] result;
    reg done;

    // Independently captured write channels
    reg aw_pending;
    reg [5:0] awaddr_reg;

    reg w_pending;
    reg [31:0] wdata_reg;
    reg [1:0] wstrb_reg;

    wire aw_handshake;
    wire w_handshake;

    wire write_address_available;
    wire write_data_available;

    wire [5:0] write_address;
    wire [31:0] write_data;
    wire [1:0] write_strobe;

    wire [15:0] product;

    assign s_axi_awready = resetn && !aw_pending && !s_axi_bvalid;
    assign s_axi_wready  = resetn && !w_pending && !s_axi_bvalid;

    assign s_axi_arready = resetn && !s_axi_rvalid;

    assign aw_handshake = s_axi_awvalid && s_axi_awready;
    assign w_handshake  = s_axi_wvalid && s_axi_wready;

    assign write_address_available = aw_pending || aw_handshake;
    assign write_data_available = w_pending || w_handshake;

    assign write_address =
        aw_pending ? awaddr_reg : s_axi_awaddr;

    assign write_data =
        w_pending ? wdata_reg : s_axi_wdata;

    assign write_strobe =
        w_pending ? wstrb_reg : s_axi_wstrb[1:0];

    assign product = input_a * input_b;

    always @(posedge clk) begin

        if (!resetn) begin

            aw_pending <= 0;
            awaddr_reg <= 0;

            w_pending <= 0;
            wdata_reg <= 0;
            wstrb_reg <= 0;

            s_axi_bvalid <= 0;
            s_axi_bresp <= 0;

            s_axi_rvalid <= 0;
            s_axi_rdata <= 0;
            s_axi_rresp <= 0;

            input_a <= 0;
            input_b <= 0;
            input_c <= 0;
            result <= 0;
            done <= 0;

        end else begin

            // Capture write address independently
            if (aw_handshake) begin
                awaddr_reg <= s_axi_awaddr;
                aw_pending <= 1;
            end

            // Capture write data independently
            if (w_handshake) begin
                wdata_reg <= s_axi_wdata;
                wstrb_reg <= s_axi_wstrb[1:0];
                w_pending <= 1;
            end

            // Execute write after both channels are available
            if (write_address_available &&
                write_data_available &&
                !s_axi_bvalid) begin

                case (write_address)

                    ADDR_INPUT_A: begin
                        if (write_strobe[0])
                            input_a <= write_data[7:0];
                    end

                    ADDR_INPUT_B: begin
                        if (write_strobe[0])
                            input_b <= write_data[7:0];
                    end

                    ADDR_INPUT_C: begin
                        if (write_strobe[0])
                            input_c[7:0] <= write_data[7:0];

                        if (write_strobe[1])
                            input_c[15:8] <= write_data[15:8];
                    end

                    ADDR_CONTROL: begin
                        if (write_strobe[0] && write_data[0]) begin
                            result <= {1'b0, product} +
                                      {1'b0, input_c};
                            done <= 1;
                        end
                    end

                    default: begin
                    end

                endcase

                aw_pending <= 0;
                w_pending <= 0;

                s_axi_bvalid <= 1;
                s_axi_bresp <= 2'b00;

            end

            // Write response handshake
            if (s_axi_bvalid && s_axi_bready)
                s_axi_bvalid <= 0;

            // Read address and data channel
            if (s_axi_arvalid && s_axi_arready) begin

                case (s_axi_araddr)

                    ADDR_INPUT_A:
                        s_axi_rdata <= {24'd0, input_a};

                    ADDR_INPUT_B:
                        s_axi_rdata <= {24'd0, input_b};

                    ADDR_INPUT_C:
                        s_axi_rdata <= {16'd0, input_c};

                    ADDR_STATUS:
                        s_axi_rdata <= {31'd0, done};

                    ADDR_RESULT:
                        s_axi_rdata <= {15'd0, result};

                    default:
                        s_axi_rdata <= 32'd0;

                endcase

                s_axi_rvalid <= 1;
                s_axi_rresp <= 2'b00;

            end

            // Read response handshake
            if (s_axi_rvalid && s_axi_rready)
                s_axi_rvalid <= 0;

        end
    end

endmodule

