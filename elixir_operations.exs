# Create a list in Elixir
numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]

# Filter the list to get only even numbers
even_numbers = Enum.filter(numbers, fn x -> rem(x, 2) == 0 end)

# Map the even numbers to their squares
squared_evens = Enum.map(even_numbers, fn x -> x * x end)

# Print the results
IO.puts("Original list: #{inspect(numbers)}")
IO.puts("Even numbers: #{inspect(even_numbers)}")
IO.puts("Squared even numbers: #{inspect(squared_evens)}")

# Write the results to a file with a random name
random_filename = "results_#{:rand.uniform(10000)}.txt"
File.write(random_filename, """
Original list: #{inspect(numbers)}
Even numbers: #{inspect(even_numbers)}
Squared even numbers: #{inspect(squared_evens)}
""")

IO.puts("Results saved to #{random_filename}")