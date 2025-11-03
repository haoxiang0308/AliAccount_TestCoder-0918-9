import 'dart:io';
import 'dart:math';

void main() {
  // Crear un Map para almacenar calificaciones
  Map<String, double> calificaciones = {
    'Matemáticas': 85.5,
    'Español': 92.0,
    'Ciencias': 78.5,
    'Historia': 88.0,
    'Inglés': 91.5,
  };

  // Generar un nombre de archivo aleatorio
  String nombreArchivo = generarNombreAleatorio();

  // Guardar el Map en un archivo
  guardarCalificacionesEnArchivo(calificaciones, nombreArchivo);

  print('Calificaciones guardadas en el archivo: $nombreArchivo');
}

String generarNombreAleatorio() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String nombre = 'calificaciones_';
  for (int i = 0; i < 10; i++) {
    nombre += chars[random.nextInt(chars.length)];
  }
  nombre += '.txt';
  return nombre;
}

void guardarCalificacionesEnArchivo(Map<String, double> calificaciones, String nombreArchivo) {
  File archivo = File(nombreArchivo);
  StringBuffer contenido = StringBuffer();

  contenido.writeln('Calificaciones:');
  contenido.writeln('===============');
  calificaciones.forEach((asignatura, calificacion) {
    contenido.writeln('$asignatura: $calificacion');
  });

  archivo.writeAsStringSync(contenido.toString());
}