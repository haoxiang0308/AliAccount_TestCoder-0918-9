#include <iostream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>
#include <fstream>

int findMax(const std::vector<int>& arr) {
    if (arr.empty()) {
        throw std::invalid_argument("Array is empty");
    }
    
    int max = arr[0];
    for (size_t i = 1; i < arr.size(); ++i) {
        if (arr[i] > max) {
            max = arr[i];
        }
    }
    return max;
}

std::string generateRandomName() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string name = "output_";
    for (int i = 0; i < 8; ++i) {
        name += charset[dis(gen)];
    }
    name += ".txt";
    
    return name;
}

int main() {
    // Example array - you can modify this as needed
    std::vector<int> numbers = {3, 7, 2, 9, 1, 8, 4, 6, 5};
    
    try {
        int maxNumber = findMax(numbers);
        
        std::string fileName = generateRandomName();
        
        std::ofstream file(fileName);
        if (file.is_open()) {
            file << "Maximum number in the array: " << maxNumber << std::endl;
            file << "Array elements: ";
            for (size_t i = 0; i < numbers.size(); ++i) {
                file << numbers[i];
                if (i < numbers.size() - 1) file << ", ";
            }
            file << std::endl;
            file.close();
            
            std::cout << "Maximum number found: " << maxNumber << std::endl;
            std::cout << "Result saved to file: " << fileName << std::endl;
        } else {
            std::cerr << "Could not open file for writing: " << fileName << std::endl;
            return 1;
        }
    } catch (const std::exception& e) {
        std::cerr << "Error: " << e.what() << std::endl;
        return 1;
    }
    
    return 0;
}