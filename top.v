module top (
    input  wire clk_50MHz,
    input  wire echo_L,
    input  wire echo_F,
    input  wire echo_R,

    output wire trig_L,
    output wire trig_F,
    output wire trig_R,

    output wire ENA,
    output wire ENB,
    output wire IN1,
    output wire IN2,
    output wire IN3,
    output wire IN4
);

    wire clk_1MHz, done;
    wire [15:0] dL, dF, dR;
    wire LW, FW, RW;
    wire [2:0] motion;

    clock_divider CD (.clk_50MHz(clk_50MHz), .clk_1MHz(clk_1MHz));

    ultrasonic_fsm UF (
        .clk(clk_1MHz),
        .echo_L(echo_L),
        .echo_F(echo_F),
        .echo_R(echo_R),
        .trig_L(trig_L),
        .trig_F(trig_F),
        .trig_R(trig_R),
        .done(done)
    );

    distance_calc DL (.clk(clk_1MHz), .echo(echo_L), .distance(dL));
    distance_calc DF (.clk(clk_1MHz), .echo(echo_F), .distance(dF));
    distance_calc DR (.clk(clk_1MHz), .echo(echo_R), .distance(dR));

    wall_detector WD (.dist_L(dL), .dist_F(dF), .dist_R(dR),
                      .L_wall(LW), .F_wall(FW), .R_wall(RW));

    wall_follower_fsm WF (.clk(clk_1MHz), .done(done),
                          .L_wall(LW), .F_wall(FW), .R_wall(RW),
                          .motion(motion));

    motor_fsm MF (.clk(clk_1MHz), .motion_in(motion),
                  .ENA(ENA), .ENB(ENB),
                  .IN1(IN1), .IN2(IN2), .IN3(IN3), .IN4(IN4));
endmodule
