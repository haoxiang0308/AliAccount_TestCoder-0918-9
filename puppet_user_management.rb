class Puppet
  def initialize
    @users = {}
  end

  # Método para crear un nuevo usuario
  def create_user(username, password = nil, groups = [])
    if @users.key?(username)
      puts "El usuario '#{username}' ya existe."
      return false
    end
    
    @users[username] = {
      password: password,
      groups: groups,
      created_at: Time.now
    }
    
    puts "Usuario '#{username}' creado exitosamente."
    true
  end

  # Método para eliminar un usuario
  def delete_user(username)
    if @users.key?(username)
      @users.delete(username)
      puts "Usuario '#{username}' eliminado exitosamente."
      true
    else
      puts "El usuario '#{username}' no existe."
      false
    end
  end

  # Método para listar todos los usuarios
  def list_users
    if @users.empty?
      puts "No hay usuarios registrados."
      return []
    end
    
    puts "Usuarios registrados:"
    @users.each_key { |username| puts "  - #{username}" }
    @users.keys
  end

  # Método para verificar si un usuario existe
  def user_exists?(username)
    @users.key?(username)
  end

  # Método para añadir un usuario a un grupo
  def add_user_to_group(username, group)
    if @users.key?(username)
      @users[username][:groups] << group unless @users[username][:groups].include?(group)
      puts "Usuario '#{username}' añadido al grupo '#{group}'."
      true
    else
      puts "El usuario '#{username}' no existe."
      false
    end
  end

  # Método para obtener información sobre un usuario
  def get_user_info(username)
    if @users.key?(username)
      user_info = @users[username]
      puts "Información del usuario '#{username}':"
      puts "  Fecha de creación: #{user_info[:created_at]}"
      puts "  Grupos: #{user_info[:groups].join(', ')}"
      puts "  Tiene contraseña: #{!user_info[:password].nil?}"
      user_info
    else
      puts "El usuario '#{username}' no existe."
      nil
    end
  end
end

# Ejemplo de uso
if __FILE__ == $0
  puppet = Puppet.new
  
  # Crear algunos usuarios
  puppet.create_user("juan", "password123", ["users"])
  puppet.create_user("ana", "password456", ["users", "admin"])
  puppet.create_user("pedro", nil, ["users"])
  
  # Listar usuarios
  puppet.list_users
  
  # Añadir usuario a un grupo
  puppet.add_user_to_group("juan", "developers")
  
  # Obtener información de un usuario
  puppet.get_user_info("ana")
  
  # Verificar si un usuario existe
  puts "¿Existe el usuario 'ana'? #{puppet.user_exists?('ana')}"
  
  # Eliminar un usuario
  puppet.delete_user("pedro")
  
  # Listar usuarios nuevamente
  puppet.list_users
end