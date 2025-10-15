// F# Script for Processing a List of Numbers

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Function to calculate the square of a number
let square x = x * x

// Function to filter even numbers
let isEven x = x % 2 = 0

// Process the list: filter even numbers, then square them
let processedNumbers = numbers |> List.filter isEven |> List.map square

// Print the original and processed lists
printfn "Original list: %A" numbers
printfn "Processed list (squares of even numbers): %A" processedNumbers

// Save the processed list to a string
let outputContent = sprintf "Original list: %A\nProcessed list: %A" numbers processedNumbers

// Define a random filename (in a real script, you might use System.IO.Path.GetRandomFileName())
let fileName = "processed_output_" + (System.DateTime.Now.ToString("yyMMddHHmmss")) + ".txt"

// Write the output to the file
System.IO.File.WriteAllText(fileName, outputContent)
printfn "Output saved to %s" fileName