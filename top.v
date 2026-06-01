module top(
    input wire [17:0] SW,
    output reg [17:0] LED_RED);

    always @* begin
        LED_RED[17:0] = 18'b0;          // default all LEDs off

        LED_RED[3:0] = SW[7:4] - SW[3:0];  // subtract the two 4-bit numbers
    end
endmodule