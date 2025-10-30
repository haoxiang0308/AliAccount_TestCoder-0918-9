class Pessoa {
  String nome;
  int idade;
  String? cidade;

  // Construtor nomeado padrão
  Pessoa({required this.nome, required this.idade, this.cidade});

  // Construtor nomeado adicional
  Pessoa.jovem(this.nome) : idade = 18, cidade = 'Desconhecida';

  // Outro construtor nomeado
  Pessoa.anonima({this.idade = 0, this.cidade}) : nome = 'Anônimo';

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, cidade: $cidade)';
  }
}

void main() {
  // Usando diferentes construtores nomeados
  var pessoa1 = Pessoa(nome: 'João', idade: 25, cidade: 'São Paulo');
  var pessoa2 = Pessoa.jovem('Maria');
  var pessoa3 = Pessoa.anonima(idade: 10, cidade: 'Rio de Janeiro');

  print(pessoa1);
  print(pessoa2);
  print(pessoa3);
}