class Pessoa {
  String nome;
  int idade;
  String? email;

  // Construtor padrão
  Pessoa(this.nome, this.idade, {this.email});

  // Construtor nomeado
  Pessoa.comEmail(this.nome, this.idade, this.email);

  // Outro construtor nomeado
  Pessoa.anonima(this.idade) : nome = 'Anônimo', email = null;

  @override
  String toString() {
    return 'Pessoa(nome: $nome, idade: $idade, email: $email)';
  }
}

void main() {
  // Exemplos de uso dos construtores
  var pessoa1 = Pessoa('João', 30);
  var pessoa2 = Pessoa.comEmail('Maria', 25, 'maria@email.com');
  var pessoa3 = Pessoa.anonima(20);
  
  print(pessoa1);
  print(pessoa2);
  print(pessoa3);
}