import random
import string
import os

# F# program content
fsharp_code = '''// F# program to process a list of numbers

open System

// Function to process a list of numbers
let processNumbers numbers =
    let sum = List.sum numbers
    let average = List.average numbers
    let max = List.max numbers
    let min = List.min numbers
    let squared = List.map (fun x -> x * x) numbers
    let positiveCount = List.filter (fun x -> x > 0) numbers |> List.length
    
    (sum, average, max, min, squared, positiveCount)

// Example list of numbers
let numbers = [1; -2; 3; 4; -5; 6; 7; -8; 9; 10]

// Process the numbers
let (sum, average, max, min, squared, positiveCount) = processNumbers numbers

// Print results
printfn "Original numbers: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Maximum: %d" max
printfn "Minimum: %d" min
printfn "Squared values: %A" squared
printfn "Count of positive numbers: %d" positiveCount

// Additional processing: filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
printfn "Even numbers: %A" evenNumbers

// Additional processing: find numbers greater than average
let aboveAverage = List.filter (fun x -> float x > average) numbers
printfn "Numbers above average: %A" aboveAverage
'''

# Generate a random filename with .fsx extension
random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.fsx'
file_path = os.path.join('/workspace', random_name)

# Write the F# code to the file with random name
with open(file_path, 'w') as f:
    f.write(fsharp_code)

print(f"Created F# program file with random name: {random_name}")