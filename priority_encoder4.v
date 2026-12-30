module priority_encoder4 (
    input [3:0] req,
    output reg [3:0] grant,
    output reg valid
);

always @(*) begin
    grant = 4'b0000;
    valid = 1'b0;

    if (req[0]) begin
        grant = 4'b0001;
        valid = 1'b1;
    end
    else if (req[1]) begin
        grant = 4'b0010;
        valid = 1'b1;
    end
    else if (req[2]) begin
        grant = 4'b0100;
        valid = 1'b1;
    end
    else if (req[3]) begin
        grant = 4'b1000;
        valid = 1'b1;
    end
end

endmodule
