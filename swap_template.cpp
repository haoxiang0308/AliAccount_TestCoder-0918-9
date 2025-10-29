#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <ctime>

// 模板函数用于交换两个变量的值
template<typename T>
void swapValues(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generateRandomFilename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    // 使用时间戳和随机数生成唯一文件名
    auto time_now = std::time(nullptr);
    std::string filename = "swap_" + std::to_string(time_now) + "_" + std::to_string(dis(gen)) + extension;
    
    return filename;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValues(T& a, T& b, const std::string& description = "") {
    // 首先交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 打开文件进行写入
    std::ofstream outFile(filename);
    
    if (outFile.is_open()) {
        outFile << "Swap Operation Result\n";
        outFile << "=====================\n";
        if (!description.empty()) {
            outFile << "Description: " << description << "\n";
        }
        outFile << "Value 1: " << a << "\n";
        outFile << "Value 2: " << b << "\n";
        outFile.close();
        
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 示例用法
int main() {
    // 测试整数交换
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    saveSwappedValues(x, y, "Integer swap test");
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 测试浮点数交换
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    saveSwappedValues(a, b, "Double swap test");
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    saveSwappedValues(str1, str2, "String swap test");
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}