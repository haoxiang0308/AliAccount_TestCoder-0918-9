import std/strutils
import std/random
import std/os

# Función para generar un nombre de archivo aleatorio
proc generateRandomFileName(): string =
  let chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  var result = ""
  for i in 0..10:
    result.add(chars[rand(chars.high)])
  result.add(".txt")
  return result

# Ejemplo de nombre completo
var firstName = "juan"
var lastName = "perez"
var middleName = "alberto"

# Formatear el nombre completo
let formattedName = capitalizeAscii(firstName) & " " & 
                   capitalizeAscii(middleName) & " " & 
                   capitalizeAscii(lastName)

# Generar nombre de archivo aleatorio
let fileName = generateRandomFileName()

# Guardar el nombre formateado en el archivo
writeFile(fileName, formattedName)

echo "Nombre formateado: ", formattedName
echo "Guardado en archivo: ", fileName