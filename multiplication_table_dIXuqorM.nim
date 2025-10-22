proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Печатаем заголовок
  write(stdout, "    ")
  for j in 1..size:
    write(stdout, j, " ")
  write(stdout, "\n")
  
  # Печатаем разделитель
  write(stdout, "   ")
  for j in 1..size:
    write(stdout, "---")
  write(stdout, "\n")
  
  # Печатаем строки таблицы
  for i in 1..size:
    write(stdout, i, " | ")
    for j in 1..size:
      write(stdout, i * j, " ")
    write(stdout, "\n")

# Пример использования
printMultiplicationTable(10)