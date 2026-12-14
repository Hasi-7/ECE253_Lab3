module part3(input logic Clock, Reset_b, input logic [3:0] Data,
             input logic [2:0] Function,
             output logic [7:0] ALU_reg_out);

    logic [3:0] A, B;
    logic [7:0] ALUout;

    assign A = Data;
    assign B = ALU_reg_out[3:0];

    always_comb begin
        case (Function)
            3'd0:    ALUout = A + B;  // A + B
            3'd1:    ALUout = A * B;  // A * B
            3'd2:    ALUout = {4'b0000, B} << A;            
            3'd3:    ALUout = ALU_reg_out;                  
            default: ALUout = ALU_reg_out;                  
        endcase
    end

    always_ff @(posedge Clock) begin
        if (Reset_b)
            ALU_reg_out <= 8'b00000000;
        else
            ALU_reg_out <= ALUout;
    end

endmodule