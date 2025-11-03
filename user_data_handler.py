import json
import random
import string
from typing import Dict, Any

def save_user_data(user_data: Dict[str, Any], base_filename: str = "user_data") -> str:
    """
    Manipula um dicionário de dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        user_data (Dict[str, Any]): Dicionário contendo os dados do usuário
        base_filename (str): Nome base para o arquivo (padrão: "user_data")
    
    Returns:
        str: Nome do arquivo gerado
    """
    # Manipulando o dicionário - adicionando timestamp e validando dados
    import datetime
    user_data['timestamp'] = datetime.datetime.now().isoformat()
    
    # Garantindo que certos campos existam
    required_fields = ['name', 'email', 'age']
    for field in required_fields:
        if field not in user_data:
            user_data[field] = "N/A"
    
    # Gerando nome aleatório para o arquivo
    random_suffix = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    filename = f"{base_filename}_{random_suffix}.json"
    
    # Salvando o dicionário em formato JSON
    with open(filename, 'w', encoding='utf-8') as file:
        json.dump(user_data, file, ensure_ascii=False, indent=2)
    
    return filename

def load_user_data(filename: str) -> Dict[str, Any]:
    """
    Carrega dados de usuário de um arquivo JSON.
    
    Args:
        filename (str): Nome do arquivo a ser carregado
    
    Returns:
        Dict[str, Any]: Dicionário com os dados do usuário
    """
    with open(filename, 'r', encoding='utf-8') as file:
        return json.load(file)

# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    user_info = {
        'name': 'João Silva',
        'email': 'joao.silva@example.com',
        'age': 30,
        'city': 'São Paulo'
    }
    
    # Salvando os dados
    filename = save_user_data(user_info)
    print(f"Dados do usuário salvos em: {filename}")
    
    # Carregando e exibindo os dados
    loaded_data = load_user_data(filename)
    print("Dados carregados:")
    for key, value in loaded_data.items():
        print(f"  {key}: {value}")