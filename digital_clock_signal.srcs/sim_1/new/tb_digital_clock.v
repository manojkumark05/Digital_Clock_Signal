`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.11.2025 12:48:09
// Design Name: 
// Module Name: tb_digital_clock
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module tb_digital_clock;

    reg clk;
    reg rst;
    wire [5:0] sec;
    wire [5:0] min;
    wire [5:0] hr;

    // Instantiate DUT
    digital_clock DUT (
        .clk(clk),
        .rst(rst),
        .sec(sec),
        .min(min),
        .hr(hr)
    );

    // Generate input clock (sim 10ns period = 100 MHz)
    always #5 clk = ~clk;

    initial begin
        // Dump file (for GTKWave / Vivado sim)
        $dumpfile("digital_clock.vcd");
        $dumpvars(0, tb_digital_clock);

        // Initial values
        clk = 0;
        rst = 0;

        // Hold reset low for 20ns
        #20 rst = 1;

        // Run simulation long enough to see changes
        #200000;   // run for 200 us = enough to show seconds increment
                   
        $display("Time=%0t  HR=%0d  MIN=%0d  SEC=%0d", $time, hr, min, sec);

        $finish;
    end

endmodule