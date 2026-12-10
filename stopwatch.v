//StopWatch: Modulo-60 Counter
module stopwatch(
    input clk,
    input rst,
    input en,
    output [5:0] state     //6-bits to represent the highest number 59
);  

    wire [5:0] sum;
    wire [5:0] c;           
    wire [5:0] next;
    wire at_max;
    wire div_out;
    wire toggle_d;
    
    //count plus one, cin 1 on first spot
    full_adder fa0 (.a(state[0]), .b(1'b0), .cin(1'b1), .sum(sum[0]), .cout(c[0]));
    full_adder fa1 (.a(state[1]), .b(1'b0), .cin(c[0]),   .sum(sum[1]), .cout(c[1]));
    full_adder fa2 (.a(state[2]), .b(1'b0), .cin(c[1]),   .sum(sum[2]), .cout(c[2]));
    full_adder fa3 (.a(state[3]), .b(1'b0), .cin(c[2]),   .sum(sum[3]), .cout(c[3]));
    full_adder fa4 (.a(state[4]), .b(1'b0), .cin(c[3]),   .sum(sum[4]), .cout(c[4]));
    full_adder fa5 (.a(state[5]), .b(1'b0), .cin(c[4]),   .sum(sum[5]), .cout(c[5]));

    //check if 59
    assign at_max =  state[5] & state[4] & state[3] & ~state[2] & state[1] & state[0];
 
 
    // increment or go to 0 if we're at 5 based on at max not
    assign next[0] = (en==1) ? sum[0] & ~at_max : state[0];
    assign next[1] = (en==1) ? sum[1] & ~at_max : state[1];
    assign next[2] = (en==1) ? sum[2] & ~at_max : state[2];
    assign next[3] = (en==1) ? sum[3] & ~at_max : state[3];
    assign next[4] = (en==1) ? sum[4] & ~at_max : state[4];
    assign next[5] = (en==1) ? sum[5] & ~at_max : state[5];
 
    //store D as our nexts and Q as our states in dffs 
    dff s0 (.clk(clk), .Default(1'b0), .reset(rst), .D(next[0]), .Q(state[0]));
    dff s1 (.clk(clk), .Default(1'b0), .reset(rst), .D(next[1]), .Q(state[1]));
    dff s2 (.clk(clk), .Default(1'b0), .reset(rst), .D(next[2]), .Q(state[2]));
    dff s3 (.clk(clk), .Default(1'b0), .reset(rst), .D(next[3]), .Q(state[3]));
    dff s4 (.clk(clk), .Default(1'b0), .reset(rst), .D(next[4]), .Q(state[4]));
    dff s5 (.clk(clk), .Default(1'b0), .reset(rst), .D(next[5]), .Q(state[5]));
 
    //toggle when stateer goes over
    assign toggle_d =  div_out ^ at_max;
    //store current led state and toggle when over
    dff out_ff (.clk(clk), .reset(rst), .D(toggle_d), .Q(div_out));
endmodule
 