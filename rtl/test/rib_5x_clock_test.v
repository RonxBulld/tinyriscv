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

`timescale 1ns/1ps

`include "../core/defines.v"

// RIB总线5倍频率时钟测试模块
module rib_5x_clock_test;

    // 测试信号
    reg clk;
    reg clk_5x;
    reg rst;
    
    // RIB总线接口信号
    reg[`MemAddrBus] m0_addr_i;
    reg[`MemBus] m0_data_i;
    wire[`MemBus] m0_data_o;
    reg m0_req_i;
    reg m0_we_i;
    
    reg[`MemAddrBus] m1_addr_i;
    reg[`MemBus] m1_data_i;
    wire[`MemBus] m1_data_o;
    reg m1_req_i;
    reg m1_we_i;
    
    reg[`MemAddrBus] m2_addr_i;
    reg[`MemBus] m2_data_i;
    wire[`MemBus] m2_data_o;
    reg m2_req_i;
    reg m2_we_i;
    
    reg[`MemAddrBus] m3_addr_i;
    reg[`MemBus] m3_data_i;
    wire[`MemBus] m3_data_o;
    reg m3_req_i;
    reg m3_we_i;
    
    // 从设备接口信号
    wire[`MemAddrBus] s0_addr_o;
    wire[`MemBus] s0_data_o;
    reg[`MemBus] s0_data_i;
    wire s0_we_o;
    
    wire[`MemAddrBus] s1_addr_o;
    wire[`MemBus] s1_data_o;
    reg[`MemBus] s1_data_i;
    wire s1_we_o;
    
    wire[`MemAddrBus] s2_addr_o;
    wire[`MemBus] s2_data_o;
    reg[`MemBus] s2_data_i;
    wire s2_we_o;
    
    wire[`MemAddrBus] s3_addr_o;
    wire[`MemBus] s3_data_o;
    reg[`MemBus] s3_data_i;
    wire s3_we_o;
    
    wire[`MemAddrBus] s4_addr_o;
    wire[`MemBus] s4_data_o;
    reg[`MemBus] s4_data_i;
    wire s4_we_o;
    
    wire[`MemAddrBus] s5_addr_o;
    wire[`MemBus] s5_data_o;
    reg[`MemBus] s5_data_i;
    wire s5_we_o;
    
    wire hold_flag_o;

    // 实例化RIB模块
    rib u_rib(
        .clk(clk),
        .clk_5x(clk_5x),
        .rst(rst),
        
        // master 0 interface
        .m0_addr_i(m0_addr_i),
        .m0_data_i(m0_data_i),
        .m0_data_o(m0_data_o),
        .m0_req_i(m0_req_i),
        .m0_we_i(m0_we_i),
        
        // master 1 interface
        .m1_addr_i(m1_addr_i),
        .m1_data_i(m1_data_i),
        .m1_data_o(m1_data_o),
        .m1_req_i(m1_req_i),
        .m1_we_i(m1_we_i),
        
        // master 2 interface
        .m2_addr_i(m2_addr_i),
        .m2_data_i(m2_data_i),
        .m2_data_o(m2_data_o),
        .m2_req_i(m2_req_i),
        .m2_we_i(m2_we_i),
        
        // master 3 interface
        .m3_addr_i(m3_addr_i),
        .m3_data_i(m3_data_i),
        .m3_data_o(m3_data_o),
        .m3_req_i(m3_req_i),
        .m3_we_i(m3_we_i),
        
        // slave 0 interface
        .s0_addr_o(s0_addr_o),
        .s0_data_o(s0_data_o),
        .s0_data_i(s0_data_i),
        .s0_we_o(s0_we_o),
        
        // slave 1 interface
        .s1_addr_o(s1_addr_o),
        .s1_data_o(s1_data_o),
        .s1_data_i(s1_data_i),
        .s1_we_o(s1_we_o),
        
        // slave 2 interface
        .s2_addr_o(s2_addr_o),
        .s2_data_o(s2_data_o),
        .s2_data_i(s2_data_i),
        .s2_we_o(s2_we_o),
        
        // slave 3 interface
        .s3_addr_o(s3_addr_o),
        .s3_data_o(s3_data_o),
        .s3_data_i(s3_data_i),
        .s3_we_o(s3_we_o),
        
        // slave 4 interface
        .s4_addr_o(s4_addr_o),
        .s4_data_o(s4_data_o),
        .s4_data_i(s4_data_i),
        .s4_we_o(s4_we_o),
        
        // slave 5 interface
        .s5_addr_o(s5_addr_o),
        .s5_data_o(s5_data_o),
        .s5_data_i(s5_data_i),
        .s5_we_o(s5_we_o),
        
        .hold_flag_o(hold_flag_o)
    );

    // 时钟生成
    initial begin
        clk = 0;
        forever #10 clk = ~clk;  // 50MHz主时钟
    end
    
    initial begin
        clk_5x = 0;
        forever #2 clk_5x = ~clk_5x;  // 250MHz 5倍频率时钟
    end

    // 测试激励
    initial begin
        // 初始化信号
        rst = 1;
        m0_addr_i = 0;
        m0_data_i = 0;
        m0_req_i = 0;
        m0_we_i = 0;
        m1_addr_i = 0;
        m1_data_i = 0;
        m1_req_i = 0;
        m1_we_i = 0;
        m2_addr_i = 0;
        m2_data_i = 0;
        m2_req_i = 0;
        m2_we_i = 0;
        m3_addr_i = 0;
        m3_data_i = 0;
        m3_req_i = 0;
        m3_we_i = 0;
        
        s0_data_i = 32'h12345678;
        s1_data_i = 32'h87654321;
        s2_data_i = 32'hAABBCCDD;
        s3_data_i = 32'hDDCCBBAA;
        s4_data_i = 32'h11223344;
        s5_data_i = 32'h44332211;
        
        // 复位
        #100;
        rst = 0;
        #50;
        
        // 测试主设备0访问从设备0
        $display("测试主设备0访问从设备0");
        m0_addr_i = 32'h00001000;  // 访问从设备0
        m0_data_i = 32'hDEADBEEF;
        m0_req_i = 1;
        m0_we_i = 1;
        #100;
        
        // 检查从设备0信号
        if (s0_addr_o == 32'h00001000 && s0_data_o == 32'hDEADBEEF && s0_we_o == 1) begin
            $display("✓ 主设备0写从设备0测试通过");
        end else begin
            $display("✗ 主设备0写从设备0测试失败");
        end
        
        // 测试读操作
        m0_we_i = 0;
        #50;
        
        if (m0_data_o == 32'h12345678) begin
            $display("✓ 主设备0读从设备0测试通过");
        end else begin
            $display("✗ 主设备0读从设备0测试失败");
        end
        
        // 测试主设备1访问从设备1
        $display("测试主设备1访问从设备1");
        m0_req_i = 0;
        m1_addr_i = 32'h10001000;  // 访问从设备1
        m1_data_i = 32'hCAFEBABE;
        m1_req_i = 1;
        m1_we_i = 1;
        #100;
        
        if (s1_addr_o == 32'h00001000 && s1_data_o == 32'hCAFEBABE && s1_we_o == 1) begin
            $display("✓ 主设备1写从设备1测试通过");
        end else begin
            $display("✗ 主设备1写从设备1测试失败");
        end
        
        // 测试仲裁优先级
        $display("测试仲裁优先级");
        m1_req_i = 0;
        m3_addr_i = 32'h20001000;  // 访问从设备2
        m3_data_i = 32'hFEEDFACE;
        m3_req_i = 1;
        m3_we_i = 1;
        m0_addr_i = 32'h00002000;  // 同时请求
        m0_data_i = 32'hBEEFCAFE;
        m0_req_i = 1;
        m0_we_i = 1;
        #100;
        
        // 主设备3应该有更高优先级
        if (s2_addr_o == 32'h00001000 && s2_data_o == 32'hFEEDFACE && s2_we_o == 1) begin
            $display("✓ 仲裁优先级测试通过（主设备3优先）");
        end else begin
            $display("✗ 仲裁优先级测试失败");
        end
        
        // 测试hold_flag
        if (hold_flag_o == 1) begin
            $display("✓ hold_flag信号正确");
        end else begin
            $display("✗ hold_flag信号错误");
        end
        
        $display("RIB总线5倍频率时钟测试完成");
        $finish;
    end

    // 监控信号变化
    initial begin
        $monitor("时间=%0t, clk=%b, clk_5x=%b, rst=%b, m0_req=%b, s0_we=%b, hold_flag=%b", 
                 $time, clk, clk_5x, rst, m0_req_i, s0_we_o, hold_flag_o);
    end

endmodule