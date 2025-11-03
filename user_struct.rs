// Определение структуры User в Rust
#[derive(Debug, Clone)]
pub struct User {
    pub name: String,
    pub age: u32,
}

// Реализация конструктора для структуры User
impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_user_creation() {
        let user = User::new("John Doe".to_string(), 30);
        
        assert_eq!(user.name, "John Doe");
        assert_eq!(user.age, 30);
    }
}