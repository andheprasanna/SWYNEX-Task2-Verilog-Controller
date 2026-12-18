// SWYNEX VLSI Internship - Task 2: Write Verilog
// Digital controller: synchronous active-high reset, registered output.
// Derived from Task 1 specification and the supplied 16-row practice dataset.

module digital_controller (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);

    always @(posedge clk) begin
        if (reset)
            output_y <= 1'b0;
        else
            output_y <= enable & input_a & input_b;
    end

endmodule
