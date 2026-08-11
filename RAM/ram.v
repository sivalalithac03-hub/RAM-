module ram (
    input clk,
    input we,
    input [1:0] addr,
    input [7:0] data_in,
    output reg [7:0] data_out
);

reg [7:0] memory [0:3];

// Write operation
always @(posedge clk)
begin
    if (we)
        memory[addr] <= data_in;
end

// Read operation
always @(*)
begin
    if (!we)
        data_out = memory[addr];
    else
        data_out = 8'b0;
end

endmodule