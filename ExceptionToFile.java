import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionToFile {
    public static void main(String[] args) {
        try {
            // Forçando uma exceção de divisão por zero
            int resultado = 10 / 0;
        } catch (ArithmeticException e) {
            // Capturando a exceção e salvando em um arquivo com nome aleatório
            String nomeArquivo = "arquivo_" + System.currentTimeMillis() + "_" + new Random().nextInt(1000) + ".txt";
            
            try (FileWriter writer = new FileWriter(nomeArquivo)) {
                writer.write("Exceção capturada: " + e.getMessage() + "\n");
                writer.write("Tipo de exceção: " + e.getClass().getName() + "\n");
                writer.write("Data e hora: " + java.time.LocalDateTime.now() + "\n");
                
                System.out.println("Exceção capturada e salva no arquivo: " + nomeArquivo);
            } catch (IOException ioException) {
                System.out.println("Erro ao escrever no arquivo: " + ioException.getMessage());
            }
        }
    }
}