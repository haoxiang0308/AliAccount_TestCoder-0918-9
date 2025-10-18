#include <iostream>
#include <vector>
#include <algorithm>
#include <fstream>
#include <string>

int main() {
    // Пример массива
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5};
    
    // Найти максимальное значение
    int max_value = *std::max_element(arr.begin(), arr.end());
    
    // Вывести результат в консоль
    std::cout << "Максимальное значение в массиве: " << max_value << std::endl;
    
    // Сохранить результат в файл
    std::ofstream file("max_result.txt");
    if (file.is_open()) {
        file << "Максимальное значение в массиве: " << max_value << std::endl;
        file.close();
        std::cout << "Результат сохранен в файл." << std::endl;
    } else {
        std::cout << "Не удалось открыть файл для записи." << std::endl;
    }
    
    return 0;
}