// Rust 所有权演示程序

fn main() {
    println!("=== Rust 所有权概念演示 ===\n");

    // 1. 基本类型 - 栈上复制 (Copy trait)
    println!("1. 基本类型 (Copy trait):");
    let x = 5;
    let y = x;  // 整数是 Copy 类型，x 和 y 都有值
    println!("   x = {}, y = {}", x, y);  // x 仍然有效
    println!("   ✓ 整数类型可以复制，所有权没有转移\n");

    // 2. 字符串 - 堆上分配 (非 Copy)
    println!("2. 字符串所有权转移:");
    let s1 = String::from("Hello");
    let s2 = s1;  // 字符串是非 Copy 类型，所有权转移到 s2
    // println!("s1 = {}", s1);  // 编译错误！s1 已经失效
    println!("   s1 被移动到 s2 后失效");
    println!("   s2 = {}", s2);
    println!("   ✓ String 拥有堆内存所有权，不能同时被两个变量拥有\n");

    // 3. 函数参数中的所有权转移
    println!("3. 函数参数所有权转移:");
    let s3 = String::from("World");
    takes_ownership(s3);
    // println!("s3 = {}", s3);  // 编译错误！s3 已经被移入函数
    println!("   ✓ 函数调用时，String 参数的所有权被转移\n");

    // 4. 返回值所有权转移
    println!("4. 返回值所有权转移:");
    let s4 = gives_ownership();
    println!("   s4 = {}", s4);
    println!("   ✓ 函数返回值将所有权转移给调用者\n");

    // 5. 引用 - 不转移所有权
    println!("5. 引用 (借用):");
    let s5 = String::from("Rust");
    let len = calculate_length(&s5);  // 使用引用，不转移所有权
    println!("   字符串 '{}' 的长度是 {}", s5, len);
    println!("   ✓ 通过引用 (&) 可以借用数据而不转移所有权\n");

    // 6. 可变引用
    println!("6. 可变引用:");
    let mut s6 = String::from("Mutable");
    change_string(&mut s6);
    println!("   修改后: {}", s6);
    println!("   ✓ 可变引用允许修改数据\n");

    // 7. 悬垂引用 (Dangling References)
    println!("7. 悬垂引用示例 (注释掉的代码):");
    println!("   // let reference_to_nothing = dangle();  // 编译错误！");
    println!("   ✓ Rust 编译器防止悬垂引用，确保内存安全\n");

    println!("=== 所有权规则总结 ===");
    println!("1. Rust 中的每个值都有一个所有者");
    println!("2. 值在同一时间只能有一个所有者");
    println!("3. 当所有者离开作用域时，值会被丢弃");
}

// 接受 String 所有权的函数
fn takes_ownership(some_string: String) {
    println!("   函数接收: {}", some_string);
    // some_string 在这里离开作用域并被丢弃
}

// 返回 String 所有权的函数
fn gives_ownership() -> String {
    let some_string = String::from("Ownership returned");
    some_string  // 返回所有权
}

// 计算字符串长度（使用引用）
fn calculate_length(s: &String) -> usize {
    s.len()
}

// 修改字符串内容
fn change_string(some_string: &mut String) {
    some_string.push_str("! Modified!");
}