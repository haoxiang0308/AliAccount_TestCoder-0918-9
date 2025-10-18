const { v4: uuidv4 } = require('uuid');

function fibonacci(n) {
  if (n <= 0) return [];
  if (n === 1) return [0];
  if (n === 2) return [0, 1];

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    sequence.push(sequence[i - 1] + sequence[i - 2]);
  }
  return sequence;
}

// Generate a random filename
const randomFileName = `/workspace/fibonacci_${uuidv4()}.js`;

// Save the function to the random file
const fs = require('fs');
const functionCode = `
function fibonacci(n) {
  if (n <= 0) return [];
  if (n === 1) return [0];
  if (n === 2) return [0, 1];

  const sequence = [0, 1];
  for (let i = 2; i < n; i++) {
    sequence.push(sequence[i - 1] + sequence[i - 2]);
  }
  return sequence;
}

// Example usage:
console.log(fibonacci(10)); // Outputs first 10 Fibonacci numbers
`;

fs.writeFileSync(randomFileName, functionCode);
console.log('Fibonacci function saved to:', randomFileName);