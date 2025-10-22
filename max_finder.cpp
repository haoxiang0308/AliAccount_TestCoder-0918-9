#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <ctime>

std::string generateRandomFileName() {
    // Generate a random file name
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::string result = "max_result_";
    
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    // Add 10 random characters
    for (int i = 0; i < 10; ++i) {
        result += charset[dis(gen)];
    }
    
    result += ".txt";
    return result;
}

int findMaxInArray(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::runtime_error("Array is empty!");
    }
    
    int maxVal = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > maxVal) {
            maxVal = arr[i];
        }
    }
    return maxVal;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 5, 12, 8, 4, 11};
    
    try {
        int maxVal = findMaxInArray(numbers);
        
        std::string fileName = generateRandomFileName();
        
        std::ofstream outFile(fileName);
        if (!outFile.is_open()) {
            std::cerr << "Error: Could not create file " << fileName << std::endl;
            return 1;
        }
        
        outFile << "Maximum value in the array: " << maxVal << std::endl;
        outFile << "Array: ";
        for (size_t i = 0; i < numbers.size(); ++i) {
            outFile << numbers[i];
            if (i < numbers.size() - 1) outFile << ", ";
        }
        outFile << std::endl;
        
        outFile.close();
        
        std::cout << "Maximum value found: " << maxVal << std::endl;
        std::cout << "Result saved to file: " << fileName << std::endl;
        
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}