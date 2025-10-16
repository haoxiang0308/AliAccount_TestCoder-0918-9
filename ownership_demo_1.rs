// Rust Ownership Demonstration
// This code shows how Rust's ownership system works

fn main() {
    println!("=== Rust Ownership Demonstration ===\n");

    // 1. Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);

    let s2 = s1; // Ownership is moved from s1 to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After moving s1 to s2, s1 is no longer valid\n");

    // 2. Ownership with functions
    println!("2. Ownership with functions:");
    let s3 = String::from("world");
    println!("Before function call, s3 = {}", s3);

    take_ownership(s3); // Ownership is moved to the function
    // println!("s3 = {}", s3); // This would cause a compile error!

    let x = 5; // Integer types implement Copy trait
    makes_copy(x); // x is copied, not moved
    println!("After makes_copy, x = {} (still valid)\n", x);

    // 3. Returning ownership
    println!("3. Returning ownership:");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4 received ownership: {}", s4);

    let s5 = String::from("rust");
    println!("Before giving ownership, s5 = {}", s5);
    let s6 = takes_and_gives_back(s5); // Ownership moved to function and back
    println!("s6 received ownership: {}\n", s6);

    // 4. References and borrowing
    println!("4. References and borrowing:");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // Pass reference, not ownership
    println!("The length of '{}' is {} (s7 still owns the value)\n", s7, len);

    // 5. Mutable references
    println!("5. Mutable references:");
    let mut s8 = String::from("hi");
    println!("Before mutation: {}", s8);
    change(&mut s8); // Pass mutable reference
    println!("After mutation: {}", s8);

    // 6. Multiple mutable references (with scope limitation)
    println!("\n6. Multiple mutable references (with scope limitation):");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9;
        println!("First mutable borrow: {}", r1);
    } // r1 goes out of scope here

    let r2 = &mut s9; // This is now allowed
    println!("Second mutable borrow: {}", r2);
    
    // 7. Mixing mutable and immutable references
    println!("\n7. Mixing mutable and immutable references:");
    let mut s10 = String::from("hello world");
    
    let r3 = &s10; // immutable reference
    let r4 = &s10; // immutable reference
    println!("Immutable references: '{}' and '{}'", r3, r4);
    
    let r5 = &mut s10; // mutable reference
    println!("Mutable reference: '{}'", r5);
    // After this point, r3 and r4 are no longer valid
    
    println!("\n=== End of Ownership Demonstration ===");
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("  Function took ownership of: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that works with a copy (for types that implement Copy)
fn makes_copy(some_integer: i32) {
    println!("  Function received a copy of integer: {}", some_integer);
    // some_integer goes out of scope, but since i32 implements Copy, nothing special happens
}

// Function that gives ownership back
fn gives_ownership() -> String {
    let some_string = String::from("yours");
    some_string // Return ownership to caller
}

// Function that takes and returns ownership
fn takes_and_gives_back(a_string: String) -> String {
    a_string // Return ownership to caller
}

// Function that calculates length using a reference (borrowing)
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so no ownership is transferred
} // s goes out of scope, but since it doesn't have ownership of the underlying value, nothing happens

// Function that modifies a string through a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}