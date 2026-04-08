module ultrasonic_fsm (
    input  wire clk,
    input  wire echo_L,
    input  wire echo_F,
    input  wire echo_R,
    output reg  trig_L = 0,
    output reg  trig_F = 0,
    output reg  trig_R = 0,
    output reg  done   = 0
);

    localparam TRIG = 10;
    localparam GAP  = 60000;

    reg [3:0] state = 0;
    reg [15:0] cnt = 0;
    reg seen = 0;

    always @(posedge clk) begin
        done <= 0;
        case (state)
            0: begin cnt<=0; state<=1; end
            1: begin trig_L<=1; cnt<=cnt+1;
                if (cnt==TRIG) begin trig_L<=0; cnt<=0; state<=2; end end
            2: begin if (echo_L) seen<=1;
                if (seen && !echo_L) begin seen<=0; state<=3; end end
            3: begin cnt<=cnt+1; if (cnt==GAP) begin cnt<=0; state<=4; end end

            4: begin trig_F<=1; cnt<=cnt+1;
                if (cnt==TRIG) begin trig_F<=0; cnt<=0; state<=5; end end
            5: begin if (echo_F) seen<=1;
                if (seen && !echo_F) begin seen<=0; state<=6; end end
            6: begin cnt<=cnt+1; if (cnt==GAP) begin cnt<=0; state<=7; end end

            7: begin trig_R<=1; cnt<=cnt+1;
                if (cnt==TRIG) begin trig_R<=0; cnt<=0; state<=8; end end
            8: begin if (echo_R) seen<=1;
                if (seen && !echo_R) begin seen<=0; state<=9; end end
            9: begin cnt<=cnt+1; if (cnt==GAP) begin state<=10; end end
           10: begin done<=1; state<=0; end
        endcase
    end
endmodule
