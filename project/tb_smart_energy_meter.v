`timescale 1ns/1ps

module tb_smart_energy_meter;

    reg         clk;
    reg         reset;
    reg [15:0]  voltage;
    reg [15:0]  current;

    wire [31:0] power;
    wire [63:0] energy_wh;
    wire        overload;

    // Instantiate DUT
    smart_energy_meter dut (
        .clk       (clk),
        .reset     (reset),
        .voltage   (voltage),
        .current   (current),
        .power     (power),
        .energy_wh (energy_wh),
        .overload  (overload)
    );

    // Clock: 10 ns period
    always #5 clk = ~clk;

    initial begin

        // Initialize
        clk     = 1'b0;
        reset   = 1'b1;
        voltage = 16'd0;
        current = 16'd0;

        #20;

        // Release reset
        reset = 1'b0;

        // Test 1: 230 V, 2 A = 460 W
        voltage = 16'd230;
        current = 16'd2;

        #100;

        $display("======================================");
        $display("       SMART ENERGY METER TEST");
        $display("======================================");
        $display("Voltage     = %0d V", voltage);
        $display("Current     = %0d A", current);
        $display("Power       = %0d W", power);
        $display("Energy      = %0d Wh", energy_wh);
        $display("Overload    = %b", overload);

        // Test 2: 230 V, 10 A = 2300 W
        voltage = 16'd230;
        current = 16'd10;

        #100;

        $display("--------------------------------------");
        $display("Voltage     = %0d V", voltage);
        $display("Current     = %0d A", current);
        $display("Power       = %0d W", power);
        $display("Energy      = %0d Wh", energy_wh);
        $display("Overload    = %b", overload);

        // Test 3: 230 V, 25 A = 5750 W
        // Should trigger overload
        voltage = 16'd230;
        current = 16'd25;

        #100;

        $display("--------------------------------------");
        $display("Voltage     = %0d V", voltage);
        $display("Current     = %0d A", current);
        $display("Power       = %0d W", power);
        $display("Energy      = %0d Wh", energy_wh);
        $display("Overload    = %b", overload);

        $display("======================================");

        $finish;
    end

endmodule
