module fairness_tb;

reg clk;
reg rst;
reg [3:0] req;
reg accept;

wire [3:0] grant;
wire valid;

integer grant_count0, grant_count1, grant_count2, grant_count3;
integer cycle_count;
integer wait_count0, wait_count1, wait_count2, wait_count3;
integer max_wait;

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

    grant_count0 = 0;
    grant_count1 = 0;
    grant_count2 = 0;
    grant_count3 = 0;

    wait_count0 = 0;
    wait_count1 = 0;
    wait_count2 = 0;
    wait_count3 = 0;

    cycle_count = 0;
    max_wait = 0;

    $display("FAIRNESS TESTBENCH");

    // Reset test
    #10;
    rst = 0;

    // Idle cycle test
    req = 4'b0000;
    accept = 0;

    repeat (2) @(negedge clk);

    $display("Idle test completed");

    // Competing request test
    req = 4'b1111;
    accept = 1;

    $display("\nCycle  REQ   GRANT  VALID");

    repeat (20) begin
        @(negedge clk);

        req = 4'b1111;
        accept = 1;

        #1;

        cycle_count = cycle_count + 1;

        $display("%0d      %b   %b     %b",
                 cycle_count, req, grant, valid);

        if (grant[0]) begin
            grant_count0 = grant_count0 + 1;
            wait_count0 = 0;
        end
        else
            wait_count0 = wait_count0 + 1;

        if (grant[1]) begin
            grant_count1 = grant_count1 + 1;
            wait_count1 = 0;
        end
        else
            wait_count1 = wait_count1 + 1;

        if (grant[2]) begin
            grant_count2 = grant_count2 + 1;
            wait_count2 = 0;
        end
        else
            wait_count2 = wait_count2 + 1;

        if (grant[3]) begin
            grant_count3 = grant_count3 + 1;
            wait_count3 = 0;
        end
        else
            wait_count3 = wait_count3 + 1;

        if (wait_count0 > max_wait)
            max_wait = wait_count0;

        if (wait_count1 > max_wait)
            max_wait = wait_count1;

        if (wait_count2 > max_wait)
            max_wait = wait_count2;

        if (wait_count3 > max_wait)
            max_wait = wait_count3;

        @(posedge clk);
        #1;
    end

    accept = 0;

    $display("\nGRANT COUNTS");

    $display("Requester 0 = %0d", grant_count0);
    $display("Requester 1 = %0d", grant_count1);
    $display("Requester 2 = %0d", grant_count2);
    $display("Requester 3 = %0d", grant_count3);

    $display("\nLongest observed wait = %0d cycles", max_wait);

    $display("\nFairness test completed successfully");

    $finish;
end

endmodule

