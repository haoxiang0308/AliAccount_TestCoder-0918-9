#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>
#include <random>

int main() {
    // Пример массива
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5};
    
    // Найти максимальное значение
    int max_value = *std::max_element(arr.begin(), arr.end());
    
    // Вывести результат в консоль
    std::cout << "Максимальное значение в массиве: " << max_value << std::endl;
    
    // Создать файл со случайным именем и сохранить результат
    std::string filename = "result_" + std::to_string(rand() % 10000) + ".txt";
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Максимальное значение в массиве: " << max_value << std::endl;
        file.close();
        std::cout << "Результат сохранен в файл: " << filename << std::endl;
    } else {
        std::cout << "Не удалось открыть файл для записи." << std::endl;
    }
    
    return 0;
}