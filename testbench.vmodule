module testbench;

reg [3:0] req;
wire [3:0] grant;
wire valid;

integer i;

priority_encoder4 uut (
    .req(req),
    .grant(grant),
    .valid(valid)
);

initial begin
    $display("REQ VALID GRANT");

    for (i = 0; i < 16; i = i + 1) begin
        req = i;
        #10;
        $display("%b %b %b", req, valid, grant);
    end

    $finish;
end

endmodule
