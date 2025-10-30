# Template em Nim para gerar código repetitivo - Nome aleatório
# Este exemplo demonstra como usar templates para criar funções de validação

template criarValidacao*(nomeCampo: untyped, tipoCampo: untyped, condicao: untyped) =
  ## Cria uma função de validação para um campo específico
  proc validar`nomeCampo`(valor: tipoCampo): bool =
    return condicao(valor)

# Exemplo de uso do template para criar validações
criarValidacao(Idade, int, proc(x: int): bool = x >= 0 and x <= 120)
criarValidacao(Nome, string, proc(x: string): bool = x.len > 0 and x.len <= 100)
criarValidacao(Email, string, proc(x: string): bool = x.contains("@") and x.contains("."))

# Testando as funções geradas
echo "Validade idade 25: ", validarIdade(25)
echo "Validade idade 150: ", validarIdade(150)
echo "Validade nome 'João': ", validarNome("João")
echo "Validade nome '': ", validarNome("")
echo "Validade email 'teste@exemplo.com': ", validarEmail("teste@exemplo.com")
echo "Validade email 'invalido': ", validarEmail("invalido")