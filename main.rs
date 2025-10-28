use std::fs::File;
use std::io::Write;

// Определение структуры пользователя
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

    // Генерация имени файла с использованием текущего времени в наносекундах для "случайности"
    let start = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)
        .expect("Ошибка получения времени");
    let random_filename = format!("user_data_{}.txt", start.as_nanos());
    
    // Сохранение данных пользователя в файл
    let mut file = File::create(&random_filename).expect("Ошибка создания файла");
    writeln!(file, "Имя: {}", user.name).expect("Ошибка записи имени");
    writeln!(file, "Возраст: {}", user.age).expect("Ошибка записи возраста");
    
    println!("Структура пользователя сохранена в файл: {}", random_filename);
}