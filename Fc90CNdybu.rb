#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

# Method 1: Using .each block to iterate and print elements
puts "Using .each block:"
array.each do |element|
  puts element
end

puts "\nUsing .each with a different approach:"
# Method 2: Using .each with curly braces block
array.each { |element| puts "Element: #{element}" }

puts "\nUsing .map to transform and print:"
# Method 3: Using .map to transform elements while printing
squared_numbers = array.select { |e| e.is_a?(Numeric) }.map do |num|
  puts "#{num} squared is #{num ** 2}"
  num ** 2
end

puts "\nUsing .each_with_index to print elements with their index:"
# Method 4: Using each_with_index
array.each_with_index do |element, index|
  puts "Index #{index}: #{element}"
end