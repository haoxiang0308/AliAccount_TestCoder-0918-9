import Foundation

// Test the String extension
let originalString = "Hello, World!"
let reversedString = originalString.reversed()

print("Original: \(originalString)")
print("Reversed: \(reversedString)")

// Additional test cases
let test1 = "Swift"
print("Original: \(test1), Reversed: \(test1.reversed())")

let test2 = "12345"
print("Original: \(test2), Reversed: \(test2.reversed())")

let test3 = ""
print("Original: '\(test3)', Reversed: '\(test3.reversed())'")