def filterClosure = { list, condition -> 
    list.findAll(condition) 
}

// Пример использования:
// def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
// def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
// println evenNumbers
