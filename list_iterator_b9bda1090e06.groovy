#!/usr/bin/env groovy

// Define a sample list
def items = ["apple", "banana", "cherry", "date", "elderberry"]

// Iterate over the list and print each item
items.each { item ->
    println item
}

// Alternative iteration methods:
// for (item in items) {
//     println item
// }

// items.eachWithIndex { item, index ->
//     println "${index}: ${item}"
// }
