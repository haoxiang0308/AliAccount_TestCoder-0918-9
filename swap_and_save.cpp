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
    std::uniform_int_distribution<> dis(10000, 99999);  // 生成5位随机数
    
    std::ostringstream oss;
    oss << "random_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void saveSwappedValuesToFile(T& a, T& b, const std::string& filename) {
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value A: " << a << "\n";
        file << "Value B: " << b << "\n";
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << std::endl;
    }
}

// 完整的交换并保存函数
template<typename T>
void swapAndSave(T& a, T& b) {
    swapValues(a, b);
    std::string filename = generateRandomFilename(".txt");
    saveSwappedValuesToFile(a, b, filename);
}

int main() {
    // 测试整数
    int x = 10, y = 20;
    std::cout << "Before swap - x: " << x << ", y: " << y << std::endl;
    swapAndSave(x, y);
    std::cout << "After swap in main - x: " << x << ", y: " << y << std::endl;

    std::cout << std::endl;

    // 测试字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap - str1: " << str1 << ", str2: " << str2 << std::endl;
    swapAndSave(str1, str2);
    std::cout << "After swap in main - str1: " << str1 << ", str2: " << str2 << std::endl;

    std::cout << std::endl;

    // 测试双精度浮点数
    double d1 = 3.14, d2 = 6.28;
    std::cout << "Before swap - d1: " << d1 << ", d2: " << d2 << std::endl;
    swapAndSave(d1, d2);
    std::cout << "After swap in main - d1: " << d1 << ", d2: " << d2 << std::endl;

    return 0;
}