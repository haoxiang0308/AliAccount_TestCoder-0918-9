# Classe base
class Animal
  def initialize(nome)
    @nome = nome
  end

  def fazer_som
    "O animal faz um som"
  end

  def nome
    @nome
  end
end

# Classe derivada que herda de Animal
class Cachorro < Animal
  def initialize(nome, raca)
    super(nome)  # Chama o construtor da classe pai
    @raca = raca
  end

  # Sobrescrita do método fazer_som
  def fazer_som
    "O cachorro #{@nome} late: Au au!"
  end

  def raca
    @raca
  end
end

# Exemplo de uso
cachorro = Cachorro.new("Rex", "Labrador")
puts cachorro.fazer_som  # Saída: O cachorro Rex late: Au au!
puts "Raça: #{cachorro.raca}"