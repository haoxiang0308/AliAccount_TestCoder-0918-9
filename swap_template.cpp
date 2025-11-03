#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    // 使用当前时间作为种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    std::uniform_int_distribution<int> distribution(100000, 999999);
    
    int randomNum = distribution(generator);
    return "swap_result_" + std::to_string(randomNum) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string saveSwapResult(T& a, T& b, const std::string& prefix = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 创建文件并保存结果
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n";
        
        if (!prefix.empty()) {
            file << "Prefix: " << prefix << "\n";
        }
        
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file for writing." << std::endl;
        return "";
    }
}

// 重载版本：不改变原值，只保存原始值到随机文件
template<typename T>
std::string saveOriginalValues(const T& a, const T& b) {
    // 生成随机文件名
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    std::uniform_int_distribution<int> distribution(100000, 999999);
    
    int randomNum = distribution(generator);
    std::string filename = "original_values_" + std::to_string(randomNum) + ".txt";
    
    // 创建文件并保存原始值
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Original values:\n";
        file << "First value: " << a << "\n";
        file << "Second value: " << b << "\n";
        file.close();
        std::cout << "Original values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file for writing." << std::endl;
        return "";
    }
}

int main() {
    // 示例1：整数交换
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    
    std::string filename1 = saveSwapResult(x, y, "Integer swap example");
    std::cout << "After function call - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例2：浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    
    std::string filename2 = saveSwapResult(a, b, "Double swap example");
    std::cout << "After function call - a: " << a << ", b: " << b << std::endl << std::endl;
    
    // 示例3：字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    
    std::string filename3 = saveSwapResult(str1, str2, "String swap example");
    std::cout << "After function call - str1: " << str1 << ", str2: " << str2 << std::endl << std::endl;
    
    // 示例4：保存原始值而不交换
    int p = 100, q = 200;
    std::cout << "Original values - p: " << p << ", q: " << q << std::endl;
    std::string filename4 = saveOriginalValues(p, q);
    std::cout << "Values unchanged - p: " << p << ", q: " << q << std::endl;
    
    return 0;
}