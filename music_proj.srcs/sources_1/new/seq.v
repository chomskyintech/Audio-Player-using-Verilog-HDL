// File: seq.v
`timescale 1 ns / 1 ps

module seq #(
    parameter integer ADDR_WIDTH  = 15,              // matches ROM addr bits
    parameter integer LAST_ADDR   = (1<<15) - 1,     // last ROM address
    parameter integer SYS_CLK_HZ  = 50_000_000,      // 50 MHz clock
    parameter integer FS_HZ       = 44_100,          // sample rate
    parameter integer ACC_WIDTH   = 32
)(
    input  wire                     clk,         // 50 MHz clock
    input  wire                     rst,         // async reset
    input  wire                     init_async,  // start button (asynchronous)
    output reg  [ADDR_WIDTH-1:0]    addr,        // ROM address
    output reg                      playing,     // 1 = playback active
    output reg                      ce_fs        // sample pulse (debug)
);

    // ------------------------------
    // Sync init and detect rising edge
    // ------------------------------
    reg s0, s1, s2;
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            s0 <= 0; s1 <= 0; s2 <= 0;
        end else begin
            s0 <= init_async;
            s1 <= s0;
            s2 <= s1;
        end
    end

    wire init_rise = s1 & ~s2;

    // ------------------------------
    // Fractional sample-rate generator
    // ------------------------------
    localparam integer PHASE_INC =
        (FS_HZ * (1<<ACC_WIDTH) + (SYS_CLK_HZ/2)) / SYS_CLK_HZ;

    reg [ACC_WIDTH:0] acc;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            acc   <= 0;
            ce_fs <= 0;
        end else begin
            {ce_fs, acc[ACC_WIDTH-1:0]} <= acc[ACC_WIDTH-1:0] + PHASE_INC[ACC_WIDTH-1:0];
        end
    end

    // ------------------------------
    // Address counter / playback control
    // ------------------------------
    always @(posedge clk or posedge rst) begin
        if (rst) begin
            addr    <= 0;
            playing <= 0;
        end else begin
            if (init_rise) begin
                addr    <= 0;
                playing <= 1;
            end else if (playing && ce_fs) begin
                if (addr == LAST_ADDR) begin
                    playing <= 0;
                end else begin
                    addr <= addr + 1;
                end
            end
        end
    end

endmodule


