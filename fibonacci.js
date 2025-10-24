/**
 * Generates the Fibonacci sequence up to n terms
 * @param {number} n - The number of terms to generate
 * @returns {number[]} - Array containing the Fibonacci sequence
 */
function fibonacciSequence(n) {
    if (n <= 0) return [];
    if (n === 1) return [0];
    if (n === 2) return [0, 1];
    
    const sequence = [0, 1];
    
    for (let i = 2; i < n; i++) {
        sequence[i] = sequence[i - 1] + sequence[i - 2];
    }
    
    return sequence;
}

/**
 * Outputs the Fibonacci sequence up to n terms to the console
 * @param {number} n - The number of terms to output
 */
function outputFibonacci(n) {
    const sequence = fibonacciSequence(n);
    console.log(`Fibonacci sequence up to ${n} terms:`, sequence);
    return sequence;
}

// Example usage:
// outputFibonacci(10);