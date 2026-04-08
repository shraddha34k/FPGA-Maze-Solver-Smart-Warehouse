module wall_detector (
    input  wire [15:0] dist_L,
    input  wire [15:0] dist_F,
    input  wire [15:0] dist_R,
    output wire L_wall,
    output wire F_wall,
    output wire R_wall
);
    assign L_wall = (dist_L < 20);
    assign F_wall = (dist_F < 12);
    assign R_wall = (dist_R < 20);
endmodule
