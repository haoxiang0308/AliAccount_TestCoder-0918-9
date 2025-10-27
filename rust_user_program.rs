use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};
use std::fmt;

// Определение структуры User
#[derive(Debug)]
struct User {
    name: String,
    age: u32,
}

impl User {
    fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
    
    // Метод для сохранения пользователя в файл
    fn save_to_random_file(&self) -> std::io::Result<String> {
        // Генерируем случайное имя файла на основе текущего времени
        let now = SystemTime::now()
            .duration_since(UNIX_EPOCH)
            .unwrap()
            .as_nanos();
        let filename = format!("user_data_{}.txt", now);
        
        let mut file = File::create(&filename)?;
        writeln!(file, "Name: {}", self.name)?;
        writeln!(file, "Age: {}", self.age)?;
        
        Ok(filename)
    }
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User::new("Alice".to_string(), 30);
    
    // Сохраняем в файл со случайным именем
    match user.save_to_random_file() {
        Ok(filename) => println!("User saved to file: {}", filename),
        Err(e) => eprintln!("Error saving user: {}", e),
    }
}

// Реализация трейта Display для красивого вывода
impl fmt::Display for User {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "User {{ name: {}, age: {} }}", self.name, self.age)
    }
}