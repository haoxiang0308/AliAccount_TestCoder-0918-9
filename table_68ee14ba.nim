proc printMultiplicationTable() =
  for i in 1..10:
    for j in 1..10:
      stdout.write align((i * j).int, 4)
    stdout.write "\n"

printMultiplicationTable()