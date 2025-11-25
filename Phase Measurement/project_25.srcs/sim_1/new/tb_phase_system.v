`timescale 1ns / 1ps
module tb_phase_system();
reg clk_s   = 0;
    reg clk1    = 0;
    reg clk2    = 0;
    reg reset   = 1;
    wire phase_xor;
    wire [15:0] duty_high, duty_low;
    phase_system_top DUT(
        .clk_s(clk_s),
        .clk1(clk1),
        .clk2(clk2),
        .reset(reset),
        .phase_xor(phase_xor),
        .duty_high(duty_high),
        .duty_low(duty_low)
    );
    always #5 clk_s = ~clk_s;
    // Async clocks
    always #7  clk1 = ~clk1;  // ~71 MHz
    always #11 clk2 = ~clk2;  // ~45 MHz

    initial begin
      $dumpfile("dump.vcd"); $dumpvars;
        $display("Simulation started...");
        #20 reset = 0;
        #2000;
        $display("=================================");
        $display(" DUTY CYCLE RESULTS ");
        $display(" High Count = %d", duty_high);
        $display(" Low  Count = %d", duty_low);
        $display("=================================");
        $finish;
    end
endmodule
