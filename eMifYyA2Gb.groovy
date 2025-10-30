// Exemplo de closure em Groovy para manipular coleções
def numeros = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Closure para filtrar números pares
def filtrarPares = { it % 2 == 0 }

// Closure para dobrar o valor
def dobrarValor = { it * 2 }

// Closure para somar dois números
def somar = { a, b -> a + b }

// Usando os closures com coleções
println "Números originais: ${numeros}"
println "Números pares: ${numeros.findAll(filtrarPares)}"
println "Números pares dobrados: ${numeros.findAll(filtrarPares).collect(dobrarValor)}"
println "Soma de todos os números: ${numeros.inject(somar)}"

// Exemplo de closure com map
def pessoas = [
    [nome: 'João', idade: 25],
    [nome: 'Maria', idade: 30],
    [nome: 'Pedro', idade: 22]
]

def adultos = pessoas.findAll { it.idade >= 25 }
def nomesAdultos = adultos.collect { it.nome }

println "Pessoas adultas: ${nomesAdultos}"

// Closure para transformar cada elemento
def transformarMaiuscula = { string -> string.toUpperCase() }
def nomes = ['ana', 'bruno', 'carla']
def nomesMaiusculos = nomes.collect(transformarMaiuscula)

println "Nomes em maiúsculo: ${nomesMaiusculos}"