# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Печатает таблицу умножения размером size x size
  # Печатаем заголовок
  stdout.write("    ")
  for j in 1..size:
    stdout.write(j, " ")
  echo ""
  
  # Печатаем разделитель
  stdout.write("   ")
  for j in 1..size:
    stdout.write("---")
  echo ""
  
  # Печатаем строки таблицы
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write((i * j).align(2), " ")
    echo ""

# Пример использования
printMultiplicationTable(10)