# This file contains a procedure to print a multiplication table.
# To run it, you need to have Nim installed on your system.
# You can compile and run it using the command:
# nim compile --run multiplication_table.nim

proc printMultiplicationTable() =
  for i in 1..10:
    for j in 1..10:
      let result = i * j
      stdout.write align($result, 4)
    stdout.write "\n"

printMultiplicationTable()