  reg     [7:0] rom_data;

  always @(posedge clk)
  begin
    case (rom_addr)
      16'h   0: rom_data = 8'h31;
      16'h   1: rom_data = 8'h32;
      16'h   2: rom_data = 8'h33;
      16'h   3: rom_data = 8'h34;
      default : rom_data = 8'h 0;
    endcase
  end
