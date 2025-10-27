`timescale 1ns / 1ps
module tb_vending_machine;
    reg clk, rst;
    reg [1:0] coin;
    wire dispense;
    wire [2:0] total;

    vending_machine dut (.clk(clk), .rst(rst), .coin(coin), .dispense(dispense), .total(total));

    // Clock generation
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 10ns clock period
    end

    // Stimulus
    initial begin
        rst = 1; coin = 0;
        #10 rst = 0;

        // Insert coins
        #10 coin = 2'b01;  // +1
        #10 coin = 2'b10;  // +2
        #10 coin = 2'b10;  // +2 -> total = 5, should dispense
        #10 coin = 2'b00;  // no coin
        #20 coin = 2'b10;  // new cycle
        #10 coin = 2'b01;  // total = 3
        #10 coin = 2'b10;  // total = 5, dispense again
        #10 $finish;
    end

    initial begin
        $monitor("Time=%0t | Coin=%b | Total=%0d | Dispense=%b", $time, coin, total, dispense);
    end
endmodule