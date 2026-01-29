# Función para calcular la desviación estándar y guardarla en un archivo con nombre aleatorio
calcular_y_guardar_std <- function(datos) {
  # Calcular la desviación estándar
  sd_valor <- sd(datos)
  
  # Generar un nombre aleatorio para el archivo
  nombre_aleatorio <- paste0("std_result_", sample(1:100000, 1), ".txt")
  
  # Guardar el resultado en el archivo
  writeLines(paste0("Desviación estándar: ", sd_valor), nombre_aleatorio)
  
  # Devolver el valor y el nombre del archivo
  list(desviacion_estandar = sd_valor, archivo = nombre_aleatorio)
}

# Ejemplo de uso
# resultado <- calcular_y_guardar_std(c(1, 2, 3, 4, 5))
# print(resultado)
