// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1;  // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile-time error:
    // println!("s1: {}", s1);  // Error: value borrowed here after move
    
    println!("s2: {}", s2);  // This works fine
    
    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    take_ownership(s3);  // s3 is moved into the function
    // println!("s3: {}", s3);  // This would cause an error after move
    
    let x = 5;
    make_copy(x);  // x is copied (not moved) because it's an integer
    println!("x is still valid after make_copy: {}", x);  // This works fine
    
    // Example 3: Function returning ownership
    println!("\n=== Example 3: Function Returning Ownership ===");
    let s4 = String::from("hello");
    let s5 = take_and_return_ownership(s4);  // s4 is moved to function, s5 gets ownership
    println!("s5: {}", s5);
    // println!("s4: {}", s4);  // This would cause an error
    
    // Example 4: Borrowing
    println!("\n=== Example 4: Borrowing ===");
    let s6 = String::from("hello");
    let len = calculate_length(&s6);  // &s6 creates a reference to s6
    println!("The length of '{}' is {}.", s6, len);  // s6 is still valid
    
    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    let mut s7 = String::from("hello");
    println!("Before modification: {}", s7);
    change_string(&mut s7);  // Pass a mutable reference
    println!("After modification: {}", s7);
    
    // Example 6: Multiple immutable references vs mutable reference
    println!("\n=== Example 6: Reference Rules ===");
    let mut s8 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s8;
    let r2 = &s8;
    println!("r1: {}, r2: {}", r1, r2);
    
    // A mutable reference is allowed only when no immutable references exist
    let r3 = &mut s8;
    println!("r3: {}", r3);
    
    // Example 7: Dangling references (commented out because it won't compile)
    println!("\n=== Example 7: Preventing Dangling References ===");
    let s9 = no_dangle();  // This works fine
    println!("Successfully returned string: {}", s9);
}

// Function that takes ownership of a string
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here, but since it was moved here, it gets dropped
}

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that takes ownership and returns it
fn take_and_return_ownership(some_string: String) -> String {
    println!("Processing: {}", some_string);
    some_string  // Return ownership to caller
}

// Function that borrows a reference to a string
fn calculate_length(s: &String) -> usize {
    s.len()  // s is a reference, so it doesn't take ownership
}  // s goes out of scope, but since it doesn't own the value, nothing happens

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", world!");  // Append to the string through the mutable reference
}  // s goes out of scope, but since it doesn't own the value, nothing happens

// Function that returns a string to avoid dangling reference
fn no_dangle() -> String {
    let s = String::from("I own this string");
    s  // Return ownership to the caller
}