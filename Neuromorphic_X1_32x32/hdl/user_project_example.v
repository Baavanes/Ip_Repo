`ifdef USE_POWER_PINS
    `define USE_PG_PIN
`endif

module user_project_example #(parameter WIDTH = 12) (
`ifdef USE_POWER_PINS
    inout VPWR,   // map to on-chip 1.8 V (digital) if available
    inout VGND,   // map to on-chip ground
`endif
    // Wishbone Bus Interface (Slave)
    input         wb_clk_i,             // Wishbone clock input
    input         wb_rst_i,             // Wishbone reset input (active high)
    input         wbs_stb_i,            // Wishbone strobe input
    input         wbs_cyc_i,            // Wishbone cycle input
    input         wbs_we_i,             // Wishbone write enable input (1=write)
    input  [3:0]  wbs_sel_i,            // Wishbone byte lane select
    input  [31:0] wbs_dat_i,            // Wishbone data input
    input  [31:0] wbs_adr_i,            // Wishbone address input
    output        wbs_ack_o,            // Wishbone acknowledge output
    output [31:0] wbs_dat_o             // Wishbone data output
);

    // =========================================================================
    // NVM neuron core <-> “slave fabric” wiring (placeholders/dummies for now)
    // =========================================================================
    wire [31:0] slave_0_dat_i;
    wire [31:0] slave_1_dat_i;
    wire [31:0] slave_2_dat_i;
    wire [31:0] slave_3_dat_i;
    wire [3:0]  slave_ack_i;

    wire        slave_stb_o;
    wire        slave_cyc_o;
    wire        slave_we_o;
    wire [31:0] slave_0_dat_o;
    wire [31:0] slave_1_dat_o;
    wire [31:0] slave_2_dat_o;
    wire [31:0] slave_3_dat_o;

    // For bring-up: tie inputs low; no acks from downstream slaves yet
    assign slave_0_dat_i = 32'h0000_0000;
    assign slave_1_dat_i = 32'h0000_0000;
    assign slave_2_dat_i = 32'h0000_0000;
    assign slave_3_dat_i = 32'h0000_0000;
    assign slave_ack_i   = 4'b0000;

    // =========================================================================
    // Instantiate the NVM Neuron Core (acts as WB slave + master to submacros)
    // =========================================================================
    nvm_neuron_core_64x64 i_nvm_neuron_core_64x64 (
        // Wishbone (from SoC)
        .wb_clk_i     (wb_clk_i),
        .wb_rst_i     (wb_rst_i),
        .wbs_stb_i    (wbs_stb_i),
        .wbs_cyc_i    (wbs_cyc_i),
        .wbs_we_i     (wbs_we_i),
        .wbs_sel_i    (wbs_sel_i),
        .wbs_dat_i    (wbs_dat_i),
        .wbs_adr_i    (wbs_adr_i),
        .wbs_dat_o    (wbs_dat_o),
        .wbs_ack_o    (wbs_ack_o),

        // Downstream slave fabric (to be connected to real macros)
        .slave_0_dat_i (slave_0_dat_i),
        .slave_1_dat_i (slave_1_dat_i),
        .slave_2_dat_i (slave_2_dat_i),
        .slave_3_dat_i (slave_3_dat_i),
        .slave_ack_i   (slave_ack_i),

        .slave_stb_o   (slave_stb_o),
        .slave_cyc_o   (slave_cyc_o),
        .slave_we_o    (slave_we_o),
        .slave_0_dat_o (slave_0_dat_o),
        .slave_1_dat_o (slave_1_dat_o),
        .slave_2_dat_o (slave_2_dat_o),
        .slave_3_dat_o (slave_3_dat_o)
    );

    // =========================================================================
    // Neuromorphic X1 Wishbone Macro
    // Clocks/Resets: use wb_clk_i; user_rst is Active-Low → derive from wb_rst_i
    // Power Pins: map VDDA/VDDC/VSS from top-level if available
    // Scan/Analog: tie-off for digital bring-up; replace with real rails later
    // =========================================================================

    // Derived user clock/reset (you can swap to another clock if needed)
    wire user_clk = wb_clk_i;
    wire user_rst;  // active-low reset required by the X1 block comment
    assign user_rst = wb_rst_i; // invert active-high WB reset

    // Scan/Test
    wire ScanOutCC_w;
    
    wire [31:0] x1_wbs_dat_o;
    wire x1_wbs_ack_o;
    

    Neuromorphic_X1_wb i_wb (
    `ifdef USE_PG_PIN
        .VSS    (VGND),   // analog ground → map to VGND
        .VDDA   (VPWR),   // 1.8 V analog supply → map to VPWR (or vdda domain)
        .VDDC   (VPWR),   // 1.8 V digital core supply → map to VPWR (or vccd)
    `endif

        // Clocks & resets
        .user_clk   (user_clk),     // use wb_clk_i
        .user_rst   (user_rst),
        .wb_clk_i   (wb_clk_i),
        .wb_rst_i   (wb_rst_i),

        // Wishbone inputs (can be shared with top-level WB for simple bring-up)
        .wbs_stb_i  (wbs_stb_i),
        .wbs_cyc_i  (wbs_cyc_i),
        .wbs_we_i   (wbs_we_i),
        .wbs_sel_i  (wbs_sel_i),
        .wbs_dat_i  (wbs_dat_i),
        .wbs_adr_i  (wbs_adr_i),

        // Wishbone outputs (NOTE: shared bus needs an interconnect/arbiter later)
        .wbs_dat_o  (x1_wbs_dat_o),
        .wbs_ack_o  (x1_wbs_ack_o),

        // Scan/Test Pins (tie-offs for digital synthesis bring-up)
        .ScanInCC   (1'b0),
        .ScanInDL   (1'b0),
        .ScanInDR   (1'b0),
        .TM         (1'b0),
        .ScanOutCC  (ScanOutCC_w),

        // Analog Pins (tie-offs for now; REPLACE with real rails in top-level)
        .Iref           (1'b0),  // 100 uA ref (to be provided by analog block)
        .Vcc_read       (1'b0),  // 0.3 V rail
        .Vcomp          (1'b0),  // 0.6 V bias
        .Bias_comp2     (1'b0),  // 0.6 V bias
        .Vcc_wl_read    (1'b0),  // 0.7 V rail
        .Vcc_wl_set     (1'b0),  // 1.8 V rail
        .Vbias          (1'b0),  // 1.8 V analog bias
        .Vcc_wl_reset   (1'b0),  // 2.6 V rail
        .Vcc_set        (1'b0),  // 3.3 V rail
        .Vcc_reset      (1'b0),  // 3.3 V rail
        .Vcc_L          (1'b0),  // 5 V level shifter
        .Vcc_Body       (1'b0)   // 5 V body bias
    );

    // =========================================================================
    // IMPORTANT: Bus Sharing Note
    // =========================================================================
    // In this minimal example, both i_nvm_neuron_core_64x64 and i_neuromorphic_x1_wb
    // are wired directly to the same Wishbone master signals. For a real SoC:
    //   - Add a WB crossbar/decoder/arbiter
    //   - Decode address ranges to direct transactions to each IP
    //   - Mux wbs_dat_o/wbs_ack_o from the selected target onto the shared bus
    //
    // For now, i_nvm_neuron_core_64x64 is driving wbs_dat_o/wbs_ack_o.
    // The X1 block’s wbs_dat_o/wbs_ack_o are left for integration into that mux.

endmodule

