module elevator (
    input clk,
    input reset,
    input buttonPressed,
    input [7:0] floorReq,
    output reg [7:0] currentFloor,
    output reg movingUp,
    output reg doorOpen
);

reg [2:0] timer,

always @(posedge clk) begin
    if (reset) begin
        timer <= 0;
        currentFloor <= 0;
        movingUp <= 0;
        doorOpen <= 0;
    end else begin
        // close automatically
        if (doorOpen) begin
            if (~buttonPressed) begin
                if (timer < 3'b101) begin // 5 clock cycles as an example
                    timer <= timer + 1;
                end else begin
                    timer <= 0;
                    doorOpen <= 0;
                end
            end else begin 
                doorOpen <= 0;
                timer <= 0;
            end
        end

        if (buttonPressed & ~doorOpen) begin
            if (currentFloor == floorReq) begin
                buttonPressed <= 0;
                doorOpen <= 1;
            end else if (currentFloor < floorReq) begin
                movingUp <= 1;
                currentFloor <= currentFloor + 8'd1;
            end else if (currentFloor > floorReq) begin
                movingUp <= 0;
                currentFloor <= currentFloor - 8'd1;
            end
        end
    end
end

endmodule