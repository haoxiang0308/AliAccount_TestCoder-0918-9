#!/usr/bin/env ruby

# Define an array with some sample elements
array = ['apple', 'banana', 'cherry', 'date', 'elderberry']

puts "Iterating through array using a block and printing elements:"

# Using each method with a block to iterate through the array
array.each do |element|
  puts element
end

puts "\nAnother example with numbers:"
# Example with numbers
numbers = [1, 2, 3, 4, 5]
numbers.each { |num| puts "Number: #{num}" }