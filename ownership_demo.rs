// Rust所有权概念演示

fn main() {
    // 1. 所有权的基本概念
    println!("=== 所有权基本概念 ===");
    
    // 创建一个字符串
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // 将s1赋值给s2，此时s1的所有权被移动到s2
    let s2 = s1;
    // 注意：此时s1已经无效，下面这行代码会报错
    // println!("s1: {}", s1); // 这行会编译错误
    
    println!("s2: {}", s2);
    
    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    
    let s3 = String::from("world");
    takes_ownership(s3); // s3的所有权被转移到函数中
    
    // s3现在无效
    // println!("{}", s3); // 这行会报错
    
    let x = 5;
    makes_copy(x); // i32实现了Copy trait，所以这里只是复制
    println!("x is still available: {}", x); // x仍然有效
    
    // 3. 返回值和作用域
    println!("\n=== 返回值和作用域 ===");
    
    let s4 = gives_ownership(); // 函数返回值的所有权被转移给s4
    println!("s4: {}", s4);
    
    let s5 = String::from("hello again");
    let s6 = takes_and_gives_back(s5); // 传入s5，函数返回所有权给s6
    println!("s6: {}", s6);
    
    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);
    
    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);
    
    // 6. 悬垂引用演示（注释掉，因为会导致编译错误）
    println!("\n=== 悬垂引用（被阻止）===");
    // let reference_to_nothing = dangle(); // 这会编译错误
    let no_dangle_string = no_dangle();
    println!("No dangle string: {}", no_dangle_string);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，其值被丢弃(drop)
}

// 函数接收一个Copy类型的值（不会转移所有权）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy trait，所以只是复制
}

// 函数返回String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权被转移给调用者
}

// 函数接收String并返回其所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权
}

// 计算字符串长度的函数，使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 不获取所有权，只是借用
} // s在这里离开作用域，但因为没有所有权，所以不丢弃任何东西

// 修改字符串的函数，使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 演示悬垂引用问题（被Rust编译器阻止）
// fn dangle() -> &String { // 这会报错
//     let s = String::from("hello");
//     &s // s离开作用域，字符串被丢弃，返回悬垂引用
// } // 编译错误！

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回所有权
}