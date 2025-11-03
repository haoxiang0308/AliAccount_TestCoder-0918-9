// Módulo Verilog para un multiplexor 2:1
module mux2to1(
    input wire [0:0] sel,      // Bit de selección
    input wire [0:0] in0,      // Entrada 0
    input wire [0:0] in1,      // Entrada 1
    output reg [0:0] out       // Salida
);

    always @(*) begin
        case(sel)
            1'b0: out = in0;
            1'b1: out = in1;
        endcase
    end

endmodule