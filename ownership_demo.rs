// Rust 所有权概念演示

fn main() {
    // 1. 基本的所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1已经被移动
    println!("s2 = {}", s2);

    // 2. 函数参数的所有权转移
    println!("\n=== 函数参数的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已经被转移

    let x = 5;
    make_copy(x); // 对于Copy类型的值，会进行复制而不是移动
    println!("x is still available: {}", x); // x仍然可用，因为整数实现了Copy trait

    // 3. 函数返回值的所有权
    println!("\n=== 函数返回值的所有权 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    println!("s4 = {}", s4);

    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s6 = {}", s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);

    // 6. 悬垂引用演示（注释掉，因为这会产生编译错误）
    // let reference_to_nothing = dangle(); // 这会报错
    let correct_string = no_dangle();
    println!("Correctly returned string: {}", correct_string);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数对Copy类型的值进行复制
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为i32实现了Copy，所以不会发生任何特殊事情
}

// 函数返回值的所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string // 返回值的所有权被移动到调用者
}

fn takes_and_gives_back(a_string: String) -> String {
    a_string // 接收所有权，然后返回所有权
}

// 计算字符串长度的函数，使用引用（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // 通过引用访问，不获取所有权
} // s离开作用域，但因为不拥有引用的值，所以不发生任何事情

// 修改字符串的函数，使用可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world");
} // 引用离开作用域

// 这个函数会产生悬垂引用错误（已注释）
/*
fn dangle() -> &String {
    let s = String::from("hello");
    &s // 尝试返回指向s的引用，但s将在函数结束时离开作用域
}
*/

// 正确的版本：返回所有权而不是引用
fn no_dangle() -> String {
    let s = String::from("hello");
    s // 返回所有权
}