#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(10000, 99999);
    
    std::ostringstream oss;
    oss << "swap_result_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_swap_result(T& a, T& b, const std::string& filename) {
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "After swap:\n";
        file << "Value 1: " << a << "\n";
        file << "Value 2: " << b << "\n";
        file.close();
        std::cout << "Swap result saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
    }
}

// 模板函数：交换两个变量的值并将结果保存到随机文件
template<typename T>
void swap_and_save(T& a, T& b) {
    std::cout << "Before swap:\n";
    std::cout << "Value 1: " << a << "\n";
    std::cout << "Value 2: " << b << "\n";
    
    swap_values(a, b);
    
    std::cout << "After swap:\n";
    std::cout << "Value 1: " << a << "\n";
    std::cout << "Value 2: " << b << "\n";
    
    std::string filename = generate_random_filename(".txt");
    save_swap_result(a, b, filename);
}

int main() {
    // 测试整数交换
    int int1 = 10, int2 = 20;
    std::cout << "=== Integer Swap Test ===" << std::endl;
    swap_and_save(int1, int2);
    
    std::cout << std::endl;
    
    // 测试浮点数交换
    double double1 = 15.5, double2 = 25.7;
    std::cout << "=== Double Swap Test ===" << std::endl;
    swap_and_save(double1, double2);
    
    std::cout << std::endl;
    
    // 测试字符串交换
    std::string str1 = "Hello", str2 = "World";
    std::cout << "=== String Swap Test ===" << std::endl;
    swap_and_save(str1, str2);
    
    return 0;
}