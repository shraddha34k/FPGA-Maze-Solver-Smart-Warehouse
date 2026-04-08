module clock_divider (
    input  wire clk_50MHz,
    output reg  clk_1MHz = 0
);
    reg [5:0] count = 0;

    always @(posedge clk_50MHz) begin
        count <= count + 1;
        if (count == 24) begin
            clk_1MHz <= ~clk_1MHz;
            count <= 0;
        end
    end
endmodule
