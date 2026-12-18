`timescale 1ns/1ps
// Testbench for SWYNEX Task 2.
// Checks all 16 supplied practice vectors plus reset/enable behavior.
module digital_controller_tb;
    reg clk, reset, enable, input_a, input_b;
    wire output_y;
    integer errors;
    integer i;

    reg [4:0] vectors [0:15]; // {reset, enable, input_a, input_b, expected}
    reg [4:0] v;

    digital_controller dut (
        .clk(clk), .reset(reset), .enable(enable),
        .input_a(input_a), .input_b(input_b), .output_y(output_y)
    );

    always #5 clk = ~clk;

    task apply_and_check;
        input r, en, a, b, expected;
        begin
            @(negedge clk);
            reset = r; enable = en; input_a = a; input_b = b;
            @(posedge clk);
            #1;
            if (output_y !== expected) begin
                $display("FAIL reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         r, en, a, b, expected, output_y);
                errors = errors + 1;
            end else begin
                $display("PASS reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         r, en, a, b, expected, output_y);
            end
        end
    endtask

    initial begin
        clk = 0; reset = 0; enable = 0; input_a = 0; input_b = 0;
        errors = 0;

        // All 16 supplied records T01-T16 in original order.
        vectors[0]  = 5'b00000; vectors[1]  = 5'b00010;
        vectors[2]  = 5'b00100; vectors[3]  = 5'b00110;
        vectors[4]  = 5'b01000; vectors[5]  = 5'b01010;
        vectors[6]  = 5'b01100; vectors[7]  = 5'b01111;
        vectors[8]  = 5'b10000; vectors[9]  = 5'b10010;
        vectors[10] = 5'b10100; vectors[11] = 5'b10110;
        vectors[12] = 5'b11000; vectors[13] = 5'b11010;
        vectors[14] = 5'b11100; vectors[15] = 5'b11110;

        for (i = 0; i < 16; i = i + 1) begin
            v = vectors[i];
            apply_and_check(v[4], v[3], v[2], v[1], v[0]);
        end

        if (errors == 0)
            $display("ALL 16 RTL CHECKS PASSED");
        else
            $display("RTL CHECKS FAILED: %0d errors", errors);
        $finish;
    end
endmodule
