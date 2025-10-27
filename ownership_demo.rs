// Rust所有权概念演示

fn main() {
    // 1. 基本所有权转移
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1的所有权已经转移
    println!("s2: {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数中
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移
    
    let x = 5;
    make_copy(x);  // 基本类型实现了Copy trait，所以不会转移所有权
    println!("x is still available: {}", x);  // 这行可以正常执行

    // 3. 返回值的所有权转移
    println!("\n=== 返回值的所有权转移 ===");
    let s4 = gives_ownership();  // 函数返回值的所有权转移给s4
    let s5 = String::from("test");
    let s6 = takes_and_gives_back(s5);  // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s4: {}, s6: {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7);  // 使用引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len);

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8);  // 使用可变引用
    println!("After change: {}", s8);

    // 6. 垂直线所有权
    println!("\n=== 垂直线所有权 ===");
    let s9 = String::from("hello");
    {
        let s10 = s9;  // s9的所有权转移到s10
        println!("Inside scope: {}", s10);
    }  // s10离开作用域，被丢弃
    // println!("Outside scope: {}", s9);  // 这行会报错，因为s9的所有权已经转移

    // 7. 避免多个可变引用
    println!("\n=== 避免多个可变引用 ===");
    let mut s11 = String::from("hello");
    {
        let r1 = &mut s11;
        // let r2 = &mut s11;  // 这行会导致编译错误，不能同时有多个可变引用
        println!("First mutable reference: {}", r1);
    }
    let r2 = &mut s11;  // 在r1离开作用域后，可以创建新的可变引用
    println!("Second mutable reference: {}", r2);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里离开作用域并被丢弃
}

// 函数对基本类型进行复制（实现了Copy trait）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里离开作用域，但因为实现了Copy trait，所以只是被复制
}

// 函数返回值的所有权转移
fn gives_ownership() -> String {
    let some_string = String::from("hello");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回值的所有权转移给调用者
}

// 使用引用计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问，不获取所有权
}  // 不会发生drop，因为没有所有权

// 使用可变引用修改字符串
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}