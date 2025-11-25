`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 17.11.2025 14:19:37
// Design Name: 
// Module Name: digital_clock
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

module digital_clock( input clk, rst, output reg [5:0]  sec, min, hr 
    );
  
  always @ (posedge clk, negedge rst) begin
    if(!rst) 
    begin
        sec<=0;
        min<=0;
        hr<=0;
    end 
    else 
    begin 
        if (sec==59) 
        begin
          sec<=0;
          if (min==59) 
          begin
            min<=0;       
            if (hr==23)
                hr<=0;  
            else  
                hr<=hr+1;                
          end 
          else
            min<=min+1;
                       
       end
       else 
       sec <= sec+1;   
                  
      end
   end

endmodule
