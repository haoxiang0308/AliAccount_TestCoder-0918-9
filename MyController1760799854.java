import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class MyController {
    
    @GetMapping("/hello")
    public String getHello() {
        return "Hello, World!";
    }
    
    public static void main(String[] args) {
        SpringApplication.run(MyController.class, args);
    }
}