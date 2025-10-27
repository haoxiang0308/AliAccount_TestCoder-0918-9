// Определение структуры User в Rust
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

// Пример использования (закомментирован, так как требует дополнительных зависимостей для сохранения в файл)
/*
fn main() {
    let user = User::new("Alice".to_string(), 30);
    println!("Created user: {}, age: {}", user.name, user.age);
}
*/