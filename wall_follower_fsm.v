

module wall_follower_fsm (
    input  wire clk,
    input  wire done,
    input  wire L_wall,
    input  wire F_wall,
    input  wire R_wall,
    output reg  [2:0] motion = 3'd0
);

    // Motion encoding
    localparam FORWARD = 3'd0,
               LEFT    = 3'd1,
               RIGHT   = 3'd2,
               UTURN   = 3'd3;

    // Startup delay
    reg [31:0] startup_cnt = 0;
    wire startup_done = (startup_cnt >= 32'd500_000);

    // Wall vector
    wire [2:0] wall;
    assign wall = {L_wall, F_wall, R_wall};

    // Dead-end tracking
    reg [3:0] deadend_cnt = 0;   // up to 9
    reg in_deadend = 0;

    always @(posedge clk) begin

        // -------- STARTUP --------
        if (!startup_done) begin
            startup_cnt <= startup_cnt + 1;
            motion <= FORWARD;
        end

        // -------- DECISION ONLY WHEN DONE --------
        else if (done) begin

            // ---- Dead-end detection (111) ----
            if (wall == 3'b111 && !in_deadend) begin
                deadend_cnt <= deadend_cnt + 1;
                in_deadend  <= 1;
            end
            else if (wall != 3'b111) begin
                in_deadend <= 0;
            end

            // -------- DEFAULT LOGIC --------
            motion <= FORWARD;   // safe default

            case (wall)
                3'b000: motion <= FORWARD;
                3'b001: motion <= LEFT;
                3'b010: motion <= LEFT;
                3'b011: motion <= LEFT;
                3'b100: motion <= FORWARD;
                3'b101: motion <= FORWARD;
                3'b110: motion <= RIGHT;
                3'b111: motion <= UTURN;
            endcase

            // -------- DEAD-END BASED OVERRIDES --------
            case (deadend_cnt)

                // after 4th deadend
                4: begin
                    if (wall == 3'b001)
                        motion <= FORWARD;
                end

                // after 5th deadend
                5: begin
                    if (wall == 3'b100)
                        motion <= RIGHT;
                    else if (wall == 3'b001)
                        motion <= LEFT;
                end

                // after 6th deadend
                6: begin
                    if (wall == 3'b001)
                        motion <= FORWARD;
                end

                // after 7th deadend
                7: begin
                    if (wall == 3'b001)
                        motion <= LEFT;
                end

                // after 9th deadend
                9: begin
                    if (wall == 3'b101)
                        motion <= RIGHT;
                end

            endcase
        end
        // else: hold previous motion
    end
endmodule
