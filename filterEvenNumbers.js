// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    if (!Array.isArray(arr)) {
        throw new Error('Input must be an array');
    }
    
    return arr.filter(num => {
        if (typeof num !== 'number') {
            throw new Error('Array must contain only numbers');
        }
        return num % 2 === 0;
    });
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const charactersLength = characters.length;
    
    for (let i = 0; i < 10; i++) {
        result += characters.charAt(Math.floor(Math.random() * charactersLength));
    }
    
    return result + extension;
}

// Function to save filtered even numbers to a random named file
function filterAndSaveToFile(arr, fileExtension = '.json') {
    try {
        const evenNumbers = filterEvenNumbers(arr);
        const randomFilename = generateRandomFilename(fileExtension);
        
        // Convert the result to JSON string
        const dataToSave = JSON.stringify(evenNumbers, null, 2);
        
        // Write to file using Node.js fs module
        const fs = require('fs');
        fs.writeFileSync(randomFilename, dataToSave);
        
        console.log(`Filtered even numbers saved to: ${randomFilename}`);
        console.log(`Even numbers: [${evenNumbers.join(', ')}]`);
        
        return {
            filename: randomFilename,
            evenNumbers: evenNumbers
        };
    } catch (error) {
        console.error('Error:', error.message);
        throw error;
    }
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterAndSaveToFile(numbers);

// Export functions for use in other modules
module.exports = {
    filterEvenNumbers,
    filterAndSaveToFile,
    generateRandomFilename
};