import toml
import datetime
import random
import string

# Gerar um nome aleatório para o arquivo
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
filename = f"{random_name}.toml"

# Criar dados TOML com um valor datetime
data = {
    "config": {
        "timestamp": datetime.datetime.now()
    }
}

# Escrever os dados no arquivo TOML
with open(filename, 'w') as f:
    toml.dump(data, f)

print(f"Arquivo TOML criado: {filename}")
print(f"Conteúdo do arquivo:\n{toml.dumps(data)}")