`timescale 1ns/1ps

module decoder_controller_tb;

    reg       enable;
    reg [1:0] sel;
    wire [3:0] y;

    decoder_controller dut (
        .enable(enable),
        .sel(sel),
        .y(y)
    );

    initial begin

        $display("Time | EN | SEL | OUTPUT");
        $display("-------------------------");

        // Decoder disabled
        enable = 0;
        sel = 2'b00;
        #10;
        $display("%0t   | %b  | %b  | %b", $time, enable, sel, y);

        // Enable decoder
        enable = 1;

        // SEL = 00
        sel = 2'b00;
        #10;
        $display("%0t   | %b  | %b  | %b", $time, enable, sel, y);

        // SEL = 01
        sel = 2'b01;
        #10;
        $display("%0t   | %b  | %b  | %b", $time, enable, sel, y);

        // SEL = 10
        sel = 2'b10;
        #10;
        $display("%0t   | %b  | %b  | %b", $time, enable, sel, y);

        // SEL = 11
        sel = 2'b11;
        #10;
        $display("%0t   | %b  | %b  | %b", $time, enable, sel, y);

        // Disable decoder
        enable = 0;
        sel = 2'b11;
        #10;
        $display("%0t   | %b  | %b  | %b", $time, enable, sel, y);

        $finish;
    end

endmodule