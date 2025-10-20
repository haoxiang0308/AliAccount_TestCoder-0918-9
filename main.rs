use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Debug, Clone)]
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User::new("Alice".to_string(), 30);
    
    // Генерируем случайное имя файла
    let mut rng = rand::thread_rng();
    let random_number: u32 = rng.gen();
    let filename = format!("user_data_{}.txt", random_number);
    
    // Сохраняем данные пользователя в файл
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Пользователь сохранен в файл: {}", filename);
}