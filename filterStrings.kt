fun filterStrings(list: List<String>): List<String> {
    return list.filter { it.length > 3 }
}

fun main() {
    val strings = listOf("a", "bb", "ccc", "dddd", "eeeee")
    val filtered = filterStrings(strings)
    println(filtered)
}