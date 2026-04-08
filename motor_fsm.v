module motor_fsm (
    input  wire clk,
    input  wire [2:0] motion_in,

    output wire ENA,
    output wire ENB,

    output reg IN1 = 0,
    output reg IN2 = 0,
    output reg IN3 = 0,
    output reg IN4 = 0
);

    localparam FORWARD = 3'd0,
               LEFT    = 3'd1,
               RIGHT   = 3'd2,
               UTURN   = 3'd3;

    reg [7:0] speed_L = 0;
    reg [7:0] speed_R = 0;

    wire pwm_L, pwm_R;
    pwm_generator PL (.clk(clk), .duty(speed_L), .pwm(pwm_L));
    pwm_generator PR (.clk(clk), .duty(speed_R), .pwm(pwm_R));

    assign ENA = pwm_L;
    assign ENB = pwm_R;

    reg [2:0] motion = FORWARD;
    reg busy = 0;
    reg [31:0] timer = 0;

    localparam T_90  = 32'd1_000_000;
    localparam T_180 = 32'd2_000_000;

	// localparam T_90 = 32'd500_000;   // 0.5 second
    //localparam T_180 = 32'd1_000_000;  // 1 second
	 
	 
    always @(posedge clk) begin
        if (busy) begin
            timer <= timer + 1;
            if ((motion == LEFT || motion == RIGHT) && timer >= T_90 ||
                (motion == UTURN && timer >= T_180)) begin
                busy <= 0;
                timer <= 0;
            end
        end else begin
            if (motion_in != FORWARD) begin
                motion <= motion_in;
                busy <= 1;
            end else begin
                motion <= FORWARD;
            end
        end

        case (motion)
            FORWARD: begin
                IN1 <= 1; IN2 <= 0;
                IN3 <= 1; IN4 <= 0;
                speed_L <= 180; speed_R <= 180;
            end
            LEFT: begin
                IN1 <= 0; IN2 <= 1;
                IN3 <= 1; IN4 <= 0;
                speed_L <= 110; speed_R <= 200;
            end
            RIGHT: begin
                IN1 <= 1; IN2 <= 0;
                IN3 <= 0; IN4 <= 1;
                speed_L <= 200; speed_R <= 110;
            end
            UTURN: begin
                IN1 <= 1; IN2 <= 0;
                IN3 <= 0; IN4 <= 1;
                speed_L <= 180; speed_R <= 180;
            end
        endcase
    end
endmodule
