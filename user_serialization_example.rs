// Пример Rust-кода для создания структуры User и сохранения в файл
// Этот код требует зависимости: serde, serde_json, rand

use std::fs::File;
use std::io::Write;
use serde::{Serialize, Deserialize};
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Serialize, Deserialize, Debug, Clone)]
pub struct User {
    pub name: String,
    pub age: u32,
}

fn main() {
    // Создаем экземпляр структуры User
    let user = User {
        name: String::from("John Doe"),
        age: 30,
    };

    // Генерируем случайное имя файла
    let random_filename: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.json", random_filename);
    
    // Сохраняем структуру в файл в формате JSON
    let data = serde_json::to_string(&user).unwrap();
    let mut file = File::create(&filename).unwrap();
    file.write_all(data.as_bytes()).unwrap();
    
    println!("Структура пользователя сохранена в файл: {}", filename);
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User {
            name: String::from("Test User"),
            age: 25,
        };
        
        assert_eq!(user.name, "Test User");
        assert_eq!(user.age, 25);
    }
}