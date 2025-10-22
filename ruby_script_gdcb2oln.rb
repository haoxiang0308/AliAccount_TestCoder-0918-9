#!/usr/bin/env ruby

# Create an example array
array = [1, 2, 3, 4, 5, 'hello', 'world', 10.5]

puts "Using each block to iterate through array:"
array.each do |element|
  puts element
end

puts "\nUsing each block with a different syntax:"
array.each { |element| puts "Element: #{element}" }

puts "\nUsing map to transform elements:"
squared_numbers = array.select { |item| item.is_a?(Numeric) }.map { |num| num * num }
puts "Squared numbers: #{squared_numbers}"

puts "\nUsing collect to create a new array of string representations:"
string_elements = array.collect { |element| element.to_s }
puts "String elements: #{string_elements}"