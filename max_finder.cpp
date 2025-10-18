#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <cstdlib>
#include <ctime>

int main() {
    // Инициализируем массив
    std::vector<int> arr = {3, 7, 2, 9, 1, 8, 5};

    // Находим максимальное значение в массиве
    int max_val = *std::max_element(arr.begin(), arr.end());

    // Инициализируем генератор случайных чисел
    std::srand(static_cast<unsigned int>(std::time(0)));

    // Генерируем случайное имя файла
    int random_num = std::rand();
    std::string filename = "output_" + std::to_string(random_num) + ".txt";

    // Открываем файл для записи
    std::ofstream file(filename);

    // Записываем максимальное значение в файл
    if (file.is_open()) {
        file << max_val << std::endl;
        file.close();
        std::cout << "Максимальное значение " << max_val << " записано в файл " << filename << std::endl;
    } else {
        std::cerr << "Не удалось открыть файл для записи." << std::endl;
        return 1;
    }

    return 0;
}