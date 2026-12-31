
module round_robin_tb;

reg clk;
reg rst;
reg [3:0] req;
reg accept;

wire [3:0] grant;
wire valid;

round_robin_arbiter uut (
    .clk(clk),
    .rst(rst),
    .req(req),
    .accept(accept),
    .grant(grant),
    .valid(valid)
);

always #5 clk = ~clk;

initial begin
    clk = 0;
    rst = 1;
    req = 4'b0000;
    accept = 0;

    #10 rst = 0;

    $display("REQ  GRANT VALID");

    req = 4'b1111;
    accept = 1;

    repeat (8) begin
        #10;
        $display("%b   %b     %b", req, grant, valid);
    end

    req = 4'b1010;

    repeat (4) begin
        #10;
        $display("%b   %b     %b", req, grant, valid);
    end

    $finish;
end

endmodule
