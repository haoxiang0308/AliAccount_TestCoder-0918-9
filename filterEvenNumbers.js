// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

function filterAndSaveEvenNumbers(inputArray) {
  // Filter even numbers from the input array
  const evenNumbers = inputArray.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = path.join(__dirname, randomFileName);
  
  // Convert the even numbers array to JSON string
  const jsonString = JSON.stringify(evenNumbers, null, 2);
  
  // Write the JSON string to the randomly named file
  fs.writeFileSync(filePath, jsonString);
  
  console.log(`Even numbers filtered and saved to: ${filePath}`);
  console.log(`Filtered even numbers:`, evenNumbers);
  
  return {
    evenNumbers: evenNumbers,
    filePath: filePath
  };
}

// Example usage:
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 15, 20, 25, 30];
filterAndSaveEvenNumbers(testArray);

module.exports = { filterAndSaveEvenNumbers };