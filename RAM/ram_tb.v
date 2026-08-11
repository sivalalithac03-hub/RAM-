`timescale 1ns/1ps

module ram_tb;

reg clk;
reg we;
reg [1:0] addr;
reg [7:0] data_in;

wire [7:0] data_out;

ram uut (
    .clk(clk),
    .we(we),
    .addr(addr),
    .data_in(data_in),
    .data_out(data_out)
);

// Clock generation
always #5 clk = ~clk;

initial
begin

    clk = 0;
    we = 0;
    addr = 0;
    data_in = 0;

    // Write 10 to address 00
    #10;
    we = 1;
    addr = 2'b00;
    data_in = 8'd10;
    #10;

    // Write 20 to address 01
    addr = 2'b01;
    data_in = 8'd20;
    #10;

    // Write 30 to address 10
    addr = 2'b10;
    data_in = 8'd30;
    #10;

    // Write 40 to address 11
    addr = 2'b11;
    data_in = 8'd40;
    #10;

    // Read address 00
    we = 0;
    addr = 2'b00;
    #10;

    // Read address 01
    addr = 2'b01;
    #10;

    // Read address 10
    addr = 2'b10;
    #10;

    // Read address 11
    addr = 2'b11;
    #10;

    $finish;

end

initial
begin
    $monitor("Time=%0t | WE=%b | Address=%b | Data_In=%d | Data_Out=%d",
             $time, we, addr, data_in, data_out);
end

endmodule