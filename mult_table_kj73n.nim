proc printMultiplicationTable(size: int = 10) =
  ## Prints a multiplication table of the specified size (default 10x10)
  
  # Print header row
  stdout.write("    ")
  for j in 1..size:
    stdout.write(j, "\t")
  stdout.write("\n")
  
  # Print separator line
  stdout.write("    ")
  for j in 1..size:
    stdout.write("---\t")
  stdout.write("\n")
  
  # Print each row
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write(i * j, "\t")
    stdout.write("\n")

# Example usage
printMultiplicationTable(10)