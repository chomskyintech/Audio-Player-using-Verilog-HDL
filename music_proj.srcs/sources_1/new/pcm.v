// File: pcm.v
`timescale 1 ns / 1 ps

module pcm (
    input  wire clk,   // 50 MHz from TB / board
    input  wire rst,   // async reset
    input  wire init,  // start trigger
    output wire aud    // audio bitstream
);

    // ROM address width
    localparam ADDR_WIDTH = 15;
    localparam LAST_ADDR  = (1<<15) - 1;

    wire [ADDR_WIDTH-1:0] addr;
    wire playing;
    wire ce_fs;
    wire [7:0] rom_dout;

    // SEQUENCER
    seq #(
        .ADDR_WIDTH (ADDR_WIDTH),
        .LAST_ADDR  (LAST_ADDR),
        .SYS_CLK_HZ (50_000_000),
        .FS_HZ      (44_100)
    ) u_seq (
        .clk        (clk),
        .rst        (rst),
        .init_async (init),
        .addr       (addr),
        .playing    (playing),
        .ce_fs      (ce_fs)
    );

    // ROM FROM YOUR LAB
    rom u_rom (
        .addr (addr),
        .dout (rom_dout),
        .clk  (clk),
        .rst  (rst)
    );

    // MUTE when not playing
    wire signed [7:0] sample = playing ? $signed(rom_dout) : 8'sd0;

    // DELTA-SIGMA DAC FROM LAB
    dac u_dac (
        .sample (sample),
        .analog (aud),
        .clk    (clk),
        .rst    (rst)
    );

endmodule


