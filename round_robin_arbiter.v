module round_robin_arbiter (
    input clk,
    input rst,
    input [3:0] req,
    input accept,
    output reg [3:0] grant,
    output reg valid
);

reg [1:0] priority_ptr;
integer i;
reg found;

always @(*) begin
    grant = 4'b0000;
    valid = 1'b0;
    found = 1'b0;

    for (i = 0; i < 4; i = i + 1) begin
        if (!found && req[(priority_ptr + i) % 4]) begin
            grant[(priority_ptr + i) % 4] = 1'b1;
            valid = 1'b1;
            found = 1'b1;
        end
    end
end

always @(posedge clk or posedge rst) begin
    if (rst)
       priority_ptr <= 2'd0;
    else if (accept && valid)
        priority_ptr <= (priority_ptr + 1'b1) % 4;
end

endmodule
