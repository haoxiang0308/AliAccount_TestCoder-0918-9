use std::fs::File;
use std::io::Write;
use serde::{Deserialize, Serialize};
use serde_json;

// Определение структуры пользователя
#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра структуры
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };

    // Генерация случайного имени файла
    let random_filename = format!("user_data_{}.json", rand::random::<u32>());
    
    // Сохранение структуры в файл в формате JSON
    let json_data = serde_json::to_string(&user).expect("Ошибка сериализации");
    let mut file = File::create(&random_filename).expect("Ошибка создания файла");
    file.write_all(json_data.as_bytes()).expect("Ошибка записи в файл");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}

// Добавляем зависимости вручную в комментариях, так как это просто пример
// В реальном проекте нужно будет добавить в Cargo.toml:
// [dependencies]
// serde = { version = "1.0", features = ["derive"] }
// serde_json = "1.0"
// rand = "0.8"