class Pessoa {
  String nome;
  int idade;
  String? endereco;

  // Construtor padrão
  Pessoa(this.nome, this.idade, [this.endereco]);

  // Construtor nomeado
  Pessoa.comEndereco(this.nome, this.idade, this.endereco);

  // Construtor nomeado com nome diferente
  Pessoa.anonima(this.idade) : nome = 'Anônimo', endereco = null;

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, endereco: $endereco)';
  }
}

void main() {
  // Exemplos de uso dos diferentes construtores
  var pessoa1 = Pessoa('João', 30);
  var pessoa2 = Pessoa.comEndereco('Maria', 25, 'Rua A, 123');
  var pessoa3 = Pessoa.anonima(20);

  print(pessoa1);
  print(pessoa2);
  print(pessoa3);
}