fun filterStrings(list: List<String>): List<String> {
    return list.filter { it.startsWith('A') }
}

fun main() {
    val strings = listOf("Apple", "Banana", "Avocado", "Cherry", "Apricot", "Blueberry")
    val filteredStrings = filterStrings(strings)
    println(filteredStrings)
}