module dff (
    d,
    q,
    clk,
    clr
);

input d, clk, clr;

output reg q;

always @(posedge clk)
begin
    if (clr)
        q <= 1'b0;
    else
        q <= d;
end

endmodule