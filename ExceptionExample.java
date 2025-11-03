import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

public class ExceptionExample {
    public static void main(String[] args) {
        try {
            // Throw an exception intentionally
            throw new IllegalArgumentException("This is a test exception!");
        } catch (IllegalArgumentException e) {
            // Capture the exception
            System.out.println("Exception caught: " + e.getMessage());
            
            // Generate a random filename
            String chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
            StringBuilder fileName = new StringBuilder();
            Random random = new Random();
            
            // Create a random name with 10 characters
            for (int i = 0; i < 10; i++) {
                fileName.append(chars.charAt(random.nextInt(chars.length())));
            }
            fileName.append(".txt");
            
            // Write the exception details to the file
            try (FileWriter writer = new FileWriter(fileName.toString())) {
                writer.write("Exception caught: " + e.getMessage() + "\n");
                writer.write("Exception type: " + e.getClass().getName() + "\n");
                writer.write("Timestamp: " + java.time.LocalDateTime.now() + "\n");
                
                System.out.println("Exception details saved to file: " + fileName.toString());
            } catch (IOException ioException) {
                System.out.println("Could not write to file: " + ioException.getMessage());
            }
        }
    }
}