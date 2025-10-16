#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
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
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
bool saveSwapResult(T& a, T& b, const std::string& prefix_a = "Value A: ", const std::string& prefix_b = "Value B: ") {
    // 交换值
    swapValues(a, b);
    
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 打开文件进行写入
    std::ofstream outFile(filename);
    if (!outFile.is_open()) {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return false;
    }
    
    // 写入交换后的值
    outFile << prefix_a << a << std::endl;
    outFile << prefix_b << b << std::endl;
    
    outFile.close();
    
    std::cout << "Values swapped and saved to: " << filename << std::endl;
    return true;
}

// 重载版本：不执行交换，仅保存当前值到随机文件
template<typename T>
bool saveCurrentValues(const T& a, const T& b, const std::string& prefix_a = "Value A: ", const std::string& prefix_b = "Value B: ") {
    // 生成随机文件名
    std::string filename = generateRandomFilename(".txt");
    
    // 打开文件进行写入
    std::ofstream outFile(filename);
    if (!outFile.is_open()) {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return false;
    }
    
    // 写入当前值
    outFile << prefix_a << a << std::endl;
    outFile << prefix_b << b << std::endl;
    
    outFile.close();
    
    std::cout << "Current values saved to: " << filename << std::endl;
    return true;
}

int main() {
    // 示例：使用整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    saveSwapResult(x, y, "X: ", "Y: ");
    std::cout << "After swap - x: " << x << ", y: " << y << std::endl << std::endl;
    
    // 示例：使用字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    saveSwapResult(str1, str2, "String 1: ", "String 2: ");
    std::cout << "After swap - str1: " << str1 << ", str2: " << str2 << std::endl << std::endl;
    
    // 示例：使用双精度浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap - a: " << a << ", b: " << b << std::endl;
    saveSwapResult(a, b, "A: ", "B: ");
    std::cout << "After swap - a: " << a << ", b: " << b << std::endl << std::endl;
    
    return 0;
}