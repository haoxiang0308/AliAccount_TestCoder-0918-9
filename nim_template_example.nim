# Template em Nim para gerar código repetitivo
# Este exemplo mostra como usar templates para evitar repetição de código

template generateGetterSetter*(typeName: untyped, fieldName: untyped, fieldType: untyped) =
  ## Gera getter e setter para um campo de tipo específico
  proc `fieldName`(obj: typeName): fieldType =
    return obj.fieldName
  
  proc `fieldName=`(obj: var typeName, value: fieldType) =
    obj.fieldName = value

# Exemplo de uso do template
type
  Pessoa = object
    nome*: string
    idade*: int

# Usando o template para gerar getter e setter para os campos
generateGetterSetter(Pessoa, nome, string)
generateGetterSetter(Pessoa, idade, int)

# Exemplo de uso
var p: Pessoa
p.nome = "João"
p.idade = 30

echo "Nome: ", p.nome
echo "Idade: ", p.idade