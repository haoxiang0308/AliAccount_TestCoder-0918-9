#!/usr/bin/env crystal

# Create an array with random elements
array = [5, 2, 8, 1, 9, 3, 7, 4, 6]

# Sort the array
sorted_array = array.sort

# Generate a simple filename with timestamp to make it unique
filename = "array_sorted_#{Time.local.to_unix}.txt"

# Write the sorted array to the file
File.write(filename, sorted_array.join(", "))

puts "Sorted array saved to #{filename}: #{sorted_array}"

# Verify the file was created
if File.exists?(filename)
  puts "File contents: #{File.read(filename)}"
end