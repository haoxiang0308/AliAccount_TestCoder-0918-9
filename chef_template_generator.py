#!/usr/bin/env python3

import string
import random
import os
from datetime import datetime

def generate_random_filename():
    """Gera um nome de arquivo aleatório"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    return f"config_{timestamp}_{random_string}.txt"

def render_template(**kwargs):
    """Renderiza o template com os valores fornecidos"""
    # Ler o conteúdo do template
    with open('config_template.erb', 'r') as f:
        template_content = f.read()
    
    # Substituir as variáveis no template
    rendered_content = template_content
    for key, value in kwargs.items():
        placeholder = f'<%= @{key} %>'
        rendered_content = rendered_content.replace(placeholder, str(value))
    
    return rendered_content

# Dados para preencher o template
template_data = {
    'server_name': 'web-server-01',
    'port': 8080,
    'environment': 'production',
    'database_host': 'db.example.com',
    'database_port': 5432,
    'max_connections': 100,
    'log_level': 'INFO',
    'app_name': 'myapp',
    'ssl_enabled': 'true',
    'maintenance_mode': 'false'
}

# Renderizar o template com os dados
rendered_config = render_template(**template_data)

# Gerar um nome de arquivo aleatório
random_filename = generate_random_filename()

# Salvar o arquivo gerado
with open(random_filename, 'w') as f:
    f.write(rendered_config)

print(f"Arquivo de configuração gerado: {random_filename}")
print("Conteúdo gerado:")
print(rendered_config)