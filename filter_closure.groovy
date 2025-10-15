// Замыкание для фильтрации списка четных чисел
def filterEvens = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def evens = filterEvens(numbers)
println "Оригинальный список: $numbers"
println "Четные числа: $evens"