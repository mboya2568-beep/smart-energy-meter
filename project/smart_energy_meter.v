`timescale 1ns/1ps

module smart_energy_meter (
    input  wire        clk,
    input  wire        reset,

    input  wire [15:0] voltage,
    input  wire [15:0] current,

    output reg  [31:0] power,
    output reg  [63:0] energy_wh,
    output reg         overload
);

    // Maximum allowable power = 5000 W
    parameter MAX_POWER = 32'd5000;

    // Power calculation
    // voltage and current are assumed to be integer values
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            power      <= 32'd0;
            energy_wh  <= 64'd0;
            overload   <= 1'b0;
        end
        else begin

            // Calculate instantaneous power
            power <= voltage * current;

            // Accumulate energy
            // For this educational model, one clock cycle represents
            // one second of operation.
            //
            // Energy(Wh) = Power(W) / 3600
            energy_wh <= energy_wh + ((voltage * current) / 3600);

            // Overload detection
            if ((voltage * current) > MAX_POWER)
                overload <= 1'b1;
            else
                overload <= 1'b0;

        end
    end

endmodule



