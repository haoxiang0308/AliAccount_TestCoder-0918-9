const std = @import("std");

// Union enum para representar diferentes tipos de erros
const MathError = error{
    DivisionByZero,
    NegativeSquareRoot,
    Overflow,
};

// Union enum que pode ser um valor ou um erro
const MathResult = union(enum) {
    value: f64,
    err: MathError,

    pub fn isOk(self: MathResult) bool {
        return self == .value;
    }

    pub fn isError(self: MathResult) bool {
        return self == .err;
    }

    pub fn get(self: MathResult) !f64 {
        return switch (self) {
            .value => |v| v,
            .err => |e| e,
        };
    }
};

// Função que retorna uma union enum com resultado ou erro
fn safeDivide(a: f64, b: f64) MathResult {
    if (b == 0.0) {
        return MathResult{ .err = MathError.DivisionByZero };
    }
    return MathResult{ .value = a / b };
}

// Função que retorna uma union enum com resultado ou erro
fn safeSqrt(x: f64) MathResult {
    if (x < 0.0) {
        return MathResult{ .err = MathError.NegativeSquareRoot };
    }
    return MathResult{ .value = @sqrt(x) };
}

// Função que usa try com error union tradicional
fn calculateHypotenuse(a: f64, b: f64) !f64 {
    const sum = a * a + b * b;
    if (sum < 0) {
        return MathError.Overflow;
    }
    return @sqrt(sum);
}

pub fn main() !void {
    var stdout = std.io.getStdOut().writer();

    try stdout.print("=== Tratamento de Erros em Zig ===\n\n", .{});

    // Exemplo 1: Usando union enum para capturar erro sem propagar
    try stdout.print("Exemplo 1: safeDivide(10, 2)\n", .{});
    const result1 = safeDivide(10.0, 2.0);
    switch (result1) {
        .value => |v| try stdout.print("  Resultado: {d}\n", .{v}),
        .err => |e| try stdout.print("  Erro: {}\n", .{e}),
    }

    try stdout.print("\nExemplo 2: safeDivide(10, 0)\n", .{});
    const result2 = safeDivide(10.0, 0.0);
    switch (result2) {
        .value => |v| try stdout.print("  Resultado: {d}\n", .{v}),
        .err => |e| try stdout.print("  Erro: {}\n", .{e}),
    }

    // Exemplo 3: safeSqrt com número negativo
    try stdout.print("\nExemplo 3: safeSqrt(-4)\n", .{});
    const result3 = safeSqrt(-4.0);
    if (result3.isError()) {
        try stdout.print("  Detectado erro sem usar switch!\n", .{});
    } else {
        try stdout.print("  Resultado: {d}\n", .{result3.get() catch 0});
    }

    // Exemplo 4: safeSqrt com número positivo
    try stdout.print("\nExemplo 4: safeSqrt(16)\n", .{});
    const result4 = safeSqrt(16.0);
    try stdout.print("  Resultado: {d}\n", .{try result4.get()});

    // Exemplo 5: Usando try com error union tradicional
    try stdout.print("\nExemplo 5: calculateHypotenuse(3, 4)\n", .{});
    const hyp = try calculateHypotenuse(3.0, 4.0);
    try stdout.print("  Hipotenusa: {d}\n", .{hyp});

    // Gerar nome aleatório para o arquivo
    var prng = std.rand.DefaultPrng.init(@intCast(std.time.timestamp()));
    const random_id = prng.random().intRangeAtMost(u32, 10000, 99999);
    const filename = try std.fmt.allocPrint(
        std.heap.page_allocator,
        "resultado_{}.txt",
        .{random_id},
    );
    defer std.heap.page_allocator.free(filename);

    // Criar e escrever no arquivo
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();

    const writer = file.writer();

    try writer.print("=== Resultados das Operações Matemáticas ===\n\n", .{});
    try writer.print("safeDivide(10, 2) = {d}\n", .{try result1.get()});
    try writer.print("safeDivide(10, 0) = ERRO: DivisionByZero\n", .{});
    try writer.print("safeSqrt(-4) = ERRO: NegativeSquareRoot\n", .{});
    try writer.print("safeSqrt(16) = {d}\n", .{try result4.get()});
    try writer.print("calculateHypotenuse(3, 4) = {d}\n", .{hyp});
    try writer.print("\n=== Tipos de Erros Suportados ===\n", .{});
    try writer.print("- DivisionByZero\n", .{});
    try writer.print("- NegativeSquareRoot\n", .{});
    try writer.print("- Overflow\n", .{});

    try stdout.print("\nArquivo salvo como: {s}\n", .{filename});
}
