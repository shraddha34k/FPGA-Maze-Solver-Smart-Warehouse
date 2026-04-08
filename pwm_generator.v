module pwm_generator (
    input  wire clk,          // 1 MHz
    input  wire [7:0] duty,    // 0–255
    output reg  pwm = 0
);
    reg [7:0] counter = 0;

    always @(posedge clk) begin
        counter <= counter + 1;
        pwm <= (counter < duty);
    end
endmodule
