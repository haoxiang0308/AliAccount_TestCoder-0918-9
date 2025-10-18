filterClosure = { list, predicate -> list.findAll(predicate) }

// Пример использования:
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
evenNumbers = filterClosure(numbers) { it % 2 == 0 }
println 'Even numbers: ' + evenNumbers

strings = ['apple', 'banana', 'cherry', 'date', 'elderberry']
longStrings = filterClosure(strings) { it.length() > 5 }
println 'Long strings: ' + longStrings
