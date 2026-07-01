`timescale 1ns/1ps

module booth_tb;

reg clk;
reg start;
reg [15:0] data_in;

wire ldA, clrA, sftA;
wire ldQ, clrQ, sftQ;
wire ldM, clrff;
wire addsub, decr, ldcnt;
wire done;
wire qm1, eqz;


controller CTRL (
    .ldA(ldA),
    .clrA(clrA),
    .sftA(sftA),
    .ldQ(ldQ),
    .clrQ(clrQ),
    .sftQ(sftQ),
    .ldM(ldM),
    .clrff(clrff),
    .addsub(addsub),
    .start(start),
    .decr(decr),
    .ldcnt(ldcnt),
    .done(done),
    .clk(clk),
    .q0(Q[0]),      
    .qm1(qm1),
    .eqz(eqz)
);



BOOTH DP (
    .ldA(ldA),
    .ldQ(ldQ),
    .ldM(ldM),
    .clrA(clrA),
    .clrQ(clrQ),
    .clrff(clrff),
    .sftA(sftA),
    .sftQ(sftQ),
    .addsub(addsub),
    .decr(decr),
    .ldcnt(ldcnt),
    .data_in(data_in),
    .clk(clk),
    .qm1(qm1),
    .eqz(eqz)
);


wire [15:0] Q = DP.Q;
wire [15:0] A = DP.A;
wire [15:0] M = DP.M;


initial begin
    clk = 0;
    forever #5 clk = ~clk;
end


initial begin

    start = 0;

    data_in = 16'd13;

    #10 start = 1;
    #10 start = 0;

    #20 data_in = 16'd7;

    #400

    $display("Multiplicand = %d", M);
    $display("Multiplier   = %d", Q);
    $display("A Register   = %d", A);
    $display("Product      = {%h,%h}", A, Q);

    #20 $finish;

end
initial begin
    $monitor("t=%0t state=%b start=%b ldM=%b ldQ=%b data_in=%d M=%h Q=%h A=%h done=%b",
             $time,
             CTRL.state,
             start,
             ldM,
             ldQ,
             data_in,
             DP.M,
             DP.Q,
             DP.A,
             done);
    $monitor("t=%0t state=%d q0=%b qm1=%b ldA=%b ldQ=%b",
         $time,
         CTRL.state,
         DP.Q[0],
         qm1,
         ldA,
         ldQ);
end

initial begin
    $dumpfile("booth.vcd");
    $dumpvars(0, booth_tb);
end

endmodule