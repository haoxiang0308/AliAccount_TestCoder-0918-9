#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数：交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFileName(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间作为种子的一部分，确保文件名唯一
    std::time_t now = std::time(0);
    std::string filename = "swap_" + std::to_string(now) + "_" + std::to_string(dis(gen)) + extension;
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwapToFile(T& a, T& b, const std::string& description = "") {
    // 先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFileName(".txt");
    
    // 写入文件
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "Value A: " << a << std::endl;
        file << "Value B: " << b << std::endl;
        file.close();
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 重载版本：不修改原值，仅保存当前值到随机文件
template<typename T>
void saveValuesToFile(const T& a, const T& b, const std::string& description = "") {
    std::string filename = generateRandomFileName(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        if (!description.empty()) {
            file << "Description: " << description << std::endl;
        }
        file << "Original Value A: " << a << std::endl;
        file << "Original Value B: " << b << std::endl;
        file.close();
        std::cout << "Original values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

int main() {
    std::cout << "C++ Template Swap Function with Random File Saving" << std::endl;
    std::cout << "=================================================" << std::endl;

    // 示例1：交换整数
    int x = 10, y = 20;
    std::cout << "\nExample 1 - Swapping integers:" << std::endl;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    saveSwapToFile(x, y, "Integer swap example");
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl;

    // 示例2：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "\nExample 2 - Swapping doubles:" << std::endl;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    saveSwapToFile(a, b, "Double swap example");
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl;

    // 示例3：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "\nExample 3 - Swapping strings:" << std::endl;
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwapToFile(str1, str2, "String swap example");
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl;

    // 示例4：仅保存不交换
    int p = 100, q = 200;
    std::cout << "\nExample 4 - Saving without swapping:" << std::endl;
    std::cout << "Values - p: " << p << ", q: " << q << std::endl;
    saveValuesToFile(p, q, "Save without swap example");

    return 0;
}