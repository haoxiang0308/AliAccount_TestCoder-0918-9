# Recurso Chef para gestionar archivos
file '/tmp/ejemplo.txt' do
  content 'Este es un archivo gestionado por Chef'
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end