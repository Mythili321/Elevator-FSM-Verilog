`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 08/26/2025 06:58:51 PM
// Design Name: 
// Module Name: Elevator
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
module elevator(
  input [3:0] f,            
  input clk, reset,
  output reg move_up,
  output reg move_down,
  output reg open_door);

  reg [2:0] states;
  reg [1:0] target_floor;
  reg [1:0] next_target;
  reg [1:0] doorcounter;
  reg [1:0] current_floor;   
  reg [2:0] travel_counter;  

  localparam idle      = 3'd0;
  localparam moveup    = 3'd1;
  localparam movedown  = 3'd2;
  localparam opendoor  = 3'd3;
  localparam closedoor = 3'd4;

  always @(posedge clk or posedge reset) begin
    if (reset) begin
      states        <= idle;
      move_up       <= 0;
      move_down     <= 0;
      open_door     <= 0;
      doorcounter   <= 0;
      target_floor  <= 2'b00;
      current_floor <= 2'b00;
      travel_counter<= 0;
    end
    else begin
      case(states)
        idle: begin
          move_up   <= 0;
          move_down <= 0;
          open_door <= 0;
          travel_counter <= 0;

         
          if (f[0])       next_target = 2'b00;
          else if (f[1])  next_target = 2'b01;
          else if (f[2])  next_target = 2'b10;
          else if (f[3])  next_target = 2'b11;
          else            next_target = current_floor;

          if (f != 4'b0000) begin
            target_floor <= next_target;   
            if (next_target > current_floor)
              states <= moveup;
            else if (next_target < current_floor)
              states <= movedown;
            else
              states <= opendoor;
          end
        end

        moveup: begin
          move_up   <= 1;
          move_down <= 0;
          travel_counter <= travel_counter + 1;

          if (travel_counter == 3) begin  
            travel_counter <= 0;
            current_floor  <= current_floor + 1;

            if (current_floor + 1 == target_floor) begin
              move_up <= 0;
              states  <= opendoor;
            end
          end
        end

        movedown: begin
          move_down <= 1;
          move_up   <= 0;
          travel_counter <= travel_counter + 1;

          if (travel_counter == 3) begin
            travel_counter <= 0;
            current_floor  <= current_floor - 1;

            if (current_floor - 1 == target_floor) begin
              move_down <= 0;
              states    <= opendoor;
            end
          end
        end

        opendoor: begin
          
          if (f[target_floor] == 1'b1) begin
            // ignore
          end
          open_door   <= 1;
          doorcounter <= doorcounter + 1;
          if (doorcounter == 2) begin
            open_door   <= 0;
            doorcounter <= 0;
            states      <= closedoor;
          end
        end

        closedoor: begin
          states <= idle;
        end
      endcase
    end
  end
endmodule




