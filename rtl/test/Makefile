# RIB总线5倍频率时钟测试Makefile

# 编译器设置
IVERILOG = iverilog
VVP = vvp
GTKWAVE = gtkwave

# 源文件
CORE_SRC = ../core/defines.v ../core/rib.v
UTILS_SRC = ../utils/clock_divider_5x.v
TEST_SRC = rib_5x_clock_test.v

# 目标文件
TARGET = rib_5x_clock_test
VCD_FILE = $(TARGET).vcd

# 编译选项
IVERILOG_FLAGS = -g2012 -Wall

# 默认目标
all: compile run

# 编译
compile:
	$(IVERILOG) $(IVERILOG_FLAGS) -o $(TARGET) $(CORE_SRC) $(UTILS_SRC) $(TEST_SRC)

# 运行仿真
run: compile
	$(VVP) $(TARGET) -l $(TARGET).log

# 运行仿真并生成VCD文件
run_vcd: compile
	$(VVP) $(TARGET) -l $(TARGET).log -v

# 查看波形
wave: run_vcd
	$(GTKWAVE) $(VCD_FILE) &

# 清理
clean:
	rm -f $(TARGET) $(TARGET).vcd $(TARGET).log

# 帮助
help:
	@echo "可用的目标："
	@echo "  all      - 编译并运行测试"
	@echo "  compile  - 编译Verilog代码"
	@echo "  run      - 运行仿真"
	@echo "  run_vcd  - 运行仿真并生成VCD文件"
	@echo "  wave     - 查看波形"
	@echo "  clean    - 清理生成的文件"
	@echo "  help     - 显示此帮助信息"

.PHONY: all compile run run_vcd wave clean help