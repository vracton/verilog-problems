module Microcontroller_tb();
    reg clock;
    reg reset;
    reg sig_Lid_Closed;
    reg sig_Coin;
    reg sig_Cancel;
    reg sig_Time_Out;
    reg sig_Out_Of_Balance;
    reg sig_Motor_Failure;
    wire [2:0] state;

    Microcontroller uut(
        .clock(clock),
        .reset(reset),
        .sig_Lid_Closed(sig_Lid_Closed),
        .sig_Coin(sig_Coin),
        .sig_Cancel(sig_Cancel),
        .sig_Time_Out(sig_Time_Out),
        .sig_Out_Of_Balance(sig_Out_Of_Balance),
        .sig_Motor_Failure(sig_Motor_Failure),
        .state(state)
    );

    // Clock generator
    initial begin
        clock = 0;
        forever #10 clock = ~clock; // 20ns clock period
    end

    // Test Sequence
    initial begin 
        $dumpfile("Microcontroller_tb.vcd");
        $dumpvars(0, Microcontroller_tb);

        // Initialize and apply reset
        reset = 1'b1;
        sig_Coin = 1'b0;
        sig_Lid_Closed = 1'b0; 
        sig_Cancel = 1'b0;
        sig_Time_Out = 1'b0;
        sig_Out_Of_Balance = 1'b0;
        sig_Motor_Failure = 1'b0;
        
        #40; // Hold reset for a few clock cycles
        reset = 1'b0;

        #20; // Wait a moment after reset

        // 1. Insert a coin
        $display("T=%0t: Inserting coin...", $time);
        sig_Coin = 1'b1;
        #20;
        sig_Coin = 1'b0;

        #20; 

        // 2. Close the lid
        $display("T=%0t: Closing lid...", $time);
        sig_Lid_Closed = 1'b1;

        #400; // Let it run long enough to see several states change

        // 3. End the simulation
        $display("T=%0t: Test finished.", $time);
        $finish; 
    end
endmodule