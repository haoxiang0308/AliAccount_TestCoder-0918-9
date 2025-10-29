// Rust Ownership Demo
// This program demonstrates the core concepts of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    
    // The following line would cause a compile error because s1 was moved:
    // println!("s1: {}", s1);
    
    println!("s2: {}", s2);

    // Example 2: Ownership with functions
    println!("\n=== Example 2: Ownership with Functions ===");
    let s3 = String::from("world");
    let len = calculate_length(s3); // s3 is moved to the function
    // println!("s3: {}", s3); // This would cause an error as s3 is no longer valid
    println!("Length: {}", len);

    // Example 3: Borrowing (using references)
    println!("\n=== Example 3: Borrowing (References) ===");
    let s4 = String::from("hello");
    let len2 = calculate_length_ref(&s4); // s4 is borrowed, not moved
    println!("s4: {} (still accessible)", s4); // s4 is still valid
    println!("Length: {}", len2);

    // Example 4: Mutable borrowing
    println!("\n=== Example 4: Mutable Borrowing ===");
    let mut s5 = String::from("hello");
    println!("Before modification: {}", s5);
    change_string(&mut s5); // Borrow s5 mutably
    println!("After modification: {}", s5);

    // Example 5: Multiple immutable references or one mutable reference
    println!("\n=== Example 5: Borrowing Rules ===");
    let mut s6 = String::from("hello");
    
    // Multiple immutable references are allowed
    let r1 = &s6;
    let r2 = &s6;
    println!("r1: {}, r2: {} (multiple immutable refs)", r1, r2);
    
    // Now we can create a mutable reference, but only after r1 and r2 go out of scope
    let r3 = &mut s6;
    println!("r3: {} (mutable ref)", r3);
    
    // Example 6: Dangling references prevention
    println!("\n=== Example 6: Preventing Dangling References ===");
    let s7 = no_dangle(); // This works because ownership is transferred
    println!("Result from no_dangle: {}", s7);
}

// Function that takes ownership of a string
fn calculate_length(s: String) -> usize {
    s.len()
    // s goes out of scope here and is dropped
}

// Function that borrows a string (takes a reference)
fn calculate_length_ref(s: &String) -> usize {
    s.len()
    // s is just a reference, so nothing is dropped
}

// Function that modifies a string through a mutable reference
fn change_string(s: &mut String) {
    s.push_str(", world!");
}

// Function that returns a string to avoid dangling reference
fn no_dangle() -> String {
    let s = String::from("hello");
    s // Return ownership to caller
}