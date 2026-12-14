module fa(input logic a, b, ci, output logic s, co);
    assign s  = a ^ b ^ ci;
    assign co = (a & b) | (b & ci) | (a & ci);
endmodule

module part1(input logic [3:0] a, b, input logic c_in,
             output logic [3:0] s, c_out);
    fa fa0 (.a(a[0]), .b(b[0]), .ci(c_in), .s(s[0]), .co(c_out[0]));
    fa fa1 (.a(a[1]), .b(b[1]), .ci(c_out[0]), .s(s[1]), .co(c_out[1]));
    fa fa2 (.a(a[2]), .b(b[2]), .ci(c_out[1]), .s(s[2]), .co(c_out[2]));
    fa fa3 (.a(a[3]), .b(b[3]), .ci(c_out[2]), .s(s[3]), .co(c_out[3]));
endmodule

module part2(input logic [3:0] A, B, input logic [1:0] Function,
             output logic [7:0] ALUout);

    logic [3:0] s, c_out; //RCA

    logic [7:0] rca_out, or_out, and_out, cat_out; //Mux

    // Function 0
    part1 rca (.a(A), .b(B), .c_in(1'b0), .s(s), .c_out(c_out));
    assign rca_out = {3'b000, c_out[3], s};

    // Function 1
    assign or_out = {7'b0000000, |{A, B}};

    // Function 2
    assign and_out = {7'b0000000, &{A, B}};

    // Function 3
    assign cat_out = {A, B};

    // 4-to-1 mux
    always_comb begin
        case (Function)
            2'd0:   ALUout = rca_out;
            2'd1:   ALUout = or_out;
            2'd2:   ALUout = and_out;
            2'd3:   ALUout = cat_out;
            default: ALUout = 8'b00000000;
        endcase
    end

endmodule