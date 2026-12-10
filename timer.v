//Timer: Mod-60 downcounter with synchronous load
module timer(
    input clk,
    input rst,
    input en,               //Enables or Disables clock
    input load,             //If load=1, load the counter with "load_value"
    input [5:0] load_value, //Value to load into counter register. Counter will then start counting from this value
    output [5:0] state     //6-bits to represent the highest number 59
);
wire [5:0] next;
wire [5:0] Q;
wire [5:0] stateToLoad;
wire [5:0] d;

assign next[0] = ~Q[0];
assign next[1] = Q[1] ^ ~Q[0];
assign next[2] = Q[2] ^ (~Q[0] & ~Q[1]);
assign next[3] = Q[3] ^ (~Q[0] & ~Q[1] & ~Q[2]);
assign next[4] = Q[4] ^ (~Q[0] & ~Q[1] & ~Q[2] & ~Q[3]);
assign next[5] = Q[5] ^ (~Q[0] & ~Q[1] & ~Q[2] & ~Q[3] & ~Q[4]);

wire all0 = ~Q[0] & ~Q[1] & ~Q[2] & ~Q[3] & ~Q[4] & ~Q[5];
assign state = Q;
//if en = 1 load next Q if 0 load curr Q
//if load = 1 load the counter with "load value"
mux stateMux (.A(Q), .B(next), .sel(en & ~all0), .Y(stateToLoad));
mux loadMux (.A(stateToLoad), .B(load_value), .sel(load), .Y(d));


dff dff0 (.D(d[0]), .Q(Q[0]), .clk(clk), .reset(rst), .Default(1'b0));
dff dff1 (.D(d[1]), .Q(Q[1]), .clk(clk), .reset(rst), .Default(1'b0));
dff dff2 (.D(d[2]), .Q(Q[2]), .clk(clk), .reset(rst), .Default(1'b0));
dff dff3 (.D(d[3]), .Q(Q[3]), .clk(clk), .reset(rst), .Default(1'b0));
dff dff4 (.D(d[4]), .Q(Q[4]), .clk(clk), .reset(rst), .Default(1'b0));
dff dff5 (.D(d[5]), .Q(Q[5]), .clk(clk), .reset(rst), .Default(1'b0));


endmodule