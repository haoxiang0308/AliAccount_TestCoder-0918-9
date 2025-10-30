// Definição de um serviço Thrift com métodos de RPC
namespace java com.example.thrift
namespace py thrift_service

// Definição de exceções
exception InvalidOperation {
  1: i32 code,
  2: string message
}

// Estrutura de exemplo
struct Data {
  1: i32 id,
  2: string name,
  3: optional string description
}

// Serviço com métodos de RPC
service CalculatorService {
  // Método simples de soma
  i32 add(1: i32 num1, 2: i32 num2),
  
  // Método para obter dados
  Data getData(1: i32 id) throws (1: InvalidOperation error),
  
  // Método para salvar dados
  bool saveData(1: Data data) throws (1: InvalidOperation error),
  
  // Método para calcular operações matemáticas
  i32 calculate(1: i32 num1, 2: i32 num2, 3: string operation) throws (1: InvalidOperation error),
  
  // Método void - apenas executa uma ação
  void performAction(1: string actionName)
}