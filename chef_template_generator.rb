#!/usr/bin/env ruby

require 'erb'
require 'securerandom'

# Dados para preencher o template
template_data = {
  server_name: 'web-server-01',
  port: 8080,
  environment: 'production',
  database_host: 'db.example.com',
  database_port: 5432,
  max_connections: 100,
  log_level: 'INFO',
  app_name: 'myapp',
  ssl_enabled: true,
  maintenance_mode: false
}

# Ler o template ERB
template_content = File.read('config_template.erb')
template = ERB.new(template_content)

# Preencher o template com os dados
rendered_config = template.result_with_hash(template_data)

# Gerar um nome de arquivo aleatório
random_filename = "config_#{SecureRandom.hex(8)}.txt"

# Salvar o arquivo gerado
File.write(random_filename, rendered_config)

puts "Arquivo de configuração gerado: #{random_filename}"
puts "Conteúdo gerado:"
puts rendered_config