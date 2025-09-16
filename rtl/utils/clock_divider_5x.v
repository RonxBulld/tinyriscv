/*                                                                      
Copyright 2024 Blue Liang, liangkangnan@163.com
                                                                         
Licensed under the Apache License, Version 2.0 (the "License");         
you may not use this file except in compliance with the License.        
You may obtain a copy of the License at                                 
                                                                         
    http://www.apache.org/licenses/LICENSE-2.0                          
                                                                         
Unless required by applicable law or agreed to in writing, software    
distributed under the License is distributed on an "AS IS" BASIS,       
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and     
limitations under the License.                                          
*/

// 5倍频率时钟分频器模块
// 从主时钟生成5倍频率的时钟信号
module clock_divider_5x(
    input wire clk_in,           // 输入主时钟
    input wire rst,              // 复位信号
    output reg clk_5x,           // 5倍频率时钟输出
    output reg clk_div5          // 主时钟/5分频输出（可选）
);

    // 内部计数器
    reg [2:0] counter;
    
    // 5倍频率时钟生成
    always @(posedge clk_in) begin
        if (rst == 1'b1) begin
            counter <= 3'b000;
            clk_5x <= 1'b0;
            clk_div5 <= 1'b0;
        end else begin
            counter <= counter + 1'b1;
            
            // 每5个主时钟周期，5倍频率时钟翻转一次
            if (counter == 3'b100) begin
                clk_5x <= ~clk_5x;
                counter <= 3'b000;
            end
            
            // 主时钟/5分频（可选）
            if (counter == 3'b100) begin
                clk_div5 <= ~clk_div5;
            end
        end
    end

endmodule