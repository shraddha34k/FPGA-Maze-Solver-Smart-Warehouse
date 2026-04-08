module distance_calc (
    input  wire clk,
    input  wire echo,
    output reg [15:0] distance = 0
);
    reg [15:0] count = 0;
    reg echo_d = 0;

    always @(posedge clk) begin
        echo_d <= echo;
        if (echo)
            count <= count + 1;
        else if (echo_d) begin
            distance <= count / 58;
            count <= 0;
        end
    end
endmodule
