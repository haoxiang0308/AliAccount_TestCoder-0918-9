// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1的所有权已经转移
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    make_copy(x); // 基本类型实现Copy trait，所以不会转移所有权
    println!("x is still available: {}", x); // 这行可以正常执行

    // 3. 返回值的所有权
    println!("\n=== 返回值的所有权 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // 传入s5的所有权，并返回新所有权
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 通过引用借用s7，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 通过可变引用修改字符串
    println!("After change: {}", s8);

    // 6. 悬垂引用演示（注释掉，因为这会产生编译错误）
    // let reference_to_nothing = dangle(); // 这会产生编译错误
    let correct_string = no_dangle();
    println!("Correctly returned string: {}", correct_string);
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，调用drop函数释放内存
}

// 函数接收一个Copy类型的值（如整数）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy trait，所以会被复制而不是移动
}

// 函数返回一个String的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收一个String的所有权并返回一个新的所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 直接返回传入的String的所有权给调用者
}

// 计算字符串长度的函数，使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // s是引用，不拥有所有权，所以不会在离开作用域时释放内存
}

// 修改字符串的函数，使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world!"); // 通过可变引用修改字符串
}

// 这个函数会产生悬垂引用错误（已注释）
/*
fn dangle() -> &String {
    let s = String::from("hello");
    &s // 返回一个指向s的引用，但s会在函数结束时离开作用域
} */

// 正确的返回字符串所有权的方式
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回String的所有权，而不是引用
}