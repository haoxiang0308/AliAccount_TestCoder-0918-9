// Multiplexor 2:1 en Verilog
// Archivo generado aleatoriamente

module mux2to1 (
    input  wire a,       // Entrada 0
    input  wire b,       // Entrada 1
    input  wire sel,     // Señal de selección
    output wire y        // Salida
);

    assign y = sel ? b : a;

endmodule
