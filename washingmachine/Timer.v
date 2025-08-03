module Timer (
    input  wire        clock,
    input  wire        reset,
    input  wire [2:0]  state,
    output reg         sig_Full,
    output reg         sig_Temperature,
    output reg         sig_Wash_Completed,
    output reg         sig_Rinse_Completed,
    output reg         sig_Spin_Completed
);
    
    parameter STATE_START = 3'd0;
    parameter STATE_READY = 3'd1;
    parameter STATE_FILL_WATER = 3'd2;
    parameter STATE_HEAT_WATER = 3'd3;
    parameter STATE_WASH = 3'd4;
    parameter STATE_RINSE = 3'd5;
    parameter STATE_SPIN = 3'd6;

    parameter FULL_WATER_TIME = 2'd2;
    parameter REQUIRED_TEMPERATURE_TIME = 2'd3;
    parameter WASH_TIME = 3'd5;
    parameter RINSE_TIME = 2'd3;
    parameter SPIN_TIME = 2'd3;

    reg [1:0] fill_Water_Counter;
    reg [1:0] heat_Water_Counter;
    reg [2:0] wash_Counter;
    reg [1:0] rinse_Counter;
    reg [1:0] spin_Counter;

    always @(posedge clock) begin
        if (reset) begin
            // Reset all counters and signals
            fill_Water_Counter <= 0;
            heat_Water_Counter <= 0;
            wash_Counter <= 0;
            rinse_Counter <= 0;
            spin_Counter <= 0;
            sig_Full <= 1'b0;
            sig_Temperature <= 1'b0;
            sig_Wash_Completed <= 1'b0;
            sig_Rinse_Completed <= 1'b0;
            sig_Spin_Completed <= 1'b0;
        end else begin
            // Default signals to low each cycle
            sig_Full <= 1'b0;
            sig_Temperature <= 1'b0;
            sig_Wash_Completed <= 1'b0;
            sig_Rinse_Completed <= 1'b0;
            sig_Spin_Completed <= 1'b0;

            // Handle counter resets when leaving states
            if (state != STATE_FILL_WATER) fill_Water_Counter <= 0;
            if (state != STATE_HEAT_WATER) heat_Water_Counter <= 0;
            if (state != STATE_WASH) wash_Counter <= 0;
            if (state != STATE_RINSE) rinse_Counter <= 0;
            if (state != STATE_SPIN) spin_Counter <= 0;

            case (state)
                STATE_FILL_WATER: begin
                    if (fill_Water_Counter == FULL_WATER_TIME) sig_Full <= 1'b1;
                    else fill_Water_Counter <= fill_Water_Counter + 1;
                end
                STATE_HEAT_WATER: begin
                    if (heat_Water_Counter == REQUIRED_TEMPERATURE_TIME) sig_Temperature <= 1'b1;
                    else heat_Water_Counter <= heat_Water_Counter + 1;
                end
                STATE_WASH: begin
                    if (wash_Counter == WASH_TIME) sig_Wash_Completed <= 1'b1;
                    else wash_Counter <= wash_Counter + 1;
                end
                STATE_RINSE: begin
                    if (rinse_Counter == RINSE_TIME) sig_Rinse_Completed <= 1'b1;
                    else rinse_Counter <= rinse_Counter + 1;
                end
                STATE_SPIN: begin
                    if (spin_Counter == SPIN_TIME) sig_Spin_Completed <= 1'b1;
                    else spin_Counter <= spin_Counter + 1;
                end
            endcase
        end
    end
endmodule