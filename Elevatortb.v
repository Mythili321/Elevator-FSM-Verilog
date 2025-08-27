`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/26/2025 07:06:11 PM
// Design Name: 
// Module Name: Elevatortb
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
module elevatortb;
  reg [3:0] f;
  reg clk, reset;
  wire move_up, move_down, open_door;

  elevator dut(
    .f(f),
    .clk(clk),
    .reset(reset),
    .move_up(move_up),
    .move_down(move_down),
    .open_door(open_door)
  );

  
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

 
  initial begin
    reset = 1;
    f     = 4'b0000;
    #10 reset = 0;

  
    #12 f = 4'b0100;
    #10 f = 4'b0000;


    #200 f = 4'b0010;
    #10  f = 4'b0000;

   
    #300 f = 4'b0100;
    #10  f = 4'b0000;

 
    #400 f = 4'b1000;
    #10  f = 4'b0000;

 
    #600 f = 4'b0001;
    #10  f = 4'b0000;

    #800 $finish;
  end

 
  initial begin
    $monitor("T=%0t | move_up=%b move_down=%b open_door=%b",
             $time, move_up, move_down, open_door);
  end
endmodule

    