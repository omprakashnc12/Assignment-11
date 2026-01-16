`timescale 1ns/1ps
module program_counter_tb;
reg clk;
reg rst;
reg pc_src;
reg [31:0] pc_target;
wire [31:0] pc;

program_counter dut (.clk(clk),.rst(rst),.pc_src(pc_src),.pc_target(pc_target),.pc(pc));
always #5 clk = ~clk;
initial begin
clk = 0;
rst = 1;
pc_src = 0;
pc_target = 32'd0;

$monitor("Time=%0t | rst=%b | pc_src=%b | pc_target=%d | pc=%d",
$time, rst, pc_src, pc_target, pc);
#10 rst = 0;
#20;
pc_target = 32'd100;
#10;
#20;
pc_src = 1;
pc_target = 32'd200;
#10;
#20;
$finish;
end

endmodule
