proc printMultiplicationTable(n: int) =
  ## Prints a multiplication table of size n x n
  # Print header row
  stdout.write("   |")
  for i in 1..n:
    stdout.write align($i, 4)
  echo ""
  
  # Print separator
  stdout.write("---+")
  for i in 1..n:
    stdout.write "----"
  echo ""
  
  # Print table rows
  for i in 1..n:
    stdout.write align($i, 3) & "|"
    for j in 1..n:
      stdout.write align($(i * j), 4)
    echo ""

# Example usage
printMultiplicationTable(10)