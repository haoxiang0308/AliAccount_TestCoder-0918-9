fun filterStrings(stringList: List<String>, minLength: Int = 3): List<String> {
    return stringList.filter { it.length > minLength }
}

// Пример использования функции
fun main() {
    val strings = listOf("hello", "hi", "kotlin", "a", "filter", "bb")
    val filtered = filterStrings(strings)
    println("Исходный список: $strings")
    println("Отфильтрованный список (длина > 3): $filtered")
    
    // Пример с пользовательским минимальным размером
    val filteredCustom = filterStrings(strings, 4)
    println("Отфильтрованный список (длина > 4): $filteredCustom")
}