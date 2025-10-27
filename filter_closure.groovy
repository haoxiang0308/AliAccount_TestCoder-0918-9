// Groovy closure for filtering a list
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Example usage:
// def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
// def evenNumbers = filterClosure(numbers, { it % 2 == 0 })
// println evenNumbers

// Or more simply as a direct closure:
def filterList = { list, predicate ->
    list.findAll(predicate)
}

return filterList