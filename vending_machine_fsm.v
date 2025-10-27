`timescale 1ns / 1ps
module vending_machine (
    input clk,
    input rst,
    input [1:0] coin,   // 2âb01 = 1-rupee coin, 2âb10 = 2-rupee coin
    output reg dispense,
    output reg [2:0] total
);
    parameter PRICE = 5;
    reg [2:0] next_total;

    // Sequential block
    always @(posedge clk or posedge rst) begin
        if (rst)
            total <= 0;
        else
            total <= next_total;
    end

    // Combinational logic
    always @(*) begin
        dispense = 0;
        next_total = total;

        case (coin)
            2'b01: next_total = total + 1;
            2'b10: next_total = total + 2;
            default: next_total = total;
        endcase

        if (next_total >= PRICE) begin
            dispense = 1;
            next_total = 0; // reset after dispense
        end
    end
endmodule