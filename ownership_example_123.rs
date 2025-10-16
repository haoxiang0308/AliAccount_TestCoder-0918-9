// Rust Ownership Demonstration

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    println!("s1: {}", s1);
    
    // Moving ownership to s2
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);
    
    // 2. Functions and ownership
    println!("\n=== Functions and Ownership ===");
    let s3 = String::from("world");
    println!("s3 before function call: {}", s3);
    
    take_ownership(s3); // s3 is moved into the function
    // println!("s3 after function call: {}", s3); // This would cause a compile error!
    
    let x = 5; // Integer types implement Copy trait
    println!("x before function call: {}", x);
    make_copy(x); // x is copied, not moved
    println!("x after function call: {}", x); // This works fine!
    
    // 3. Return values and ownership
    println!("\n=== Return Values and Ownership ===");
    let s4 = gives_ownership(); // Function returns ownership
    println!("s4 after getting ownership: {}", s4);
    
    let s5 = String::from("rust");
    println!("s5 before giving ownership: {}", s5);
    let s6 = takes_and_gives_back(s5); // Ownership is transferred
    println!("s6 after taking and giving back: {}", s6);
    // s5 is no longer valid here
    
    // 4. References and borrowing
    println!("\n=== References and Borrowing ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // Pass a reference
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid
    
    // 5. Mutable references
    println!("\n=== Mutable References ===");
    let mut s8 = String::from("hello");
    println!("s8 before mutation: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("s8 after mutation: {}", s8);
    
    // 6. Multiple mutable references (with scope limitation)
    println!("\n=== Multiple Mutable References (Different Scopes) ===");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9;
        println!("r1: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &mut s9; // This is allowed because r1 is out of scope
    println!("r2: {}", r2);
    
    // 7. Mixing mutable and immutable references
    println!("\n=== Mixing Mutable and Immutable References ===");
    let mut s10 = String::from("hello");
    
    let r3 = &s10; // immutable reference
    let r4 = &s10; // immutable reference
    println!("r3: {}, r4: {}", r3, r4);
    
    let r5 = &mut s10; // mutable reference
    println!("r5: {}", r5);
    // println!("r3: {}, r4: {}", r3, r4); // This would cause a compile error!
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Taking ownership of: {}", some_string);
} // some_string goes out of scope and is dropped

// Function that works with a copy (for types that implement Copy trait)
fn make_copy(some_integer: i32) {
    println!("Making a copy of: {}", some_integer);
} // some_integer goes out of scope, but nothing special happens

// Function that gives ownership back to caller
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return ownership to caller
}

// Function that takes ownership and then gives it back
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return the same string, giving back ownership
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
} // s goes out of scope, but since it doesn't have ownership, nothing happens

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // Append to the string
}