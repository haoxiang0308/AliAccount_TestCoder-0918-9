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
    
    println!("Создан пользователь: {} с возрастом {}", user.name, user.age);
    
    // Сохранение данных в файл
    use std::fs::File;
    use std::io::Write;
    
    // Создаем случайное имя файла, используя текущее время
    use std::time::{SystemTime, UNIX_EPOCH};
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время пошло назад")
        .as_nanos();
    let random_filename = format!("user_data_{}.txt", now);
    
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
}