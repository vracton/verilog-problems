module Controller(
    input  wire        clock,
    input  wire        reset,
    input  wire        sig_Lid_Closed,
    input  wire        sig_Coin,
    input  wire        sig_Cancel,
    input  wire        sig_Time_Out,
    input  wire        sig_Out_Of_Balance,
    input  wire        sig_Motor_Failure,
    input  wire        sig_Full,
    input  wire        sig_Temperature,
    input  wire        sig_Wash_Completed,
    input  wire        sig_Rinse_Completed,
    input  wire        sig_Spin_Completed,
    output wire        start,
    output wire        ready,
    output wire        fill_Water_Operation,
    output wire        heat_Water_Operation,
    output wire        wash_Operation,
    output wire        rinse_Operation,
    output wire        spin_Operation,
    output wire        fault,
    output wire        coin_Return,
    output wire        water_Intake,
    output wire        fault_Cleared,
    output reg  [2:0]  state
);

    parameter STATE_START = 3'd0;
    parameter STATE_READY = 3'd1;
    parameter STATE_FILL_WATER = 3'd2;
    parameter STATE_HEAT_WATER = 3'd3;
    parameter STATE_WASH = 3'd4;
    parameter STATE_RINSE = 3'd5;
    parameter STATE_SPIN = 3'd6;
    parameter STATE_FAULT = 3'd7;

    reg [2:0] next_State;

    // PROCESS 1: Sequential state register with synchronous reset
    always @(posedge clock) begin
        if (reset)
            state <= STATE_START;
        else
            state <= next_State;
    end

    // PROCESS 2: Combinational next-state logic
    always @(*) begin
        // Default to staying in the current state
        next_State = state; 

        case (state)
            STATE_START: begin
                if (sig_Coin)
                    next_State = STATE_READY;
            end
            STATE_READY: begin
                if (sig_Lid_Closed)
                    next_State = STATE_FILL_WATER;
                else if (sig_Cancel)
                    next_State = STATE_START;
            end
            STATE_FILL_WATER: begin
                if (sig_Cancel) next_State = STATE_START;
                else if (sig_Full) next_State = STATE_HEAT_WATER;
                else if (sig_Time_Out) next_State = STATE_FAULT;
            end
            STATE_HEAT_WATER: begin
                if (sig_Cancel) next_State = STATE_START;
                else if (sig_Temperature) next_State = STATE_WASH;
                else if (sig_Time_Out) next_State = STATE_FAULT;
            end
            STATE_WASH: begin
                if (sig_Cancel) next_State = STATE_START;
                else if (sig_Wash_Completed) next_State = STATE_RINSE;
                else if (sig_Out_Of_Balance) next_State = STATE_FAULT;
            end
            STATE_RINSE: begin
                if (sig_Cancel) next_State = STATE_START;
                else if (sig_Rinse_Completed) next_State = STATE_SPIN;
                else if (sig_Motor_Failure) next_State = STATE_FAULT;
            end
            STATE_SPIN: begin
                if (sig_Cancel) next_State = STATE_START;
                else if (sig_Spin_Completed) next_State = STATE_START;
                else if (sig_Motor_Failure || sig_Out_Of_Balance) next_State = STATE_FAULT;
            end
            STATE_FAULT:
                next_State = STATE_READY;
            
            default: 
                next_State = STATE_START;
        endcase     
    end

    // Output logic (Moore style - based only on state)
    assign start = (state == STATE_START);
    assign ready = (state == STATE_READY);
    assign fill_Water_Operation = (state == STATE_FILL_WATER);
    assign heat_Water_Operation = (state == STATE_HEAT_WATER);
    assign wash_Operation = (state == STATE_WASH);
    assign rinse_Operation = (state == STATE_RINSE);
    assign spin_Operation = (state == STATE_SPIN);
    assign fault = (state == STATE_FAULT);
    assign coin_Return = (state == STATE_READY);
    assign water_Intake = (state == STATE_FILL_WATER) || (state == STATE_RINSE);
    assign fault_Cleared = (state == STATE_FAULT);

endmodule